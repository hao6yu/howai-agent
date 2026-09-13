import { createClient } from "npm:@supabase/supabase-js@2.111.0";

import {
  batchAttachmentPaths,
  CHAT_ATTACHMENT_BUCKET,
  isSafeAccountSubfolder,
  partitionStorageLevel,
  selectableAttachmentPaths,
} from "../_shared/account-deletion.ts";

// Full account deletion (App Store 5.1.1(v)): every row the account owns is
// removed, then the auth user itself.
//
// Data inventory (verified against every migration on 2026-09-08): every
// table holding account-owned rows has an ON DELETE CASCADE foreign key that
// reaches auth.users — directly (openai_proxy_requests, app_entitlements,
// reminders, push_devices, user_memories, ...) or transitively (messages via
// conversations via profiles). Deleting the auth user therefore removes the
// complete relational footprint; this function does not duplicate those
// cascades in SQL because a hand-maintained table list goes stale as soon as
// a migration adds one, and a stale list silently leaves data behind.
//
// Storage rows have no such cascade, so chat attachments are swept here
// explicitly BEFORE the auth user is deleted. If the sweep fails, the account
// is NOT deleted: a half-deleted account whose files linger is worse than a
// failed request the user can retry.
//
// Store subscriptions are NOT cancelled by this call; the client copy must
// say so, and entitlement rows reappear only if the user resubscribes.

const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ??
  "";
const MAX_BODY_BYTES = 4 * 1024;
const STORAGE_PAGE_SIZE = 500;

const supabaseAdmin = SUPABASE_URL && SUPABASE_SERVICE_ROLE_KEY
  ? createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
    auth: { persistSession: false, autoRefreshToken: false },
  })
  : null;

Deno.serve(async (req) => {
  const origin = req.headers.get("origin");
  if (req.method === "OPTIONS") {
    return new Response(null, { status: 204, headers: corsHeaders(origin) });
  }
  if (req.method !== "POST") {
    return jsonResponse(405, { error: "Method not allowed." }, origin);
  }
  const user = await authenticateUser(req);
  if (!user) {
    return jsonResponse(401, { error: "Authentication required." }, origin);
  }
  if (!supabaseAdmin) {
    return jsonResponse(
      503,
      { error: "Account deletion is unavailable." },
      origin,
    );
  }

  let body: Record<string, unknown>;
  try {
    body = await readBody(req);
  } catch (error) {
    return jsonResponse(400, {
      error: error instanceof Error ? error.message : "Invalid request.",
    }, origin);
  }
  // An explicit in-body confirmation makes accidental invocations (e.g. a
  // buggy client retry loop) impossible without the confirm flag.
  if (body.confirm !== true) {
    return jsonResponse(
      400,
      { error: "Deletion must be confirmed explicitly." },
      origin,
    );
  }

  try {
    const attachmentsRemoved = await deleteAccountAttachments(user.id);
    const { error } = await supabaseAdmin.auth.admin.deleteUser(user.id);
    if (error) throw error;
    console.info(
      `Account deleted user=${user.id} attachments_removed=${attachmentsRemoved}`,
    );
    return jsonResponse(
      200,
      { deleted: true, attachments_removed: attachmentsRemoved },
      origin,
    );
  } catch (error) {
    console.error("Account deletion failed", safeErrorCode(error));
    return jsonResponse(
      503,
      { error: "Account deletion is unavailable right now." },
      origin,
    );
  }
});

async function deleteAccountAttachments(userId: string): Promise<number> {
  let removed = 0;
  // Upper bound on sweeps; each pass deletes everything it lists, so the
  // prefix must be empty within a few passes. If it never empties (a remove
  // that silently keeps failing to take effect), we stop and the caller
  // aborts WITHOUT deleting the account, which stays retriable.
  const maxPasses = 1000;
  for (let pass = 0; pass < maxPasses; pass += 1) {
    const paths = await collectAccountAttachmentPaths(userId);
    if (paths.length === 0) return removed;
    for (const batch of batchAttachmentPaths(paths)) {
      const { error: removeError } = await supabaseAdmin!.storage
        .from(CHAT_ATTACHMENT_BUCKET)
        .remove(batch);
      if (removeError) throw removeError;
      removed += batch.length;
    }
  }
  throw new Error("Account attachments did not clear.");
}

// Attachments nest below the account prefix (`<userId>/<messageClientId>/<file>`),
// and storage.list() returns names RELATIVE to the listed folder with folder
// placeholders carrying a null id. The sweep therefore walks the prefix
// breadth-first, rebuilding every object path from the bucket root before it
// can be selected for removal. Each pass re-lists from scratch and pages with
// offsets, which stays valid because this pass removes only after collecting.
async function collectAccountAttachmentPaths(
  userId: string,
): Promise<string[]> {
  const collected: string[] = [];
  let frontier = [userId];
  const maxDepth = 5;
  for (let depth = 0; depth <= maxDepth && frontier.length > 0; depth += 1) {
    const nextFolders: string[] = [];
    for (const folder of frontier) {
      let offset = 0;
      while (true) {
        const { data: page, error: listError } = await supabaseAdmin!.storage
          .from(CHAT_ATTACHMENT_BUCKET)
          .list(folder, { limit: STORAGE_PAGE_SIZE, offset });
        if (listError) throw listError;
        const entries = page ?? [];
        const { objectPaths, subfolders } = partitionStorageLevel(
          entries,
          folder,
        );
        // Defense in depth: only paths strictly inside the account's own
        // prefix are removable, and only in-prefix subfolders are walkable.
        collected.push(...selectableAttachmentPaths(objectPaths, userId));
        nextFolders.push(
          ...subfolders.filter((folder) => isSafeAccountSubfolder(folder, userId)),
        );
        if (entries.length < STORAGE_PAGE_SIZE) break;
        offset += STORAGE_PAGE_SIZE;
      }
    }
    frontier = nextFolders;
  }
  return collected;
}

async function authenticateUser(
  req: Request,
): Promise<{ id: string; isAnonymous: boolean } | null> {
  const authHeader = req.headers.get("authorization") ?? "";
  const accessToken = authHeader.match(/^Bearer\s+(.+)$/i)?.[1];
  if (!accessToken || !SUPABASE_URL || !SUPABASE_ANON_KEY) return null;
  const client = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${accessToken}` } },
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data, error } = await client.auth.getUser(accessToken);
  if (error || !data.user) return null;
  const user = data.user as typeof data.user & { is_anonymous?: boolean };
  return { id: user.id, isAnonymous: user.is_anonymous === true };
}

async function readBody(req: Request): Promise<Record<string, unknown>> {
  const text = await req.text();
  if (new TextEncoder().encode(text).byteLength > MAX_BODY_BYTES) {
    throw new Error("Request body is too large.");
  }
  const value = JSON.parse(text);
  if (!isRecord(value)) throw new Error("Request body must be a JSON object.");
  return value;
}

function safeErrorCode(error: unknown): string {
  return isRecord(error) && typeof error.code === "string"
    ? error.code
    : error instanceof Error
    ? error.name
    : "unknown_error";
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return !!value && typeof value === "object" && !Array.isArray(value);
}

function corsHeaders(origin: string | null): HeadersInit {
  return {
    "Access-Control-Allow-Origin": origin ?? "*",
    "Access-Control-Allow-Headers":
      "authorization, content-type, x-client-info, apikey",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
    "Access-Control-Max-Age": "86400",
    Vary: "Origin",
  };
}

function jsonResponse(
  status: number,
  body: Record<string, unknown>,
  origin: string | null,
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      ...corsHeaders(origin),
      "Cache-Control": "no-store",
      "Content-Type": "application/json",
    },
  });
}

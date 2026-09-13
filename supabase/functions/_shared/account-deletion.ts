// Pure helpers for the delete-account Edge Function. Kept free of network
// calls so the deletion-safety rules are unit-testable under the same Deno
// contract-test suite the release gate runs (_shared/*.test.ts).

export const CHAT_ATTACHMENT_BUCKET = "chat-attachments";

// Storage objects for one account live under a top-level folder named
// after the account uuid (enforced by the bucket policies added in
// 20260820233544). Deletion must never touch keys outside that prefix.
export function attachmentPrefix(userId: string): string {
  return `${userId}/`;
}

/**
 * Defense in depth: keep only object paths that are strictly inside the
 * requester's own folder. A mis-scoped (or hostile) list result can make the
 * service-role client delete another account's attachments, so anything that
 * does not start with the exact `<uuid>/` prefix — or contains a path
 * traversal segment — is dropped rather than deleted.
 */
export function selectableAttachmentPaths(
  paths: string[],
  userId: string,
): string[] {
  const prefix = attachmentPrefix(userId);
  return paths.filter((path) =>
    path.startsWith(prefix) &&
    path.length > prefix.length &&
    !path.split("/").includes("..")
  );
}

/**
 * One level of storage.list(folder) output, mapped to bucket-root paths.
 *
 * Storage.list() returns entries whose `name` is RELATIVE to the listed
 * folder, and folder placeholders carry a null `id` (they are not objects).
 * Attachments live nested (`<userId>/<messageClientId>/<file>`), so a single
 * level listing of `<userId>` sees only subfolder placeholders and the sweep
 * must recurse; every object path handed to storage.remove() must be rebuilt
 * as `<folder>/<name>` from the bucket root.
 *
 * Entry names are sanitized here: empty names, path separators inside a
 * name, dot segments, and traversal segments are dropped rather than joined,
 * so a hostile list result can never escape the caller's own prefix through
 * this mapping.
 */
export type StorageListEntry = { name: string; id: string | null };

export function partitionStorageLevel(
  entries: readonly StorageListEntry[],
  folder: string,
): { objectPaths: string[]; subfolders: string[] } {
  const cleanFolder = folder.replace(/\/+$/, "");
  const objectPaths: string[] = [];
  const subfolders: string[] = [];
  for (const entry of entries ?? []) {
    const name = typeof entry?.name === "string" ? entry.name : "";
    if (
      name.length === 0 ||
      name === "." ||
      name === ".." ||
      name.includes("/") ||
      name.includes("\\") ||
      name.includes("\0")
    ) {
      continue;
    }
    const fullPath = `${cleanFolder}/${name}`;
    if (entry.id === null) {
      subfolders.push(fullPath);
    } else {
      objectPaths.push(fullPath);
    }
  }
  return { objectPaths, subfolders };
}

/**
 * Whether a folder path may be traversed during the attachment sweep: it
 * must sit strictly inside the account's own `<uuid>/` prefix with no
 * traversal segment. Applied to every subfolder before recursing into it.
 */
export function isSafeAccountSubfolder(
  folder: string,
  userId: string,
): boolean {
  const prefix = attachmentPrefix(userId);
  return folder.startsWith(prefix) &&
    folder.length > prefix.length &&
    !folder.split("/").includes("..");
}

/**
 * Chunk object paths for storage.remove(). Conservative batch size: a single
 * oversized delete can time out the function and leave the account in a
 * half-deleted state, and the flow aborts (never deletes the auth user)
 * until storage is clean, so smaller batches favor retryability.
 */
export function batchAttachmentPaths(
  paths: string[],
  batchSize = 100,
): string[][] {
  if (batchSize < 1) throw new Error("batchSize must be positive.");
  const batches: string[][] = [];
  for (let index = 0; index < paths.length; index += batchSize) {
    batches.push(paths.slice(index, index + batchSize));
  }
  return batches;
}

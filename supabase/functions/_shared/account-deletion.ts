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

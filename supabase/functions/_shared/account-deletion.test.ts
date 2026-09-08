import assert from "node:assert/strict";
import test from "node:test";

import {
  attachmentPrefix,
  batchAttachmentPaths,
  selectableAttachmentPaths,
} from "./account-deletion.ts";

const userId = "9f1c2a34-77b0-4d1e-8a52-3c0d6f2b1e44";
const other = "a0000000-0000-4000-8000-000000000000";

test("attachment prefix is the uuid folder", () => {
  assert.equal(attachmentPrefix(userId), `${userId}/`);
});

test("selectable paths keep only the owner's folder", () => {
  const kept = selectableAttachmentPaths(
    [`${userId}/photo.jpg`, `${userId}/a/b.png`, `${other}/evil.jpg`, "stray"],
    userId,
  );
  assert.deepEqual(kept, [`${userId}/photo.jpg`, `${userId}/a/b.png`]);
});

test("path traversal and bare prefix are never selectable", () => {
  const kept = selectableAttachmentPaths(
    [`${userId}/..`, `${userId}/../${other}/x`, `${userId}/x/../../y`, userId],
    userId,
  );
  assert.deepEqual(kept, []);
});

test("batching preserves order and count", () => {
  const paths = Array.from(
    { length: 250 },
    (_, i) => `${userId}/f${String(i).padStart(3, "0")}.jpg`,
  );
  const batches = batchAttachmentPaths(paths, 100);
  assert.equal(batches.length, 3);
  assert.equal(batches[0].length, 100);
  assert.equal(batches[2].length, 50);
  assert.deepEqual(batches.flat(), paths);
});

test("empty input batches to nothing", () => {
  assert.deepEqual(batchAttachmentPaths([]), []);
});

test("invalid batch size is rejected", () => {
  assert.throws(() => batchAttachmentPaths(["a"], 0));
});

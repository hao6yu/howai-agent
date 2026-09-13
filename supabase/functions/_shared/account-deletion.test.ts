import assert from "node:assert/strict";
import test from "node:test";

import {
  attachmentPrefix,
  batchAttachmentPaths,
  isSafeAccountSubfolder,
  partitionStorageLevel,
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

// Regression (post-review fix): storage.list(folder) returns names RELATIVE
// to the folder and folder placeholders carry a null id. The pre-fix sweep
// filtered list output through selectableAttachmentPaths WITHOUT rebuilding
// full paths and without recursing into subfolders, so it always selected
// zero paths and reported success while every attachment survived deletion.

test("partition maps relative names to bucket-root paths at each walk level", () => {
  // Level 1: list(<userId>) sees the messageClientId subfolder placeholder.
  const level1 = partitionStorageLevel(
    [{ name: "msg-client-1", id: null }],
    userId,
  );
  assert.deepEqual(level1.objectPaths, []);
  assert.deepEqual(level1.subfolders, [`${userId}/msg-client-1`]);

  // Level 2: list(<userId>/msg-client-1) sees the actual objects.
  const level2 = partitionStorageLevel(
    [{ name: "image_0.png", id: "obj-1" }],
    `${userId}/msg-client-1`,
  );
  // The object path is rebuilt from the bucket root, so the existing
  // prefix filter accepts it.
  assert.deepEqual(level2.objectPaths, [`${userId}/msg-client-1/image_0.png`]);
  assert.deepEqual(level2.subfolders, []);
});

test("partition drops traversal and malformed names instead of joining them", () => {
  const level = partitionStorageLevel(
    [
      { name: "..", id: "obj-1" },
      { name: "../escape", id: "obj-2" },
      { name: "", id: "obj-3" },
      { name: "a/b", id: "obj-4" },
      { name: ".", id: "obj-5" },
    ],
    userId,
  );
  assert.deepEqual(level.objectPaths, []);
  assert.deepEqual(level.subfolders, []);
});

test("partition tolerates an empty page and normalizes a trailing slash", () => {
  const level = partitionStorageLevel([], `${userId}/x/`);
  assert.deepEqual(level.objectPaths, []);
  assert.deepEqual(level.subfolders, []);
  const level2 = partitionStorageLevel(
    [{ name: "f.png", id: "obj-1" }],
    `${userId}/x/`,
  );
  assert.deepEqual(level2.objectPaths, [`${userId}/x/f.png`]);
});

test("mapped object paths survive the selectable filter end to end", () => {
  // The exact shape the sweep now produces from a real listing.
  const { objectPaths } = partitionStorageLevel(
    [{ name: "image_0.png", id: "obj-1" }],
    `${userId}/msg-client-1`,
  );
  assert.deepEqual(
    selectableAttachmentPaths(objectPaths, userId),
    [`${userId}/msg-client-1/image_0.png`],
  );
});

test("subfolder walk is confined to the account prefix", () => {
  assert.equal(isSafeAccountSubfolder(`${userId}/msg-client-1`, userId), true);
  assert.equal(isSafeAccountSubfolder(other, userId), false);
  assert.equal(isSafeAccountSubfolder(userId, userId), false);
  assert.equal(isSafeAccountSubfolder(`${userId}/../${other}`, userId), false);
});

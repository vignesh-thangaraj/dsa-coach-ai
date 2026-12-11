-- Migration: seed the 113 unique LeetCode curriculum problems and safely
-- migrate/remove any 94 duplicate lc-* rows on existing databases.

-- 1. Ensure the 18 core patterns exist (required for FKs on a fresh DB).
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('arrays-hashing', 'Arrays & Hashing', 1, 9);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('two-pointers', 'Two Pointers', 2, 5);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('sliding-window', 'Sliding Window', 3, 6);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('stack', 'Stack', 4, 7);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('binary-search', 'Binary Search', 5, 7);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('linked-list', 'Linked List', 6, 11);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('trees', 'Trees', 7, 15);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('heap-priority-queue', 'Heap / Priority Queue', 8, 7);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('backtracking', 'Backtracking', 9, 9);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('tries', 'Tries', 10, 3);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('graphs', 'Graphs', 11, 13);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('advanced-graphs', 'Advanced Graphs', 12, 6);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('1d-dp', '1-D DP', 13, 12);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('2d-dp', '2-D DP', 14, 11);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('greedy', 'Greedy', 15, 8);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('intervals', 'Intervals', 16, 6);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('math-geometry', 'Math & Geometry', 17, 8);
INSERT OR IGNORE INTO "Pattern" ("id", "name", "order", "targetCount") VALUES ('bit-manipulation', 'Bit Manipulation', 18, 7);

-- 2. On existing DBs, migrate any user history (Attempt, CodeSnapshot,
--    GeneratedTest, ChatMessage) from removed duplicate lc-* IDs to their
--    surviving core problem ID, then delete the duplicate Problem row.
UPDATE "Attempt" SET "problemId" = 'longest-substring-without-duplicates' WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-substring-without-duplicates');
UPDATE "CodeSnapshot" SET "problemId" = 'longest-substring-without-duplicates' WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-substring-without-duplicates');
UPDATE "GeneratedTest" SET "problemId" = 'longest-substring-without-duplicates' WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-substring-without-duplicates');
UPDATE "ChatMessage" SET "problemId" = 'longest-substring-without-duplicates' WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-substring-without-duplicates');
DELETE FROM "Problem" WHERE "id" = 'lc-3-longest-substring-without-repeating-characters' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-3-longest-substring-without-repeating-characters');
UPDATE "Attempt" SET "problemId" = 'minimum-window-substring' WHERE "problemId" = 'lc-76-minimum-window-substring' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'minimum-window-substring');
UPDATE "CodeSnapshot" SET "problemId" = 'minimum-window-substring' WHERE "problemId" = 'lc-76-minimum-window-substring' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'minimum-window-substring');
UPDATE "GeneratedTest" SET "problemId" = 'minimum-window-substring' WHERE "problemId" = 'lc-76-minimum-window-substring' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'minimum-window-substring');
UPDATE "ChatMessage" SET "problemId" = 'minimum-window-substring' WHERE "problemId" = 'lc-76-minimum-window-substring' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'minimum-window-substring');
DELETE FROM "Problem" WHERE "id" = 'lc-76-minimum-window-substring' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-76-minimum-window-substring') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-76-minimum-window-substring') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-76-minimum-window-substring');
UPDATE "Attempt" SET "problemId" = 'longest-repeating-substring-with-replacement' WHERE "problemId" = 'lc-424-longest-repeating-character-replacement' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-repeating-substring-with-replacement');
UPDATE "CodeSnapshot" SET "problemId" = 'longest-repeating-substring-with-replacement' WHERE "problemId" = 'lc-424-longest-repeating-character-replacement' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-repeating-substring-with-replacement');
UPDATE "GeneratedTest" SET "problemId" = 'longest-repeating-substring-with-replacement' WHERE "problemId" = 'lc-424-longest-repeating-character-replacement' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-repeating-substring-with-replacement');
UPDATE "ChatMessage" SET "problemId" = 'longest-repeating-substring-with-replacement' WHERE "problemId" = 'lc-424-longest-repeating-character-replacement' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-repeating-substring-with-replacement');
DELETE FROM "Problem" WHERE "id" = 'lc-424-longest-repeating-character-replacement' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-424-longest-repeating-character-replacement') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-424-longest-repeating-character-replacement') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-424-longest-repeating-character-replacement');
UPDATE "Attempt" SET "problemId" = 'permutation-string' WHERE "problemId" = 'lc-567-permutation-in-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutation-string');
UPDATE "CodeSnapshot" SET "problemId" = 'permutation-string' WHERE "problemId" = 'lc-567-permutation-in-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutation-string');
UPDATE "GeneratedTest" SET "problemId" = 'permutation-string' WHERE "problemId" = 'lc-567-permutation-in-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutation-string');
UPDATE "ChatMessage" SET "problemId" = 'permutation-string' WHERE "problemId" = 'lc-567-permutation-in-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutation-string');
DELETE FROM "Problem" WHERE "id" = 'lc-567-permutation-in-string' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-567-permutation-in-string') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-567-permutation-in-string') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-567-permutation-in-string');
UPDATE "Attempt" SET "problemId" = 'container-with-most-water' WHERE "problemId" = 'lc-11-container-with-most-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'container-with-most-water');
UPDATE "CodeSnapshot" SET "problemId" = 'container-with-most-water' WHERE "problemId" = 'lc-11-container-with-most-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'container-with-most-water');
UPDATE "GeneratedTest" SET "problemId" = 'container-with-most-water' WHERE "problemId" = 'lc-11-container-with-most-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'container-with-most-water');
UPDATE "ChatMessage" SET "problemId" = 'container-with-most-water' WHERE "problemId" = 'lc-11-container-with-most-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'container-with-most-water');
DELETE FROM "Problem" WHERE "id" = 'lc-11-container-with-most-water' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-11-container-with-most-water') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-11-container-with-most-water') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-11-container-with-most-water');
UPDATE "Attempt" SET "problemId" = 'three-sum' WHERE "problemId" = 'lc-15-3sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'three-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'three-sum' WHERE "problemId" = 'lc-15-3sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'three-sum');
UPDATE "GeneratedTest" SET "problemId" = 'three-sum' WHERE "problemId" = 'lc-15-3sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'three-sum');
UPDATE "ChatMessage" SET "problemId" = 'three-sum' WHERE "problemId" = 'lc-15-3sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'three-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-15-3sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-15-3sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-15-3sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-15-3sum');
UPDATE "Attempt" SET "problemId" = 'trapping-rain-water' WHERE "problemId" = 'lc-42-trapping-rain-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'trapping-rain-water');
UPDATE "CodeSnapshot" SET "problemId" = 'trapping-rain-water' WHERE "problemId" = 'lc-42-trapping-rain-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'trapping-rain-water');
UPDATE "GeneratedTest" SET "problemId" = 'trapping-rain-water' WHERE "problemId" = 'lc-42-trapping-rain-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'trapping-rain-water');
UPDATE "ChatMessage" SET "problemId" = 'trapping-rain-water' WHERE "problemId" = 'lc-42-trapping-rain-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'trapping-rain-water');
DELETE FROM "Problem" WHERE "id" = 'lc-42-trapping-rain-water' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-42-trapping-rain-water') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-42-trapping-rain-water') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-42-trapping-rain-water');
UPDATE "Attempt" SET "problemId" = 'two-integer-sum-ii' WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'two-integer-sum-ii' WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum-ii');
UPDATE "GeneratedTest" SET "problemId" = 'two-integer-sum-ii' WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum-ii');
UPDATE "ChatMessage" SET "problemId" = 'two-integer-sum-ii' WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-167-two-sum-ii-input-array-is-sorted' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-167-two-sum-ii-input-array-is-sorted');
UPDATE "Attempt" SET "problemId" = 'remove-node-from-end-of-linked-list' WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'remove-node-from-end-of-linked-list');
UPDATE "CodeSnapshot" SET "problemId" = 'remove-node-from-end-of-linked-list' WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'remove-node-from-end-of-linked-list');
UPDATE "GeneratedTest" SET "problemId" = 'remove-node-from-end-of-linked-list' WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'remove-node-from-end-of-linked-list');
UPDATE "ChatMessage" SET "problemId" = 'remove-node-from-end-of-linked-list' WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'remove-node-from-end-of-linked-list');
DELETE FROM "Problem" WHERE "id" = 'lc-19-remove-nth-node-from-end-of-list' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-19-remove-nth-node-from-end-of-list');
UPDATE "Attempt" SET "problemId" = 'linked-list-cycle-detection' WHERE "problemId" = 'lc-141-linked-list-cycle' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'linked-list-cycle-detection');
UPDATE "CodeSnapshot" SET "problemId" = 'linked-list-cycle-detection' WHERE "problemId" = 'lc-141-linked-list-cycle' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'linked-list-cycle-detection');
UPDATE "GeneratedTest" SET "problemId" = 'linked-list-cycle-detection' WHERE "problemId" = 'lc-141-linked-list-cycle' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'linked-list-cycle-detection');
UPDATE "ChatMessage" SET "problemId" = 'linked-list-cycle-detection' WHERE "problemId" = 'lc-141-linked-list-cycle' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'linked-list-cycle-detection');
DELETE FROM "Problem" WHERE "id" = 'lc-141-linked-list-cycle' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-141-linked-list-cycle') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-141-linked-list-cycle') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-141-linked-list-cycle');
UPDATE "Attempt" SET "problemId" = 'merge-two-sorted-lists' WHERE "problemId" = 'lc-21-merge-two-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-two-sorted-lists');
UPDATE "CodeSnapshot" SET "problemId" = 'merge-two-sorted-lists' WHERE "problemId" = 'lc-21-merge-two-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-two-sorted-lists');
UPDATE "GeneratedTest" SET "problemId" = 'merge-two-sorted-lists' WHERE "problemId" = 'lc-21-merge-two-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-two-sorted-lists');
UPDATE "ChatMessage" SET "problemId" = 'merge-two-sorted-lists' WHERE "problemId" = 'lc-21-merge-two-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-two-sorted-lists');
DELETE FROM "Problem" WHERE "id" = 'lc-21-merge-two-sorted-lists' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-21-merge-two-sorted-lists') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-21-merge-two-sorted-lists') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-21-merge-two-sorted-lists');
UPDATE "Attempt" SET "problemId" = 'merge-k-sorted-linked-lists' WHERE "problemId" = 'lc-23-merge-k-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-k-sorted-linked-lists');
UPDATE "CodeSnapshot" SET "problemId" = 'merge-k-sorted-linked-lists' WHERE "problemId" = 'lc-23-merge-k-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-k-sorted-linked-lists');
UPDATE "GeneratedTest" SET "problemId" = 'merge-k-sorted-linked-lists' WHERE "problemId" = 'lc-23-merge-k-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-k-sorted-linked-lists');
UPDATE "ChatMessage" SET "problemId" = 'merge-k-sorted-linked-lists' WHERE "problemId" = 'lc-23-merge-k-sorted-lists' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-k-sorted-linked-lists');
DELETE FROM "Problem" WHERE "id" = 'lc-23-merge-k-sorted-lists' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-23-merge-k-sorted-lists') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-23-merge-k-sorted-lists') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-23-merge-k-sorted-lists');
UPDATE "Attempt" SET "problemId" = 'reverse-nodes-in-k-group' WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-nodes-in-k-group');
UPDATE "CodeSnapshot" SET "problemId" = 'reverse-nodes-in-k-group' WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-nodes-in-k-group');
UPDATE "GeneratedTest" SET "problemId" = 'reverse-nodes-in-k-group' WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-nodes-in-k-group');
UPDATE "ChatMessage" SET "problemId" = 'reverse-nodes-in-k-group' WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-nodes-in-k-group');
DELETE FROM "Problem" WHERE "id" = 'lc-25-reverse-nodes-in-k-group' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-25-reverse-nodes-in-k-group');
UPDATE "Attempt" SET "problemId" = 'copy-linked-list-with-random-pointer' WHERE "problemId" = 'lc-138-copy-list-with-random-pointer' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'copy-linked-list-with-random-pointer');
UPDATE "CodeSnapshot" SET "problemId" = 'copy-linked-list-with-random-pointer' WHERE "problemId" = 'lc-138-copy-list-with-random-pointer' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'copy-linked-list-with-random-pointer');
UPDATE "GeneratedTest" SET "problemId" = 'copy-linked-list-with-random-pointer' WHERE "problemId" = 'lc-138-copy-list-with-random-pointer' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'copy-linked-list-with-random-pointer');
UPDATE "ChatMessage" SET "problemId" = 'copy-linked-list-with-random-pointer' WHERE "problemId" = 'lc-138-copy-list-with-random-pointer' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'copy-linked-list-with-random-pointer');
DELETE FROM "Problem" WHERE "id" = 'lc-138-copy-list-with-random-pointer' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-138-copy-list-with-random-pointer') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-138-copy-list-with-random-pointer') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-138-copy-list-with-random-pointer');
UPDATE "Attempt" SET "problemId" = 'two-integer-sum' WHERE "problemId" = 'lc-1-two-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'two-integer-sum' WHERE "problemId" = 'lc-1-two-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum');
UPDATE "GeneratedTest" SET "problemId" = 'two-integer-sum' WHERE "problemId" = 'lc-1-two-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum');
UPDATE "ChatMessage" SET "problemId" = 'two-integer-sum' WHERE "problemId" = 'lc-1-two-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'two-integer-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-1-two-sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-1-two-sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-1-two-sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-1-two-sum');
UPDATE "Attempt" SET "problemId" = 'anagram-groups' WHERE "problemId" = 'lc-49-group-anagrams' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'anagram-groups');
UPDATE "CodeSnapshot" SET "problemId" = 'anagram-groups' WHERE "problemId" = 'lc-49-group-anagrams' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'anagram-groups');
UPDATE "GeneratedTest" SET "problemId" = 'anagram-groups' WHERE "problemId" = 'lc-49-group-anagrams' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'anagram-groups');
UPDATE "ChatMessage" SET "problemId" = 'anagram-groups' WHERE "problemId" = 'lc-49-group-anagrams' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'anagram-groups');
DELETE FROM "Problem" WHERE "id" = 'lc-49-group-anagrams' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-49-group-anagrams') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-49-group-anagrams') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-49-group-anagrams');
UPDATE "Attempt" SET "problemId" = 'longest-consecutive-sequence' WHERE "problemId" = 'lc-128-longest-consecutive-sequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-consecutive-sequence');
UPDATE "CodeSnapshot" SET "problemId" = 'longest-consecutive-sequence' WHERE "problemId" = 'lc-128-longest-consecutive-sequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-consecutive-sequence');
UPDATE "GeneratedTest" SET "problemId" = 'longest-consecutive-sequence' WHERE "problemId" = 'lc-128-longest-consecutive-sequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-consecutive-sequence');
UPDATE "ChatMessage" SET "problemId" = 'longest-consecutive-sequence' WHERE "problemId" = 'lc-128-longest-consecutive-sequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-consecutive-sequence');
DELETE FROM "Problem" WHERE "id" = 'lc-128-longest-consecutive-sequence' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-128-longest-consecutive-sequence') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-128-longest-consecutive-sequence') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-128-longest-consecutive-sequence');
UPDATE "Attempt" SET "problemId" = 'contains-duplicate' WHERE "problemId" = 'lc-217-contains-duplicate' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'contains-duplicate');
UPDATE "CodeSnapshot" SET "problemId" = 'contains-duplicate' WHERE "problemId" = 'lc-217-contains-duplicate' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'contains-duplicate');
UPDATE "GeneratedTest" SET "problemId" = 'contains-duplicate' WHERE "problemId" = 'lc-217-contains-duplicate' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'contains-duplicate');
UPDATE "ChatMessage" SET "problemId" = 'contains-duplicate' WHERE "problemId" = 'lc-217-contains-duplicate' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'contains-duplicate');
DELETE FROM "Problem" WHERE "id" = 'lc-217-contains-duplicate' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-217-contains-duplicate') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-217-contains-duplicate') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-217-contains-duplicate');
UPDATE "Attempt" SET "problemId" = 'valid-anagram' WHERE "problemId" = 'lc-242-valid-anagram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-anagram');
UPDATE "CodeSnapshot" SET "problemId" = 'valid-anagram' WHERE "problemId" = 'lc-242-valid-anagram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-anagram');
UPDATE "GeneratedTest" SET "problemId" = 'valid-anagram' WHERE "problemId" = 'lc-242-valid-anagram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-anagram');
UPDATE "ChatMessage" SET "problemId" = 'valid-anagram' WHERE "problemId" = 'lc-242-valid-anagram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-anagram');
DELETE FROM "Problem" WHERE "id" = 'lc-242-valid-anagram' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-242-valid-anagram') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-242-valid-anagram') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-242-valid-anagram');
UPDATE "Attempt" SET "problemId" = 'top-k-frequent-elements' WHERE "problemId" = 'lc-347-top-k-frequent-elements' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'top-k-frequent-elements');
UPDATE "CodeSnapshot" SET "problemId" = 'top-k-frequent-elements' WHERE "problemId" = 'lc-347-top-k-frequent-elements' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'top-k-frequent-elements');
UPDATE "GeneratedTest" SET "problemId" = 'top-k-frequent-elements' WHERE "problemId" = 'lc-347-top-k-frequent-elements' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'top-k-frequent-elements');
UPDATE "ChatMessage" SET "problemId" = 'top-k-frequent-elements' WHERE "problemId" = 'lc-347-top-k-frequent-elements' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'top-k-frequent-elements');
DELETE FROM "Problem" WHERE "id" = 'lc-347-top-k-frequent-elements' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-347-top-k-frequent-elements') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-347-top-k-frequent-elements') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-347-top-k-frequent-elements');
UPDATE "Attempt" SET "problemId" = 'largest-rectangle-in-histogram' WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'largest-rectangle-in-histogram');
UPDATE "CodeSnapshot" SET "problemId" = 'largest-rectangle-in-histogram' WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'largest-rectangle-in-histogram');
UPDATE "GeneratedTest" SET "problemId" = 'largest-rectangle-in-histogram' WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'largest-rectangle-in-histogram');
UPDATE "ChatMessage" SET "problemId" = 'largest-rectangle-in-histogram' WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'largest-rectangle-in-histogram');
DELETE FROM "Problem" WHERE "id" = 'lc-84-largest-rectangle-in-histogram' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-84-largest-rectangle-in-histogram');
UPDATE "Attempt" SET "problemId" = 'daily-temperatures' WHERE "problemId" = 'lc-739-daily-temperatures' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'daily-temperatures');
UPDATE "CodeSnapshot" SET "problemId" = 'daily-temperatures' WHERE "problemId" = 'lc-739-daily-temperatures' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'daily-temperatures');
UPDATE "GeneratedTest" SET "problemId" = 'daily-temperatures' WHERE "problemId" = 'lc-739-daily-temperatures' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'daily-temperatures');
UPDATE "ChatMessage" SET "problemId" = 'daily-temperatures' WHERE "problemId" = 'lc-739-daily-temperatures' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'daily-temperatures');
DELETE FROM "Problem" WHERE "id" = 'lc-739-daily-temperatures' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-739-daily-temperatures') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-739-daily-temperatures') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-739-daily-temperatures');
UPDATE "Attempt" SET "problemId" = 'sliding-window-maximum' WHERE "problemId" = 'lc-239-sliding-window-maximum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'sliding-window-maximum');
UPDATE "CodeSnapshot" SET "problemId" = 'sliding-window-maximum' WHERE "problemId" = 'lc-239-sliding-window-maximum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'sliding-window-maximum');
UPDATE "GeneratedTest" SET "problemId" = 'sliding-window-maximum' WHERE "problemId" = 'lc-239-sliding-window-maximum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'sliding-window-maximum');
UPDATE "ChatMessage" SET "problemId" = 'sliding-window-maximum' WHERE "problemId" = 'lc-239-sliding-window-maximum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'sliding-window-maximum');
DELETE FROM "Problem" WHERE "id" = 'lc-239-sliding-window-maximum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-239-sliding-window-maximum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-239-sliding-window-maximum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-239-sliding-window-maximum');
UPDATE "Attempt" SET "problemId" = 'lru-cache' WHERE "problemId" = 'lc-146-lru-cache' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lru-cache');
UPDATE "CodeSnapshot" SET "problemId" = 'lru-cache' WHERE "problemId" = 'lc-146-lru-cache' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lru-cache');
UPDATE "GeneratedTest" SET "problemId" = 'lru-cache' WHERE "problemId" = 'lc-146-lru-cache' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lru-cache');
UPDATE "ChatMessage" SET "problemId" = 'lru-cache' WHERE "problemId" = 'lc-146-lru-cache' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lru-cache');
DELETE FROM "Problem" WHERE "id" = 'lc-146-lru-cache' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-146-lru-cache') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-146-lru-cache') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-146-lru-cache');
UPDATE "Attempt" SET "problemId" = 'find-target-in-rotated-sorted-array' WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-target-in-rotated-sorted-array');
UPDATE "CodeSnapshot" SET "problemId" = 'find-target-in-rotated-sorted-array' WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-target-in-rotated-sorted-array');
UPDATE "GeneratedTest" SET "problemId" = 'find-target-in-rotated-sorted-array' WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-target-in-rotated-sorted-array');
UPDATE "ChatMessage" SET "problemId" = 'find-target-in-rotated-sorted-array' WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-target-in-rotated-sorted-array');
DELETE FROM "Problem" WHERE "id" = 'lc-33-search-in-rotated-sorted-array' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-33-search-in-rotated-sorted-array');
UPDATE "Attempt" SET "problemId" = 'find-minimum-in-rotated-sorted-array' WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-minimum-in-rotated-sorted-array');
UPDATE "CodeSnapshot" SET "problemId" = 'find-minimum-in-rotated-sorted-array' WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-minimum-in-rotated-sorted-array');
UPDATE "GeneratedTest" SET "problemId" = 'find-minimum-in-rotated-sorted-array' WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-minimum-in-rotated-sorted-array');
UPDATE "ChatMessage" SET "problemId" = 'find-minimum-in-rotated-sorted-array' WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'find-minimum-in-rotated-sorted-array');
DELETE FROM "Problem" WHERE "id" = 'lc-153-find-minimum-in-rotated-sorted-array' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-153-find-minimum-in-rotated-sorted-array');
UPDATE "Attempt" SET "problemId" = 'binary-search' WHERE "problemId" = 'lc-704-binary-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-search');
UPDATE "CodeSnapshot" SET "problemId" = 'binary-search' WHERE "problemId" = 'lc-704-binary-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-search');
UPDATE "GeneratedTest" SET "problemId" = 'binary-search' WHERE "problemId" = 'lc-704-binary-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-search');
UPDATE "ChatMessage" SET "problemId" = 'binary-search' WHERE "problemId" = 'lc-704-binary-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-search');
DELETE FROM "Problem" WHERE "id" = 'lc-704-binary-search' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-704-binary-search') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-704-binary-search') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-704-binary-search');
UPDATE "Attempt" SET "problemId" = 'median-of-two-sorted-arrays' WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'median-of-two-sorted-arrays');
UPDATE "CodeSnapshot" SET "problemId" = 'median-of-two-sorted-arrays' WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'median-of-two-sorted-arrays');
UPDATE "GeneratedTest" SET "problemId" = 'median-of-two-sorted-arrays' WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'median-of-two-sorted-arrays');
UPDATE "ChatMessage" SET "problemId" = 'median-of-two-sorted-arrays' WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'median-of-two-sorted-arrays');
DELETE FROM "Problem" WHERE "id" = 'lc-4-median-of-two-sorted-arrays' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-4-median-of-two-sorted-arrays');
UPDATE "Attempt" SET "problemId" = 'eating-bananas' WHERE "problemId" = 'lc-875-koko-eating-bananas' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'eating-bananas');
UPDATE "CodeSnapshot" SET "problemId" = 'eating-bananas' WHERE "problemId" = 'lc-875-koko-eating-bananas' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'eating-bananas');
UPDATE "GeneratedTest" SET "problemId" = 'eating-bananas' WHERE "problemId" = 'lc-875-koko-eating-bananas' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'eating-bananas');
UPDATE "ChatMessage" SET "problemId" = 'eating-bananas' WHERE "problemId" = 'lc-875-koko-eating-bananas' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'eating-bananas');
DELETE FROM "Problem" WHERE "id" = 'lc-875-koko-eating-bananas' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-875-koko-eating-bananas') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-875-koko-eating-bananas') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-875-koko-eating-bananas');
UPDATE "Attempt" SET "problemId" = 'rotate-image' WHERE "problemId" = 'lc-48-rotate-image' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotate-image');
UPDATE "CodeSnapshot" SET "problemId" = 'rotate-image' WHERE "problemId" = 'lc-48-rotate-image' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotate-image');
UPDATE "GeneratedTest" SET "problemId" = 'rotate-image' WHERE "problemId" = 'lc-48-rotate-image' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotate-image');
UPDATE "ChatMessage" SET "problemId" = 'rotate-image' WHERE "problemId" = 'lc-48-rotate-image' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotate-image');
DELETE FROM "Problem" WHERE "id" = 'lc-48-rotate-image' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-48-rotate-image') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-48-rotate-image') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-48-rotate-image');
UPDATE "Attempt" SET "problemId" = 'spiral-matrix' WHERE "problemId" = 'lc-54-spiral-matrix' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'spiral-matrix');
UPDATE "CodeSnapshot" SET "problemId" = 'spiral-matrix' WHERE "problemId" = 'lc-54-spiral-matrix' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'spiral-matrix');
UPDATE "GeneratedTest" SET "problemId" = 'spiral-matrix' WHERE "problemId" = 'lc-54-spiral-matrix' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'spiral-matrix');
UPDATE "ChatMessage" SET "problemId" = 'spiral-matrix' WHERE "problemId" = 'lc-54-spiral-matrix' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'spiral-matrix');
DELETE FROM "Problem" WHERE "id" = 'lc-54-spiral-matrix' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-54-spiral-matrix') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-54-spiral-matrix') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-54-spiral-matrix');
UPDATE "Attempt" SET "problemId" = 'merge-intervals' WHERE "problemId" = 'lc-56-merge-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-intervals');
UPDATE "CodeSnapshot" SET "problemId" = 'merge-intervals' WHERE "problemId" = 'lc-56-merge-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-intervals');
UPDATE "GeneratedTest" SET "problemId" = 'merge-intervals' WHERE "problemId" = 'lc-56-merge-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-intervals');
UPDATE "ChatMessage" SET "problemId" = 'merge-intervals' WHERE "problemId" = 'lc-56-merge-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'merge-intervals');
DELETE FROM "Problem" WHERE "id" = 'lc-56-merge-intervals' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-56-merge-intervals') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-56-merge-intervals') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-56-merge-intervals');
UPDATE "Attempt" SET "problemId" = 'insert-new-interval' WHERE "problemId" = 'lc-57-insert-interval' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'insert-new-interval');
UPDATE "CodeSnapshot" SET "problemId" = 'insert-new-interval' WHERE "problemId" = 'lc-57-insert-interval' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'insert-new-interval');
UPDATE "GeneratedTest" SET "problemId" = 'insert-new-interval' WHERE "problemId" = 'lc-57-insert-interval' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'insert-new-interval');
UPDATE "ChatMessage" SET "problemId" = 'insert-new-interval' WHERE "problemId" = 'lc-57-insert-interval' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'insert-new-interval');
DELETE FROM "Problem" WHERE "id" = 'lc-57-insert-interval' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-57-insert-interval') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-57-insert-interval') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-57-insert-interval');
UPDATE "Attempt" SET "problemId" = 'meeting-schedule' WHERE "problemId" = 'lc-252-meeting-rooms' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule');
UPDATE "CodeSnapshot" SET "problemId" = 'meeting-schedule' WHERE "problemId" = 'lc-252-meeting-rooms' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule');
UPDATE "GeneratedTest" SET "problemId" = 'meeting-schedule' WHERE "problemId" = 'lc-252-meeting-rooms' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule');
UPDATE "ChatMessage" SET "problemId" = 'meeting-schedule' WHERE "problemId" = 'lc-252-meeting-rooms' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule');
DELETE FROM "Problem" WHERE "id" = 'lc-252-meeting-rooms' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-252-meeting-rooms') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-252-meeting-rooms') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-252-meeting-rooms');
UPDATE "Attempt" SET "problemId" = 'meeting-schedule-ii' WHERE "problemId" = 'lc-253-meeting-rooms-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'meeting-schedule-ii' WHERE "problemId" = 'lc-253-meeting-rooms-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule-ii');
UPDATE "GeneratedTest" SET "problemId" = 'meeting-schedule-ii' WHERE "problemId" = 'lc-253-meeting-rooms-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule-ii');
UPDATE "ChatMessage" SET "problemId" = 'meeting-schedule-ii' WHERE "problemId" = 'lc-253-meeting-rooms-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'meeting-schedule-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-253-meeting-rooms-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-253-meeting-rooms-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-253-meeting-rooms-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-253-meeting-rooms-ii');
UPDATE "Attempt" SET "problemId" = 'non-overlapping-intervals' WHERE "problemId" = 'lc-435-non-overlapping-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'non-overlapping-intervals');
UPDATE "CodeSnapshot" SET "problemId" = 'non-overlapping-intervals' WHERE "problemId" = 'lc-435-non-overlapping-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'non-overlapping-intervals');
UPDATE "GeneratedTest" SET "problemId" = 'non-overlapping-intervals' WHERE "problemId" = 'lc-435-non-overlapping-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'non-overlapping-intervals');
UPDATE "ChatMessage" SET "problemId" = 'non-overlapping-intervals' WHERE "problemId" = 'lc-435-non-overlapping-intervals' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'non-overlapping-intervals');
DELETE FROM "Problem" WHERE "id" = 'lc-435-non-overlapping-intervals' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-435-non-overlapping-intervals') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-435-non-overlapping-intervals') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-435-non-overlapping-intervals');
UPDATE "Attempt" SET "problemId" = 'depth-of-binary-tree' WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'depth-of-binary-tree');
UPDATE "CodeSnapshot" SET "problemId" = 'depth-of-binary-tree' WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'depth-of-binary-tree');
UPDATE "GeneratedTest" SET "problemId" = 'depth-of-binary-tree' WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'depth-of-binary-tree');
UPDATE "ChatMessage" SET "problemId" = 'depth-of-binary-tree' WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'depth-of-binary-tree');
DELETE FROM "Problem" WHERE "id" = 'lc-104-maximum-depth-of-binary-tree' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-104-maximum-depth-of-binary-tree');
UPDATE "Attempt" SET "problemId" = 'binary-tree-maximum-path-sum' WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-maximum-path-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'binary-tree-maximum-path-sum' WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-maximum-path-sum');
UPDATE "GeneratedTest" SET "problemId" = 'binary-tree-maximum-path-sum' WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-maximum-path-sum');
UPDATE "ChatMessage" SET "problemId" = 'binary-tree-maximum-path-sum' WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-maximum-path-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-124-binary-tree-maximum-path-sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-124-binary-tree-maximum-path-sum');
UPDATE "Attempt" SET "problemId" = 'invert-binary-tree' WHERE "problemId" = 'lc-226-invert-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'invert-binary-tree');
UPDATE "CodeSnapshot" SET "problemId" = 'invert-binary-tree' WHERE "problemId" = 'lc-226-invert-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'invert-binary-tree');
UPDATE "GeneratedTest" SET "problemId" = 'invert-binary-tree' WHERE "problemId" = 'lc-226-invert-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'invert-binary-tree');
UPDATE "ChatMessage" SET "problemId" = 'invert-binary-tree' WHERE "problemId" = 'lc-226-invert-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'invert-binary-tree');
DELETE FROM "Problem" WHERE "id" = 'lc-226-invert-binary-tree' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-226-invert-binary-tree') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-226-invert-binary-tree') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-226-invert-binary-tree');
UPDATE "Attempt" SET "problemId" = 'binary-tree-diameter' WHERE "problemId" = 'lc-543-diameter-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-diameter');
UPDATE "CodeSnapshot" SET "problemId" = 'binary-tree-diameter' WHERE "problemId" = 'lc-543-diameter-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-diameter');
UPDATE "GeneratedTest" SET "problemId" = 'binary-tree-diameter' WHERE "problemId" = 'lc-543-diameter-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-diameter');
UPDATE "ChatMessage" SET "problemId" = 'binary-tree-diameter' WHERE "problemId" = 'lc-543-diameter-of-binary-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-diameter');
DELETE FROM "Problem" WHERE "id" = 'lc-543-diameter-of-binary-tree' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-543-diameter-of-binary-tree') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-543-diameter-of-binary-tree') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-543-diameter-of-binary-tree');
UPDATE "Attempt" SET "problemId" = 'level-order-traversal-of-binary-tree' WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'level-order-traversal-of-binary-tree');
UPDATE "CodeSnapshot" SET "problemId" = 'level-order-traversal-of-binary-tree' WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'level-order-traversal-of-binary-tree');
UPDATE "GeneratedTest" SET "problemId" = 'level-order-traversal-of-binary-tree' WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'level-order-traversal-of-binary-tree');
UPDATE "ChatMessage" SET "problemId" = 'level-order-traversal-of-binary-tree' WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'level-order-traversal-of-binary-tree');
DELETE FROM "Problem" WHERE "id" = 'lc-102-binary-tree-level-order-traversal' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-102-binary-tree-level-order-traversal');
UPDATE "Attempt" SET "problemId" = 'binary-tree-right-side-view' WHERE "problemId" = 'lc-199-binary-tree-right-side-view' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-right-side-view');
UPDATE "CodeSnapshot" SET "problemId" = 'binary-tree-right-side-view' WHERE "problemId" = 'lc-199-binary-tree-right-side-view' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-right-side-view');
UPDATE "GeneratedTest" SET "problemId" = 'binary-tree-right-side-view' WHERE "problemId" = 'lc-199-binary-tree-right-side-view' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-right-side-view');
UPDATE "ChatMessage" SET "problemId" = 'binary-tree-right-side-view' WHERE "problemId" = 'lc-199-binary-tree-right-side-view' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'binary-tree-right-side-view');
DELETE FROM "Problem" WHERE "id" = 'lc-199-binary-tree-right-side-view' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-199-binary-tree-right-side-view') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-199-binary-tree-right-side-view') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-199-binary-tree-right-side-view');
UPDATE "Attempt" SET "problemId" = 'valid-binary-search-tree' WHERE "problemId" = 'lc-98-validate-binary-search-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-binary-search-tree');
UPDATE "CodeSnapshot" SET "problemId" = 'valid-binary-search-tree' WHERE "problemId" = 'lc-98-validate-binary-search-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-binary-search-tree');
UPDATE "GeneratedTest" SET "problemId" = 'valid-binary-search-tree' WHERE "problemId" = 'lc-98-validate-binary-search-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-binary-search-tree');
UPDATE "ChatMessage" SET "problemId" = 'valid-binary-search-tree' WHERE "problemId" = 'lc-98-validate-binary-search-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'valid-binary-search-tree');
DELETE FROM "Problem" WHERE "id" = 'lc-98-validate-binary-search-tree' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-98-validate-binary-search-tree') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-98-validate-binary-search-tree') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-98-validate-binary-search-tree');
UPDATE "Attempt" SET "problemId" = 'kth-smallest-integer-in-bst' WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-smallest-integer-in-bst');
UPDATE "CodeSnapshot" SET "problemId" = 'kth-smallest-integer-in-bst' WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-smallest-integer-in-bst');
UPDATE "GeneratedTest" SET "problemId" = 'kth-smallest-integer-in-bst' WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-smallest-integer-in-bst');
UPDATE "ChatMessage" SET "problemId" = 'kth-smallest-integer-in-bst' WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-smallest-integer-in-bst');
DELETE FROM "Problem" WHERE "id" = 'lc-230-kth-smallest-element-in-a-bst' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-230-kth-smallest-element-in-a-bst');
UPDATE "Attempt" SET "problemId" = 'lowest-common-ancestor-in-bst' WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lowest-common-ancestor-in-bst');
UPDATE "CodeSnapshot" SET "problemId" = 'lowest-common-ancestor-in-bst' WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lowest-common-ancestor-in-bst');
UPDATE "GeneratedTest" SET "problemId" = 'lowest-common-ancestor-in-bst' WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lowest-common-ancestor-in-bst');
UPDATE "ChatMessage" SET "problemId" = 'lowest-common-ancestor-in-bst' WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'lowest-common-ancestor-in-bst');
DELETE FROM "Problem" WHERE "id" = 'lc-235-lowest-common-ancestor-of-a-bst' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-235-lowest-common-ancestor-of-a-bst');
UPDATE "Attempt" SET "problemId" = 'kth-largest-element-in-an-array' WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-element-in-an-array');
UPDATE "CodeSnapshot" SET "problemId" = 'kth-largest-element-in-an-array' WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-element-in-an-array');
UPDATE "GeneratedTest" SET "problemId" = 'kth-largest-element-in-an-array' WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-element-in-an-array');
UPDATE "ChatMessage" SET "problemId" = 'kth-largest-element-in-an-array' WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-element-in-an-array');
DELETE FROM "Problem" WHERE "id" = 'lc-215-kth-largest-element-in-an-array' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-215-kth-largest-element-in-an-array');
UPDATE "Attempt" SET "problemId" = 'task-scheduling' WHERE "problemId" = 'lc-621-task-scheduler' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'task-scheduling');
UPDATE "CodeSnapshot" SET "problemId" = 'task-scheduling' WHERE "problemId" = 'lc-621-task-scheduler' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'task-scheduling');
UPDATE "GeneratedTest" SET "problemId" = 'task-scheduling' WHERE "problemId" = 'lc-621-task-scheduler' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'task-scheduling');
UPDATE "ChatMessage" SET "problemId" = 'task-scheduling' WHERE "problemId" = 'lc-621-task-scheduler' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'task-scheduling');
DELETE FROM "Problem" WHERE "id" = 'lc-621-task-scheduler' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-621-task-scheduler') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-621-task-scheduler') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-621-task-scheduler');
UPDATE "Attempt" SET "problemId" = 'kth-largest-integer-in-a-stream' WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-integer-in-a-stream');
UPDATE "CodeSnapshot" SET "problemId" = 'kth-largest-integer-in-a-stream' WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-integer-in-a-stream');
UPDATE "GeneratedTest" SET "problemId" = 'kth-largest-integer-in-a-stream' WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-integer-in-a-stream');
UPDATE "ChatMessage" SET "problemId" = 'kth-largest-integer-in-a-stream' WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'kth-largest-integer-in-a-stream');
DELETE FROM "Problem" WHERE "id" = 'lc-703-kth-largest-element-in-a-stream' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-703-kth-largest-element-in-a-stream');
UPDATE "Attempt" SET "problemId" = 'k-closest-points-to-origin' WHERE "problemId" = 'lc-973-k-closest-points-to-origin' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'k-closest-points-to-origin');
UPDATE "CodeSnapshot" SET "problemId" = 'k-closest-points-to-origin' WHERE "problemId" = 'lc-973-k-closest-points-to-origin' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'k-closest-points-to-origin');
UPDATE "GeneratedTest" SET "problemId" = 'k-closest-points-to-origin' WHERE "problemId" = 'lc-973-k-closest-points-to-origin' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'k-closest-points-to-origin');
UPDATE "ChatMessage" SET "problemId" = 'k-closest-points-to-origin' WHERE "problemId" = 'lc-973-k-closest-points-to-origin' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'k-closest-points-to-origin');
DELETE FROM "Problem" WHERE "id" = 'lc-973-k-closest-points-to-origin' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-973-k-closest-points-to-origin') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-973-k-closest-points-to-origin') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-973-k-closest-points-to-origin');
UPDATE "Attempt" SET "problemId" = 'last-stone-weight' WHERE "problemId" = 'lc-1046-last-stone-weight' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'last-stone-weight');
UPDATE "CodeSnapshot" SET "problemId" = 'last-stone-weight' WHERE "problemId" = 'lc-1046-last-stone-weight' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'last-stone-weight');
UPDATE "GeneratedTest" SET "problemId" = 'last-stone-weight' WHERE "problemId" = 'lc-1046-last-stone-weight' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'last-stone-weight');
UPDATE "ChatMessage" SET "problemId" = 'last-stone-weight' WHERE "problemId" = 'lc-1046-last-stone-weight' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'last-stone-weight');
DELETE FROM "Problem" WHERE "id" = 'lc-1046-last-stone-weight' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-1046-last-stone-weight') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-1046-last-stone-weight') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-1046-last-stone-weight');
UPDATE "Attempt" SET "problemId" = 'implement-prefix-tree' WHERE "problemId" = 'lc-208-implement-trie-prefix-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'implement-prefix-tree');
UPDATE "CodeSnapshot" SET "problemId" = 'implement-prefix-tree' WHERE "problemId" = 'lc-208-implement-trie-prefix-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'implement-prefix-tree');
UPDATE "GeneratedTest" SET "problemId" = 'implement-prefix-tree' WHERE "problemId" = 'lc-208-implement-trie-prefix-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'implement-prefix-tree');
UPDATE "ChatMessage" SET "problemId" = 'implement-prefix-tree' WHERE "problemId" = 'lc-208-implement-trie-prefix-tree' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'implement-prefix-tree');
DELETE FROM "Problem" WHERE "id" = 'lc-208-implement-trie-prefix-tree' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-208-implement-trie-prefix-tree') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-208-implement-trie-prefix-tree') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-208-implement-trie-prefix-tree');
UPDATE "Attempt" SET "problemId" = 'design-word-search-data-structure' WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'design-word-search-data-structure');
UPDATE "CodeSnapshot" SET "problemId" = 'design-word-search-data-structure' WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'design-word-search-data-structure');
UPDATE "GeneratedTest" SET "problemId" = 'design-word-search-data-structure' WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'design-word-search-data-structure');
UPDATE "ChatMessage" SET "problemId" = 'design-word-search-data-structure' WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'design-word-search-data-structure');
DELETE FROM "Problem" WHERE "id" = 'lc-211-design-add-and-search-words-data-structure' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-211-design-add-and-search-words-data-structure');
UPDATE "Attempt" SET "problemId" = 'word-search-ii' WHERE "problemId" = 'lc-212-word-search-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'word-search-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'word-search-ii' WHERE "problemId" = 'lc-212-word-search-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'word-search-ii');
UPDATE "GeneratedTest" SET "problemId" = 'word-search-ii' WHERE "problemId" = 'lc-212-word-search-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'word-search-ii');
UPDATE "ChatMessage" SET "problemId" = 'word-search-ii' WHERE "problemId" = 'lc-212-word-search-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'word-search-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-212-word-search-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-212-word-search-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-212-word-search-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-212-word-search-ii');
UPDATE "Attempt" SET "problemId" = 'combination-target-sum' WHERE "problemId" = 'lc-39-combination-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'combination-target-sum' WHERE "problemId" = 'lc-39-combination-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum');
UPDATE "GeneratedTest" SET "problemId" = 'combination-target-sum' WHERE "problemId" = 'lc-39-combination-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum');
UPDATE "ChatMessage" SET "problemId" = 'combination-target-sum' WHERE "problemId" = 'lc-39-combination-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-39-combination-sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-39-combination-sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-39-combination-sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-39-combination-sum');
UPDATE "Attempt" SET "problemId" = 'permutations' WHERE "problemId" = 'lc-46-permutations' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutations');
UPDATE "CodeSnapshot" SET "problemId" = 'permutations' WHERE "problemId" = 'lc-46-permutations' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutations');
UPDATE "GeneratedTest" SET "problemId" = 'permutations' WHERE "problemId" = 'lc-46-permutations' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutations');
UPDATE "ChatMessage" SET "problemId" = 'permutations' WHERE "problemId" = 'lc-46-permutations' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'permutations');
DELETE FROM "Problem" WHERE "id" = 'lc-46-permutations' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-46-permutations') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-46-permutations') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-46-permutations');
UPDATE "Attempt" SET "problemId" = 'subsets' WHERE "problemId" = 'lc-78-subsets' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets');
UPDATE "CodeSnapshot" SET "problemId" = 'subsets' WHERE "problemId" = 'lc-78-subsets' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets');
UPDATE "GeneratedTest" SET "problemId" = 'subsets' WHERE "problemId" = 'lc-78-subsets' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets');
UPDATE "ChatMessage" SET "problemId" = 'subsets' WHERE "problemId" = 'lc-78-subsets' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets');
DELETE FROM "Problem" WHERE "id" = 'lc-78-subsets' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-78-subsets') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-78-subsets') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-78-subsets');
UPDATE "Attempt" SET "problemId" = 'subsets-ii' WHERE "problemId" = 'lc-90-subsets-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'subsets-ii' WHERE "problemId" = 'lc-90-subsets-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets-ii');
UPDATE "GeneratedTest" SET "problemId" = 'subsets-ii' WHERE "problemId" = 'lc-90-subsets-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets-ii');
UPDATE "ChatMessage" SET "problemId" = 'subsets-ii' WHERE "problemId" = 'lc-90-subsets-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'subsets-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-90-subsets-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-90-subsets-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-90-subsets-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-90-subsets-ii');
UPDATE "Attempt" SET "problemId" = 'combinations-of-a-phone-number' WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combinations-of-a-phone-number');
UPDATE "CodeSnapshot" SET "problemId" = 'combinations-of-a-phone-number' WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combinations-of-a-phone-number');
UPDATE "GeneratedTest" SET "problemId" = 'combinations-of-a-phone-number' WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combinations-of-a-phone-number');
UPDATE "ChatMessage" SET "problemId" = 'combinations-of-a-phone-number' WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combinations-of-a-phone-number');
DELETE FROM "Problem" WHERE "id" = 'lc-17-letter-combinations-of-a-phone-number' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-17-letter-combinations-of-a-phone-number');
UPDATE "Attempt" SET "problemId" = 'combination-target-sum-ii' WHERE "problemId" = 'lc-40-combination-sum-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'combination-target-sum-ii' WHERE "problemId" = 'lc-40-combination-sum-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum-ii');
UPDATE "GeneratedTest" SET "problemId" = 'combination-target-sum-ii' WHERE "problemId" = 'lc-40-combination-sum-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum-ii');
UPDATE "ChatMessage" SET "problemId" = 'combination-target-sum-ii' WHERE "problemId" = 'lc-40-combination-sum-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'combination-target-sum-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-40-combination-sum-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-40-combination-sum-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-40-combination-sum-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-40-combination-sum-ii');
UPDATE "Attempt" SET "problemId" = 'n-queens' WHERE "problemId" = 'lc-51-n-queens' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'n-queens');
UPDATE "CodeSnapshot" SET "problemId" = 'n-queens' WHERE "problemId" = 'lc-51-n-queens' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'n-queens');
UPDATE "GeneratedTest" SET "problemId" = 'n-queens' WHERE "problemId" = 'lc-51-n-queens' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'n-queens');
UPDATE "ChatMessage" SET "problemId" = 'n-queens' WHERE "problemId" = 'lc-51-n-queens' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'n-queens');
DELETE FROM "Problem" WHERE "id" = 'lc-51-n-queens' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-51-n-queens') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-51-n-queens') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-51-n-queens');
UPDATE "Attempt" SET "problemId" = 'search-for-word' WHERE "problemId" = 'lc-79-word-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'search-for-word');
UPDATE "CodeSnapshot" SET "problemId" = 'search-for-word' WHERE "problemId" = 'lc-79-word-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'search-for-word');
UPDATE "GeneratedTest" SET "problemId" = 'search-for-word' WHERE "problemId" = 'lc-79-word-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'search-for-word');
UPDATE "ChatMessage" SET "problemId" = 'search-for-word' WHERE "problemId" = 'lc-79-word-search' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'search-for-word');
DELETE FROM "Problem" WHERE "id" = 'lc-79-word-search' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-79-word-search') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-79-word-search') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-79-word-search');
UPDATE "Attempt" SET "problemId" = 'palindrome-partitioning' WHERE "problemId" = 'lc-131-palindrome-partitioning' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'palindrome-partitioning');
UPDATE "CodeSnapshot" SET "problemId" = 'palindrome-partitioning' WHERE "problemId" = 'lc-131-palindrome-partitioning' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'palindrome-partitioning');
UPDATE "GeneratedTest" SET "problemId" = 'palindrome-partitioning' WHERE "problemId" = 'lc-131-palindrome-partitioning' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'palindrome-partitioning');
UPDATE "ChatMessage" SET "problemId" = 'palindrome-partitioning' WHERE "problemId" = 'lc-131-palindrome-partitioning' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'palindrome-partitioning');
DELETE FROM "Problem" WHERE "id" = 'lc-131-palindrome-partitioning' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-131-palindrome-partitioning') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-131-palindrome-partitioning') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-131-palindrome-partitioning');
UPDATE "Attempt" SET "problemId" = 'jump-game-ii' WHERE "problemId" = 'lc-45-jump-game-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'jump-game-ii' WHERE "problemId" = 'lc-45-jump-game-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game-ii');
UPDATE "GeneratedTest" SET "problemId" = 'jump-game-ii' WHERE "problemId" = 'lc-45-jump-game-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game-ii');
UPDATE "ChatMessage" SET "problemId" = 'jump-game-ii' WHERE "problemId" = 'lc-45-jump-game-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-45-jump-game-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-45-jump-game-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-45-jump-game-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-45-jump-game-ii');
UPDATE "Attempt" SET "problemId" = 'jump-game' WHERE "problemId" = 'lc-55-jump-game' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game');
UPDATE "CodeSnapshot" SET "problemId" = 'jump-game' WHERE "problemId" = 'lc-55-jump-game' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game');
UPDATE "GeneratedTest" SET "problemId" = 'jump-game' WHERE "problemId" = 'lc-55-jump-game' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game');
UPDATE "ChatMessage" SET "problemId" = 'jump-game' WHERE "problemId" = 'lc-55-jump-game' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'jump-game');
DELETE FROM "Problem" WHERE "id" = 'lc-55-jump-game' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-55-jump-game') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-55-jump-game') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-55-jump-game');
UPDATE "Attempt" SET "problemId" = 'gas-station' WHERE "problemId" = 'lc-134-gas-station' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'gas-station');
UPDATE "CodeSnapshot" SET "problemId" = 'gas-station' WHERE "problemId" = 'lc-134-gas-station' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'gas-station');
UPDATE "GeneratedTest" SET "problemId" = 'gas-station' WHERE "problemId" = 'lc-134-gas-station' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'gas-station');
UPDATE "ChatMessage" SET "problemId" = 'gas-station' WHERE "problemId" = 'lc-134-gas-station' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'gas-station');
DELETE FROM "Problem" WHERE "id" = 'lc-134-gas-station' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-134-gas-station') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-134-gas-station') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-134-gas-station');
UPDATE "Attempt" SET "problemId" = 'partition-labels' WHERE "problemId" = 'lc-763-partition-labels' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-labels');
UPDATE "CodeSnapshot" SET "problemId" = 'partition-labels' WHERE "problemId" = 'lc-763-partition-labels' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-labels');
UPDATE "GeneratedTest" SET "problemId" = 'partition-labels' WHERE "problemId" = 'lc-763-partition-labels' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-labels');
UPDATE "ChatMessage" SET "problemId" = 'partition-labels' WHERE "problemId" = 'lc-763-partition-labels' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-labels');
DELETE FROM "Problem" WHERE "id" = 'lc-763-partition-labels' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-763-partition-labels') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-763-partition-labels') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-763-partition-labels');
UPDATE "Attempt" SET "problemId" = 'count-number-of-islands' WHERE "problemId" = 'lc-200-number-of-islands' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'count-number-of-islands');
UPDATE "CodeSnapshot" SET "problemId" = 'count-number-of-islands' WHERE "problemId" = 'lc-200-number-of-islands' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'count-number-of-islands');
UPDATE "GeneratedTest" SET "problemId" = 'count-number-of-islands' WHERE "problemId" = 'lc-200-number-of-islands' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'count-number-of-islands');
UPDATE "ChatMessage" SET "problemId" = 'count-number-of-islands' WHERE "problemId" = 'lc-200-number-of-islands' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'count-number-of-islands');
DELETE FROM "Problem" WHERE "id" = 'lc-200-number-of-islands' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-200-number-of-islands') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-200-number-of-islands') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-200-number-of-islands');
UPDATE "Attempt" SET "problemId" = 'max-area-of-island' WHERE "problemId" = 'lc-695-max-area-of-island' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'max-area-of-island');
UPDATE "CodeSnapshot" SET "problemId" = 'max-area-of-island' WHERE "problemId" = 'lc-695-max-area-of-island' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'max-area-of-island');
UPDATE "GeneratedTest" SET "problemId" = 'max-area-of-island' WHERE "problemId" = 'lc-695-max-area-of-island' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'max-area-of-island');
UPDATE "ChatMessage" SET "problemId" = 'max-area-of-island' WHERE "problemId" = 'lc-695-max-area-of-island' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'max-area-of-island');
DELETE FROM "Problem" WHERE "id" = 'lc-695-max-area-of-island' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-695-max-area-of-island') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-695-max-area-of-island') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-695-max-area-of-island');
UPDATE "Attempt" SET "problemId" = 'rotting-fruit' WHERE "problemId" = 'lc-994-rotting-oranges' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotting-fruit');
UPDATE "CodeSnapshot" SET "problemId" = 'rotting-fruit' WHERE "problemId" = 'lc-994-rotting-oranges' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotting-fruit');
UPDATE "GeneratedTest" SET "problemId" = 'rotting-fruit' WHERE "problemId" = 'lc-994-rotting-oranges' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotting-fruit');
UPDATE "ChatMessage" SET "problemId" = 'rotting-fruit' WHERE "problemId" = 'lc-994-rotting-oranges' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'rotting-fruit');
DELETE FROM "Problem" WHERE "id" = 'lc-994-rotting-oranges' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-994-rotting-oranges') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-994-rotting-oranges') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-994-rotting-oranges');
UPDATE "Attempt" SET "problemId" = 'course-schedule' WHERE "problemId" = 'lc-207-course-schedule' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule');
UPDATE "CodeSnapshot" SET "problemId" = 'course-schedule' WHERE "problemId" = 'lc-207-course-schedule' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule');
UPDATE "GeneratedTest" SET "problemId" = 'course-schedule' WHERE "problemId" = 'lc-207-course-schedule' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule');
UPDATE "ChatMessage" SET "problemId" = 'course-schedule' WHERE "problemId" = 'lc-207-course-schedule' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule');
DELETE FROM "Problem" WHERE "id" = 'lc-207-course-schedule' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-207-course-schedule') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-207-course-schedule') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-207-course-schedule');
UPDATE "Attempt" SET "problemId" = 'course-schedule-ii' WHERE "problemId" = 'lc-210-course-schedule-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'course-schedule-ii' WHERE "problemId" = 'lc-210-course-schedule-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule-ii');
UPDATE "GeneratedTest" SET "problemId" = 'course-schedule-ii' WHERE "problemId" = 'lc-210-course-schedule-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule-ii');
UPDATE "ChatMessage" SET "problemId" = 'course-schedule-ii' WHERE "problemId" = 'lc-210-course-schedule-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'course-schedule-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-210-course-schedule-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-210-course-schedule-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-210-course-schedule-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-210-course-schedule-ii');
UPDATE "Attempt" SET "problemId" = 'redundant-connection' WHERE "problemId" = 'lc-684-redundant-connection' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'redundant-connection');
UPDATE "CodeSnapshot" SET "problemId" = 'redundant-connection' WHERE "problemId" = 'lc-684-redundant-connection' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'redundant-connection');
UPDATE "GeneratedTest" SET "problemId" = 'redundant-connection' WHERE "problemId" = 'lc-684-redundant-connection' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'redundant-connection');
UPDATE "ChatMessage" SET "problemId" = 'redundant-connection' WHERE "problemId" = 'lc-684-redundant-connection' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'redundant-connection');
DELETE FROM "Problem" WHERE "id" = 'lc-684-redundant-connection' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-684-redundant-connection') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-684-redundant-connection') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-684-redundant-connection');
UPDATE "Attempt" SET "problemId" = 'network-delay-time' WHERE "problemId" = 'lc-743-network-delay-time-dijkstra' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'network-delay-time');
UPDATE "CodeSnapshot" SET "problemId" = 'network-delay-time' WHERE "problemId" = 'lc-743-network-delay-time-dijkstra' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'network-delay-time');
UPDATE "GeneratedTest" SET "problemId" = 'network-delay-time' WHERE "problemId" = 'lc-743-network-delay-time-dijkstra' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'network-delay-time');
UPDATE "ChatMessage" SET "problemId" = 'network-delay-time' WHERE "problemId" = 'lc-743-network-delay-time-dijkstra' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'network-delay-time');
DELETE FROM "Problem" WHERE "id" = 'lc-743-network-delay-time-dijkstra' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-743-network-delay-time-dijkstra') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-743-network-delay-time-dijkstra') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-743-network-delay-time-dijkstra');
UPDATE "Attempt" SET "problemId" = 'cheapest-flight-path' WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'cheapest-flight-path');
UPDATE "CodeSnapshot" SET "problemId" = 'cheapest-flight-path' WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'cheapest-flight-path');
UPDATE "GeneratedTest" SET "problemId" = 'cheapest-flight-path' WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'cheapest-flight-path');
UPDATE "ChatMessage" SET "problemId" = 'cheapest-flight-path' WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'cheapest-flight-path');
DELETE FROM "Problem" WHERE "id" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-787-cheapest-flights-within-k-stops-bellman-ford');
UPDATE "Attempt" SET "problemId" = 'swim-in-rising-water' WHERE "problemId" = 'lc-778-swim-in-rising-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'swim-in-rising-water');
UPDATE "CodeSnapshot" SET "problemId" = 'swim-in-rising-water' WHERE "problemId" = 'lc-778-swim-in-rising-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'swim-in-rising-water');
UPDATE "GeneratedTest" SET "problemId" = 'swim-in-rising-water' WHERE "problemId" = 'lc-778-swim-in-rising-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'swim-in-rising-water');
UPDATE "ChatMessage" SET "problemId" = 'swim-in-rising-water' WHERE "problemId" = 'lc-778-swim-in-rising-water' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'swim-in-rising-water');
DELETE FROM "Problem" WHERE "id" = 'lc-778-swim-in-rising-water' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-778-swim-in-rising-water') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-778-swim-in-rising-water') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-778-swim-in-rising-water');
UPDATE "Attempt" SET "problemId" = 'min-cost-to-connect-points' WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'min-cost-to-connect-points');
UPDATE "CodeSnapshot" SET "problemId" = 'min-cost-to-connect-points' WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'min-cost-to-connect-points');
UPDATE "GeneratedTest" SET "problemId" = 'min-cost-to-connect-points' WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'min-cost-to-connect-points');
UPDATE "ChatMessage" SET "problemId" = 'min-cost-to-connect-points' WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'min-cost-to-connect-points');
DELETE FROM "Problem" WHERE "id" = 'lc-1584-min-cost-to-connect-all-points' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-1584-min-cost-to-connect-all-points');
UPDATE "Attempt" SET "problemId" = 'climbing-stairs' WHERE "problemId" = 'lc-70-climbing-stairs' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'climbing-stairs');
UPDATE "CodeSnapshot" SET "problemId" = 'climbing-stairs' WHERE "problemId" = 'lc-70-climbing-stairs' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'climbing-stairs');
UPDATE "GeneratedTest" SET "problemId" = 'climbing-stairs' WHERE "problemId" = 'lc-70-climbing-stairs' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'climbing-stairs');
UPDATE "ChatMessage" SET "problemId" = 'climbing-stairs' WHERE "problemId" = 'lc-70-climbing-stairs' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'climbing-stairs');
DELETE FROM "Problem" WHERE "id" = 'lc-70-climbing-stairs' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-70-climbing-stairs') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-70-climbing-stairs') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-70-climbing-stairs');
UPDATE "Attempt" SET "problemId" = 'house-robber' WHERE "problemId" = 'lc-198-house-robber' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber');
UPDATE "CodeSnapshot" SET "problemId" = 'house-robber' WHERE "problemId" = 'lc-198-house-robber' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber');
UPDATE "GeneratedTest" SET "problemId" = 'house-robber' WHERE "problemId" = 'lc-198-house-robber' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber');
UPDATE "ChatMessage" SET "problemId" = 'house-robber' WHERE "problemId" = 'lc-198-house-robber' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber');
DELETE FROM "Problem" WHERE "id" = 'lc-198-house-robber' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-198-house-robber') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-198-house-robber') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-198-house-robber');
UPDATE "Attempt" SET "problemId" = 'house-robber-ii' WHERE "problemId" = 'lc-213-house-robber-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'house-robber-ii' WHERE "problemId" = 'lc-213-house-robber-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber-ii');
UPDATE "GeneratedTest" SET "problemId" = 'house-robber-ii' WHERE "problemId" = 'lc-213-house-robber-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber-ii');
UPDATE "ChatMessage" SET "problemId" = 'house-robber-ii' WHERE "problemId" = 'lc-213-house-robber-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'house-robber-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-213-house-robber-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-213-house-robber-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-213-house-robber-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-213-house-robber-ii');
UPDATE "Attempt" SET "problemId" = 'longest-increasing-subsequence' WHERE "problemId" = 'lc-300-longest-increasing-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-increasing-subsequence');
UPDATE "CodeSnapshot" SET "problemId" = 'longest-increasing-subsequence' WHERE "problemId" = 'lc-300-longest-increasing-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-increasing-subsequence');
UPDATE "GeneratedTest" SET "problemId" = 'longest-increasing-subsequence' WHERE "problemId" = 'lc-300-longest-increasing-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-increasing-subsequence');
UPDATE "ChatMessage" SET "problemId" = 'longest-increasing-subsequence' WHERE "problemId" = 'lc-300-longest-increasing-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-increasing-subsequence');
DELETE FROM "Problem" WHERE "id" = 'lc-300-longest-increasing-subsequence' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-300-longest-increasing-subsequence') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-300-longest-increasing-subsequence') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-300-longest-increasing-subsequence');
UPDATE "Attempt" SET "problemId" = 'coin-change' WHERE "problemId" = 'lc-322-coin-change' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change');
UPDATE "CodeSnapshot" SET "problemId" = 'coin-change' WHERE "problemId" = 'lc-322-coin-change' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change');
UPDATE "GeneratedTest" SET "problemId" = 'coin-change' WHERE "problemId" = 'lc-322-coin-change' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change');
UPDATE "ChatMessage" SET "problemId" = 'coin-change' WHERE "problemId" = 'lc-322-coin-change' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change');
DELETE FROM "Problem" WHERE "id" = 'lc-322-coin-change' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-322-coin-change') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-322-coin-change') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-322-coin-change');
UPDATE "Attempt" SET "problemId" = 'partition-equal-subset-sum' WHERE "problemId" = 'lc-416-partition-equal-subset-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-equal-subset-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'partition-equal-subset-sum' WHERE "problemId" = 'lc-416-partition-equal-subset-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-equal-subset-sum');
UPDATE "GeneratedTest" SET "problemId" = 'partition-equal-subset-sum' WHERE "problemId" = 'lc-416-partition-equal-subset-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-equal-subset-sum');
UPDATE "ChatMessage" SET "problemId" = 'partition-equal-subset-sum' WHERE "problemId" = 'lc-416-partition-equal-subset-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'partition-equal-subset-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-416-partition-equal-subset-sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-416-partition-equal-subset-sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-416-partition-equal-subset-sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-416-partition-equal-subset-sum');
UPDATE "Attempt" SET "problemId" = 'target-sum' WHERE "problemId" = 'lc-494-target-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'target-sum');
UPDATE "CodeSnapshot" SET "problemId" = 'target-sum' WHERE "problemId" = 'lc-494-target-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'target-sum');
UPDATE "GeneratedTest" SET "problemId" = 'target-sum' WHERE "problemId" = 'lc-494-target-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'target-sum');
UPDATE "ChatMessage" SET "problemId" = 'target-sum' WHERE "problemId" = 'lc-494-target-sum' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'target-sum');
DELETE FROM "Problem" WHERE "id" = 'lc-494-target-sum' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-494-target-sum') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-494-target-sum') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-494-target-sum');
UPDATE "Attempt" SET "problemId" = 'coin-change-ii' WHERE "problemId" = 'lc-518-coin-change-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change-ii');
UPDATE "CodeSnapshot" SET "problemId" = 'coin-change-ii' WHERE "problemId" = 'lc-518-coin-change-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change-ii');
UPDATE "GeneratedTest" SET "problemId" = 'coin-change-ii' WHERE "problemId" = 'lc-518-coin-change-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change-ii');
UPDATE "ChatMessage" SET "problemId" = 'coin-change-ii' WHERE "problemId" = 'lc-518-coin-change-ii' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'coin-change-ii');
DELETE FROM "Problem" WHERE "id" = 'lc-518-coin-change-ii' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-518-coin-change-ii') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-518-coin-change-ii') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-518-coin-change-ii');
UPDATE "Attempt" SET "problemId" = 'unique-paths' WHERE "problemId" = 'lc-62-unique-paths' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'unique-paths');
UPDATE "CodeSnapshot" SET "problemId" = 'unique-paths' WHERE "problemId" = 'lc-62-unique-paths' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'unique-paths');
UPDATE "GeneratedTest" SET "problemId" = 'unique-paths' WHERE "problemId" = 'lc-62-unique-paths' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'unique-paths');
UPDATE "ChatMessage" SET "problemId" = 'unique-paths' WHERE "problemId" = 'lc-62-unique-paths' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'unique-paths');
DELETE FROM "Problem" WHERE "id" = 'lc-62-unique-paths' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-62-unique-paths') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-62-unique-paths') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-62-unique-paths');
UPDATE "Attempt" SET "problemId" = 'edit-distance' WHERE "problemId" = 'lc-72-edit-distance' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'edit-distance');
UPDATE "CodeSnapshot" SET "problemId" = 'edit-distance' WHERE "problemId" = 'lc-72-edit-distance' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'edit-distance');
UPDATE "GeneratedTest" SET "problemId" = 'edit-distance' WHERE "problemId" = 'lc-72-edit-distance' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'edit-distance');
UPDATE "ChatMessage" SET "problemId" = 'edit-distance' WHERE "problemId" = 'lc-72-edit-distance' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'edit-distance');
DELETE FROM "Problem" WHERE "id" = 'lc-72-edit-distance' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-72-edit-distance') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-72-edit-distance') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-72-edit-distance');
UPDATE "Attempt" SET "problemId" = 'interleaving-string' WHERE "problemId" = 'lc-97-interleaving-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'interleaving-string');
UPDATE "CodeSnapshot" SET "problemId" = 'interleaving-string' WHERE "problemId" = 'lc-97-interleaving-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'interleaving-string');
UPDATE "GeneratedTest" SET "problemId" = 'interleaving-string' WHERE "problemId" = 'lc-97-interleaving-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'interleaving-string');
UPDATE "ChatMessage" SET "problemId" = 'interleaving-string' WHERE "problemId" = 'lc-97-interleaving-string' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'interleaving-string');
DELETE FROM "Problem" WHERE "id" = 'lc-97-interleaving-string' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-97-interleaving-string') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-97-interleaving-string') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-97-interleaving-string');
UPDATE "Attempt" SET "problemId" = 'distinct-subsequences' WHERE "problemId" = 'lc-115-distinct-subsequences' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'distinct-subsequences');
UPDATE "CodeSnapshot" SET "problemId" = 'distinct-subsequences' WHERE "problemId" = 'lc-115-distinct-subsequences' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'distinct-subsequences');
UPDATE "GeneratedTest" SET "problemId" = 'distinct-subsequences' WHERE "problemId" = 'lc-115-distinct-subsequences' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'distinct-subsequences');
UPDATE "ChatMessage" SET "problemId" = 'distinct-subsequences' WHERE "problemId" = 'lc-115-distinct-subsequences' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'distinct-subsequences');
DELETE FROM "Problem" WHERE "id" = 'lc-115-distinct-subsequences' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-115-distinct-subsequences') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-115-distinct-subsequences') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-115-distinct-subsequences');
UPDATE "Attempt" SET "problemId" = 'longest-common-subsequence' WHERE "problemId" = 'lc-1143-longest-common-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-common-subsequence');
UPDATE "CodeSnapshot" SET "problemId" = 'longest-common-subsequence' WHERE "problemId" = 'lc-1143-longest-common-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-common-subsequence');
UPDATE "GeneratedTest" SET "problemId" = 'longest-common-subsequence' WHERE "problemId" = 'lc-1143-longest-common-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-common-subsequence');
UPDATE "ChatMessage" SET "problemId" = 'longest-common-subsequence' WHERE "problemId" = 'lc-1143-longest-common-subsequence' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'longest-common-subsequence');
DELETE FROM "Problem" WHERE "id" = 'lc-1143-longest-common-subsequence' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-1143-longest-common-subsequence') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-1143-longest-common-subsequence') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-1143-longest-common-subsequence');
UPDATE "Attempt" SET "problemId" = 'single-number' WHERE "problemId" = 'lc-136-single-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'single-number');
UPDATE "CodeSnapshot" SET "problemId" = 'single-number' WHERE "problemId" = 'lc-136-single-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'single-number');
UPDATE "GeneratedTest" SET "problemId" = 'single-number' WHERE "problemId" = 'lc-136-single-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'single-number');
UPDATE "ChatMessage" SET "problemId" = 'single-number' WHERE "problemId" = 'lc-136-single-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'single-number');
DELETE FROM "Problem" WHERE "id" = 'lc-136-single-number' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-136-single-number') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-136-single-number') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-136-single-number');
UPDATE "Attempt" SET "problemId" = 'reverse-bits' WHERE "problemId" = 'lc-190-reverse-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-bits');
UPDATE "CodeSnapshot" SET "problemId" = 'reverse-bits' WHERE "problemId" = 'lc-190-reverse-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-bits');
UPDATE "GeneratedTest" SET "problemId" = 'reverse-bits' WHERE "problemId" = 'lc-190-reverse-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-bits');
UPDATE "ChatMessage" SET "problemId" = 'reverse-bits' WHERE "problemId" = 'lc-190-reverse-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'reverse-bits');
DELETE FROM "Problem" WHERE "id" = 'lc-190-reverse-bits' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-190-reverse-bits') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-190-reverse-bits') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-190-reverse-bits');
UPDATE "Attempt" SET "problemId" = 'number-of-one-bits' WHERE "problemId" = 'lc-191-number-of-1-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'number-of-one-bits');
UPDATE "CodeSnapshot" SET "problemId" = 'number-of-one-bits' WHERE "problemId" = 'lc-191-number-of-1-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'number-of-one-bits');
UPDATE "GeneratedTest" SET "problemId" = 'number-of-one-bits' WHERE "problemId" = 'lc-191-number-of-1-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'number-of-one-bits');
UPDATE "ChatMessage" SET "problemId" = 'number-of-one-bits' WHERE "problemId" = 'lc-191-number-of-1-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'number-of-one-bits');
DELETE FROM "Problem" WHERE "id" = 'lc-191-number-of-1-bits' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-191-number-of-1-bits') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-191-number-of-1-bits') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-191-number-of-1-bits');
UPDATE "Attempt" SET "problemId" = 'missing-number' WHERE "problemId" = 'lc-268-missing-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'missing-number');
UPDATE "CodeSnapshot" SET "problemId" = 'missing-number' WHERE "problemId" = 'lc-268-missing-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'missing-number');
UPDATE "GeneratedTest" SET "problemId" = 'missing-number' WHERE "problemId" = 'lc-268-missing-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'missing-number');
UPDATE "ChatMessage" SET "problemId" = 'missing-number' WHERE "problemId" = 'lc-268-missing-number' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'missing-number');
DELETE FROM "Problem" WHERE "id" = 'lc-268-missing-number' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-268-missing-number') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-268-missing-number') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-268-missing-number');
UPDATE "Attempt" SET "problemId" = 'counting-bits' WHERE "problemId" = 'lc-338-counting-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'counting-bits');
UPDATE "CodeSnapshot" SET "problemId" = 'counting-bits' WHERE "problemId" = 'lc-338-counting-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'counting-bits');
UPDATE "GeneratedTest" SET "problemId" = 'counting-bits' WHERE "problemId" = 'lc-338-counting-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'counting-bits');
UPDATE "ChatMessage" SET "problemId" = 'counting-bits' WHERE "problemId" = 'lc-338-counting-bits' AND EXISTS (SELECT 1 FROM "Problem" WHERE "id" = 'counting-bits');
DELETE FROM "Problem" WHERE "id" = 'lc-338-counting-bits' AND NOT EXISTS (SELECT 1 FROM "Attempt" WHERE "problemId" = 'lc-338-counting-bits') AND NOT EXISTS (SELECT 1 FROM "CodeSnapshot" WHERE "problemId" = 'lc-338-counting-bits') AND NOT EXISTS (SELECT 1 FROM "GeneratedTest" WHERE "problemId" = 'lc-338-counting-bits');

-- 3. Seed or update the 113 unique LeetCode curriculum problems.
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-209-minimum-size-subarray-sum', 'LC 209: Minimum Size Subarray Sum', 'https://leetcode.com/problems/minimum-size-subarray-sum/', 'M', 'sliding-window', 'curriculum/lc-209-minimum-size-subarray-sum', 'index.ts', '/**
 * LC 209: Minimum Size Subarray Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-size-subarray-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-904-fruit-into-baskets', 'LC 904: Fruit Into Baskets', 'https://leetcode.com/problems/fruit-into-baskets/', 'M', 'sliding-window', 'curriculum/lc-904-fruit-into-baskets', 'index.ts', '/**
 * LC 904: Fruit Into Baskets - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/fruit-into-baskets/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-16-3sum-closest', 'LC 16: 3Sum Closest', 'https://leetcode.com/problems/3sum-closest/', 'M', 'two-pointers', 'curriculum/lc-16-3sum-closest', 'index.ts', '/**
 * LC 16: 3Sum Closest - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/3sum-closest/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-18-4sum', 'LC 18: 4Sum', 'https://leetcode.com/problems/4sum/', 'M', 'two-pointers', 'curriculum/lc-18-4sum', 'index.ts', '/**
 * LC 18: 4Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/4sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-283-move-zeroes', 'LC 283: Move Zeroes', 'https://leetcode.com/problems/move-zeroes/', 'E', 'two-pointers', 'curriculum/lc-283-move-zeroes', 'index.ts', '/**
 * LC 283: Move Zeroes - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/move-zeroes/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-142-linked-list-cycle-ii', 'LC 142: Linked List Cycle II', 'https://leetcode.com/problems/linked-list-cycle-ii/', 'M', 'linked-list', 'curriculum/lc-142-linked-list-cycle-ii', 'index.ts', '/**
 * LC 142: Linked List Cycle II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/linked-list-cycle-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-160-intersection-of-two-linked-lists', 'LC 160: Intersection of Two Linked Lists', 'https://leetcode.com/problems/intersection-of-two-linked-lists/', 'E', 'linked-list', 'curriculum/lc-160-intersection-of-two-linked-lists', 'index.ts', '/**
 * LC 160: Intersection of Two Linked Lists - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/intersection-of-two-linked-lists/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-234-palindrome-linked-list', 'LC 234: Palindrome Linked List', 'https://leetcode.com/problems/palindrome-linked-list/', 'E', 'linked-list', 'curriculum/lc-234-palindrome-linked-list', 'index.ts', '/**
 * LC 234: Palindrome Linked List - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/palindrome-linked-list/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-876-middle-of-the-linked-list', 'LC 876: Middle of the Linked List', 'https://leetcode.com/problems/middle-of-the-linked-list/', 'E', 'linked-list', 'curriculum/lc-876-middle-of-the-linked-list', 'index.ts', '/**
 * LC 876: Middle of the Linked List - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/middle-of-the-linked-list/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-24-swap-nodes-in-pairs', 'LC 24: Swap Nodes in Pairs', 'https://leetcode.com/problems/swap-nodes-in-pairs/', 'M', 'linked-list', 'curriculum/lc-24-swap-nodes-in-pairs', 'index.ts', '/**
 * LC 24: Swap Nodes in Pairs - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/swap-nodes-in-pairs/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-92-reverse-linked-list-ii', 'LC 92: Reverse Linked List II', 'https://leetcode.com/problems/reverse-linked-list-ii/', 'M', 'linked-list', 'curriculum/lc-92-reverse-linked-list-ii', 'index.ts', '/**
 * LC 92: Reverse Linked List II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/reverse-linked-list-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-303-range-sum-query-immutable', 'LC 303: Range Sum Query - Immutable', 'https://leetcode.com/problems/range-sum-query-immutable/', 'E', 'arrays-hashing', 'curriculum/lc-303-range-sum-query-immutable', 'index.ts', '/**
 * LC 303: Range Sum Query - Immutable - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/range-sum-query-immutable/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-523-continuous-subarray-sum', 'LC 523: Continuous Subarray Sum', 'https://leetcode.com/problems/continuous-subarray-sum/', 'M', 'arrays-hashing', 'curriculum/lc-523-continuous-subarray-sum', 'index.ts', '/**
 * LC 523: Continuous Subarray Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/continuous-subarray-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-560-subarray-sum-equals-k', 'LC 560: Subarray Sum Equals K', 'https://leetcode.com/problems/subarray-sum-equals-k/', 'M', 'arrays-hashing', 'curriculum/lc-560-subarray-sum-equals-k', 'index.ts', '/**
 * LC 560: Subarray Sum Equals K - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/subarray-sum-equals-k/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-724-find-pivot-index', 'LC 724: Find Pivot Index', 'https://leetcode.com/problems/find-pivot-index/', 'E', 'arrays-hashing', 'curriculum/lc-724-find-pivot-index', 'index.ts', '/**
 * LC 724: Find Pivot Index - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-pivot-index/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-930-binary-subarrays-with-sum', 'LC 930: Binary Subarrays With Sum', 'https://leetcode.com/problems/binary-subarrays-with-sum/', 'M', 'arrays-hashing', 'curriculum/lc-930-binary-subarrays-with-sum', 'index.ts', '/**
 * LC 930: Binary Subarrays With Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/binary-subarrays-with-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-974-subarray-sums-divisible-by-k', 'LC 974: Subarray Sums Divisible by K', 'https://leetcode.com/problems/subarray-sums-divisible-by-k/', 'M', 'arrays-hashing', 'curriculum/lc-974-subarray-sums-divisible-by-k', 'index.ts', '/**
 * LC 974: Subarray Sums Divisible by K - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/subarray-sums-divisible-by-k/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-370-range-addition', 'LC 370: Range Addition', 'https://leetcode.com/problems/range-addition/', 'M', 'arrays-hashing', 'curriculum/lc-370-range-addition', 'index.ts', '/**
 * LC 370: Range Addition - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/range-addition/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1094-car-pooling', 'LC 1094: Car Pooling', 'https://leetcode.com/problems/car-pooling/', 'M', 'arrays-hashing', 'curriculum/lc-1094-car-pooling', 'index.ts', '/**
 * LC 1094: Car Pooling - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/car-pooling/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1109-corporate-flight-bookings', 'LC 1109: Corporate Flight Bookings', 'https://leetcode.com/problems/corporate-flight-bookings/', 'M', 'arrays-hashing', 'curriculum/lc-1109-corporate-flight-bookings', 'index.ts', '/**
 * LC 1109: Corporate Flight Bookings - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/corporate-flight-bookings/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1893-check-if-all-the-integers-in-a-range-are-covered', 'LC 1893: Check if All the Integers in a Range Are Covered', 'https://leetcode.com/problems/check-if-all-the-integers-in-a-range-are-covered/', 'E', 'arrays-hashing', 'curriculum/lc-1893-check-if-all-the-integers-in-a-range-are-covered', 'index.ts', '/**
 * LC 1893: Check if All the Integers in a Range Are Covered - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/check-if-all-the-integers-in-a-range-are-covered/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1943-describe-the-painting', 'LC 1943: Describe the Painting', 'https://leetcode.com/problems/describe-the-painting/', 'M', 'arrays-hashing', 'curriculum/lc-1943-describe-the-painting', 'index.ts', '/**
 * LC 1943: Describe the Painting - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/describe-the-painting/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-2381-shifting-letters-ii', 'LC 2381: Shifting Letters II', 'https://leetcode.com/problems/shifting-letters-ii/', 'M', 'arrays-hashing', 'curriculum/lc-2381-shifting-letters-ii', 'index.ts', '/**
 * LC 2381: Shifting Letters II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/shifting-letters-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-228-summary-ranges', 'LC 228: Summary Ranges', 'https://leetcode.com/problems/summary-ranges/', 'E', 'arrays-hashing', 'curriculum/lc-228-summary-ranges', 'index.ts', '/**
 * LC 228: Summary Ranges - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/summary-ranges/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-387-first-unique-character-in-a-string', 'LC 387: First Unique Character in a String', 'https://leetcode.com/problems/first-unique-character-in-a-string/', 'E', 'arrays-hashing', 'curriculum/lc-387-first-unique-character-in-a-string', 'index.ts', '/**
 * LC 387: First Unique Character in a String - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/first-unique-character-in-a-string/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-594-longest-harmonious-subsequence', 'LC 594: Longest Harmonious Subsequence', 'https://leetcode.com/problems/longest-harmonious-subsequence/', 'E', 'arrays-hashing', 'curriculum/lc-594-longest-harmonious-subsequence', 'index.ts', '/**
 * LC 594: Longest Harmonious Subsequence - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/longest-harmonious-subsequence/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-85-maximal-rectangle', 'LC 85: Maximal Rectangle', 'https://leetcode.com/problems/maximal-rectangle/', 'H', 'stack', 'curriculum/lc-85-maximal-rectangle', 'index.ts', '/**
 * LC 85: Maximal Rectangle - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/maximal-rectangle/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-496-next-greater-element-i', 'LC 496: Next Greater Element I', 'https://leetcode.com/problems/next-greater-element-i/', 'E', 'stack', 'curriculum/lc-496-next-greater-element-i', 'index.ts', '/**
 * LC 496: Next Greater Element I - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/next-greater-element-i/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-503-next-greater-element-ii', 'LC 503: Next Greater Element II', 'https://leetcode.com/problems/next-greater-element-ii/', 'M', 'stack', 'curriculum/lc-503-next-greater-element-ii', 'index.ts', '/**
 * LC 503: Next Greater Element II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/next-greater-element-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-901-online-stock-span', 'LC 901: Online Stock Span', 'https://leetcode.com/problems/online-stock-span/', 'M', 'stack', 'curriculum/lc-901-online-stock-span', 'index.ts', '/**
 * LC 901: Online Stock Span - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/online-stock-span/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-862-shortest-subarray-with-sum-at-least-k', 'LC 862: Shortest Subarray with Sum at Least K', 'https://leetcode.com/problems/shortest-subarray-with-sum-at-least-k/', 'H', 'stack', 'curriculum/lc-862-shortest-subarray-with-sum-at-least-k', 'index.ts', '/**
 * LC 862: Shortest Subarray with Sum at Least K - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/shortest-subarray-with-sum-at-least-k/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1425-constrained-subsequence-sum', 'LC 1425: Constrained Subsequence Sum', 'https://leetcode.com/problems/constrained-subsequence-sum/', 'H', 'stack', 'curriculum/lc-1425-constrained-subsequence-sum', 'index.ts', '/**
 * LC 1425: Constrained Subsequence Sum - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/constrained-subsequence-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1438-longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit', 'LC 1438: Longest Continuous Subarray With Absolute Diff Less Than or Equal to Limit', 'https://leetcode.com/problems/longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit/', 'M', 'stack', 'curriculum/lc-1438-longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit', 'index.ts', '/**
 * LC 1438: Longest Continuous Subarray With Absolute Diff Less Than or Equal to Limit - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1499-max-value-of-equation', 'LC 1499: Max Value of Equation', 'https://leetcode.com/problems/max-value-of-equation/', 'H', 'stack', 'curriculum/lc-1499-max-value-of-equation', 'index.ts', '/**
 * LC 1499: Max Value of Equation - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/max-value-of-equation/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1696-jump-game-vi', 'LC 1696: Jump Game VI', 'https://leetcode.com/problems/jump-game-vi/', 'M', 'stack', 'curriculum/lc-1696-jump-game-vi', 'index.ts', '/**
 * LC 1696: Jump Game VI - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/jump-game-vi/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-460-lfu-cache', 'LC 460: LFU Cache', 'https://leetcode.com/problems/lfu-cache/', 'H', 'stack', 'curriculum/lc-460-lfu-cache', 'index.ts', '/**
 * LC 460: LFU Cache - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/lfu-cache/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-34-find-first-and-last-position-of-element-in-sorted-array', 'LC 34: Find First and Last Position of Element in Sorted Array', 'https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/', 'M', 'binary-search', 'curriculum/lc-34-find-first-and-last-position-of-element-in-sorted-array', 'index.ts', '/**
 * LC 34: Find First and Last Position of Element in Sorted Array - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-first-and-last-position-of-element-in-sorted-array/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-35-search-insert-position', 'LC 35: Search Insert Position', 'https://leetcode.com/problems/search-insert-position/', 'E', 'binary-search', 'curriculum/lc-35-search-insert-position', 'index.ts', '/**
 * LC 35: Search Insert Position - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/search-insert-position/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-162-find-peak-element', 'LC 162: Find Peak Element', 'https://leetcode.com/problems/find-peak-element/', 'M', 'binary-search', 'curriculum/lc-162-find-peak-element', 'index.ts', '/**
 * LC 162: Find Peak Element - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-peak-element/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-410-split-array-largest-sum', 'LC 410: Split Array Largest Sum', 'https://leetcode.com/problems/split-array-largest-sum/', 'H', 'binary-search', 'curriculum/lc-410-split-array-largest-sum', 'index.ts', '/**
 * LC 410: Split Array Largest Sum - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/split-array-largest-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-774-minimize-max-distance-to-gas-station', 'LC 774: Minimize Max Distance to Gas Station', 'https://leetcode.com/problems/minimize-max-distance-to-gas-station/', 'H', 'binary-search', 'curriculum/lc-774-minimize-max-distance-to-gas-station', 'index.ts', '/**
 * LC 774: Minimize Max Distance to Gas Station - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimize-max-distance-to-gas-station/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1011-capacity-to-ship-packages-within-d-days', 'LC 1011: Capacity To Ship Packages Within D Days', 'https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/', 'M', 'binary-search', 'curriculum/lc-1011-capacity-to-ship-packages-within-d-days', 'index.ts', '/**
 * LC 1011: Capacity To Ship Packages Within D Days - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1283-find-the-smallest-divisor-given-a-threshold', 'LC 1283: Find the Smallest Divisor Given a Threshold', 'https://leetcode.com/problems/find-the-smallest-divisor-given-a-threshold/', 'M', 'binary-search', 'curriculum/lc-1283-find-the-smallest-divisor-given-a-threshold', 'index.ts', '/**
 * LC 1283: Find the Smallest Divisor Given a Threshold - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-the-smallest-divisor-given-a-threshold/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1482-minimum-number-of-days-to-make-m-bouquets', 'LC 1482: Minimum Number of Days to Make m Bouquets', 'https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/', 'M', 'binary-search', 'curriculum/lc-1482-minimum-number-of-days-to-make-m-bouquets', 'index.ts', '/**
 * LC 1482: Minimum Number of Days to Make m Bouquets - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-number-of-days-to-make-m-bouquets/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-867-transpose-matrix', 'LC 867: Transpose Matrix', 'https://leetcode.com/problems/transpose-matrix/', 'E', 'math-geometry', 'curriculum/lc-867-transpose-matrix', 'index.ts', '/**
 * LC 867: Transpose Matrix - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/transpose-matrix/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-75-sort-colors', 'LC 75: Sort Colors', 'https://leetcode.com/problems/sort-colors/', 'M', 'intervals', 'curriculum/lc-75-sort-colors', 'index.ts', '/**
 * LC 75: Sort Colors - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/sort-colors/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-452-minimum-number-of-arrows-to-burst-balloons', 'LC 452: Minimum Number of Arrows to Burst Balloons', 'https://leetcode.com/problems/minimum-number-of-arrows-to-burst-balloons/', 'M', 'intervals', 'curriculum/lc-452-minimum-number-of-arrows-to-burst-balloons', 'index.ts', '/**
 * LC 452: Minimum Number of Arrows to Burst Balloons - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-number-of-arrows-to-burst-balloons/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-112-path-sum', 'LC 112: Path Sum', 'https://leetcode.com/problems/path-sum/', 'E', 'trees', 'curriculum/lc-112-path-sum', 'index.ts', '/**
 * LC 112: Path Sum - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/path-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-113-path-sum-ii', 'LC 113: Path Sum II', 'https://leetcode.com/problems/path-sum-ii/', 'M', 'trees', 'curriculum/lc-113-path-sum-ii', 'index.ts', '/**
 * LC 113: Path Sum II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/path-sum-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-129-sum-root-to-leaf-numbers', 'LC 129: Sum Root to Leaf Numbers', 'https://leetcode.com/problems/sum-root-to-leaf-numbers/', 'M', 'trees', 'curriculum/lc-129-sum-root-to-leaf-numbers', 'index.ts', '/**
 * LC 129: Sum Root to Leaf Numbers - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/sum-root-to-leaf-numbers/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-103-binary-tree-zigzag-level-order-traversal', 'LC 103: Binary Tree Zigzag Level Order Traversal', 'https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/', 'M', 'trees', 'curriculum/lc-103-binary-tree-zigzag-level-order-traversal', 'index.ts', '/**
 * LC 103: Binary Tree Zigzag Level Order Traversal - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-116-populating-next-right-pointers-in-each-node', 'LC 116: Populating Next Right Pointers in Each Node', 'https://leetcode.com/problems/populating-next-right-pointers-in-each-node/', 'M', 'trees', 'curriculum/lc-116-populating-next-right-pointers-in-each-node', 'index.ts', '/**
 * LC 116: Populating Next Right Pointers in Each Node - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/populating-next-right-pointers-in-each-node/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-515-find-largest-value-in-each-tree-row', 'LC 515: Find Largest Value in Each Tree Row', 'https://leetcode.com/problems/find-largest-value-in-each-tree-row/', 'M', 'trees', 'curriculum/lc-515-find-largest-value-in-each-tree-row', 'index.ts', '/**
 * LC 515: Find Largest Value in Each Tree Row - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-largest-value-in-each-tree-row/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-637-average-of-levels-in-binary-tree', 'LC 637: Average of Levels in Binary Tree', 'https://leetcode.com/problems/average-of-levels-in-binary-tree/', 'E', 'trees', 'curriculum/lc-637-average-of-levels-in-binary-tree', 'index.ts', '/**
 * LC 637: Average of Levels in Binary Tree - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/average-of-levels-in-binary-tree/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-987-vertical-order-traversal-of-a-binary-tree', 'LC 987: Vertical Order Traversal of a Binary Tree', 'https://leetcode.com/problems/vertical-order-traversal-of-a-binary-tree/', 'H', 'trees', 'curriculum/lc-987-vertical-order-traversal-of-a-binary-tree', 'index.ts', '/**
 * LC 987: Vertical Order Traversal of a Binary Tree - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/vertical-order-traversal-of-a-binary-tree/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-99-recover-binary-search-tree', 'LC 99: Recover Binary Search Tree', 'https://leetcode.com/problems/recover-binary-search-tree/', 'M', 'trees', 'curriculum/lc-99-recover-binary-search-tree', 'index.ts', '/**
 * LC 99: Recover Binary Search Tree - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/recover-binary-search-tree/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-450-delete-node-in-a-bst', 'LC 450: Delete Node in a BST', 'https://leetcode.com/problems/delete-node-in-a-bst/', 'M', 'trees', 'curriculum/lc-450-delete-node-in-a-bst', 'index.ts', '/**
 * LC 450: Delete Node in a BST - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/delete-node-in-a-bst/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-700-search-in-a-binary-search-tree', 'LC 700: Search in a Binary Search Tree', 'https://leetcode.com/problems/search-in-a-binary-search-tree/', 'E', 'trees', 'curriculum/lc-700-search-in-a-binary-search-tree', 'index.ts', '/**
 * LC 700: Search in a Binary Search Tree - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/search-in-a-binary-search-tree/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-373-find-k-pairs-with-smallest-sums', 'LC 373: Find K Pairs with Smallest Sums', 'https://leetcode.com/problems/find-k-pairs-with-smallest-sums/', 'M', 'heap-priority-queue', 'curriculum/lc-373-find-k-pairs-with-smallest-sums', 'index.ts', '/**
 * LC 373: Find K Pairs with Smallest Sums - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-k-pairs-with-smallest-sums/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-378-kth-smallest-element-in-a-sorted-matrix', 'LC 378: Kth Smallest Element in a Sorted Matrix', 'https://leetcode.com/problems/kth-smallest-element-in-a-sorted-matrix/', 'M', 'heap-priority-queue', 'curriculum/lc-378-kth-smallest-element-in-a-sorted-matrix', 'index.ts', '/**
 * LC 378: Kth Smallest Element in a Sorted Matrix - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/kth-smallest-element-in-a-sorted-matrix/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-480-sliding-window-median', 'LC 480: Sliding Window Median', 'https://leetcode.com/problems/sliding-window-median/', 'H', 'heap-priority-queue', 'curriculum/lc-480-sliding-window-median', 'index.ts', '/**
 * LC 480: Sliding Window Median - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/sliding-window-median/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-506-relative-ranks', 'LC 506: Relative Ranks', 'https://leetcode.com/problems/relative-ranks/', 'E', 'heap-priority-queue', 'curriculum/lc-506-relative-ranks', 'index.ts', '/**
 * LC 506: Relative Ranks - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/relative-ranks/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-658-find-k-closest-elements', 'LC 658: Find K Closest Elements', 'https://leetcode.com/problems/find-k-closest-elements/', 'M', 'heap-priority-queue', 'curriculum/lc-658-find-k-closest-elements', 'index.ts', '/**
 * LC 658: Find K Closest Elements - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-k-closest-elements/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-692-top-k-frequent-words', 'LC 692: Top K Frequent Words', 'https://leetcode.com/problems/top-k-frequent-words/', 'M', 'heap-priority-queue', 'curriculum/lc-692-top-k-frequent-words', 'index.ts', '/**
 * LC 692: Top K Frequent Words - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/top-k-frequent-words/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-767-reorganize-string', 'LC 767: Reorganize String', 'https://leetcode.com/problems/reorganize-string/', 'M', 'heap-priority-queue', 'curriculum/lc-767-reorganize-string', 'index.ts', '/**
 * LC 767: Reorganize String - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/reorganize-string/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1337-the-k-weakest-rows-in-a-matrix', 'LC 1337: The K Weakest Rows in a Matrix', 'https://leetcode.com/problems/the-k-weakest-rows-in-a-matrix/', 'E', 'heap-priority-queue', 'curriculum/lc-1337-the-k-weakest-rows-in-a-matrix', 'index.ts', '/**
 * LC 1337: The K Weakest Rows in a Matrix - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/the-k-weakest-rows-in-a-matrix/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1962-remove-stones-to-minimize-the-total', 'LC 1962: Remove Stones to Minimize the Total', 'https://leetcode.com/problems/remove-stones-to-minimize-the-total/', 'M', 'heap-priority-queue', 'curriculum/lc-1962-remove-stones-to-minimize-the-total', 'index.ts', '/**
 * LC 1962: Remove Stones to Minimize the Total - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/remove-stones-to-minimize-the-total/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-2530-maximal-score-after-applying-k-operations', 'LC 2530: Maximal Score After Applying K Operations', 'https://leetcode.com/problems/maximal-score-after-applying-k-operations/', 'M', 'heap-priority-queue', 'curriculum/lc-2530-maximal-score-after-applying-k-operations', 'index.ts', '/**
 * LC 2530: Maximal Score After Applying K Operations - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/maximal-score-after-applying-k-operations/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-648-replace-words', 'LC 648: Replace Words', 'https://leetcode.com/problems/replace-words/', 'M', 'tries', 'curriculum/lc-648-replace-words', 'index.ts', '/**
 * LC 648: Replace Words - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/replace-words/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-677-map-sum-pairs', 'LC 677: Map Sum Pairs', 'https://leetcode.com/problems/map-sum-pairs/', 'M', 'tries', 'curriculum/lc-677-map-sum-pairs', 'index.ts', '/**
 * LC 677: Map Sum Pairs - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/map-sum-pairs/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1268-search-suggestions-system', 'LC 1268: Search Suggestions System', 'https://leetcode.com/problems/search-suggestions-system/', 'M', 'tries', 'curriculum/lc-1268-search-suggestions-system', 'index.ts', '/**
 * LC 1268: Search Suggestions System - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/search-suggestions-system/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-47-permutations-ii', 'LC 47: Permutations II', 'https://leetcode.com/problems/permutations-ii/', 'M', 'backtracking', 'curriculum/lc-47-permutations-ii', 'index.ts', '/**
 * LC 47: Permutations II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/permutations-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-77-combinations', 'LC 77: Combinations', 'https://leetcode.com/problems/combinations/', 'M', 'backtracking', 'curriculum/lc-77-combinations', 'index.ts', '/**
 * LC 77: Combinations - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/combinations/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-52-n-queens-ii', 'LC 52: N-Queens II', 'https://leetcode.com/problems/n-queens-ii/', 'H', 'backtracking', 'curriculum/lc-52-n-queens-ii', 'index.ts', '/**
 * LC 52: N-Queens II - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/n-queens-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-135-candy', 'LC 135: Candy', 'https://leetcode.com/problems/candy/', 'H', 'greedy', 'curriculum/lc-135-candy', 'index.ts', '/**
 * LC 135: Candy - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/candy/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-406-queue-reconstruction-by-height', 'LC 406: Queue Reconstruction by Height', 'https://leetcode.com/problems/queue-reconstruction-by-height/', 'M', 'greedy', 'curriculum/lc-406-queue-reconstruction-by-height', 'index.ts', '/**
 * LC 406: Queue Reconstruction by Height - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/queue-reconstruction-by-height/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-630-course-schedule-iii', 'LC 630: Course Schedule III', 'https://leetcode.com/problems/course-schedule-iii/', 'H', 'greedy', 'curriculum/lc-630-course-schedule-iii', 'index.ts', '/**
 * LC 630: Course Schedule III - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/course-schedule-iii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1005-maximize-sum-of-array-after-k-negations', 'LC 1005: Maximize Sum Of Array After K Negations', 'https://leetcode.com/problems/maximize-sum-of-array-after-k-negations/', 'E', 'greedy', 'curriculum/lc-1005-maximize-sum-of-array-after-k-negations', 'index.ts', '/**
 * LC 1005: Maximize Sum Of Array After K Negations - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/maximize-sum-of-array-after-k-negations/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1029-two-city-scheduling', 'LC 1029: Two City Scheduling', 'https://leetcode.com/problems/two-city-scheduling/', 'M', 'greedy', 'curriculum/lc-1029-two-city-scheduling', 'index.ts', '/**
 * LC 1029: Two City Scheduling - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/two-city-scheduling/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1642-furthest-building-you-can-reach', 'LC 1642: Furthest Building You Can Reach', 'https://leetcode.com/problems/furthest-building-you-can-reach/', 'M', 'greedy', 'curriculum/lc-1642-furthest-building-you-can-reach', 'index.ts', '/**
 * LC 1642: Furthest Building You Can Reach - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/furthest-building-you-can-reach/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-733-flood-fill', 'LC 733: Flood Fill', 'https://leetcode.com/problems/flood-fill/', 'E', 'graphs', 'curriculum/lc-733-flood-fill', 'index.ts', '/**
 * LC 733: Flood Fill - Easy
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/flood-fill/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1091-shortest-path-in-binary-matrix', 'LC 1091: Shortest Path in Binary Matrix', 'https://leetcode.com/problems/shortest-path-in-binary-matrix/', 'M', 'graphs', 'curriculum/lc-1091-shortest-path-in-binary-matrix', 'index.ts', '/**
 * LC 1091: Shortest Path in Binary Matrix - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/shortest-path-in-binary-matrix/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1254-number-of-closed-islands', 'LC 1254: Number of Closed Islands', 'https://leetcode.com/problems/number-of-closed-islands/', 'M', 'graphs', 'curriculum/lc-1254-number-of-closed-islands', 'index.ts', '/**
 * LC 1254: Number of Closed Islands - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/number-of-closed-islands/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-802-find-eventual-safe-states', 'LC 802: Find Eventual Safe States', 'https://leetcode.com/problems/find-eventual-safe-states/', 'M', 'graphs', 'curriculum/lc-802-find-eventual-safe-states', 'index.ts', '/**
 * LC 802: Find Eventual Safe States - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-eventual-safe-states/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1203-sort-items-by-groups-respecting-dependencies', 'LC 1203: Sort Items by Groups Respecting Dependencies', 'https://leetcode.com/problems/sort-items-by-groups-respecting-dependencies/', 'H', 'graphs', 'curriculum/lc-1203-sort-items-by-groups-respecting-dependencies', 'index.ts', '/**
 * LC 1203: Sort Items by Groups Respecting Dependencies - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/sort-items-by-groups-respecting-dependencies/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1462-course-schedule-iv', 'LC 1462: Course Schedule IV', 'https://leetcode.com/problems/course-schedule-iv/', 'M', 'graphs', 'curriculum/lc-1462-course-schedule-iv', 'index.ts', '/**
 * LC 1462: Course Schedule IV - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/course-schedule-iv/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-2115-find-all-possible-recipes-from-given-supplies', 'LC 2115: Find All Possible Recipes from Given Supplies', 'https://leetcode.com/problems/find-all-possible-recipes-from-given-supplies/', 'M', 'graphs', 'curriculum/lc-2115-find-all-possible-recipes-from-given-supplies', 'index.ts', '/**
 * LC 2115: Find All Possible Recipes from Given Supplies - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-all-possible-recipes-from-given-supplies/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-547-number-of-provinces', 'LC 547: Number of Provinces', 'https://leetcode.com/problems/number-of-provinces/', 'M', 'graphs', 'curriculum/lc-547-number-of-provinces', 'index.ts', '/**
 * LC 547: Number of Provinces - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/number-of-provinces/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-990-satisfiability-of-equality-equations', 'LC 990: Satisfiability of Equality Equations', 'https://leetcode.com/problems/satisfiability-of-equality-equations/', 'M', 'graphs', 'curriculum/lc-990-satisfiability-of-equality-equations', 'index.ts', '/**
 * LC 990: Satisfiability of Equality Equations - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/satisfiability-of-equality-equations/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1202-smallest-string-with-swaps', 'LC 1202: Smallest String With Swaps', 'https://leetcode.com/problems/smallest-string-with-swaps/', 'M', 'graphs', 'curriculum/lc-1202-smallest-string-with-swaps', 'index.ts', '/**
 * LC 1202: Smallest String With Swaps - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/smallest-string-with-swaps/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1319-number-of-operations-to-make-network-connected', 'LC 1319: Number of Operations to Make Network Connected', 'https://leetcode.com/problems/number-of-operations-to-make-network-connected/', 'M', 'graphs', 'curriculum/lc-1319-number-of-operations-to-make-network-connected', 'index.ts', '/**
 * LC 1319: Number of Operations to Make Network Connected - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/number-of-operations-to-make-network-connected/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1579-remove-max-number-of-edges-to-keep-graph-fully-traversable', 'LC 1579: Remove Max Number of Edges to Keep Graph Fully Traversable', 'https://leetcode.com/problems/remove-max-number-of-edges-to-keep-graph-fully-traversable/', 'H', 'graphs', 'curriculum/lc-1579-remove-max-number-of-edges-to-keep-graph-fully-traversable', 'index.ts', '/**
 * LC 1579: Remove Max Number of Edges to Keep Graph Fully Traversable - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/remove-max-number-of-edges-to-keep-graph-fully-traversable/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1334-find-the-city-with-smallest-neighbors-at-threshold-floyd-warshall', 'LC 1334: Find the City With Smallest Neighbors at Threshold (Floyd-Warshall)', 'https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/', 'M', 'advanced-graphs', 'curriculum/lc-1334-find-the-city-with-smallest-neighbors-at-threshold-floyd-warshall', 'index.ts', '/**
 * LC 1334: Find the City With Smallest Neighbors at Threshold (Floyd-Warshall) - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-the-city-with-the-smallest-number-of-neighbors-at-a-threshold-distance/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1514-path-with-maximum-probability', 'LC 1514: Path with Maximum Probability', 'https://leetcode.com/problems/path-with-maximum-probability/', 'M', 'advanced-graphs', 'curriculum/lc-1514-path-with-maximum-probability', 'index.ts', '/**
 * LC 1514: Path with Maximum Probability - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/path-with-maximum-probability/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1631-path-with-minimum-effort', 'LC 1631: Path With Minimum Effort', 'https://leetcode.com/problems/path-with-minimum-effort/', 'M', 'advanced-graphs', 'curriculum/lc-1631-path-with-minimum-effort', 'index.ts', '/**
 * LC 1631: Path With Minimum Effort - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/path-with-minimum-effort/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1976-number-of-ways-to-arrive-at-destination', 'LC 1976: Number of Ways to Arrive at Destination', 'https://leetcode.com/problems/number-of-ways-to-arrive-at-destination/', 'M', 'advanced-graphs', 'curriculum/lc-1976-number-of-ways-to-arrive-at-destination', 'index.ts', '/**
 * LC 1976: Number of Ways to Arrive at Destination - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/number-of-ways-to-arrive-at-destination/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1102-path-with-maximum-minimum-value', 'LC 1102: Path With Maximum Minimum Value', 'https://leetcode.com/problems/path-with-maximum-minimum-value/', 'M', 'advanced-graphs', 'curriculum/lc-1102-path-with-maximum-minimum-value', 'index.ts', '/**
 * LC 1102: Path With Maximum Minimum Value - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/path-with-maximum-minimum-value/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1135-connecting-cities-with-minimum-cost', 'LC 1135: Connecting Cities With Minimum Cost', 'https://leetcode.com/problems/connecting-cities-with-minimum-cost/', 'M', 'advanced-graphs', 'curriculum/lc-1135-connecting-cities-with-minimum-cost', 'index.ts', '/**
 * LC 1135: Connecting Cities With Minimum Cost - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/connecting-cities-with-minimum-cost/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1168-optimize-water-distribution-in-a-village', 'LC 1168: Optimize Water Distribution in a Village', 'https://leetcode.com/problems/optimize-water-distribution-in-a-village/', 'H', 'advanced-graphs', 'curriculum/lc-1168-optimize-water-distribution-in-a-village', 'index.ts', '/**
 * LC 1168: Optimize Water Distribution in a Village - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/optimize-water-distribution-in-a-village/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1489-critical-pseudo-critical-edges-in-mst', 'LC 1489: Critical & Pseudo-Critical Edges in MST', 'https://leetcode.com/problems/find-critical-and-pseudo-critical-edges-in-minimum-spanning-tree/', 'H', 'advanced-graphs', 'curriculum/lc-1489-critical-pseudo-critical-edges-in-mst', 'index.ts', '/**
 * LC 1489: Critical & Pseudo-Critical Edges in MST - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/find-critical-and-pseudo-critical-edges-in-minimum-spanning-tree/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-279-perfect-squares', 'LC 279: Perfect Squares', 'https://leetcode.com/problems/perfect-squares/', 'M', '1d-dp', 'curriculum/lc-279-perfect-squares', 'index.ts', '/**
 * LC 279: Perfect Squares - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/perfect-squares/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-474-ones-and-zeroes', 'LC 474: Ones and Zeroes', 'https://leetcode.com/problems/ones-and-zeroes/', 'M', '2d-dp', 'curriculum/lc-474-ones-and-zeroes', 'index.ts', '/**
 * LC 474: Ones and Zeroes - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/ones-and-zeroes/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-879-profitable-schemes', 'LC 879: Profitable Schemes', 'https://leetcode.com/problems/profitable-schemes/', 'H', '2d-dp', 'curriculum/lc-879-profitable-schemes', 'index.ts', '/**
 * LC 879: Profitable Schemes - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/profitable-schemes/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1049-last-stone-weight-ii', 'LC 1049: Last Stone Weight II', 'https://leetcode.com/problems/last-stone-weight-ii/', 'M', '2d-dp', 'curriculum/lc-1049-last-stone-weight-ii', 'index.ts', '/**
 * LC 1049: Last Stone Weight II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/last-stone-weight-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-63-unique-paths-ii', 'LC 63: Unique Paths II', 'https://leetcode.com/problems/unique-paths-ii/', 'M', '2d-dp', 'curriculum/lc-63-unique-paths-ii', 'index.ts', '/**
 * LC 63: Unique Paths II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/unique-paths-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-64-minimum-path-sum', 'LC 64: Minimum Path Sum', 'https://leetcode.com/problems/minimum-path-sum/', 'M', '2d-dp', 'curriculum/lc-64-minimum-path-sum', 'index.ts', '/**
 * LC 64: Minimum Path Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-path-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-120-triangle', 'LC 120: Triangle', 'https://leetcode.com/problems/triangle/', 'M', '2d-dp', 'curriculum/lc-120-triangle', 'index.ts', '/**
 * LC 120: Triangle - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/triangle/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-221-maximal-square', 'LC 221: Maximal Square', 'https://leetcode.com/problems/maximal-square/', 'M', '2d-dp', 'curriculum/lc-221-maximal-square', 'index.ts', '/**
 * LC 221: Maximal Square - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/maximal-square/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-931-minimum-falling-path-sum', 'LC 931: Minimum Falling Path Sum', 'https://leetcode.com/problems/minimum-falling-path-sum/', 'M', '2d-dp', 'curriculum/lc-931-minimum-falling-path-sum', 'index.ts', '/**
 * LC 931: Minimum Falling Path Sum - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-falling-path-sum/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-516-longest-palindromic-subsequence', 'LC 516: Longest Palindromic Subsequence', 'https://leetcode.com/problems/longest-palindromic-subsequence/', 'M', '2d-dp', 'curriculum/lc-516-longest-palindromic-subsequence', 'index.ts', '/**
 * LC 516: Longest Palindromic Subsequence - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/longest-palindromic-subsequence/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-583-delete-operation-for-two-strings', 'LC 583: Delete Operation for Two Strings', 'https://leetcode.com/problems/delete-operation-for-two-strings/', 'M', '2d-dp', 'curriculum/lc-583-delete-operation-for-two-strings', 'index.ts', '/**
 * LC 583: Delete Operation for Two Strings - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/delete-operation-for-two-strings/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-1312-minimum-insertion-steps-for-palindrome', 'LC 1312: Minimum Insertion Steps for Palindrome', 'https://leetcode.com/problems/minimum-insertion-steps-to-make-a-string-palindrome/', 'H', '2d-dp', 'curriculum/lc-1312-minimum-insertion-steps-for-palindrome', 'index.ts', '/**
 * LC 1312: Minimum Insertion Steps for Palindrome - Hard
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/minimum-insertion-steps-to-make-a-string-palindrome/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;
INSERT INTO "Problem" ("id", "title", "url", "difficulty", "patternId", "dir", "solutionFile", "starterCode", "judged") VALUES ('lc-137-single-number-ii', 'LC 137: Single Number II', 'https://leetcode.com/problems/single-number-ii/', 'M', 'bit-manipulation', 'curriculum/lc-137-single-number-ii', 'index.ts', '/**
 * LC 137: Single Number II - Medium
 *
 * Read the original statement and constraints at the link below.
 * https://leetcode.com/problems/single-number-ii/
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
', 1) ON CONFLICT("id") DO UPDATE SET "title" = excluded."title", "url" = excluded."url", "difficulty" = excluded."difficulty", "patternId" = excluded."patternId", "dir" = excluded."dir", "starterCode" = excluded."starterCode", "judged" = 1;

-- 4. Drop any legacy lc-phase-* patterns that have no remaining problems.
DELETE FROM "Pattern" WHERE "id" LIKE 'lc-phase-%' AND NOT EXISTS (SELECT 1 FROM "Problem" WHERE "patternId" = "Pattern"."id");

-- 5. Sync pattern targetCount to at least the current problem count per pattern.
UPDATE "Pattern" SET "targetCount" = MAX("targetCount", (SELECT COUNT(*) FROM "Problem" WHERE "Problem"."patternId" = "Pattern"."id"));

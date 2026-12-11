// Create a LeetCode manifest for each imported curriculum problem. Existing
// curated suites are reused where contracts line up; remaining cases live in
// prisma/curriculum-edge-cases.json.
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { join } from "node:path";

const root = join(import.meta.dir, "..");
const curriculum = JSON.parse(readFileSync(join(import.meta.dir, "curriculum.json"), "utf8"));
const aliases = JSON.parse(readFileSync(join(import.meta.dir, "curriculum-case-aliases.json"), "utf8")) as Record<string, string>;
const edgeData = JSON.parse(readFileSync(join(import.meta.dir, "curriculum-edge-cases.json"), "utf8")) as {
  cases: Record<string, unknown[]>; comparators?: Record<string, string>;
};
const curatedDir = join(root, "judging", "curated");
mkdirSync(curatedDir, { recursive: true });

const names: Record<string, Record<string, string>> = {
  "15": { python: "three_sum" }, "16": { python: "three_sum_closest" },
  "18": { python: "four_sum" }, "167": { python: "two_sum" },
  "303": { python: "NumArray" }, "901": { python: "StockSpanner" },
  "146": { python: "LRUCache" }, "460": { python: "LFUCache" },
  "703": { python: "KthLargest" }, "208": { python: "Trie" },
  "211": { python: "WordDictionary" }, "677": { python: "MapSum" },
};
const unordered = new Set(["15", "18", "39", "40", "47", "49", "51", "77", "78", "90", "131", "212"]);

for (const p of curriculum.problems) {
  const key = String(p.leetcodeId);
  const contract = p.contract;
  let manifest: Record<string, unknown>;
  if (aliases[key]) {
    const source = JSON.parse(readFileSync(join(curatedDir, `${aliases[key]}.json`), "utf8"));
    manifest = { ...source, cases: source.cases };
  } else {
    const cases = edgeData.cases[key];
    if (!cases?.length) throw new Error(`No testcase data for LC ${key}`);
    manifest = { cases };
  }

  manifest.id = p.id;
  manifest.kind = contract.kind;
  manifest.cases = (manifest.cases as Record<string, unknown>[]).map((testCase) => {
    const oldTags = Array.isArray(testCase.tags)
      ? (testCase.tags.filter((tag) => typeof tag === "string" && tag !== "vignesh") as string[])
      : [];
    if (oldTags.length > 0) {
      return { ...testCase, tags: [...new Set(oldTags)] };
    }
    const { tags: _removed, ...rest } = testCase;
    return rest;
  });
  manifest.names = names[key] ?? (manifest.names as Record<string, string> | undefined);
  if (contract.kind === "sequence") {
    manifest.class = contract.class;
    delete manifest.entry;
    delete manifest.argTypes;
    delete manifest.returnType;
    delete manifest.resultFrom;
  } else {
    manifest.entry = contract.entry;
    manifest.argTypes = contract.argTypes;
    if (key === "141" || key === "142") manifest.argTypes = ["ListNodeCycle"];
    manifest.returnType = contract.returnType;
    if (contract.resultFrom !== undefined) manifest.resultFrom = contract.resultFrom;
    else delete manifest.resultFrom;
  }
  manifest.comparator = edgeData.comparators?.[key] ?? (unordered.has(key) ? "unordered-nested" : (manifest.comparator ?? "exact"));
  writeFileSync(join(curatedDir, `${p.id}.json`), JSON.stringify(manifest, null, 2) + "\n");
}
console.log(`Generated ${curriculum.problems.length} LeetCode testcase manifests.`);

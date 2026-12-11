// Idempotently import the LeetCode curriculum from prisma/curriculum.json.
// Each imported problem has a curated manifest under judging/curated/.

import { PrismaClient, Difficulty } from "@prisma/client";
import curriculum from "./curriculum.json";
import patternMap from "./curriculum-pattern-map.json";
import removedDuplicates from "./curriculum-removed-duplicates.json";

const prisma = new PrismaClient();

async function main() {
  const importedPatternIds = curriculum.patterns.map((pattern) => pattern.id);
  const targetPatternIds = [...new Set(Object.values(patternMap))];
  for (const patternId of targetPatternIds) {
    const exists = await prisma.pattern.findUnique({ where: { id: patternId }, select: { id: true } });
    if (!exists) throw new Error(`Target pattern "${patternId}" is missing; seed the app patterns first.`);
  }

  for (const item of curriculum.problems) {
    const patternId = patternMap[item.patternId as keyof typeof patternMap];
    if (!patternId) throw new Error(`No existing pattern mapping for ${item.patternId}`);
    const difficulty = Difficulty[item.difficulty as keyof typeof Difficulty];
    if (!difficulty) throw new Error(`Unknown difficulty ${item.difficulty} for LC ${item.leetcodeId}`);
    const title = `LC ${item.leetcodeId}: ${item.title}`;
    const starterCode = `/**
 * ${title} - ${item.difficulty === "E" ? "Easy" : item.difficulty === "H" ? "Hard" : "Medium"}
 *
 * Read the original statement and constraints at the link below.
 * ${item.url}
 */
export function solution(...args: unknown[]): unknown {
  // TODO: implement your solution
  throw new Error("Not implemented");
}
`;

    await prisma.problem.upsert({
      where: { id: item.id },
      create: {
        id: item.id,
        title,
        url: item.url,
        difficulty,
        patternId,
        dir: `curriculum/${item.id}`,
        starterCode,
        judged: true,
      },
      update: {
        title,
        url: item.url,
        difficulty,
        patternId,
        dir: `curriculum/${item.id}`,
        starterCode,
        judged: true,
      },
    });
  }

  // Safely migrate any user history from removed duplicate lc-* problems to
  // their surviving core problem IDs, then remove the duplicate Problem rows.
  let removedDupCount = 0;
  for (const [dupId, coreId] of Object.entries(removedDuplicates as Record<string, string>)) {
    const dupExists = await prisma.problem.findUnique({ where: { id: dupId }, select: { id: true } });
    if (!dupExists) continue;
    const coreExists = await prisma.problem.findUnique({ where: { id: coreId }, select: { id: true } });
    if (coreExists) {
      await prisma.attempt.updateMany({ where: { problemId: dupId }, data: { problemId: coreId } });
      await prisma.codeSnapshot.updateMany({ where: { problemId: dupId }, data: { problemId: coreId } });
      await prisma.generatedTest.updateMany({ where: { problemId: dupId }, data: { problemId: coreId } });
      await prisma.chatMessage.updateMany({ where: { problemId: dupId }, data: { problemId: coreId } });
      await prisma.problem.delete({ where: { id: dupId } });
      removedDupCount++;
    }
  }

  // Drop legacy phase patterns after moving their problems into the core set.
  await prisma.pattern.deleteMany({ where: { id: { in: importedPatternIds } } });

  // Breadth denominators should include the imported questions now in each
  // existing pattern, so the dashboard can show progress through the full set.
  for (const patternId of targetPatternIds) {
    const targetCount = await prisma.problem.count({ where: { patternId } });
    if (targetCount > 0) {
      await prisma.pattern.update({ where: { id: patternId }, data: { targetCount } });
    }
  }

  console.log(
    `Imported ${curriculum.problems.length} LeetCode problems into ${targetPatternIds.length} existing patterns (removed ${removedDupCount} duplicate rows).`,
  );
}

main()
  .then(async () => prisma.$disconnect())
  .catch(async (error) => {
    console.error(error);
    await prisma.$disconnect();
    process.exit(1);
  });

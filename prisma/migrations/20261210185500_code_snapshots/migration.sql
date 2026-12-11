-- CreateTable
CREATE TABLE "CodeSnapshot" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "problemId" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "language" TEXT NOT NULL DEFAULT 'typescript',
    "code" TEXT NOT NULL,
    "verdict" TEXT,
    "passed" INTEGER,
    "total" INTEGER,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "CodeSnapshot_problemId_fkey" FOREIGN KEY ("problemId") REFERENCES "Problem" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateIndex
CREATE INDEX "CodeSnapshot_problemId_createdAt_idx" ON "CodeSnapshot"("problemId", "createdAt");

-- CreateIndex
CREATE INDEX "CodeSnapshot_problemId_language_createdAt_idx" ON "CodeSnapshot"("problemId", "language", "createdAt");

-- Backfill existing submitted attempts that have code so users don't lose past submissions.
INSERT INTO "CodeSnapshot" ("id", "problemId", "action", "language", "code", "verdict", "passed", "total", "createdAt")
SELECT "id", "problemId", 'submit', "language", "code", "verdict", "passed", "total", "createdAt"
FROM "Attempt"
WHERE "code" != '';

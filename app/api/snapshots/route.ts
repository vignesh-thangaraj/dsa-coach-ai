import { NextResponse } from "next/server";
import { prisma } from "@/lib/db";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

// Saved run & submit code snapshots (newest first).
export async function GET(req: Request) {
  const { searchParams } = new URL(req.url);
  const problemId = searchParams.get("problemId");
  const snapshots = await prisma.codeSnapshot.findMany({
    where: problemId ? { problemId } : undefined,
    orderBy: { createdAt: "desc" },
    take: problemId ? 200 : 500,
  });
  return NextResponse.json({ snapshots });
}

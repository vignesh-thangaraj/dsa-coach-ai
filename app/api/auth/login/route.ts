import { createHash, timingSafeEqual } from "node:crypto";
import { NextRequest, NextResponse } from "next/server";
import { createSessionToken, SESSION_COOKIE, SESSION_MAX_AGE_SECONDS } from "@/lib/auth-session";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const WINDOW_MS = 15 * 60 * 1000;
const MAX_FAILURES = 10;
const failures = new Map<string, { count: number; resetAt: number }>();

function clientKey(req: NextRequest): string {
  return req.headers.get("cf-connecting-ip") ?? req.headers.get("x-forwarded-for")?.split(",")[0]?.trim() ?? "unknown";
}

function sameSecret(candidate: string, expected: string): boolean {
  const a = createHash("sha256").update(candidate, "utf8").digest();
  const b = createHash("sha256").update(expected, "utf8").digest();
  return timingSafeEqual(a, b);
}

export async function POST(req: NextRequest) {
  const expected = process.env.APP_ACCESS_KEY ?? "";
  if (expected.length < 32) {
    return NextResponse.json({ error: "Configure APP_ACCESS_KEY in the host .env file (at least 32 characters)." }, { status: 503 });
  }

  const ip = clientKey(req);
  const now = Date.now();
  for (const [key, value] of failures) if (value.resetAt <= now) failures.delete(key);
  const current = failures.get(ip);
  if (current && current.count >= MAX_FAILURES && current.resetAt > now) {
    return NextResponse.json({ error: "Too many login attempts. Try again later." }, {
      status: 429,
      headers: { "Retry-After": String(Math.ceil((current.resetAt - now) / 1000)) },
    });
  }

  const body = await req.json().catch(() => null) as { key?: unknown } | null;
  const candidate = typeof body?.key === "string" && body.key.length <= 512 ? body.key : "";
  if (!candidate || !sameSecret(candidate, expected)) {
    const entry = current && current.resetAt > now ? current : { count: 0, resetAt: now + WINDOW_MS };
    entry.count++;
    failures.set(ip, entry);
    return NextResponse.json({ error: "Invalid access key." }, { status: 401 });
  }

  failures.delete(ip);
  const token = await createSessionToken(expected);
  const response = NextResponse.json({ ok: true });
  response.cookies.set(SESSION_COOKIE, token, {
    httpOnly: true,
    secure: true,
    sameSite: "strict",
    path: "/",
    maxAge: SESSION_MAX_AGE_SECONDS,
  });
  return response;
}

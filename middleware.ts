import { NextRequest, NextResponse } from "next/server";
import { SESSION_COOKIE, verifySessionToken } from "@/lib/auth-session";

const PUBLIC_PATHS = new Set([
  "/login",
  "/api/auth/login",
  "/api/auth/logout",
]);

export async function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl;
  if (PUBLIC_PATHS.has(pathname)) return NextResponse.next();

  const secret = process.env.APP_ACCESS_KEY ?? "";
  const configured = secret.length >= 32;
  const token = request.cookies.get(SESSION_COOKIE)?.value;
  const valid = configured && await verifySessionToken(token, secret);
  if (valid) return NextResponse.next();

  if (pathname.startsWith("/api/")) {
    return NextResponse.json(
      { error: configured ? "Authentication required." : "APP_ACCESS_KEY is not configured." },
      { status: configured ? 401 : 503 },
    );
  }

  const login = new URL("/login", request.url);
  if (!configured) login.searchParams.set("setup", "required");
  if (pathname !== "/") {
    login.searchParams.set("next", pathname + request.nextUrl.search);
  }
  return NextResponse.redirect(login);
}

export const config = {
  matcher: ["/((?!_next/static|_next/image|favicon.ico|robots.txt).*)"],
};

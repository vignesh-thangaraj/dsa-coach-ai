import type { Metadata } from "next";
import "dockview/dist/styles/dockview.css";
import "./globals.css";

export const metadata: Metadata = {
  title: "Coding Interview Trainer",
  description: "Adaptive NeetCode 150 trainer — local, Bun-judged.",
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body>{children}</body>
    </html>
  );
}

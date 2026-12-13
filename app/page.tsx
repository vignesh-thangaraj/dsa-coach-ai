"use client";

import { useEffect } from "react";
import Dashboard from "@/components/Dashboard";
import { loadCatalog } from "@/lib/store";

export default function HomePage() {
  useEffect(() => {
    void loadCatalog();
    document.title = "DSA Coach AI · Dashboard";
  }, []);

  return (
    <div id="root-shell">
      <Dashboard />
    </div>
  );
}

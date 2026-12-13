"use client";

import { use, useEffect } from "react";
import Workspace from "@/components/Workspace";
import { loadCatalog, selectProblem, useStore } from "@/lib/store";

export default function ProblemWorkspacePage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = use(params);
  const problem = useStore((s) => s.problem);

  useEffect(() => {
    void loadCatalog();
  }, []);

  useEffect(() => {
    if (id) {
      void selectProblem(decodeURIComponent(id));
    }
  }, [id]);

  useEffect(() => {
    document.title = problem ? `${problem.title} · DSA Coach AI` : "DSA Coach AI";
  }, [problem]);

  return (
    <div id="root-shell">
      <Workspace />
    </div>
  );
}

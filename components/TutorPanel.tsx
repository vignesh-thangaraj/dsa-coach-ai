"use client";

import { useEffect, useRef, useState } from "react";
import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import { useStore, sendTutor, LANGUAGES, type TutorMode } from "@/lib/store";

const MODES: { mode: Exclude<TutorMode, "chat">; icon: string; label: string; needsProblem: boolean }[] = [
  { mode: "hint", icon: "💡", label: "Hint", needsProblem: true },
  { mode: "explain_pattern", icon: "🧩", label: "Explain pattern", needsProblem: true },
  { mode: "review", icon: "🔍", label: "Review", needsProblem: true },
  { mode: "pick_next", icon: "🎯", label: "Pick next", needsProblem: false },
];

const MODE_BADGE: Partial<Record<TutorMode, string>> = {
  hint: "💡 Hint",
  explain_pattern: "🧩 Pattern",
  review: "🔍 Review",
  pick_next: "🎯 Pick next",
};

function CopyButton({ text }: { text: string }) {
  const [copied, setCopied] = useState(false);
  const copy = async () => {
    try {
      await navigator.clipboard.writeText(text);
      setCopied(true);
      setTimeout(() => setCopied(false), 1500);
    } catch {
      /* ignore clipboard errors */
    }
  };
  return (
    <button
      type="button"
      className="tutor-copy-btn"
      onClick={() => void copy()}
      title="Copy response"
    >
      {copied ? "Copied ✓" : "Copy"}
    </button>
  );
}

export default function TutorPanel() {
  const chat = useStore((s) => s.chat);
  const streaming = useStore((s) => s.tutorStreaming);
  const problem = useStore((s) => s.problem);
  const code = useStore((s) => s.code);
  const language = useStore((s) => s.language);
  const lastAction = useStore((s) => s.lastAction);
  const runTestsResult = useStore((s) => s.runTestsResult);
  const judgeResult = useStore((s) => s.judgeResult);
  const [text, setText] = useState("");
  const scrollRef = useRef<HTMLDivElement>(null);

  const langLabel = LANGUAGES.find((l) => l.id === language)?.label ?? language;
  const lineCount = code ? code.split("\n").length : 0;
  const latestResult =
    lastAction === "runtests"
      ? runTestsResult
      : lastAction === "judge"
        ? judgeResult
        : (runTestsResult ?? judgeResult);

  useEffect(() => {
    scrollRef.current?.scrollTo({ top: scrollRef.current.scrollHeight });
  }, [chat]);

  const submit = () => {
    const t = text.trim();
    if (!t || streaming) return;
    setText("");
    void sendTutor("chat", t);
  };

  return (
    <div className="panel">
      <div className="tutor-chips">
        {MODES.map((m) => (
          <button
            key={m.mode}
            className="tutor-chip"
            disabled={streaming || (m.needsProblem && !problem)}
            onClick={() => void sendTutor(m.mode)}
            title={m.needsProblem && !problem ? "Load a problem first" : undefined}
          >
            <span>{m.icon}</span>
            <span>{m.label}</span>
          </button>
        ))}
      </div>

      <div className="panel-body tutor-feed" ref={scrollRef}>
        {chat.length === 0 ? (
          <div className="tutor-empty">
            <div className="tutor-empty-icon">✦</div>
            <div className="tutor-empty-title">AI Interview Tutor</div>
            <p className="tutor-empty-desc">
              Ask a question below or pick a quick action above. I can see the current
              problem, your code, and any failing test cases.
            </p>
          </div>
        ) : (
          chat.map((m, i) => {
            const isUser = m.role === "user";
            const isStreamingTurn = !isUser && streaming && i === chat.length - 1;
            const modeTag = m.mode ? MODE_BADGE[m.mode] : undefined;

            if (isUser) {
              return (
                <div key={i} className="tutor-msg user">
                  <div className="tutor-user-meta">
                    {modeTag && <span className="tutor-mode-pill">{modeTag}</span>}
                    <span className="tutor-who">You</span>
                  </div>
                  <div className="tutor-user-bubble">{m.content}</div>
                </div>
              );
            }

            return (
              <div key={i} className="tutor-msg assistant">
                <div className="tutor-assistant-card">
                  <div className="tutor-assistant-head">
                    <span className="tutor-assistant-avatar" aria-hidden="true">✦</span>
                    <span className="tutor-assistant-name">AI Tutor</span>
                    {modeTag && <span className="tutor-mode-pill subtle">{modeTag}</span>}
                    {isStreamingTurn ? (
                      <span className="tutor-streaming-pill">
                        <span className="tutor-dot" />
                        Thinking…
                      </span>
                    ) : (
                      m.content && <CopyButton text={m.content} />
                    )}
                  </div>
                  <div className="tutor-assistant-body md">
                    {m.content ? (
                      <ReactMarkdown remarkPlugins={[remarkGfm]}>{m.content}</ReactMarkdown>
                    ) : isStreamingTurn ? (
                      <span className="muted">Drafting response…</span>
                    ) : null}
                  </div>
                </div>
              </div>
            );
          })
        )}
      </div>

      {problem && (
        <div className="tutor-context-bar" title="Your latest editor code and test result are automatically included with every question">
          <span className="tutor-context-dot" />
          <span>
            Live code synced · {langLabel} · {lineCount} {lineCount === 1 ? "line" : "lines"}
            {latestResult
              ? ` · ${latestResult.mode === "run" ? "Run" : "Submit"} ${latestResult.passed}/${latestResult.total}`
              : ""}
          </span>
        </div>
      )}

      <div className="tutor-composer">
        <textarea
          value={text}
          onChange={(e) => setText(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === "Enter" && !e.shiftKey) {
              e.preventDefault();
              submit();
            }
          }}
          placeholder="Ask the tutor… (Enter to send, Shift+Enter for newline)"
          rows={2}
        />
        <button className="btn primary" disabled={streaming || !text.trim()} onClick={submit}>
          Send
        </button>
      </div>
    </div>
  );
}

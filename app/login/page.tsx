"use client";

import { FormEvent, useState } from "react";

export default function LoginPage() {
  const [key, setKey] = useState("");
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setBusy(true);
    setError("");
    try {
      const response = await fetch("/api/auth/login", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({ key }),
      });
      const result = await response.json();
      if (!response.ok) {
        setError(result.error ?? "Unable to sign in.");
        return;
      }
      setKey("");
      const next = new URLSearchParams(window.location.search).get("next");
      const target = next && next.startsWith("/") && !next.startsWith("//") ? next : "/";
      window.location.replace(target);
    } catch {
      setError("Unable to reach the app. Try again.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <main className="login-shell">
      <form className="login-card" onSubmit={submit}>
        <div className="appbar-logo login-logo">‹›</div>
        <h1>Coding Interview Trainer</h1>
        <p>Enter your app access key to continue.</p>
        <div className="login-notice">The app access key is configured by the server owner.</div>
        <label htmlFor="access-key">App access key</label>
        <input
          id="access-key"
          type="password"
          autoComplete="current-password"
          autoFocus
          required
          value={key}
          onChange={(event) => setKey(event.target.value)}
        />
        {error && <div className="login-error" role="alert">{error}</div>}
        <button className="btn primary login-submit" type="submit" disabled={busy || !key}>
          {busy ? "Signing in…" : "Sign in"}
        </button>
      </form>
    </main>
  );
}

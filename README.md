# DSA Coach AI

An adaptive coding-interview trainer: pattern-based practice problems, a real multi-language judge (TypeScript, Python, Java), an AI tutor that gives Socratic hints instead of answers, persistent Run/Submit code history, and spaced-repetition mastery tracking that decides what you should practice next.

> Based on [ryan-w-c/coding-practice-ai](https://github.com/ryan-w-c/coding-practice-ai) (MIT License), extended with Docker Compose deployment, access-key auth, multi-provider adaptive LLM support, persistent Run/Submit code snapshots, an expanded LeetCode pattern curriculum, and an improved AI Tutor UI.

This is **not** a wrapper around a chat window. The judge runs your actual code against generated hidden test suites (including a dual-oracle brute-force cross-check to catch bugs the obvious tests miss), and the tutor is scoped to nudge you toward the next insight rather than hand you a solution.

## Screenshots

**Dashboard** — mastery tracking picks what to work on next, and tracks breadth/mastery per pattern with spaced-repetition review scheduling.

![Dashboard](docs/screenshots/dashboard.png)

**Workspace** — problem panel (links to the source instead of reproducing it), a real code editor with Run/Submit against the judge, and the AI tutor giving a hint instead of the answer.

![Workspace](docs/screenshots/workspace.png)

## Quick start

Requires [Bun](https://bun.sh/), Python 3, and a JDK already on `PATH` (see [Requirements](#requirements)).

```bash
bun install
cp .env.example .env
cp .env.example .env.local
# Set APP_ACCESS_KEY to a private random value (for example: openssl rand -hex 32).
# Edit both files with your LLM provider, model, and API key (OpenAI, Anthropic, Gemini, OpenRouter, Ollama, etc.).
bunx prisma migrate deploy
bun seed && bun prisma/seed-authored.ts
bun run import:curriculum  # imports the run-only LeetCode practice curriculum
bun dev
```

App runs at `http://localhost:3000`. See [Setup](#setup) below for why `DATABASE_URL` needs to be in two files.

### Run with Docker Compose

Docker Compose builds an image with Bun, Python, and a JDK for the code runner. It
creates and seeds the SQLite database on startup, and stores it in a named volume
so it survives container replacement. `.env.example` supports any AI provider
(OpenAI, Anthropic, Gemini, OpenRouter, Groq, DeepSeek, Nebius, Ollama, or any
OpenAI/Anthropic-compatible endpoint) via `LLM_PROVIDER`, `LLM_MODEL`,
`LLM_API_KEY`, and `LLM_BASE_URL` (or legacy `TUTOR_MODEL="provider:model"`).

```bash
cp .env.example .env
# Set APP_ACCESS_KEY to a private random value (for example: openssl rand -hex 32).
# Edit .env with your preferred LLM provider, model, and API key.
docker compose up --build
```

Sign in with the `APP_ACCESS_KEY` from `.env`. It is exchanged for a 30-day,
HTTP-only session cookie. The access key is separate from your LLM API key.
To stop the app, run `docker compose down`; the
database volume remains. To remove the database too, run `docker compose down -v`.

## Features

- **Multi-language judge** — write and run solutions in TypeScript, Python, or Java against real test cases, no sandboxing shortcuts.
- **AI tutor** — LangChain-backed, gives progressively stronger hints on request instead of solving the problem for you. Adaptive client supports OpenAI, Anthropic, Gemini, OpenRouter, Groq, DeepSeek, Nebius, Ollama, and any OpenAI/Anthropic-compatible API.
- **Mastery tracking** — attempts are scored and scheduled with spaced repetition, so the app tells you what to revisit and when.
- **Pattern curriculum** — problems are organized by algorithmic pattern (arrays & hashing, two pointers, sliding window, trees, graphs, DP, etc.), not just a flat list.

## A note on problem sources

Problem prompts here are intentionally minimal — a title and a link to the original source (NeetCode / LeetCode). Full problem text isn't reproduced; open the link to read the actual prompt before you start. The value here is the judge, the tutor, and the practice loop, not the problem statements themselves.

## Tech stack

- [Next.js](https://nextjs.org/) (App Router) + React + TypeScript
- [Prisma](https://www.prisma.io/) + SQLite for problem/attempt/progress data
- [Monaco Editor](https://microsoft.github.io/monaco-editor/) for the code editor
- [LangChain.js](https://docs.langchain.com/oss/javascript/langchain/overview) with Anthropic or OpenAI chat models for the tutor
- [Bun](https://bun.sh/) for running/judging TypeScript and orchestrating the multi-language harness

## Requirements

This app executes submitted code directly on the host — it needs a real, persistent machine (not a serverless platform):

- [Bun](https://bun.sh/) (JS/TS runtime + test runner)
- Python 3 (`python3` on `PATH`)
- A JDK (`java` / `javac` on `PATH`)
- Node.js (for Next.js itself)

The app requires `APP_ACCESS_KEY` for the UI and API. It is designed as a
single-owner gate; anyone with the key can submit code to the runner. Do not
share the key or enable anonymous use. Submitted code runs without an OS-level
sandbox, so a shared or public multi-user deployment needs an isolated runner.

## Setup

```bash
bun install
cp .env.example .env
cp .env.example .env.local

# Prisma's CLI only reads .env (not .env.local), so DATABASE_URL needs to be
# in both files — .env for `prisma migrate`/`seed`, .env.local for `next dev`.
# Edit both files with your Nebius key and selected model.

bunx prisma migrate deploy
bun seed                    # seeds the 102 vendored problems
bun prisma/seed-authored.ts # seeds the 49 authored problems (tries, DP, bit manipulation, etc.)
bun run import:curriculum  # imports the run-only LeetCode practice curriculum

bun dev
```

The dev/start scripts automatically rebuild the generated test-case corpus (`prisma/build-cases.ts`) before running — see [`docs/multi-language-judging.md`](docs/multi-language-judging.md) for how the judging pipeline works under the hood.

## Scripts

| Command | Description |
|---|---|
| `bun dev` | Start the dev server |
| `bun run build` | Production build |
| `bun run start` | Start the production server |
| `bun seed` | Seed patterns/problems into the database |
| `bun test:unit` | Run unit tests |
| `bun run build:cases --force` | Force-rebuild the generated hidden test-case corpus |

## License

[MIT](LICENSE)

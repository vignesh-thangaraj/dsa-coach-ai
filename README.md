# DSA Coach AI

An adaptive, self-hosted coding-interview trainer: pattern-based practice problems, a real multi-language judge (**TypeScript**, **Python**, **Java**), a Socratic **AI Tutor** that works with any LLM provider, persistent **Run & Submit code history**, and **spaced-repetition mastery tracking** that decides what you should practice next.

> Based on [ryan-w-c/coding-practice-ai](https://github.com/ryan-w-c/coding-practice-ai) (MIT License), extended with Docker Compose deployment (including ARM64 / Raspberry Pi), access-key authentication, a provider-agnostic adaptive LLM client, persistent Run/Submit code snapshots, an expanded LeetCode pattern curriculum, and a redesigned AI Tutor Q&A UI.

This is **not** a wrapper around a chat window. The judge runs your actual code against generated hidden test suites (including a dual-oracle brute-force cross-check to catch edge-case bugs), saves every Run and Submit snapshot to SQLite, and scopes the AI Tutor to nudge you toward the next insight rather than hand you the answer.

## Screenshots

### Dashboard
Tracks pattern breadth & mastery, daily streaks, XP level, and spaced-repetition review scheduling so you always know what to solve or revisit next.

![Dashboard](docs/screenshots/dashboard.png)

### Workspace
Dockable 3-pane layout with the problem link panel, a Monaco editor with multi-language **Run / Submit**, **Custom test input**, and saved **History**, plus the **AI Tutor** side panel with quick-action chips (`💡 Hint`, `🧩 Explain pattern`, `🔍 Review`, `🎯 Pick next`) and distinct Q&A cards.

![Workspace](docs/screenshots/workspace.png)

## Features

- **Multi-language judge** — Write and test solutions in **TypeScript**, **Python**, or **Java** against sample cases, custom inputs, and hidden stress/generated test suites.
- **Persistent Run & Submit code history** — Every **Run** and **Submit** request saves a `CodeSnapshot` in SQLite (without polluting mastery/spaced-repetition metrics on runs). Reopening a problem automatically restores your latest saved code and language, and the **History** dropdown lets you load any previous run or submission.
- **Provider-agnostic AI Tutor** — Adaptive LangChain-backed client that works with **OpenAI**, **Anthropic**, **Google Gemini**, **OpenRouter**, **Groq**, **DeepSeek**, **Nebius**, **Together**, **Fireworks**, **Mistral**, **xAI**, **Ollama**, **LM Studio**, or any **OpenAI-compatible / Anthropic-compatible** API endpoint via `.env`.
- **Intuitive AI Tutor UI** — Visually distinct right-aligned question bubbles (with quick-action mode badges) and left-aligned structured tutor response cards with live streaming status and one-click copy.
- **Spaced-repetition mastery tracking** — Submissions are scored by verdict, difficulty, AI assistance, and self-reported confidence, scheduling reviews automatically.
- **Expanded pattern curriculum** — Combines NeetCode-150 problems with an additional pattern-organized LeetCode curriculum.
- **Self-hosted & access-key gated** — Ready for Docker Compose (including Raspberry Pi / ARM64) with `APP_ACCESS_KEY` login and HTTP-only 30-day session cookies.

## Quick start (Docker Compose)

Docker Compose builds an image with Bun, Python 3, and a JDK for the code runner. On startup it runs `prisma migrate deploy`, seeds the curriculum, and persists the SQLite database in a named volume (`app-data`).

```bash
cp .env.example .env
# 1. Generate a private access key (32+ chars): openssl rand -hex 32
# 2. Set APP_ACCESS_KEY and your LLM provider/model/API key in .env
docker compose up -d --build
```

Open `http://localhost:3000` (or the `APP_PORT` configured in `.env`) and sign in with `APP_ACCESS_KEY`.

- Stop the app (keeping your database): `docker compose down`
- Stop and wipe the database volume: `docker compose down -v`

## LLM Provider Configuration

Configure any AI provider in `.env` using the universal `LLM_*` variables (all `.env` variables are automatically passed into Docker Compose):

```env
LLM_PROVIDER="openai"
LLM_MODEL="gpt-4o-mini"
LLM_API_KEY="your-api-key"
# Optional:
# LLM_BASE_URL="https://your-endpoint.example.com/v1"
# LLM_MAX_TOKENS=2048
# LLM_TEMPERATURE=0.2
# LLM_HEADERS='{"HTTP-Referer":"https://your-app","X-Title":"DSA Coach AI"}'
```

Built-in presets for `LLM_PROVIDER` (or legacy `TUTOR_MODEL="provider:model"`):

| Provider | `LLM_PROVIDER` | API Key Env (or `LLM_API_KEY`) | Notes |
|---|---|---|---|
| OpenAI | `openai` | `OPENAI_API_KEY` | Default OpenAI API or custom `OPENAI_BASE_URL` |
| Anthropic | `anthropic` | `ANTHROPIC_API_KEY` | Optional `ANTHROPIC_BASE_URL` for proxies |
| Google Gemini | `gemini` | `GEMINI_API_KEY` / `GOOGLE_API_KEY` | Uses Gemini's OpenAI-compatible endpoint |
| OpenRouter | `openrouter` | `OPENROUTER_API_KEY` | Access Claude, GPT, Gemini, DeepSeek, Llama, etc. |
| Groq / DeepSeek / Nebius / Together / Fireworks / Mistral / xAI | `groq`, `deepseek`, `nebius`, `together`, `fireworks`, `mistral`, `xai` | `<PROVIDER>_API_KEY` | Pre-configured base URLs |
| Ollama / LM Studio | `ollama`, `lmstudio` | *(none required)* | Defaults to `localhost:11434/v1` / `localhost:1234/v1` |
| Any custom gateway | `openai-compatible` / `anthropic-compatible` | `LLM_API_KEY` | Set `LLM_BASE_URL` (LiteLLM, vLLM, Azure proxy, etc.) |

See [`.env.example`](.env.example) for copy-pasteable blocks for every provider.

## Local Development Setup

Requires [Bun](https://bun.sh/), Python 3, a JDK (`java` / `javac`), and Node.js on `PATH`.

```bash
bun install
cp .env.example .env
cp .env.example .env.local
# Prisma's CLI reads .env while Next.js reads .env.local — set DATABASE_URL,
# APP_ACCESS_KEY, and your LLM_* variables in both files.

bunx prisma migrate deploy
bun seed                      # seeds the 102 vendored problems
bun prisma/seed-authored.ts   # seeds the 49 authored problems
bun run import:curriculum     # imports the extended LeetCode pattern curriculum
bun dev
```

App runs at `http://localhost:3000`. The `dev` and `start` scripts automatically rebuild the generated test-case corpus (`prisma/build-cases.ts`) — see [`docs/multi-language-judging.md`](docs/multi-language-judging.md) for details on the judging pipeline.

## A note on problem sources

Problem prompts are intentionally kept minimal — a title and a link to the original source (NeetCode / LeetCode). Full problem text is not reproduced; open the source link to read the statement while coding and testing in the workspace.

## Security note

This app executes submitted code directly on the host (or inside the app container) without an OS-level sandbox. `APP_ACCESS_KEY` is required for all UI and API routes and is intended as a **single-owner gate** — do not share your access key or expose an unprotected instance publicly.

## Tech stack

- [Next.js](https://nextjs.org/) (App Router) + React 19 + TypeScript
- [Prisma](https://www.prisma.io/) + SQLite (`Problem`, `Attempt`, `CodeSnapshot`, `ChatMessage`)
- [Monaco Editor](https://microsoft.github.io/monaco-editor/) + [Dockview](https://dockview.dev/) resizable panels
- [LangChain.js](https://docs.langchain.com/oss/javascript/langchain/overview) adaptive multi-provider chat client
- [Bun](https://bun.sh/), Python 3, and JDK for multi-language code execution and judging

## Scripts

| Command | Description |
|---|---|
| `bun dev` | Start the development server |
| `bun run build` | Build the production Next.js bundle |
| `bun run start` | Start the production server |
| `bun seed` | Seed vendored patterns & problems into SQLite |
| `bun run import:curriculum` | Import the extended LeetCode pattern curriculum |
| `bun test:unit` | Run unit tests (`lib/`) |
| `bun run build:cases --force` | Force-rebuild the generated hidden test-case corpus |

## License

[MIT](LICENSE)

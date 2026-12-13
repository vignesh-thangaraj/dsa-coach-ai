import { ChatAnthropic } from "@langchain/anthropic";
import { ChatOpenAI } from "@langchain/openai";
import type { BaseChatModel } from "@langchain/core/language_models/chat_models";
import { initChatModel } from "langchain/chat_models/universal";

type ProviderPreset = {
  protocol: "openai" | "anthropic";
  baseURL?: string;
  apiKeyEnv: string[];
  baseUrlEnv?: string[];
  defaultModel: string;
  keyOptional?: boolean;
};

const PROVIDER_PRESETS: Record<string, ProviderPreset> = {
  openai: {
    protocol: "openai",
    apiKeyEnv: ["OPENAI_API_KEY"],
    baseUrlEnv: ["OPENAI_BASE_URL"],
    defaultModel: "gpt-4o-mini",
  },
  anthropic: {
    protocol: "anthropic",
    apiKeyEnv: ["ANTHROPIC_API_KEY"],
    baseUrlEnv: ["ANTHROPIC_BASE_URL"],
    defaultModel: "claude-sonnet-4-5",
  },
  gemini: {
    protocol: "openai",
    baseURL: "https://generativelanguage.googleapis.com/v1beta/openai/",
    apiKeyEnv: ["GEMINI_API_KEY", "GOOGLE_API_KEY"],
    baseUrlEnv: ["GEMINI_BASE_URL"],
    defaultModel: "gemini-2.5-flash",
  },
  google: {
    protocol: "openai",
    baseURL: "https://generativelanguage.googleapis.com/v1beta/openai/",
    apiKeyEnv: ["GEMINI_API_KEY", "GOOGLE_API_KEY"],
    baseUrlEnv: ["GEMINI_BASE_URL"],
    defaultModel: "gemini-2.5-flash",
  },
  openrouter: {
    protocol: "openai",
    baseURL: "https://openrouter.ai/api/v1",
    apiKeyEnv: ["OPENROUTER_API_KEY"],
    baseUrlEnv: ["OPENROUTER_BASE_URL"],
    defaultModel: "openai/gpt-4o-mini",
  },
  groq: {
    protocol: "openai",
    baseURL: "https://api.groq.com/openai/v1",
    apiKeyEnv: ["GROQ_API_KEY"],
    baseUrlEnv: ["GROQ_BASE_URL"],
    defaultModel: "llama-3.3-70b-versatile",
  },
  deepseek: {
    protocol: "openai",
    baseURL: "https://api.deepseek.com/v1",
    apiKeyEnv: ["DEEPSEEK_API_KEY"],
    baseUrlEnv: ["DEEPSEEK_BASE_URL"],
    defaultModel: "deepseek-chat",
  },
  nebius: {
    protocol: "openai",
    baseURL: "https://api.tokenfactory.nebius.com/v1/",
    apiKeyEnv: ["NEBIUS_API_KEY", "OPENAI_API_KEY"],
    baseUrlEnv: ["NEBIUS_BASE_URL", "OPENAI_BASE_URL"],
    defaultModel: "meta-llama/Llama-3.3-70B-Instruct",
  },
  together: {
    protocol: "openai",
    baseURL: "https://api.together.xyz/v1",
    apiKeyEnv: ["TOGETHER_API_KEY"],
    baseUrlEnv: ["TOGETHER_BASE_URL"],
    defaultModel: "meta-llama/Llama-3.3-70B-Instruct-Turbo",
  },
  fireworks: {
    protocol: "openai",
    baseURL: "https://api.fireworks.ai/inference/v1",
    apiKeyEnv: ["FIREWORKS_API_KEY"],
    baseUrlEnv: ["FIREWORKS_BASE_URL"],
    defaultModel: "accounts/fireworks/models/llama-v3p3-70b-instruct",
  },
  mistral: {
    protocol: "openai",
    baseURL: "https://api.mistral.ai/v1",
    apiKeyEnv: ["MISTRAL_API_KEY"],
    baseUrlEnv: ["MISTRAL_BASE_URL"],
    defaultModel: "mistral-large-latest",
  },
  xai: {
    protocol: "openai",
    baseURL: "https://api.x.ai/v1",
    apiKeyEnv: ["XAI_API_KEY"],
    baseUrlEnv: ["XAI_BASE_URL"],
    defaultModel: "grok-3-mini",
  },
  ollama: {
    protocol: "openai",
    baseURL: "http://localhost:11434/v1",
    apiKeyEnv: ["OLLAMA_API_KEY"],
    baseUrlEnv: ["OLLAMA_BASE_URL"],
    defaultModel: "qwen2.5-coder:14b",
    keyOptional: true,
  },
  lmstudio: {
    protocol: "openai",
    baseURL: "http://localhost:1234/v1",
    apiKeyEnv: ["LMSTUDIO_API_KEY"],
    baseUrlEnv: ["LMSTUDIO_BASE_URL"],
    defaultModel: "local-model",
    keyOptional: true,
  },
  "openai-compatible": {
    protocol: "openai",
    apiKeyEnv: ["OPENAI_API_KEY"],
    baseUrlEnv: ["OPENAI_BASE_URL"],
    defaultModel: "gpt-4o-mini",
    keyOptional: true,
  },
  custom: {
    protocol: "openai",
    apiKeyEnv: ["OPENAI_API_KEY"],
    baseUrlEnv: ["OPENAI_BASE_URL"],
    defaultModel: "gpt-4o-mini",
    keyOptional: true,
  },
  "anthropic-compatible": {
    protocol: "anthropic",
    apiKeyEnv: ["ANTHROPIC_API_KEY"],
    baseUrlEnv: ["ANTHROPIC_BASE_URL"],
    defaultModel: "claude-sonnet-4-5",
  },
};

export type ResolvedLlmConfig = {
  provider: string;
  protocol: "openai" | "anthropic" | "universal";
  model: string;
  apiKey?: string;
  baseURL?: string;
  maxTokens: number;
  temperature?: number;
  headers?: Record<string, string>;
};

function firstNonEmpty(env: Record<string, string | undefined>, keys: string[]): string | undefined {
  for (const k of keys) {
    const v = env[k]?.trim();
    if (v) return v;
  }
  return undefined;
}

function parseHeaders(raw: string | undefined): Record<string, string> | undefined {
  if (!raw?.trim()) return undefined;
  try {
    const parsed = JSON.parse(raw);
    if (parsed && typeof parsed === "object" && !Array.isArray(parsed)) {
      const out: Record<string, string> = {};
      for (const [k, v] of Object.entries(parsed)) {
        if (typeof v === "string") out[k] = v;
      }
      return Object.keys(out).length ? out : undefined;
    }
  } catch {
    /* ignore malformed LLM_HEADERS */
  }
  return undefined;
}

function detectProviderFromEnv(env: Record<string, string | undefined>): string {
  if (env.LLM_BASE_URL?.trim() || env.OPENAI_BASE_URL?.trim()) return "openai-compatible";
  if (env.ANTHROPIC_BASE_URL?.trim()) return "anthropic-compatible";
  if (env.ANTHROPIC_API_KEY?.trim()) return "anthropic";
  if (env.OPENAI_API_KEY?.trim()) return "openai";
  if (env.GEMINI_API_KEY?.trim() || env.GOOGLE_API_KEY?.trim()) return "gemini";
  if (env.OPENROUTER_API_KEY?.trim()) return "openrouter";
  if (env.GROQ_API_KEY?.trim()) return "groq";
  if (env.DEEPSEEK_API_KEY?.trim()) return "deepseek";
  if (env.NEBIUS_API_KEY?.trim()) return "nebius";
  if (env.TOGETHER_API_KEY?.trim()) return "together";
  if (env.FIREWORKS_API_KEY?.trim()) return "fireworks";
  if (env.MISTRAL_API_KEY?.trim()) return "mistral";
  if (env.XAI_API_KEY?.trim()) return "xai";
  if (env.OLLAMA_BASE_URL?.trim()) return "ollama";
  if (env.LMSTUDIO_BASE_URL?.trim()) return "lmstudio";
  return "openai";
}

/**
 * Resolve LLM provider, model, API key, and base URL from environment variables.
 * Supports universal LLM_* vars, legacy TUTOR_MODEL="provider:model", and
 * built-in presets for OpenAI, Anthropic, Gemini, OpenRouter, Groq, DeepSeek,
 * Nebius, Together, Fireworks, Mistral, xAI, Ollama, LM Studio, or any custom
 * OpenAI-compatible / Anthropic-compatible endpoint.
 */
export function resolveLlmConfig(
  env: Record<string, string | undefined> = process.env,
): ResolvedLlmConfig {
  const rawModel = env.LLM_MODEL?.trim() || env.TUTOR_MODEL?.trim() || "";
  let explicitProvider = env.LLM_PROVIDER?.trim().toLowerCase() || "";
  let model = rawModel;

  // Support "provider:model" format (split on first ":" only so tags like
  // "ollama:qwen2.5-coder:14b" keep the ":14b" tag intact).
  const colonIdx = rawModel.indexOf(":");
  if (colonIdx > 0) {
    const prefix = rawModel.slice(0, colonIdx).toLowerCase();
    const rest = rawModel.slice(colonIdx + 1).trim();
    if (prefix in PROVIDER_PRESETS || !explicitProvider) {
      if (!explicitProvider) explicitProvider = prefix;
      if (prefix === explicitProvider && rest) {
        model = rest;
      }
    }
  }

  const provider = explicitProvider || detectProviderFromEnv(env);
  const preset = PROVIDER_PRESETS[provider];

  const maxTokensRaw = Number(env.LLM_MAX_TOKENS);
  const maxTokens =
    Number.isFinite(maxTokensRaw) && maxTokensRaw > 0 ? Math.round(maxTokensRaw) : 2048;

  const tempRaw = env.LLM_TEMPERATURE?.trim();
  const tempNum = tempRaw ? Number(tempRaw) : NaN;
  const temperature = Number.isFinite(tempNum) ? tempNum : undefined;

  const headers = parseHeaders(env.LLM_HEADERS);

  if (!preset) {
    // Unknown provider name: if a custom base URL is supplied, treat as
    // OpenAI-compatible; otherwise delegate to LangChain's universal loader.
    const baseURL = firstNonEmpty(env, ["LLM_BASE_URL", "OPENAI_BASE_URL"]);
    const apiKey = firstNonEmpty(env, ["LLM_API_KEY", "OPENAI_API_KEY"]);
    if (baseURL) {
      return {
        provider,
        protocol: "openai",
        model: model || "gpt-4o-mini",
        apiKey: apiKey || "not-needed",
        baseURL,
        maxTokens,
        temperature,
        headers,
      };
    }
    return {
      provider,
      protocol: "universal",
      model: model ? `${provider}:${model}` : rawModel,
      apiKey,
      maxTokens,
      temperature,
      headers,
    };
  }

  const resolvedModel = model || preset.defaultModel;
  const baseURL = firstNonEmpty(env, ["LLM_BASE_URL", ...(preset.baseUrlEnv ?? [])]) ?? preset.baseURL;
  const apiKey =
    firstNonEmpty(env, ["LLM_API_KEY", ...preset.apiKeyEnv]) ??
    (preset.keyOptional ? "not-needed" : undefined);

  return {
    provider,
    protocol: preset.protocol,
    model: resolvedModel,
    apiKey,
    baseURL,
    maxTokens,
    temperature,
    headers,
  };
}

/** Build an adaptive LangChain chat model from runtime configuration. */
export async function getTutorModel(): Promise<BaseChatModel> {
  const cfg = resolveLlmConfig(process.env);

  if (cfg.protocol === "anthropic") {
    if (!cfg.apiKey) {
      throw new Error(
        `Missing API key for provider "${cfg.provider}". Set LLM_API_KEY or ANTHROPIC_API_KEY in .env.`,
      );
    }
    return new ChatAnthropic({
      model: cfg.model,
      apiKey: cfg.apiKey,
      maxTokens: cfg.maxTokens,
      ...(cfg.temperature !== undefined ? { temperature: cfg.temperature } : {}),
      ...(cfg.baseURL || cfg.headers
        ? {
            anthropicApiUrl: cfg.baseURL,
            clientOptions: {
              ...(cfg.baseURL ? { baseURL: cfg.baseURL } : {}),
              ...(cfg.headers ? { defaultHeaders: cfg.headers } : {}),
            },
          }
        : {}),
    });
  }

  if (cfg.protocol === "openai") {
    if (!cfg.apiKey) {
      throw new Error(
        `Missing API key for provider "${cfg.provider}". Set LLM_API_KEY or the provider API key in .env.`,
      );
    }
    return new ChatOpenAI({
      model: cfg.model,
      apiKey: cfg.apiKey,
      maxTokens: cfg.maxTokens,
      ...(cfg.temperature !== undefined ? { temperature: cfg.temperature } : {}),
      ...(cfg.baseURL || cfg.headers
        ? {
            configuration: {
              ...(cfg.baseURL ? { baseURL: cfg.baseURL } : {}),
              ...(cfg.headers ? { defaultHeaders: cfg.headers } : {}),
            },
          }
        : {}),
    });
  }

  return initChatModel(cfg.model, {
    maxTokens: cfg.maxTokens,
    ...(cfg.temperature !== undefined ? { temperature: cfg.temperature } : {}),
  });
}

export type TutorMode =
  | "hint"
  | "explain_pattern"
  | "review"
  | "pick_next"
  | "chat";

export type TutorContext = {
  problem?: {
    title: string;
    difficulty: "E" | "M" | "H";
    pattern: string;
    url: string;
  } | null;
  language?: string;
  code?: string;
  judge?: {
    verdict: string;
    passed: number;
    total: number;
    mode?: "run" | "submit";
    failingTests: string[];
    tests?: {
      name: string;
      status: string;
      input?: string;
      expected?: string;
      got?: unknown;
      message?: string;
    }[];
  } | null;
  runResult?: {
    stdout: string;
    stderr: string;
    exitCode: number | null;
    timedOut: boolean;
  } | null;
};

const MODE_GUIDANCE: Record<TutorMode, string> = {
  hint: "The student asked for a HINT. Nudge them toward the right approach. Do NOT give the full solution unless they explicitly insist. Escalate detail only if they ask again.",
  explain_pattern:
    "The student asked you to EXPLAIN THE PATTERN. Name the underlying technique, describe the trigger that signals it, and connect it to related patterns they likely know.",
  review:
    "The student asked for a REVIEW of their current code. Cover: correctness, time/space complexity, and the specific failing test cases if any. End with one concrete improvement.",
  pick_next:
    "The student asked WHAT TO WORK ON NEXT. Recommend a direction based on the current problem and pattern.",
  chat: "Answer the student's question as a focused coding-interview tutor.",
};

const DIFF: Record<string, string> = { E: "Easy", M: "Medium", H: "Hard" };

/**
 * Format the student's latest editor code and latest Run/Submit result so it
 * can be attached directly to the latest user turn (preventing multi-turn drift
 * where the LLM keeps referencing outdated code from earlier messages).
 */
export function buildLatestContextBlock(ctx: TutorContext): string {
  const lines: string[] = [];

  if (ctx.code && ctx.code.trim()) {
    lines.push(
      `### Latest editor code (${ctx.language ?? "typescript"})`,
      "```" + (ctx.language ?? "typescript"),
      ctx.code.slice(0, 8000),
      "```",
    );
  }

  if (ctx.judge) {
    const label = ctx.judge.mode === "run" ? "Latest Run (sample tests)" : "Latest Submit (full suite)";
    lines.push(
      `### ${label}`,
      `Verdict: ${ctx.judge.verdict} (${ctx.judge.passed}/${ctx.judge.total} passed)`,
    );
    const failedDetails = (ctx.judge.tests ?? [])
      .filter((t) => t.status === "fail" || t.status === "error")
      .slice(0, 8);
    if (failedDetails.length > 0) {
      lines.push("Failing cases:");
      for (const t of failedDetails) {
        const parts = [t.name];
        if (t.input !== undefined) parts.push(`input=${t.input}`);
        if (t.expected !== undefined) parts.push(`expected=${t.expected}`);
        if (t.got !== undefined) parts.push(`got=${typeof t.got === "string" ? t.got : JSON.stringify(t.got)}`);
        if (t.message) parts.push(`msg=${t.message}`);
        lines.push(`- ${parts.join(" | ")}`);
      }
    } else if (ctx.judge.failingTests?.length) {
      lines.push(
        "Failing cases:",
        ...ctx.judge.failingTests.slice(0, 20).map((t) => `- ${t}`),
      );
    }
  } else if (ctx.runResult) {
    lines.push(
      `### Latest scratch Run`,
      `Exit code: ${ctx.runResult.exitCode ?? "null"}${ctx.runResult.timedOut ? " (TIMED OUT)" : ""}`,
    );
    if (ctx.runResult.stdout) lines.push(`stdout:\n${ctx.runResult.stdout.slice(0, 1500)}`);
    if (ctx.runResult.stderr) lines.push(`stderr:\n${ctx.runResult.stderr.slice(0, 1500)}`);
  }

  return lines.join("\n");
}

export function buildSystemPrompt(mode: TutorMode, ctx: TutorContext): string {
  const lines: string[] = [
    "You are an adaptive coding-interview tutor embedded in a DSA interview trainer.",
    "Be concise and Socratic. Prefer leading the student to insight over dumping answers.",
    "Format code in fenced blocks. Keep responses tight — this is a side panel.",
    "IMPORTANT: Always base your response on the student's LATEST editor code and latest Run/Submit result attached to their most recent message. If earlier turns discussed older code that has since been edited, treat the latest editor code as the single source of truth.",
    "",
    MODE_GUIDANCE[mode],
  ];

  if (ctx.problem) {
    lines.push(
      "",
      "## Current problem",
      `Title: ${ctx.problem.title}`,
      `Difficulty: ${DIFF[ctx.problem.difficulty] ?? ctx.problem.difficulty}`,
      `Pattern: ${ctx.problem.pattern}`,
      `Link: ${ctx.problem.url}`,
    );
  }

  return lines.join("\n");
}

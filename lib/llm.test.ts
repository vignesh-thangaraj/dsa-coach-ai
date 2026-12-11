import { describe, it, expect } from "bun:test";
import { resolveLlmConfig } from "./llm";

describe("resolveLlmConfig", () => {
  it("supports legacy TUTOR_MODEL with OpenAI-compatible base URL (e.g. Nebius)", () => {
    const cfg = resolveLlmConfig({
      TUTOR_MODEL: "openai:meta-llama/Llama-3.3-70B-Instruct",
      OPENAI_API_KEY: "nb-key",
      OPENAI_BASE_URL: "https://api.tokenfactory.nebius.com/v1/",
    });
    expect(cfg.provider).toBe("openai");
    expect(cfg.protocol).toBe("openai");
    expect(cfg.model).toBe("meta-llama/Llama-3.3-70B-Instruct");
    expect(cfg.apiKey).toBe("nb-key");
    expect(cfg.baseURL).toBe("https://api.tokenfactory.nebius.com/v1/");
  });

  it("supports Anthropic with optional custom base URL", () => {
    const cfg = resolveLlmConfig({
      LLM_PROVIDER: "anthropic",
      LLM_MODEL: "claude-sonnet-4-5",
      ANTHROPIC_API_KEY: "sk-ant-123",
      ANTHROPIC_BASE_URL: "https://proxy.example.com",
    });
    expect(cfg.protocol).toBe("anthropic");
    expect(cfg.model).toBe("claude-sonnet-4-5");
    expect(cfg.apiKey).toBe("sk-ant-123");
    expect(cfg.baseURL).toBe("https://proxy.example.com");
  });

  it("maps Gemini preset to Google's OpenAI-compatible endpoint", () => {
    const cfg = resolveLlmConfig({
      TUTOR_MODEL: "gemini:gemini-2.5-flash",
      GEMINI_API_KEY: "gem-key",
    });
    expect(cfg.provider).toBe("gemini");
    expect(cfg.protocol).toBe("openai");
    expect(cfg.model).toBe("gemini-2.5-flash");
    expect(cfg.apiKey).toBe("gem-key");
    expect(cfg.baseURL).toBe("https://generativelanguage.googleapis.com/v1beta/openai/");
  });

  it("preserves model tags containing colons for Ollama without requiring an API key", () => {
    const cfg = resolveLlmConfig({
      TUTOR_MODEL: "ollama:qwen2.5-coder:14b",
    });
    expect(cfg.provider).toBe("ollama");
    expect(cfg.protocol).toBe("openai");
    expect(cfg.model).toBe("qwen2.5-coder:14b");
    expect(cfg.baseURL).toBe("http://localhost:11434/v1");
    expect(cfg.apiKey).toBe("not-needed");
  });

  it("supports universal LLM_* variables for any OpenAI-compatible provider", () => {
    const cfg = resolveLlmConfig({
      LLM_MODEL: "deepseek/deepseek-r1",
      LLM_API_KEY: "or-key",
      LLM_BASE_URL: "https://openrouter.ai/api/v1",
      LLM_MAX_TOKENS: "4096",
      LLM_TEMPERATURE: "0.2",
      LLM_HEADERS: '{"HTTP-Referer":"https://example.com","X-Title":"Trainer"}',
    });
    expect(cfg.protocol).toBe("openai");
    expect(cfg.model).toBe("deepseek/deepseek-r1");
    expect(cfg.apiKey).toBe("or-key");
    expect(cfg.baseURL).toBe("https://openrouter.ai/api/v1");
    expect(cfg.maxTokens).toBe(4096);
    expect(cfg.temperature).toBe(0.2);
    expect(cfg.headers).toEqual({
      "HTTP-Referer": "https://example.com",
      "X-Title": "Trainer",
    });
  });

  it("auto-detects provider from whichever provider key is set", () => {
    const cfg = resolveLlmConfig({
      GROQ_API_KEY: "gsk-test",
    });
    expect(cfg.provider).toBe("groq");
    expect(cfg.protocol).toBe("openai");
    expect(cfg.model).toBe("llama-3.3-70b-versatile");
    expect(cfg.apiKey).toBe("gsk-test");
    expect(cfg.baseURL).toBe("https://api.groq.com/openai/v1");
  });
});

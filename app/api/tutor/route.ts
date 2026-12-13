import { prisma } from "@/lib/db";
import {
  getTutorModel,
  buildSystemPrompt,
  buildLatestContextBlock,
  type TutorMode,
  type TutorContext,
} from "@/lib/llm";
import {
  AIMessage,
  HumanMessage,
  SystemMessage,
} from "@langchain/core/messages";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

type Turn = { role: "user" | "assistant"; content: string };

export async function POST(req: Request) {
  const body = await req.json().catch(() => null);
  if (
    !body ||
    !Array.isArray(body.conversation) ||
    body.conversation.length === 0
  ) {
    return Response.json({ error: "Missing 'conversation'." }, { status: 400 });
  }

  const mode: TutorMode = body.mode ?? "chat";
  const conversation: Turn[] = body.conversation;
  const lastUser = [...conversation].reverse().find((t) => t.role === "user");

  const ctx: TutorContext = {
    problem: body.problem ?? null,
    language: body.language,
    code: body.code,
    judge: body.judgeResult ?? null,
    runResult: body.runResult ?? null,
  };
  const system = buildSystemPrompt(mode, ctx);
  const latestContext = buildLatestContextBlock(ctx);

  // Find the index of the latest user turn so we attach the fresh editor code
  // and latest Run/Submit output right where the model reads the current question.
  let lastUserIdx = -1;
  for (let i = conversation.length - 1; i >= 0; i--) {
    if (conversation[i].role === "user") {
      lastUserIdx = i;
      break;
    }
  }

  const encoder = new TextEncoder();
  let full = "";

  const stream = new ReadableStream<Uint8Array>({
    async start(controller) {
      try {
        const model = await getTutorModel();
        const messageStream = await model.stream([
          new SystemMessage(system),
          ...conversation.map((t, i) => {
            if (t.role !== "user") return new AIMessage(t.content);
            if (i === lastUserIdx && latestContext) {
              return new HumanMessage(
                `${t.content}\n\n---\n[Current workspace snapshot — use this as the latest code]\n${latestContext}`,
              );
            }
            return new HumanMessage(t.content);
          }),
        ]);

        for await (const chunk of messageStream) {
          const text =
            typeof chunk.content === "string"
              ? chunk.content
              : chunk.content
                  .filter((part) => part.type === "text")
                  .map((part) => part.text)
                  .join("");
          if (text) {
            full += text;
            controller.enqueue(encoder.encode(text));
          }
        }
      } catch (err) {
        const msg = err instanceof Error ? err.message : "unknown error";
        const note = `\n\n[tutor error: ${msg}\nCheck your LLM_* / TUTOR_MODEL settings and API key in .env, then restart the app.]`;
        full += note;
        controller.enqueue(encoder.encode(note));
      } finally {
        controller.close();
        // Persist both sides (best-effort).
        try {
          if (lastUser) {
            await prisma.chatMessage.create({
              data: {
                problemId: body.problemId ?? null,
                role: "user",
                content: lastUser.content,
                mode,
              },
            });
          }
          if (full.trim() && !full.trimStart().startsWith("[tutor error:")) {
            await prisma.chatMessage.create({
              data: {
                problemId: body.problemId ?? null,
                role: "assistant",
                content: full,
                mode,
              },
            });
          }
        } catch {
          /* persistence is non-critical */
        }
      }
    },
  });

  return new Response(stream, {
    headers: {
      "content-type": "text/plain; charset=utf-8",
      "cache-control": "no-store",
    },
  });
}

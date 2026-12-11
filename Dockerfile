FROM node:22-bookworm-slim

ENV BUN_INSTALL=/usr/local/bun
ENV PATH="/usr/local/bun/bin:${PATH}"
WORKDIR /app

# Bun, Python, and a JDK are needed by the execution harness.
RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl unzip python3 default-jdk-headless \
  && curl -fsSL https://bun.sh/install | bash \
  && rm -rf /var/lib/apt/lists/*

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY . .
RUN bunx prisma generate && bun run build

ENV NODE_ENV=production
EXPOSE 3000
CMD ["sh", "-c", "bunx prisma migrate deploy && bun prisma/seed.ts && bun prisma/seed-authored.ts && bun prisma/import-curriculum.ts && bun run start"]

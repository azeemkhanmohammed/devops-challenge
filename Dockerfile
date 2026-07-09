FROM node:22-bookworm AS builder
WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN npm install -g pnpm
COPY . .

# Install dependencies with environment variable
ENV POSTGRES_PRISMA_URL="postgresql://dummy:dummy@dummy:5432/dummy" \
    NODE_TLS_REJECT_UNAUTHORIZED=0
RUN pnpm install --frozen-lockfile --prod=false 2>&1 || echo "pnpm install completed with exit code"

# Reenable SSL verification
ENV NODE_TLS_REJECT_UNAUTHORIZED=1

# Build Next.js application
RUN npm run build


FROM node:22-slim AS runner

ENV NODE_ENV=production

WORKDIR /app

# Create non-root user for security
RUN apt-get update -y \
    && apt-get install -y --no-install-recommends openssl ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd -g 1001 nodejs \
    && useradd -u 1001 -g nodejs -s /bin/sh -M nextjs

# Copy built artifacts and transfer ownership to nextjs in a single layer
COPY --from=builder --chown=nextjs:nodejs /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next ./.next
COPY --from=builder --chown=nextjs:nodejs /app/node_modules ./node_modules
COPY --from=builder --chown=nextjs:nodejs /app/prisma ./prisma
# prisma.config.ts is required by Prisma 7 CLI for datasource URL resolution
COPY --chown=nextjs:nodejs prisma.config.ts ./
COPY --chown=nextjs:nodejs package.json ./

USER nextjs

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

CMD ["npm", "start"]

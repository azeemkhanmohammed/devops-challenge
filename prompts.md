# Prompts Used — MoonPay DevOps Challenge

These are the comprehensive prompts that drove the troubleshooting while bringing the app up and running.

---



## Debug — migration command not found

> The `prisma-migrate` initContainer is failing with `pnpm: not found`. The migration command in the Helm chart is `pnpm exec prisma migrate deploy`. How do I fix this without adding pnpm to the runner image?

---

## Debug — app hangs on every HTTP request

> The app pods are Running and Ready but every curl request to `http://localhost:3000` hangs indefinitely with no response or error. The postgres pod is also Running. How do I diagnose and fix this?

---

## Debug — Prisma binary incompatible (Alpine vs Debian)

> The `prisma-migrate` initContainer is crashing with a binary compatibility error. The builder stage uses `node:22-bookworm` but the runner uses `node:22-alpine`. What's wrong and how do I fix it without breaking the image size?



---

## Debug — OpenSSL not found in runner

> Prisma is failing to start in the runner container with an error about not finding OpenSSL. The runner is `node:22-slim`. How do I fix this?

---

##  Debug — Prisma config datasource URL missing

> The `prisma-migrate` initContainer is failing with: `Error: The datasource.url property is required in your Prisma config file when using prisma migrate deploy.` The env var `POSTGRES_PRISMA_URL` is set in the container. What's wrong?

---

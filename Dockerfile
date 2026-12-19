# tag, not a digest, so `docker compose build --pull` picks up node patches. 26 = active LTS, -slim = Debian trixie
FROM node:26-slim AS deps
WORKDIR /app
COPY package.json package-lock.json .npmrc ./
RUN npm ci --omit=dev

FROM node:26-slim AS base
WORKDIR /app
COPY --chown=node:node package.json package-lock.json ./
COPY --chown=node:node src ./src
RUN mkdir -p /app/data && chown node:node /app/data
USER node

FROM base AS prod
ENV NODE_ENV=production
COPY --from=deps --chown=node:node /app/node_modules ./node_modules
# exec so SIGTERM reaches node instead of the shell
CMD ["sh", "-c", "node src/db/migrate.js && exec node src/index.js"]

FROM base AS dev
ENV NODE_ENV=development
COPY --from=deps --chown=node:node /app/node_modules ./node_modules
CMD ["sh", "-c", "node src/db/migrate.js && exec node --watch src/index.js"]

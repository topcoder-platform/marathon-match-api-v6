# syntax=docker/dockerfile:1.7

ARG NODE_VERSION=26.13.1
ARG ALPINE_VERSION=3.24

FROM node:${NODE_VERSION}-alpine${ALPINE_VERSION} AS build

ARG PNPM_VERSION=11.15.1

RUN apk upgrade --no-cache \
    && apk add --no-cache bash

WORKDIR /app
COPY . .
RUN npm install --global pnpm@${PNPM_VERSION}
RUN pnpm install --frozen-lockfile
RUN pnpm run lint
RUN pnpm run build && pnpm test --runInBand && pnpm test:dependency-compat
RUN pnpm prune --prod
RUN node node_modules/prisma/build/index.js generate

FROM alpine:${ALPINE_VERSION} AS runtime

ARG NODE_VERSION
RUN apk upgrade --no-cache \
    && apk add --no-cache 'sqlite-libs>=3.54.1-r0' 'libcrypto3>=3.5.9-r1' 'libssl3>=3.5.9-r1' bash maven 'openjdk17-jdk>=17.0.21.1_p2-r0' 'nodejs-current~26.13.1' "zlib>=1.4-r0" \
    && test "$(node -p 'process.versions.node')" = "${NODE_VERSION}" \
    && addgroup -S app \
    && adduser -S -D -u 10001 -G app app

ARG RESET_DB_ARG=false
ENV RESET_DB=$RESET_DB_ARG
ARG SEED_DATA_ARG=""
ENV SEED_DATA=$SEED_DATA_ARG
ENV PRISMA_CLI_BINARY_TARGETS=linux-musl-openssl-3.0.x
ENV NODE_ENV=production
ENV COMPILATION_TMP_DIR=/work/mm-compile
ENV MAVEN_OPTS="-Dmaven.repo.local=/work/.m2/repository"

# ECS initializes the matching /work volume from this image, including ownership.
# Compilation workspaces, Maven's cache, and the TMPDIR/TMP/TEMP target
# (/work/tmp in ECS config) must exist and be writable by USER app; Prisma's
# startup migration resolves TMPDIR and exits if the directory is missing.
RUN mkdir -p /work/mm-compile /work/.m2/repository /work/tmp \
    && chown -R app:app /work
VOLUME ["/work"]

WORKDIR /app
COPY --chown=app:app --from=build /app/dist ./dist
COPY --chown=app:app --from=build /app/node_modules ./node_modules
COPY --chown=app:app --from=build /app/prisma ./prisma
COPY --chown=app:app --from=build /app/prisma.config.ts ./prisma.config.ts
COPY --chown=app:app --from=build /app/package.json ./package.json
COPY --chown=app:app --from=build /app/appStartUp.sh ./appStartUp.sh
COPY --chown=app:app --from=build /app/ecs-runner/boilerplate ./ecs-runner/boilerplate
RUN chmod +x appStartUp.sh
# Public RDS roots for verified PostgreSQL connections.
ADD --checksum=sha256:b1711d12bae51838581281e23b6cb97b1074016873b4dafc80ed14002462dd77 --chmod=0444 \
    https://truststore.pki.rds.amazonaws.com/us-east-1/us-east-1-bundle.pem /etc/ssl/certs/rds-us-east-1.pem

USER app
HEALTHCHECK --interval=30s --timeout=5s --start-period=120s --retries=3 \
  CMD ["node", "-e", "const r=require('node:http').get('http://127.0.0.1:3000/v6/marathon-match/health',r=>{r.resume();process.exit(r.statusCode>=200&&r.statusCode<300?0:1)});r.setTimeout(4000,()=>{r.destroy();process.exit(1)});r.on('error',()=>process.exit(1))"]
CMD ["./appStartUp.sh"]

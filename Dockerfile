FROM node:22-alpine AS builder

WORKDIR /app

RUN npm install -g pnpm@12.31.0

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile

COPY src ./src
COPY style ./style

RUN pnpm exec parcel build src/index.html --dist-dir dist --public-url /

FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*
COPY --from=builder /app/dist /usr/share/nginx/html

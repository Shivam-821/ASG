FROM oven/bun:latest

WORKDIR /app

COPY package.json ./package.json
COPY bun.lock ./bun.lock

RUN bun install

COPY . .

EXPOSE 4000

CMD ["bun", "bin.ts"]
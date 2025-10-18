# Development Dockerfile for Medusa
FROM node:20-alpine

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

RUN corepack enable

WORKDIR /server

COPY pnpm-lock.yaml package.json ./

RUN --mount=type=cache,target=/pnpm/store pnpm install --frozen-lockfile

COPY . .

# Expose the port Medusa runs on
EXPOSE 9000

# Start with migrations and then the development server
CMD ["./start.sh"]
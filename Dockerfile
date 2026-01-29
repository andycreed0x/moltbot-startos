# Moltbot for StartOS
# Based on the official Moltbot Dockerfile

FROM node:22-bookworm-slim

# Install system dependencies
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    tini \
    yq \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Bun (required for build scripts)
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/root/.bun/bin:${PATH}"

# Enable corepack for pnpm
RUN corepack enable

WORKDIR /app

# Clone and build Moltbot from source
# Using a specific version tag for reproducibility
ARG MOLTBOT_VERSION=latest
RUN git clone --depth 1 https://github.com/moltbot/moltbot.git . && \
    pnpm install --frozen-lockfile && \
    CLAWDBOT_A2UI_SKIP_MISSING=1 pnpm build && \
    pnpm ui:install && \
    pnpm ui:build

ENV NODE_ENV=production

# Add entrypoint script
COPY --chmod=755 docker_entrypoint.sh /usr/local/bin/docker_entrypoint.sh

# Create data directories
RUN mkdir -p /root/data/.clawdbot /root/data/clawd

# Expose the gateway port
EXPOSE 18789

# Use tini as init system
ENTRYPOINT ["/usr/bin/tini", "--"]

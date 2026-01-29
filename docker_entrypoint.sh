#!/bin/sh
set -e

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    🦞 Moltbot for StartOS                    ║"
echo "║               Personal AI Assistant - Starting...            ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Get host IP for TOR proxy
export HOST_IP=$(ip -4 route list match 0/0 | awk '{print $3}')

# Data directories (persisted)
CLAWDBOT_HOME="/root/data/.clawdbot"
WORKSPACE="/root/data/clawd"

# Create symlinks so Moltbot finds its config in the expected locations
mkdir -p /root/.clawdbot
mkdir -p /root/clawd

# Link the persisted directories
if [ -d "$CLAWDBOT_HOME" ]; then
    rm -rf /root/.clawdbot
    ln -sf "$CLAWDBOT_HOME" /root/.clawdbot
fi

if [ -d "$WORKSPACE" ]; then
    rm -rf /root/clawd
    ln -sf "$WORKSPACE" /root/clawd
fi

# Initialize config if it doesn't exist
CONFIG_FILE="$CLAWDBOT_HOME/moltbot.json"
if [ ! -f "$CONFIG_FILE" ]; then
    echo "[Moltbot] Creating initial configuration..."
    mkdir -p "$CLAWDBOT_HOME"
    
    # Read settings from Start9 config if available
    if [ -f /root/data/start9/config.yaml ]; then
        ANTHROPIC_KEY=$(yq e '.anthropic-api-key // ""' /root/data/start9/config.yaml)
        OPENAI_KEY=$(yq e '.openai-api-key // ""' /root/data/start9/config.yaml)
        DEFAULT_MODEL=$(yq e '.default-model // "anthropic/claude-sonnet-4-20250514"' /root/data/start9/config.yaml)
        GATEWAY_TOKEN=$(yq e '.gateway-token // ""' /root/data/start9/config.yaml)
    fi
    
    # Generate gateway token if not provided
    if [ -z "$GATEWAY_TOKEN" ]; then
        GATEWAY_TOKEN=$(head -c 32 /dev/urandom | base64 | tr -d '/+=' | head -c 32)
        echo "[Moltbot] Generated gateway token: $GATEWAY_TOKEN"
    fi
    
    # Create base config
    cat > "$CONFIG_FILE" << EOF
{
  "gateway": {
    "bind": "0.0.0.0",
    "port": 18789,
    "auth": {
      "token": "$GATEWAY_TOKEN"
    }
  },
  "agent": {
    "model": "$DEFAULT_MODEL"
  }
}
EOF
    
    echo "[Moltbot] Initial configuration created."
fi

# Update config with Start9 settings if they changed
if [ -f /root/data/start9/config.yaml ]; then
    echo "[Moltbot] Applying Start9 configuration..."
    
    # Read current values
    ANTHROPIC_KEY=$(yq e '.anthropic-api-key // ""' /root/data/start9/config.yaml)
    OPENAI_KEY=$(yq e '.openai-api-key // ""' /root/data/start9/config.yaml)
    DEFAULT_MODEL=$(yq e '.default-model // ""' /root/data/start9/config.yaml)
    TELEGRAM_TOKEN=$(yq e '.telegram-bot-token // ""' /root/data/start9/config.yaml)
    
    # Apply to environment (Moltbot reads these)
    if [ -n "$ANTHROPIC_KEY" ] && [ "$ANTHROPIC_KEY" != "null" ]; then
        export ANTHROPIC_API_KEY="$ANTHROPIC_KEY"
    fi
    
    if [ -n "$OPENAI_KEY" ] && [ "$OPENAI_KEY" != "null" ]; then
        export OPENAI_API_KEY="$OPENAI_KEY"
    fi
    
    if [ -n "$TELEGRAM_TOKEN" ] && [ "$TELEGRAM_TOKEN" != "null" ]; then
        export TELEGRAM_BOT_TOKEN="$TELEGRAM_TOKEN"
    fi
fi

# Initialize workspace if empty
if [ ! -f "$WORKSPACE/AGENTS.md" ]; then
    echo "[Moltbot] Initializing workspace..."
    mkdir -p "$WORKSPACE"
    
    # Create minimal AGENTS.md
    cat > "$WORKSPACE/AGENTS.md" << 'EOF'
# AGENTS.md - Your Workspace

Welcome to your Moltbot workspace on StartOS!

## Getting Started

1. Configure your API keys in the Start9 config
2. Set up your channels (Telegram, WhatsApp, etc.)
3. Start chatting with your AI assistant

## Memory

- `memory/YYYY-MM-DD.md` — daily logs
- `MEMORY.md` — long-term memory

## Skills

Add skills to `skills/` to extend your assistant's capabilities.
EOF
    
    echo "[Moltbot] Workspace initialized."
fi

# Write stats for Start9 UI
echo "version: 2" > /root/data/start9/stats.yaml
echo "data:" >> /root/data/start9/stats.yaml

# Add gateway token to stats (for user reference)
GATEWAY_TOKEN=$(cat "$CONFIG_FILE" | yq e '.gateway.auth.token // ""' -)
if [ -n "$GATEWAY_TOKEN" ]; then
    echo "  Gateway Token:" >> /root/data/start9/stats.yaml
    echo "    value: \"$GATEWAY_TOKEN\"" >> /root/data/start9/stats.yaml
    echo "    type: string" >> /root/data/start9/stats.yaml
    echo "    description: Token for authenticating with the Gateway API" >> /root/data/start9/stats.yaml
    echo "    copyable: true" >> /root/data/start9/stats.yaml
    echo "    qr: false" >> /root/data/start9/stats.yaml
    echo "    masked: true" >> /root/data/start9/stats.yaml
fi

echo ""
echo "[Moltbot] Starting Gateway on port 18789..."
echo ""

# Start Moltbot Gateway
cd /app
exec node dist/index.js gateway --bind 0.0.0.0 --port 18789

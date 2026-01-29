# Moltbot Instructions

Welcome to **Moltbot** — your personal AI assistant running on StartOS! 🦞

## Getting Started

### 1. Configure API Keys

Go to **Config** in the Moltbot service page and enter your API keys:

- **Anthropic API Key** (recommended): Get one at [console.anthropic.com](https://console.anthropic.com)
- **OpenAI API Key** (optional): Get one at [platform.openai.com](https://platform.openai.com)

### 2. Access the Web UI

Click **Launch UI** to open the Moltbot Control UI. Here you can:

- Chat directly via **WebChat**
- Monitor sessions and usage
- Configure settings
- View logs

### 3. Connect Messaging Channels (Optional)

Moltbot can connect to your messaging apps:

- **Telegram**: Add your bot token in Config
- **WhatsApp**: Requires additional setup (see docs)
- **Discord, Slack, Signal**: See [docs.molt.bot/channels](https://docs.molt.bot/channels)

## Authentication

The Gateway requires a token for API access. Find your token in **Properties** on the service page.

When accessing the Web UI, paste this token in Settings.

## Features

- **Multi-channel inbox**: Answer from WhatsApp, Telegram, Slack, Discord, etc.
- **Skills system**: Extend your assistant with custom skills
- **Cron jobs**: Schedule recurring tasks
- **Webhooks**: Integrate with external services
- **Voice support**: With ElevenLabs TTS (optional)

## Data & Backups

All your data is stored in the Moltbot volume:
- `~/.clawdbot/` — Configuration and sessions
- `~/clawd/` — Workspace (AGENTS.md, memory, skills)

Use the **Create Backup** feature in StartOS to back up your data.

## Support

- **Docs**: [docs.molt.bot](https://docs.molt.bot)
- **Discord**: [discord.gg/clawd](https://discord.gg/clawd)
- **GitHub**: [github.com/moltbot/moltbot](https://github.com/moltbot/moltbot)

---

*Moltbot — The lobster way. 🦞*

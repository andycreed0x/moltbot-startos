# Moltbot for StartOS

[![Start9](https://img.shields.io/badge/Start9-Compatible-orange)](https://start9.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

This repository packages [Moltbot](https://github.com/moltbot/moltbot) for [StartOS](https://start9.com).

**Moltbot** is a personal AI assistant you run on your own devices. It answers you on the channels you already use (WhatsApp, Telegram, Slack, Discord, and more).

## Features

- 🦞 **Multi-channel inbox** — Connect WhatsApp, Telegram, Slack, Discord, Signal, and more
- 🌐 **Web UI** — Control panel and WebChat interface
- 🛠️ **Skills system** — Extend with custom capabilities
- 🔒 **Self-hosted** — Your data stays on your server
- 🧠 **Multiple AI providers** — Anthropic (Claude), OpenAI, and more

## Requirements

- StartOS 0.3.5 or later
- At least one AI API key (Anthropic recommended)

## Building

### Prerequisites

1. Install the [Start9 SDK](https://docs.start9.com/0.3.5.x/developer-docs/packaging.html#development-environment)
2. Install Docker with buildx support
3. Install Deno

### Build Commands

```bash
# Prepare build environment (Debian/Ubuntu)
./prepare.sh

# Build for all architectures
make

# Build for ARM64 only (Raspberry Pi, etc.)
make arm

# Build for x86_64 only
make x86

# Install to your StartOS server
make install
```

## Configuration

After installation, configure Moltbot in the StartOS UI:

1. **Anthropic API Key** — Required for Claude models
2. **OpenAI API Key** — Optional, for OpenAI models
3. **Default Model** — Choose your preferred AI model
4. **Telegram Bot Token** — Optional, to enable Telegram

## Documentation

- [Moltbot Docs](https://docs.molt.bot)
- [StartOS Packaging Docs](https://docs.start9.com/0.3.5.x/developer-docs/packaging.html)

## Support

- **Discord**: [discord.gg/clawd](https://discord.gg/clawd)
- **GitHub Issues**: [moltbot/moltbot](https://github.com/moltbot/moltbot/issues)

## License

MIT License — see [LICENSE](LICENSE)

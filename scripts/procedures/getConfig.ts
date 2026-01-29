import { types as T, compat } from "../deps.ts";

// Configuration specification for Moltbot
export const getConfig: T.ExpectedExports.getConfig = compat.getConfig({
  "anthropic-api-key": {
    type: "string",
    name: "Anthropic API Key",
    description:
      "Your Anthropic API key for Claude models. Get one at console.anthropic.com",
    nullable: true,
    masked: true,
    copyable: true,
  },
  "openai-api-key": {
    type: "string",
    name: "OpenAI API Key",
    description:
      "Your OpenAI API key (optional). Get one at platform.openai.com",
    nullable: true,
    masked: true,
    copyable: true,
  },
  "default-model": {
    type: "string",
    name: "Default Model",
    description: "The default AI model to use",
    default: "anthropic/claude-sonnet-4-20250514",
    nullable: false,
  },
  "gateway-token": {
    type: "string",
    name: "Gateway Token",
    description:
      "Token for authenticating with the Gateway API. Leave empty to auto-generate.",
    nullable: true,
    masked: true,
    copyable: true,
  },
  "telegram-bot-token": {
    type: "string",
    name: "Telegram Bot Token",
    description:
      "Your Telegram bot token (optional). Get one from @BotFather on Telegram.",
    nullable: true,
    masked: true,
    copyable: true,
  },
});

export const setConfig: T.ExpectedExports.setConfig = async (
  effects,
  config
) => {
  // Validate the config
  const errors: string[] = [];

  // Check if at least one API key is provided
  const anthropicKey = config["anthropic-api-key"];
  const openaiKey = config["openai-api-key"];

  if (!anthropicKey && !openaiKey) {
    errors.push(
      "At least one API key (Anthropic or OpenAI) is required for the assistant to work."
    );
  }

  // Validate model format
  const model = config["default-model"];
  if (model && !model.includes("/")) {
    errors.push(
      'Model should be in format "provider/model-name" (e.g., "anthropic/claude-sonnet-4-20250514")'
    );
  }

  if (errors.length > 0) {
    return {
      error: errors.join("\n"),
    };
  }

  return { error: null };
};

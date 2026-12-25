# AI Pipeline

Sprout uses a lightweight, protocol-oriented prompt-chaining layer inside `Sprout/AI/` inspired by LangChain concepts.

## Components

- `LangChainCore.swift` — defines `LLMProvider`, `AIError`, `promptTemplate`, the `ChatModel` protocol, and `jsonOutputParser` for typed decoding.
- `OpenAIService.swift` — concrete `ChatModel` implementation targeting OpenAI's Chat Completions API (`gpt-4o-mini`).
- `EnvLoader.swift` — resolves API keys (`GEMINI_API_KEY`, `GOOGLE_API_KEY`, `OPEN_API_KEY`) from environment configuration.

## Provider Switching

New LLM providers (such as Gemini) conform to the `ChatModel` protocol so UI views and `SproutStore` remain decoupled from vendor-specific HTTP payloads.

## Error Handling

All parsing, network, and configuration failures map cleanly to `AIError` cases so the UI can surface user-friendly messages and retry prompts.

## Prompt & Output Guidelines

- Keep system prompts concise and grounded in Indian kitchen terminology (Hinglish aliases, regional staples, common pack sizes).
- Always request strict JSON matching a `Codable` schema when parsing grocery lists.
- Validate decoded quantities and categories before mutating local SwiftData models.

## Resilience & Rate Limits

- Debounce user-triggered AI actions to avoid duplicate API requests.
- Consider exponential backoff for transient HTTP `429` or `5xx` responses.

## Environment Keys

- `OPEN_API_KEY` — used by `OpenAIService`.
- `GEMINI_API_KEY` / `GOOGLE_API_KEY` — reserved for upcoming Gemini provider integration.

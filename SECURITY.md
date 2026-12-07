# Security Policy

## API Keys & Secrets

- Never commit real API keys, Firebase service credentials, or `.env` files to Git.
- Use `env.example` as the template for local environment variables (`GEMINI_API_KEY`, `GOOGLE_API_KEY`, `OPEN_API_KEY`).
- Rotate any key immediately if it is accidentally exposed in logs or commits.

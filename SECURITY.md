# Security Policy

## API Keys & Secrets

- Never commit real API keys, Firebase service credentials, or `.env` files to Git.
- Use `env.example` as the template for local environment variables (`GEMINI_API_KEY`, `GOOGLE_API_KEY`, `OPEN_API_KEY`).
- Rotate any key immediately if it is accidentally exposed in logs or commits.

## Firebase & Sync Security

- Require authenticated requests for all user-owned pantry and profile documents.
- Scope Firestore reads and writes to the requesting user's UID or household membership list.
- Avoid storing sensitive credentials inside client-side SwiftData caches.

### Backend API / service

- The API contract (OpenAPI/proto/GraphQL schema) is the source of truth; regenerate clients after changing it.
- Local dependencies (DB, queues) start with `docker compose up -d`; tests use throwaway databases.
- Every schema migration is reversible and ships in its own commit; never edit an applied migration.
- Expose `/healthz`; log structured JSON; never log secrets or tokens.

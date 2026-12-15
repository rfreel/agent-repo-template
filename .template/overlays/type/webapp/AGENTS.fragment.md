### Web app

- Dev server: `pnpm dev`. End-to-end tests are slower and live outside `check`: `mise run e2e`.
- After UI changes, load the page in a browser (or Playwright) and look at it before reporting done.
- Server-only code and secrets never ship in client bundles; read env vars only in server modules.

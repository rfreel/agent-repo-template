### TypeScript

- Package manager is pnpm only (`pnpm add -D pkg`); never npm/yarn, never edit `pnpm-lock.yaml`.
- One test: `pnpm vitest run tests/index.test.ts -t "name"`.
- ESM with `module: nodenext`: relative imports end in `.js` even in `.ts` files.
- Lint+format: Biome (`biome.json`). Types: `tsc --noEmit` (TypeScript 7).

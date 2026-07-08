# Tree Architect (treeLover_fa)

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template?template=https://github.com/LITAjm/treeLover_fa)

A visual folder-structure builder with a Fallout/CRT terminal aesthetic. Build directory trees in your browser (or in a terminal UI), then export them as an ASCII tree, `mkdir`/`touch` commands, JSON, or a bash reorganization script. An optional AI assistant can modify trees from natural-language prompts.

Two independent UIs ship in this repo:

1. **Web app** — Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS v4, shadcn/ui, Zustand.
2. **Terminal UI** — Go with Bubble Tea + Lip Gloss, in `tui/`.

---

## Quick Start

### Web app

```bash
# 1. Install dependencies (uses Bun)
bun install

# 2. Copy env template and (optionally) add your DeepSeek key
cp .env.example .env.local

# 3. Push the (unused) Prisma schema so the client generates cleanly
bun run db:push

# 4. Start the dev server on http://localhost:3000
bun run dev
```

### Terminal UI

```bash
cd tui
go run .
```

---

## Features

- Build folder/file trees with drag-and-drop, keyboard shortcuts, undo/redo (50 steps).
- Import an existing directory:
  - **Browser** — "SELECT FOLDER" uses the File System Access API (Chrome/Edge).
  - **CLI** — `bun run scripts/scan-dir.ts /path/to/folder` prints JSON to paste into the IMPORT box.
- Export formats: ASCII **tree**, **mkdir** commands, **JSON**.
- **Script** button downloads a safe bash reorganization script (dry-run preview, confirmation prompt, missing-file guards, cleanup).
- Project templates: Next.js App, Python Project, React Library, Go Service, Generic Project, and more.

---

## AI Features (optional — bring your own key)

The tree builder, import, and export work with **no API key**. The AI buttons additionally require a [DeepSeek](https://platform.deepseek.com) key:

```bash
# in .env.local
DEEPSEEK_API_KEY=sk-your-own-key-here
```

Endpoints (all use `deepseek-chat` via `fetch`, no SDK):

- `POST /api/ai` — single-agent tree edit from a prompt.
- `POST /api/orchestrate` — 3 parallel agents (analyzer, architect, verifier).
- `POST /api/generate-script` — turn a tree into a bash reorganization script.

Without a key, these return a clear "not configured" error and the UI simply disables the AI actions.

---

## Commands

| Command | Purpose |
|---------|---------|
| `bun install` | Install web dependencies |
| `bun run dev` | Dev server on port 3000 |
| `bun run build` | Standalone production build |
| `bun run start` | Run the production server |
| `bun run lint` | ESLint |
| `bun run db:push` | Push Prisma schema to SQLite |
| `bun run scripts/scan-dir.ts <path>` | Scan a directory to tree JSON |
| `cd tui && go run .` | Run the terminal UI |
| `cd tui && go test ./...` | Run TUI tests |

**Runtime:** Bun for the web app, Go for the TUI.

---

## Deploy

### Railway (one click)

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template?template=https://github.com/LITAjm/treeLover_fa)

Uses the included `Dockerfile` and `railway.json`. Optionally set `DEEPSEEK_API_KEY` in the service variables to enable the AI features.

### Docker

```bash
docker build -t treelover .
docker run -p 3000:3000 -e DEEPSEEK_API_KEY=sk-... treelover
```

---

## Notes

- Prisma + SQLite are scaffolded but **not used** by the app — there is no tree persistence; state is in-memory (Zustand).
- Tree node IDs are session-local (a counter that resets on reload).
- `.env.local` is gitignored. Never commit your API key.

## License

MIT — see [LICENSE](./LICENSE).

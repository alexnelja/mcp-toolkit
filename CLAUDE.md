# mcp-toolkit

One FastMCP server (`server.py`, 14 tools) that repackages third-party content for Claude clients: UI/UX Pro Max design data, the Claude Command Suite commands and agents, and Superpowers skills.

Status, 8 December 2026: archived. No further work is planned. This file exists so the project can be resumed safely.

## Read first

- `README.md` (Status and its caution), `BUGS.md`, `ROADMAP.md`.

## Where the work sits

- `main`: 4 commits, 27 March to 14 April 2026.
- `overnight/mcp-toolkit-docs-20260518`: 1 commit ahead, 18 May 2026, unmerged. Per-tool reference pages under `docs/tools/` and a README section pointing to them.

## Rules that do not bend

- Do not run `start.sh` as it stands, and do not expose the server beyond stdio until the two items below are fixed.
  1. `start.sh` publishes the server through a Cloudflare quick tunnel with no authentication, and binds it to `0.0.0.0` even with `--no-tunnel`.
  2. `get_skill_file`, `get_command` and `get_agent` build a file path from caller input without confining it to the content folder. The check in `get_skill_file` compares paths without resolving them, so `..` segments pass.
- The content under `agents/`, `commands/`, `skills/` and `uiux_data/` belongs to its original authors. Keep the licence and attribution files that came with it (`skills/*/LICENSE.txt`, `agents/external/wshobson/ATTRIBUTION.md`). The repository has no licence of its own.
- No tests exist. Add them before changing tool behaviour.

## Gotchas

- `start.sh` hard-codes a Python 3.11 framework path that exists on one machine only, kills whatever is listening on port 8100, and reads the tunnel URL after a fixed 8-second sleep, so a slow start prints an empty URL.
- `server.py` builds the `SUPERPOWERS` set at import time and fails to import if `skills/` is missing.
- `server.py` patches `sys.path` and `core.DATA_DIR` so that `uiux_scripts/` finds `uiux_data/` from any working directory. Keep that when moving files.
- The directory walks for commands, agents and skills run on every tool call; nothing is cached.
- The bundled content is a snapshot from 27 March 2026 and has not been updated since. The upstream projects have moved on.

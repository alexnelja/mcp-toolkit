# `list_agents`

**Group:** Command Suite

## Purpose

List all available AI agent definitions. Optionally filter by a category keyword (matched against agent name). Useful for discovering which specialist agents are available before calling `get_agent`.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `category` | `str` | no | `""` (all) | Substring filter on agent name, e.g. `"development"`, `"security"`, `"svelte"`, `"business"`. Case-insensitive. |

## Output

- **No filter:** Markdown list of all agents with name and description excerpt.
- **With filter:** Markdown list of matched agents under the category heading.

Returns an error string if the category matches nothing, with a suggestion to call without arguments.

## Side Effects

None — reads `agents/**/*.md` on every call, skipping a hardcoded set of non-agent files (`README.md`, `ATTRIBUTION.md`, `WORKFLOW_EXAMPLES.md`, `TASK-STATUS-PROTOCOL.md`).

## Example Invocation

```json
{ "tool": "list_agents", "arguments": {} }
```

```json
{ "tool": "list_agents", "arguments": { "category": "svelte" } }
```

**Typical response (filtered):**
```
## Agents: svelte (3)

- **svelte-development** — Expert Svelte 5+ and SvelteKit developer...
- **svelte-testing** — Testing specialist for Svelte/SvelteKit...
- **svelte-storybook** — Storybook specialist for SvelteKit...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `No agents in '<category>'` | Category substring not found in any agent name | Try a broader keyword, or call without arguments to browse all agents |
| Agent description is empty or truncated | Agent `.md` has no `description:` frontmatter and no non-heading first line | Expected; description defaults to the first non-blank, non-heading line (≤150 chars) |

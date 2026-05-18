# `search_commands`

**Group:** Command Suite

## Purpose

Full-text search across all command Markdown files **and** all agent definitions by keyword. Useful for discovering commands or agents when you know the topic but not the exact namespace or name.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `query` | `str` | yes | — | Keyword or phrase, e.g. `"debug"`, `"security audit"`, `"deployment"`, `"test coverage"` |

## Output

Markdown string divided into two sections:
- **Commands (N):** up to 25 matching `/<namespace>:<name>` items with a one-line description excerpt.
- **Agents (N):** up to 25 matching agent names with their description field.

If no results are found, returns `"No results for '<query>'."`.

## Side Effects

None — performs a full directory walk and text search on every call. Can be slow if `commands/` or `agents/` are large.

## Example Invocation

```json
{
  "tool": "search_commands",
  "arguments": { "query": "security audit" }
}
```

**Typical response excerpt:**
```
## Search: 'security audit' — 4 matches

### Commands (2)
- `/security:security-audit` — Comprehensive security audit workflow...
- `/security:dependency-audit` — Scan dependencies for known CVEs...

### Agents (2)
- **security-auditor** — A senior application security auditor...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| No results for an obviously relevant term | Term is in a file but phrased differently | Try synonyms or shorter keywords; search is `str.lower()` substring match |
| Slow response | Large `commands/` tree | Expected; no caching is in place (see ROADMAP) |

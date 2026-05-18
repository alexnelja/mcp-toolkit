# `search_skills`

**Group:** Superpowers

## Purpose

Search all Superpowers skills by keyword. Searches skill names, descriptions, and full `SKILL.md` content. Results are ranked by mention count (most relevant first).

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `query` | `str` | yes | — | Keyword to search for, e.g. `"debug"`, `"test"`, `"review"`, `"plan"`, `"parallel"` |

## Output

Markdown list of matching skills ordered by match frequency:
```
## Skills matching '<query>' (N)

- **<skill-name>** (N mentions) — <description excerpt>
```

Returns `"No skills match '<query>'."` if nothing matches.

## Side Effects

None — reads all `SKILL.md` files from disk on each call.

## Example Invocation

```json
{
  "tool": "search_skills",
  "arguments": { "query": "test" }
}
```

**Typical response excerpt:**
```
## Skills matching 'test' (8)

- **test-driven-development** (42 mentions) — TDD workflow: write failing test first...
- **webapp-testing** (18 mentions) — End-to-end web application testing methodology
- **verification-before-completion** (11 mentions) — Verify all acceptance criteria...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| No results for a valid concept | Skill uses a different term | Try synonyms (e.g. `"tdd"` instead of `"test-driven"`) |
| Slow response | Reading all SKILL.md files on every call; no cache | Expected; see ROADMAP for planned caching |

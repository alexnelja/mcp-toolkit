# `list_skills`

**Group:** Superpowers

## Purpose

List all available Superpowers development skills. Each skill is a directory under `skills/` containing a `SKILL.md` file. Use this to discover skill names before calling `get_skill` or `search_skills`.

## Inputs

None.

## Output

Markdown list of all skills, one per line in the form `- **<name>** — <description>`. Ends with a total count.

## Side Effects

None — the `SUPERPOWERS` set is computed at server startup; `list_skills` iterates it and reads each `SKILL.md` description field.

## Example Invocation

```json
{ "tool": "list_skills", "arguments": {} }
```

**Typical response excerpt:**
```
## Superpowers Skills

- **brainstorming** — Structured ideation and requirements exploration
- **systematic-debugging** — Root cause analysis methodology
- **test-driven-development** — TDD workflow: failing test → implementation → green
...
**Total: 31 skills**
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| Empty list | `skills/` directory missing or no `SKILL.md` files found | Verify `skills/` exists adjacent to `server.py` and each skill folder contains `SKILL.md` |
| `FileNotFoundError` at server start | `SUPERPOWERS` set evaluated at import time with missing `skills/` | Deployment concern; ensure `skills/` is present before starting the server |

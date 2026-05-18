# `get_command`

**Group:** Command Suite

## Purpose

Retrieve the full Markdown content (prompt/instructions) of a specific slash command by name.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `command_name` | `str` | yes | — | Command identifier in `namespace:name` form, e.g. `"dev:code-review"`, `"test:write-tests"`, `"deploy:prepare-release"`. A leading `/` is stripped automatically. |

## Output

Markdown string: `## /<command-name>` heading followed by the raw file content of `commands/<namespace>/<name>.md`.

Returns an error string if the command is not found, with a suggestion to use `list_commands()` or `search_commands()`.

## Side Effects

None — read-only file access.

## Example Invocation

```json
{
  "tool": "get_command",
  "arguments": { "command_name": "dev:code-review" }
}
```

**Typical response:**
```
## /dev:code-review

# Code Review Skill
...
(full SKILL.md / command markdown content)
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Command 'xyz' not found` | Misspelled name or wrong namespace separator | Use `list_commands(namespace='dev')` to verify the exact slug, or `search_commands()` |
| Stale/wrong content | File was edited on disk after server start | The tool reads the file fresh on every call; content should always be current |

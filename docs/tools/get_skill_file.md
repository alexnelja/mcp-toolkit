# `get_skill_file`

**Group:** Superpowers

## Purpose

Read a named supporting file from within a skill's directory. Use this to access technique documents, checklists, templates, and other supplementary materials that aren't in the main `SKILL.md`. The list of available supporting files is shown at the bottom of `get_skill` output.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `skill_name` | `str` | yes | — | Skill directory name, e.g. `"systematic-debugging"` |
| `file_path` | `str` | yes | — | Relative path within the skill directory, e.g. `"root-cause-tracing.md"` |

## Output

Markdown string: `## <skill_name>/<file_path>` heading followed by the file content.

Returns an error string if the file doesn't exist or the path escapes the skill directory (path traversal is blocked by `is_relative_to` check).

## Side Effects

None — read-only.

## Security note

`file_path` is validated with `.is_relative_to(SKILLS_DIR / skill_name)` before reading, preventing path traversal attacks.

## Example Invocation

```json
{
  "tool": "get_skill_file",
  "arguments": {
    "skill_name": "systematic-debugging",
    "file_path": "root-cause-tracing.md"
  }
}
```

**Typical response:**
```
## systematic-debugging/root-cause-tracing.md

# Root Cause Tracing

## Step 1 — Reproduce reliably
...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `File 'xyz' not found in skill 'abc'` | Misspelled file path | Call `get_skill('abc')` to see the list of supporting files |
| Same error for a path like `../../server.py` | Path traversal blocked intentionally | This is correct security behavior |

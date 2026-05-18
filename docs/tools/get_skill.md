# `get_skill`

**Group:** Superpowers

## Purpose

Retrieve the full methodology and guidelines for a named development skill. Returns the complete `SKILL.md` content plus a list of supporting files (if any) available via `get_skill_file`.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `skill_name` | `str` | yes | — | Skill directory name, e.g. `"systematic-debugging"`, `"brainstorming"`, `"test-driven-development"` |

## Output

Markdown string:
- `## Skill: <skill_name>` heading
- `**Description:** <one-line>` (if frontmatter has one)
- Full `SKILL.md` content
- `### Supporting files: <file1>, <file2>` if additional `.md` files exist in the skill directory

Returns an error string if the skill is not found.

## Side Effects

None — read-only.

## Example Invocation

```json
{
  "tool": "get_skill",
  "arguments": { "skill_name": "systematic-debugging" }
}
```

**Typical response excerpt:**
```
## Skill: systematic-debugging
**Description:** Root cause analysis and systematic bug investigation methodology

---
name: systematic-debugging
...

# Systematic Debugging

## Philosophy
Bugs are symptoms. ...

---
### Supporting files: root-cause-tracing.md, debugging-checklist.md
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Skill 'xyz' not found` | Misspelled name or skill not installed | Use `list_skills()` to verify the exact name |

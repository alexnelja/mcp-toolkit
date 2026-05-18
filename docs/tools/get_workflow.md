# `get_workflow`

**Group:** Superpowers

## Purpose

Return a curated multi-skill workflow recipe for a common development scenario. Each workflow is a numbered sequence of skill invocations with a short rationale. Useful for orchestrating a complete development flow without having to manually discover which skills to chain.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `workflow` | `str` | yes | — | Workflow name. One of: `"feature"`, `"bugfix"`, `"refactor"`, `"review"` |

## Outputs

Markdown string with a numbered list of steps. Each step shows:
- Step description
- Skill name with a ✓/✗ availability indicator
- Skill description excerpt (if available)

Returns an error string listing valid workflows if an unknown value is passed.

## Side Effects

None — checks skill availability via `_skill_info()` but does not invoke any skill.

## Available Workflows

| Workflow | Steps | Use when |
|----------|-------|----------|
| `feature` | 6 | Building a new feature end-to-end |
| `bugfix` | 3 | Investigating and fixing a bug |
| `refactor` | 4 | Safely refactoring existing code |
| `review` | 3 | Requesting or processing a code review |

## Example Invocation

```json
{
  "tool": "get_workflow",
  "arguments": { "workflow": "bugfix" }
}
```

**Typical response:**
```
## Workflow: Bug Fix

**Step 1: Investigate root cause**
  Skill: `systematic-debugging` (✓)
  _Root cause analysis methodology..._

**Step 2: Write regression test, fix**
  Skill: `test-driven-development` (✓)
  _TDD workflow: failing test → implementation → green_

**Step 3: Verify fix**
  Skill: `verification-before-completion` (✓)
  _Verify all acceptance criteria before closing the task_
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Unknown workflow. Available: feature, bugfix, refactor, review` | Typo in workflow name | Use one of the four listed values exactly |
| Step shows `(✗)` | The referenced skill directory/`SKILL.md` is missing | Install the missing skill or ignore — the workflow description is still useful |

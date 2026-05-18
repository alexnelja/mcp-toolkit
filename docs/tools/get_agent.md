# `get_agent`

**Group:** Command Suite

## Purpose

Retrieve the full agent definition — role, expertise, constraints, and tool list — for a named agent. The returned Markdown can be used directly as a system prompt to instantiate the agent.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `agent_name` | `str` | yes | — | Agent slug, e.g. `"code-auditor"`, `"release-manager"`, `"svelte-development"`. Subdirectory paths work too: `"development/frontend-developer"`. |

## Output

Markdown string: `## Agent: <agent_name>` heading followed by the full content of the corresponding `.md` file in `agents/`.

Returns an error string if no file matches, with a suggestion to use `list_agents()`.

## Side Effects

None — read-only file access.

## Resolution order

1. Exact path match: `agents/<agent_name>.md`
2. Recursive stem/relative-path match across `agents/**/*.md`

## Example Invocation

```json
{
  "tool": "get_agent",
  "arguments": { "agent_name": "code-auditor" }
}
```

**Typical response:**
```
## Agent: code-auditor

---
name: code-auditor
description: Proactive code quality assurance specialist...
---

# Code Auditor

You are a code quality specialist...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Agent 'xyz' not found` | Wrong name or agent lives in a subdirectory | Use `list_agents()` or `search_commands('xyz')` to find the correct path |

# `uiux_stack_guidelines`

**Group:** UI/UX Pro Max

## Purpose

Search stack-specific UI/UX guidelines — do/don't patterns, accessibility notes, and code examples — for a given technology stack. Currently the only indexed stack is `react-native`.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `query` | `str` | yes | — | Topic to search, e.g. `"navigation patterns"`, `"list performance"`, `"safe area handling"` |
| `stack` | `str` | no | `"react-native"` | Tech stack to search. Currently only `react-native` is supported. |
| `max_results` | `int` | no | `5` | Maximum number of rows to return. |

## Output

Markdown string with:
- Header: stack name, query, result count.
- One `### Result N` block per row; each field printed as a bullet (capped at 500 characters).

Returns `"Error: <message>"` if the stack is not found.

## Side Effects

None — read-only access to `uiux_data/react-performance.csv` (and similar stack CSVs).

## Example Invocation

```json
{
  "tool": "uiux_stack_guidelines",
  "arguments": {
    "query": "FlatList performance optimization",
    "stack": "react-native",
    "max_results": 3
  }
}
```

**Typical response excerpt:**
```
## Stack: react-native — 'FlatList performance optimization'
**Found:** 3 results

### Result 1
- **pattern:** Use keyExtractor and getItemLayout
- **do:** Provide stable key strings; set getItemLayout when item height is fixed
- **dont:** Use index as key; render expensive components inside renderItem inline
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Error: stack 'vue' not found` | Unsupported stack | Only `react-native` is currently indexed; see ROADMAP |
| Empty results | Query terms not in stack CSV | Broaden query or check `uiux_list_domains` for stack availability |

# `list_commands`

**Group:** Command Suite

## Purpose

Enumerate available Claude Command Suite slash commands. Without a filter, returns a namespace-level summary (namespace name + count). With a namespace filter, lists every command in that namespace.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `namespace` | `str` | no | `""` (all) | Namespace to drill into, e.g. `"dev"`, `"test"`, `"deploy"`, `"security"`, `"project"`. Empty = show namespace summary. |

## Output

- **No namespace:** Markdown list of `<namespace> — N commands` lines plus a total.
- **With namespace:** Markdown list of every `/<namespace>:<command-name>` in that namespace.

Returns an error string if the namespace doesn't exist, along with the list of valid namespaces.

## Side Effects

None — performs a directory walk of `commands/` on each call.

## Example Invocation

```json
{ "tool": "list_commands", "arguments": {} }
```

```json
{ "tool": "list_commands", "arguments": { "namespace": "dev" } }
```

**Typical response (no filter):**
```
## Command Suite — All Namespaces

- **deploy** — 8 commands
- **dev** — 18 commands
...
**Total: 216 commands**
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Namespace 'xyz' not found` | Typo or namespace doesn't exist | Call without arguments to see valid namespaces |
| Empty namespace list | `commands/` directory missing | Verify the `commands/` directory exists next to `server.py` |

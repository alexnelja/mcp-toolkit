# `uiux_search`

**Group:** UI/UX Pro Max

## Purpose

Search the UI/UX Pro Max design database for styles, colors, typography, UX patterns, React components, icon libraries, chart types, and more. Covers 12 design domains backed by curated CSV datasets.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `query` | `str` | yes | — | Free-text search term, e.g. `"glassmorphism"`, `"dark mode dashboard"`, `"e-commerce checkout"` |
| `domain` | `str` | no | `""` (auto-detect) | Domain to restrict search. One of: `style`, `color`, `chart`, `landing`, `product`, `ux`, `typography`, `icons`, `react`, `web`, `google-fonts`, `prompt`. Empty string triggers auto-detection. |
| `max_results` | `int` | no | `5` | Maximum number of rows to return. |

## Output

Markdown string with:
- Header: domain used, query, source CSV filename, and result count.
- One `### Result N` block per row; each field printed as a bullet.
- Each field value is capped at 500 characters.

Returns `"Error: <message>"` if the domain is unrecognized or the CSV cannot be loaded.

## Side Effects

None — read-only access to `uiux_data/*.csv`.

## Example Invocation

```json
{
  "tool": "uiux_search",
  "arguments": {
    "query": "glassmorphism dark mode",
    "domain": "style",
    "max_results": 3
  }
}
```

**Typical response excerpt:**
```
## UI/UX Pro Max — style results for 'glassmorphism dark mode'
**Source:** styles.csv | **Found:** 3 results

### Result 1
- **style_name:** Glassmorphism Dark
- **css_keywords:** backdrop-filter: blur(12px); background: rgba(255,255,255,0.08); ...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| `Error: unknown domain 'xyz'` | Invalid `domain` value | Use `uiux_list_domains` to see valid domains |
| `Error: CSV not found` | `uiux_data/` directory missing or CSV deleted | Verify `uiux_data/` exists relative to `server.py` |
| Empty results (`Found: 0`) | Query doesn't match any row | Broaden query, try different domain, or leave `domain` empty for auto-detect |

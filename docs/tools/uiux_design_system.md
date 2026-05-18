# `uiux_design_system`

**Group:** UI/UX Pro Max

## Purpose

Generate a complete, project-tailored design system in Markdown format. Output covers color palette, typography scale, spacing system, component guidelines, and UX principles — derived from the project description and the curated CSV datasets.

## Inputs

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `query` | `str` | yes | — | Project description, e.g. `"SaaS analytics dashboard"`, `"luxury e-commerce store"` |
| `project_name` | `str` | no | `""` (auto-derived) | Human-readable project name used as the design-system heading |

## Output

Markdown string containing the full design system: color tokens with hex values, font pairings with Google Fonts imports, spacing scale, component patterns, and usage guidelines. Length is typically 1,000–3,000 characters depending on how many CSV domains match the query.

## Side Effects

None — `persist=False` is passed internally; no files are written.

## Example Invocation

```json
{
  "tool": "uiux_design_system",
  "arguments": {
    "query": "SaaS analytics dashboard",
    "project_name": "DataViz Pro"
  }
}
```

**Typical response excerpt:**
```
# DataViz Pro — Design System

## Color Palette
- Primary: #2563EB (Blue 600)
- Surface: #0F172A (Slate 900)
...

## Typography
- Heading: Inter 700 — @import url('https://fonts.googleapis.com/css2?family=Inter...')
...
```

## Common Failure Modes

| Symptom | Cause | Fix |
|---------|-------|-----|
| Generic/minimal output | Query is too vague | Be specific: name the product type (SaaS, e-commerce, portfolio) and visual mood |
| `Error:` prefix in response | CSV load failure in `design_system.py` | Verify `uiux_data/` directory is intact |

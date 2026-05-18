# `uiux_list_domains`

**Group:** UI/UX Pro Max

## Purpose

Return a catalogue of all searchable UI/UX domains and available tech stacks. Use this as a discovery tool before calling `uiux_search` or `uiux_stack_guidelines` to confirm which domains and stacks are currently indexed.

## Inputs

None.

## Output

Markdown string listing each domain with a ✓/✗ availability flag and a short description. The stacks line lists values valid for `uiux_stack_guidelines`.

**Example output:**
```
## UI/UX Pro Max — Domains

- [✓] **style**: UI styles (glassmorphism, minimalism, brutalism) + CSS keywords
- [✓] **color**: Color palettes by product type with hex values
- [✓] **typography**: Font pairings with Google Fonts imports
...

## Stacks: react-native
```

## Side Effects

None — reads `CSV_CONFIG` keys in-memory; no disk access at call time.

## Example Invocation

```json
{
  "tool": "uiux_list_domains",
  "arguments": {}
}
```

## Common Failure Modes

This tool has no error paths. If a domain CSV was deleted after server start, it will still show ✓ (because `CSV_CONFIG` is built at import time). The failure will surface only on the subsequent `uiux_search` call.

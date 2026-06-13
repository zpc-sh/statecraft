## 2026-06-13 - Add accessibility labels to theme toggle group
**Learning:** Icon-only multi-state buttons like theme toggles require grouping with `role="group"` and an `aria-label` on the container, as well as `aria-label` and `title` attributes on each button for full accessibility.
**Action:** Always group related icon-only buttons using `role="group"` and `aria-label`, and ensure each button has proper labels.

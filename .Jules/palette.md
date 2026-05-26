## 2026-05-26 - [Multi-State Icon Toggles]
**Learning:** Grouped icon-only multi-state toggles (like theme switchers) require both semantic grouping (e.g., `role="group"` with `aria-label`) for screen readers AND explicit tooltip labels (e.g., `title` and `aria-label`) on individual buttons for sighted users to decipher their distinct meanings.
**Action:** Always ensure icon-only control clusters are wrapped in semantic group containers and provide explicit descriptive tooltips per element.

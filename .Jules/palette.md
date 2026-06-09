## 2025-02-28 - Theme Toggle Group Accessibility
**Learning:** Grouped icon-only multi-state toggles (like a system/light/dark theme switcher) need BOTH individual `aria-label`/`title` attributes on each button AND a parent container with `role="group"` and its own `aria-label`. This ensures screen readers can correctly interpret the buttons as a related set rather than isolated actions.
**Action:** Always wrap related interactive controls in a grouped role and label both the group and the individual icon-only buttons.

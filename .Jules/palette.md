## 2025-02-14 - Theme Toggle Accessibility Improvement
**Learning:** Custom multi-state toggles built with icon-only buttons need proper semantic grouping (`role="group"`) and individual labels to be accessible. Sighted users also benefit from tooltips (`title`) to explain the icons when there is no text.
**Action:** Always wrap groups of related icon buttons with a container having `role="group"` and `aria-label`, and ensure each button has an explicit `aria-label`, a `title` for tooltip display, and proper keyboard focus states (`focus-visible`).

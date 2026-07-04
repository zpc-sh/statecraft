## 2024-07-04 - Semantic Theme Toggles
**Learning:** Grouped icon-only theme toggles without ARIA labels or titles create a confusing experience for screen readers and lack hover context, while missing focus indicators fail keyboard accessibility.
**Action:** Always wrap grouped multi-state icon toggles in `role="group"` with an `aria-label`, ensure each button has both `aria-label` and `title`, and add `focus-visible:ring-2 focus-visible:outline-none z-10` styling.

## 2024-07-08 - Accessible Theme Toggle
**Learning:** Custom multi-state icon toggles (like theme switchers) need explicit grouping (`role="group"`, `aria-label`) and their individual buttons need `aria-label`, `title`, and visible focus rings. If they have a moving background indicator, they also need `z-10` to ensure focus rings are visible above the background layer.
**Action:** Always verify keyboard focus visibility and screen reader labels on custom multi-button interactive groups, especially when styling creates layers.

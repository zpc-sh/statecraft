## 2024-06-29 - Multi-state Toggles Grouping
**Learning:** Icon-only multi-state toggles (like theme switchers) need their wrapper to have `role="group"` and `aria-label` to group them together contextually for screen readers. They also need `aria-label`, `title`, and distinct keyboard focus indicators (`focus-visible:ring-2`) on each option.
**Action:** Always wrap multi-state toggles in a `role="group"` div with a parent label, and ensure every child icon-only button has `aria-label`, `title`, and explicit keyboard focus states to improve accessibility.

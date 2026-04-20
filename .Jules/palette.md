## 2024-04-20 - Icon-Only Button Accessibility
**Learning:** Icon-only buttons without `aria-label` attributes provide no context to screen reader users, making the theme toggle completely inaccessible.
**Action:** Always ensure any button without visible text content includes a descriptive `aria-label` (and ideally a `title` for sighted users who need tooltips).

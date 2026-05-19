## 2024-05-18 - ARIA labels for theme toggle group
**Learning:** The theme toggle had three custom icon-only buttons for system/light/dark modes without ARIA labels or an overall semantic grouping (role='group'), which makes it completely opaque to screen readers. Grouping and labeling related toggle sets is a critical a11y pattern for multi-state custom components.
**Action:** Add `role="group"` and `aria-label="Theme preferences"` to the container, and add specific `aria-label`s for each mode button.

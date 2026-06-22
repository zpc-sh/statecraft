## 2026-06-22 - Icon-only Theme Toggle Accessibility
**Learning:** Icon-only interactive elements (like theme toggles) need explicit aria-label attributes, titles for tooltips, and a role='group' container to be semantically clear for screen readers and keyboard users.
**Action:** Wrapped multi-state toggles in a role='group' container with aria-label, and added aria-label, title, and focus-visible:ring-2 to individual buttons.

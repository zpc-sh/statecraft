## 2024-05-18 - Accessible Theme Toggle
**Learning:** Icon-only interactive elements lacking semantic grouping and ARIA labels represent a common accessibility gap in modern web apps, especially in UI elements like theme toggles.
**Action:** Always verify that multi-state toggles (like light/dark/system themes) are wrapped in a `role="group"` container with an `aria-label`, and ensure each individual icon-only button has both an `aria-label` for screen readers and a `title` attribute for sighted users.

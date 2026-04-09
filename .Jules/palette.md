## 2026-04-09 - Added ARIA labels to theme toggle buttons
**Learning:** Icon-only toggle buttons without ARIA labels or titles in Phoenix applications lead to poor screen reader accessibility. Adding these explicitly via gettext improves a11y and supports internationalization without breaking visual layout.
**Action:** Remember to explicitly provide aria-labels for all custom UI elements built with icon SVGs, especially toggle buttons that are visually distinguished by position or color changes.

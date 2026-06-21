## 2024-05-24 - Accessible Theme Toggles
**Learning:** Icon-only theme toggles without ARIA labels fail to convey their purpose to screen readers. Grouping them semantically and providing focus states is critical for complete keyboard accessibility.
**Action:** When adding multiple icon-only related toggles, wrap them in a `role="group"` container with an `aria-label`, ensure each button has a localized `aria-label` and `title`, and add `focus-visible` ring styling.

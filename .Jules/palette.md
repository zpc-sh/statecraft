## 2025-02-18 - [Add ARIA labels to icon-only buttons in theme toggle]
**Learning:** Missing aria-label tags on icon-only buttons severely degrade screen reader accessibility because users don't know the button's purpose without visual context. This was found on the global theme toggles in layouts.ex.
**Action:** Always ensure any `<button>` element lacking descriptive text content includes an `aria-label` or `aria-labelledby` property.

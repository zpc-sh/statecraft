## 2025-02-12 - Icon-only Theme Toggle Accessibility
**Learning:** Found that generic icon-only buttons like the global theme toggle lacked `aria-label`s, which is a critical accessibility issue, hiding main navigation options from screen readers. Even subtle micro-interactions like toggling dark mode need appropriate context.
**Action:** Always ensure any icon-only button inside layouts or components has a `gettext` localized `aria-label`. Similarly, ensure brand imagery has `alt` tags.

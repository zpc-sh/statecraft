## 2026-04-22 - Theme Toggle Button Accessibility
**Learning:** Icon-only elements like theme toggle buttons often lack proper descriptors, making them invisible or confusing for screen reader users and leaving sighted users to guess their purpose without tooltips. Custom interactive elements built with `div` or generic `button` tags and SVGs are particularly prone to this.
**Action:** Always verify that custom icon-only components have an `aria-label` attribute for assistive technologies and a `title` attribute for native tooltips.

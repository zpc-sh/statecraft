## 2024-05-05 - Theme Toggle Accessibility Improvement
**Learning:** Icon-only interactive elements like theme toggle buttons lacked proper accessibility attributes, causing potential issues for screen reader users and leaving sighted users without context. When grouping such buttons, it's also necessary to add `role="group"` and an `aria-label` to their container.
**Action:** Implemented `aria-label` and `title` to the buttons and `role="group"` and `aria-label` to their container to provide full context, following standard a11y practices for control groups.

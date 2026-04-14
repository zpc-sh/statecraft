## 2024-05-15 - [Theme Toggle Accessibility]
**Learning:** When using custom icon-only toggle groups (like the tri-state theme toggle), they rely solely on visual cues (icons and active background positioning). Screen readers interpret them as unlabeled buttons, providing no context.
**Action:** Always add semantic meaning via `aria-label` (and `title` for visual tooltips on hover) to custom icon-only toggle groups to ensure they are fully accessible and their function is clear to all users.

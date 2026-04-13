## 2024-05-24 - Interactive Buttons feedback
**Learning:** Adding `phx-disable-with` on buttons in LiveView is critical UX pattern for immediate visual feedback and disabling elements during async updates without requiring additional CSS/JS.
**Action:** Always add `phx-disable-with` to buttons that perform actions to avoid double-clicking or appearing broken.

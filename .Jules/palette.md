## 2026-06-08 - [Immediate LiveView Feedback and Accessible Selects]
**Learning:** Standalone `phx-change` selects (without standard forms) lack built-in screen reader linkage and must use explicit `for` and `id` attributes. Additionally, async buttons triggering LiveView operations (`phx-click`) benefit greatly from `phx-disable-with` for instant interaction feedback without needing custom state management.
**Action:** Always link standalone `phx-change` inputs explicitly, and append `phx-disable-with` to interactive buttons during initial UI pass.

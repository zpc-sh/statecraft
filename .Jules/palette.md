## 2026-04-29 - Standalone LiveView Inputs and Async Buttons
**Learning:** Standalone `phx-change` inputs like `<select>` need explicit `id` and `<label for="...">` to be accessible for screen readers. Buttons triggering async actions via `phx-click` should always include `phx-disable-with` to provide immediate loading feedback to users.
**Action:** Always ensure `id`/`for` pairings on loose inputs in LiveViews and check for `phx-disable-with` on async interactive elements.

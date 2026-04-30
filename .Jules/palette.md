## 2026-04-30 - Standalone phx-change Inputs & Feedback
**Learning:** Standalone inputs (like `<select>`) that bypass standard Phoenix form builders need explicit manual linking of `id` and `for` attributes on labels to maintain screen reader accessibility. Additionally, asynchronous LiveView operations need immediate feedback through `phx-disable-with` to prevent confused multi-clicks.
**Action:** Always manually verify `for`/`id` pairings on inputs without a surrounding form context, and standardize on `phx-disable-with` for all state-changing action buttons.

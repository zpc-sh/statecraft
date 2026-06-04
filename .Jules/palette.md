
## 2024-06-04 - Standalone Form Elements Need Explicit Labels
**Learning:** Even when not part of standard form builders, standalone elements utilizing `phx-change` inside Phoenix LiveView templates (like a `<select>` drop-down) must explicitly define standard accessibility semantics manually. Specifically, using `<label>` and explicitly associating its `for` attribute with the input element's `id`.
**Action:** When creating standalone select menus or interactive input components acting as non-form controls inside a template, always ensure explicit `label for="id"` to `input id="id"` pairing is present to ensure screen reader association correctly happens.

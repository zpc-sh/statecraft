## 2024-05-17 - LiveView form loading states
**Learning:** In Phoenix LiveView, native loading states can be easily added to interactive elements by using the `phx-disable-with` attribute, which disables the button and updates the text during the async trip without requiring extra JavaScript or state.
**Action:** Use `phx-disable-with` on all primary action buttons that trigger LiveView events to prevent duplicate submissions and provide immediate feedback.

## 2024-05-17 - Select element accessibility
**Learning:** Standalone select dropdowns in forms must have an explicitly linked label via `id` and `for` attributes for screen readers to properly read out their purpose, even if they have an associated `phx-change` event.
**Action:** Ensure every `<select>` or standalone form element without an automatic wrapping component has a corresponding `<label for="...">`.

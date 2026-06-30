## 2024-05-18 - Standalone phx-change Inputs Accessibility
**Learning:** In Phoenix LiveView, standalone input elements (like `<select>`) used purely for `phx-change` events often lack form builders that automatically link labels to inputs. This breaks screen reader functionality.
**Action:** Always manually verify and add `id` to the input and a matching `for` attribute to its `<label>` when adding or reviewing standalone `phx-change` controls.

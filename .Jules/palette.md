## 2024-05-14 - Standalone phx-change inputs require ID and linked labels
**Learning:** Forms that just use `phx-change` on a standalone input like `<select>` without an explicit surrounding `<form>` often lack accessible label-to-input association.
**Action:** Always ensure that standalone inputs have a unique `id` attribute, and their associated `<label>` element has a matching `for="id"` (or `htmlFor="id"`) attribute for screen reader compatibility.

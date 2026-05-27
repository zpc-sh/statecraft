## 2024-05-18 - Associated orphaned labels with forms via IDs in LiveView templates
**Learning:** Found standalone `phx-change` forms, like `<select>`, lacked proper `<label for="...">` associations to `id`s on the input, preventing screen readers from understanding the input.
**Action:** Ensure custom forms or inputs inside `.heex` have appropriate `id` parameters to properly associate `<label for="...">` attributes for screen readers.

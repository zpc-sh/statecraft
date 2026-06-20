## 2024-05-15 - Phoenix LiveView Interactive Elements
**Learning:** Standalone inputs without enclosing forms need explicit labels using `id` and `for` attributes for screen readers. Further, adding `phx-disable-with` on actions prevents double-submission natively without adding JavaScript payload overhead.
**Action:** When creating new independent inputs or buttons linking to Phoenix actions, ensure proper `id`/`for` links are made, and use `phx-disable-with` on asynchronous elements.

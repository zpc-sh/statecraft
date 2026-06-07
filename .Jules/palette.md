## 2024-06-07 - Improved Accessibility and UX Feedback
**Learning:** Added proper ARIA association (`for`/`id`) to standalone `<select>` elements and loading states (`phx-disable-with`) to standard buttons in Phoenix LiveView apps is a common gap.
**Action:** Always check standalone dropdowns for proper `<label>` association and interactive elements for missing loading states using standard attributes (`phx-disable-with`).

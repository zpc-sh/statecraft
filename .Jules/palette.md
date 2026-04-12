
## 2024-04-12 - Added loading state to LiveView buttons
**Learning:** Phoenix LiveView provides native support for disabling buttons and showing loading text during async requests without Javascript via the `phx-disable-with` attribute, which handles the most common accessibility issues with loading states.
**Action:** When adding loading states for async actions triggered by form submits or buttons, always check if `phx-disable-with` is an option before reaching for state variables or client-side Javascript.

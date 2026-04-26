## 2024-04-26 - Test Environment Constraints
**Learning:** Local Elixir ExUnit tests and local phoenix server execution both fail to compile due to missing local rust crate dependencies (`/markdown_ld/mld/crates/mld-core`) in the `statecraft_native` Rustler extension.
**Action:** When working on pure frontend UI/UX changes (like HEEx templates), skip full ExUnit backend tests and LiveView end-to-end verification via Playwright if native dependencies are unresolvable in the environment. Focus purely on code formatting and static analysis where possible.

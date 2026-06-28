## 2024-06-28 - Custom Component Focus States over Background Slider
**Learning:** When creating multi-toggle components with a floating absolute-positioned background indicator, the icon buttons must have `z-10` applied alongside the `focus-visible:ring` utilities, otherwise the focus ring can be visually obscured by the background slider in stacking contexts.
**Action:** Always check `z-index` when applying focus rings to elements layered over absolute backgrounds or complex stacking contexts.

# Mobile Motion, Gestures & Layout Reference

Load this file only when implementing mobile animations, gestures, haptics, bottom sheets, or complex scroll layouts.

## 60/120fps Animation Rules
- Keep animations on the UI/native thread (e.g., Reanimated worklets, `useNativeDriver: true`, Flutter Impeller/explicit controllers, SwiftUI/Compose springs) — never animate per-frame via JS bridge state updates.
- Animate GPU-friendly transforms and opacity; avoid triggering layout recalculations mid-gesture.
- Keep durations snappy (`150-250ms` or critically damped springs); never block taps behind slow decorative transitions.
- Always honor OS Reduce Motion settings (`AccessibilityInfo.isReduceMotionEnabled` / `MediaQuery.disableAnimations` / `accessibilityReduceMotion`).

## Gestures, Sheets & Haptics
- Make gesture-driven elements interruptible and velocity-aware (e.g., swipe-to-dismiss bottom sheets and back navigation).
- Pair subtle haptics only with meaningful physical moments (scan success, destructive confirm, snap detents) — never buzz on every routine tap.
- Avoid gesture conflicts between horizontal carousels, swipeable list rows, and OS edge-back gestures.

## Mobile Layout Performance
- Virtualize long lists (`FlashList` / `FlatList` / `ListView.builder` / `LazyColumn`) with stable keys and predictable item heights.
- Handle dynamic safe areas, foldable/tablet widths, and Dynamic Type / font-scale increases without clipped labels or overlapping buttons.
- Keep camera/scanner/media overlays uncluttered: maximize viewfinder clarity, use high-contrast edge framing, and place controls in bottom thumb reach.

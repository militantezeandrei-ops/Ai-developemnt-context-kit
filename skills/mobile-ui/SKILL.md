---
name: mobile-ui
description: >-
  Build or refine mobile app UI screens, navigation, touch ergonomics, responsive layouts,
  and animations (React Native, Expo, Flutter, Capacitor, native iOS/Android) with crisp
  native restraint and zero AI-slop aesthetics. Use for mobile screens, gestures, modals,
  safe areas, and mobile UX polish.
---

# Mobile UI

Design and build native-feeling, ergonomic mobile interfaces without scanning unrelated code or producing generic AI templates.

## Workflow

1. **Read Design Truth First**
   - Read `docs/ai/DESIGN.md` (if present) and check `docs/ai/CODEBASE_MAP.md` for theme tokens and shared components.
   - Read only the theme/token file and 1-2 existing screens to match navigation, spacing, and component conventions.

2. **Enforce Anti-AI-Slop Guardrails**
   - Follow `docs/ai/DESIGN.md` palette strictly: neutral-first hierarchy + one restrained accent. Never inject unsolicited purple/violet/neon gradients, glowing cards, or glassmorphism overuse.
   - Never add decorative sparkle/magic-wand icons or emoji bullets inside UI chrome.
   - Use one consistent platform-appropriate icon set (SF Symbols, Material Symbols, Lucide) with uniform stroke weight.
   - Prefer clean native structure (clear headers, grouped lists, bottom sheets, crisp typography) over cluttered web-style shadow cards.

3. **Mobile Ergonomics & Real-World States**
   - **Touch targets:** Minimum `44x44pt` (iOS) / `48x48dp` (Android) with adequate spacing to avoid mis-taps.
   - **Thumb zone & safe areas:** Place primary actions within thumb reach; always respect top notch/status bar, bottom home indicator, and keyboard avoidance.
   - **Real device states:** Handle loading, empty, error, offline, permission prompts (camera/location/notifications), and small/large font scaling.
   - **Platform conventions:** Respect iOS/Android back navigation, native sheets/pickers, and tactile feedback expectations.

4. **Progressive References (Read ONLY When Needed)**
   - For gestures, haptics, list performance, or 60/120fps transitions, read [mobile-motion-layout.md](./references/mobile-motion-layout.md).

5. **Verify**
   - Run typecheck, lint, and targeted component/screen tests. Check portrait/small-screen overflow, safe areas, and keyboard overlap.

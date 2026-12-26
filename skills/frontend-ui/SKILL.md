---
name: frontend-ui
description: >-
  Build or update web UI components, layouts, styles, animations, and client interactions
  while reusing existing design primitives and avoiding generic AI-slop aesthetics. Use for
  web pages, components, styling, forms, responsive layout, motion, and accessibility work.
---

# Frontend UI

Build clean, intentional, accessible web interfaces without scanning entire component libraries or falling into generic AI design clichés.

## Workflow

1. **Inspect Design Truth & Primitives First**
   - Read `docs/ai/DESIGN.md` (if present) and check `docs/ai/CODEBASE_MAP.md` for styling, design tokens, and shared component paths.
   - Read only the theme/token file and 1-2 similar existing components to match styling, state management, and naming conventions.

2. **Enforce Anti-AI-Slop Guardrails**
   - **Color restraint:** Follow `docs/ai/DESIGN.md` tokens (60/30/10 neutral-first hierarchy + one purposeful accent). Never introduce unsolicited purple/violet/indigo-pink gradients, neon dark-mode glows, or glassmorphism-on-everything.
   - **Icons & ornaments:** Never use sparkle/glitter/magic-wand icons or emoji bullets inside product UI. Stick to one icon library with consistent stroke weight.
   - **Typography & hierarchy:** Use deliberate size/weight/contrast scale from project tokens — avoid monotonous uniform text blocks or over-badged headings.
   - **Component reuse:** Reuse existing primitives instead of inventing duplicate buttons, inputs, modals, or hardcoded hex/spacing values.

3. **Design Complete UI States & Accessibility**
   - Account for default, loading, empty, error, disabled, and focus-visible states.
   - Use semantic HTML, proper labels/ARIA attributes, and full keyboard navigation.

4. **Progressive References (Read ONLY When Needed)**
   - Layout, grids, spacing hierarchy, or responsive breakpoints -> [layout-responsive.md](./references/layout-responsive.md)
   - Transitions, hover/press feedback, or animated states -> [animations-motion.md](./references/animations-motion.md)

5. **Verify Visually & Technically**
   - Run typecheck, lint, and targeted component/UI tests.
   - When a dev server or browser preview is available, verify desktop + mobile viewports, console errors, and interactive states directly.

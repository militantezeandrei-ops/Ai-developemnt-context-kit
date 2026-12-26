---
name: frontend-ui
description: >-
  Build or update frontend UI components, layouts, styles, and client interactions
  while reusing existing design primitives and keeping reads minimal. Use for UI pages,
  components, styling, forms, state handling, and accessibility work.
---

# Frontend UI

Build clean, accessible, consistent interfaces without scanning entire component libraries.

## Workflow

1. **Inspect Existing Primitives First**
   - Check `docs/ai/CODEBASE_MAP.md` for styling system, design tokens, and shared component paths.
   - Read only the theme/token file and 1-2 similar existing components to match styling, state management, and naming conventions.

2. **Design States Before Coding**
   - Account for all practical UI states: default, loading, empty, error, disabled, and responsive breakpoints.
   - Reuse existing shared primitives instead of creating duplicate buttons, inputs, modals, or CSS utilities.

3. **Accessible, Clean Implementation**
   - Use semantic HTML, proper labels/ARIA attributes, keyboard navigation, and clear focus states.
   - Keep component logic focused; extract pure helpers/hooks only when complexity justifies it.

4. **Verify Visually & Technically**
   - Run typecheck, lint, and targeted component/UI tests.
   - When a dev server or browser preview is available and appropriate, verify the rendered layout, console errors, and interactive states directly.

# Web Animations & Motion Reference

Load this file only when implementing transitions, micro-interactions, or animated UI states.

## Performance Rules
- Animate **only** GPU-composited properties (`transform`, `opacity`, `clip-path` where appropriate).
- Avoid animating layout-triggering properties (`width`, `height`, `top`, `left`, `margin`, `padding`) on interactive paths.
- Avoid `transition: all`; explicitly list animated properties (e.g., `transition: transform 160ms ease-out, opacity 160ms ease-out`).

## Purposeful Motion Budget
- Every animation must serve a job: **spatial continuity** (where something came from), **state feedback** (press, toggle, error shake), or **focus guidance**.
- **Timing defaults:**
  - Press / hover / toggle micro-interactions: `120-180ms`
  - Panels, modals, drawers, route transitions: `200-300ms`
  - Easing: crisp `ease-out` for entrances, `ease-in` for exits; avoid sluggish (>400ms) or bouncy cartoon springs unless brand-defined.

## Anti-Slop Motion Don'ts
- No continuous idle pulsing, floating, breathing, or glittering gradient borders on static UI elements.
- No blocking entrance animations that delay user interaction or hide content behind slow staggered reveals on utility screens.
- **Mandatory accessibility:** Always respect `@media (prefers-reduced-motion: reduce)` by disabling transforms/slides and falling back to instant or minimal opacity cross-fades.

# Layout & Responsive Reference

Load this file only when designing page layouts, grids, visual hierarchy, or responsive breakpoints.

## Visual Hierarchy & Spacing
- Establish clear hierarchy with **size, weight, contrast, and whitespace** before adding borders or shadows.
- Use a consistent spacing scale (4px/8px rhythm). Group related items tightly; separate distinct sections generously.
- Constrain long-form prose measure to ~60-75 characters (`max-w-prose` / `65ch`) for readability.
- Avoid "shadow soup" and heavy card-inside-card nesting; prefer crisp hairline borders or subtle surface tone shifts.

## Avoiding Generic AI Layouts
- Do **not** default every page to: centered gradient hero -> floating pill badge -> 3 identical icon-in-tinted-circle cards.
- Choose layout structure to fit the actual content: asymmetric splits, dense data tables, compact utility toolbars, editorial grids, or focused single-column flows.
- Keep dashboards and utility tools high-signal: prioritize primary data and actions above the fold rather than decorative KPI filler cards.

## Responsive Engineering
- Design mobile-first or verify both narrow (`375px`) and wide (`1280px+`) viewports without horizontal overflow.
- Replace multi-column tables or toolbars with intentional mobile patterns (stacked rows, horizontal scroll container with clear affordance, or bottom sheets/drawers) rather than cramped shrinking.
- Ensure sticky headers, modals, and drawers handle short viewports (`100dvh`) and keyboard/scroll locking cleanly.

<!-- Tier 3 (Cold) | Budget: max 80 lines | Pointer-first design source of truth; link to theme/tokens. -->
# Design System & UI Context

## Target & Aesthetic Direction
- **Platforms:** <!-- e.g., Web (desktop + mobile responsive) | iOS & Android (Expo / Flutter / Native) -->
- **Visual Tone:** <!-- e.g., High-contrast utility / Editorial / Clean native — 3-5 descriptive words -->
- **UI Library / Styling:** <!-- e.g., Tailwind + shadcn/ui | NativeWind | Flutter Material 3 / Cupertino -->
- **Theme / Token Source:** `<!-- e.g., src/styles/tokens.css or src/theme/index.ts -->`
- **Shared Primitives Dir:** `<!-- e.g., src/components/ui/ -->`

## Design Tokens (Keep Restrained)
- **Surfaces & Neutrals:** <!-- Primary bg, elevated surface, border, primary/muted text tokens -->
- **Brand Accent (1 primary):** <!-- Exact token/hex — avoid unsolicited purple/indigo gradients -->
- **Semantic States:** <!-- Success, warning, danger, info tokens -->
- **Typography:** <!-- Heading font, body font, mono font + scale/weight pairing -->
- **Spacing & Radii:** <!-- e.g., 4/8px scale; sm/md/lg radius tokens -->
- **Icons:** <!-- Single library + stroke weight, e.g., Lucide 1.75px or SF Symbols / Material Symbols -->

## Motion & Layout Guardrails
- **Motion Library:** <!-- e.g., CSS transitions / Motion / Reanimated / native spring -->
- **Timing Budget:** Micro-interactions `120-180ms`, transitions `200-300ms`; always honor `prefers-reduced-motion`.
- **Breakpoints / Density:** <!-- e.g., sm 640 / md 768 / lg 1024 or mobile safe-area rules -->

## Visual Don'ts (Anti-AI-Slop)
- No unrequested purple/violet/neon-pink gradients, glowing background blobs, or glassmorphism overuse.
- No decorative sparkle/magic-wand icons or emoji bullets inside product UI.
- Never hardcode raw hex colors or ad-hoc spacing when a design token exists.

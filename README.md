# AI Development Context Kit

A stack-agnostic, token-efficient context architecture designed primarily for **Google Antigravity** (and compatible with any `AGENTS.md` / Agent Skills workflow).

Drop it into any new or existing repository with a **single command** to establish:
- **3-Tier Context Loading** so agents read only what they need instead of dumping every doc into context.
- **Hard Line Budgets** on every context doc to prevent context bloat over multi-week projects.
- **Progressive-Disclosure Skills + `references/`** installed into `.agents/skills/*/SKILL.md` (loaded on demand, zero idle prompt overhead).
- **Anti-AI-Slop UI Guardrails** for Web & Mobile apps (`DESIGN.md`, layout, and motion references without generic purple gradients, sparkle icons, or bloated templates).
- **Noise Protection** via `.aiignore` so lockfiles, build outputs, and vendor trees never burn tokens.

---

## Quick Apply (One-Liner)

Run inside the root of any new or existing project:

### Windows — Works in BOTH Command Prompt (`cmd`) and PowerShell

**Core profile** *(minimal, stack-agnostic — default)*:
```bat
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.ps1 | iex"
```

**With profile (`mobile`, `frontend`, `backend`, `fullstack`, or comma-separated like `backend,mobile`)**:
```bat
powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.ps1))) -Profile mobile"
```

*(If you are already inside PowerShell, you can also run `irm ... | iex` directly.)*

### macOS / Linux / Git Bash

**Core profile**:
```sh
curl -fsSL https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.sh | sh
```

**With profile (`mobile`, `frontend`, `backend`, `fullstack`, or comma-separated like `backend,mobile`)**:
```sh
curl -fsSL https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.sh | sh -s -- --profile mobile
```

### Installer Options
| PowerShell Flag | Shell Flag | Description |
| :--- | :--- | :--- |
| `-Profile <list>` | `--profile <list>` | `core` (default), `frontend`, `mobile`, `backend`, `fullstack`, or comma-separated (e.g. `backend,mobile`) |
| `-Target <path>` | `--target <path>` | Target directory (defaults to current working directory) |
| `-IncludeClaude` | `--include-claude` | Also write `CLAUDE.md` (`@AGENTS.md` pointer) |
| `-Force` | `--force` | Overwrite existing files (default safely skips existing files) |
| `-DryRun` | `--dry-run` | Preview files without writing |
| `-ListProfiles` | `--list-profiles` | Show available profiles |

---

## Profiles

Only install the skills and docs your project actually uses (every unused skill still costs metadata tokens):

| Profile | Included Docs (`docs/ai/`) | Included Skills (`.agents/skills/`) |
| :--- | :--- | :--- |
| **`core`** *(default)* | `HANDOFF`, `TASKS`, `CODEBASE_MAP`, `ARCHITECTURE`, `REQUIREMENTS`, `DECISIONS` | `bootstrap-context`, `implement-feature`, `debug-issue`, `testing`, `session-handoff` |
| **`frontend`** | `core` + `DESIGN` | `core` + `frontend-ui` *(with `references/layout-responsive.md`, `animations-motion.md`)* |
| **`mobile`** | `core` + `DESIGN` | `core` + `mobile-ui` *(with `references/mobile-motion-layout.md`)* |
| **`backend`** | `core` + `DATABASE` | `core` + `database-change` |
| **`fullstack`** | `core` + `DATABASE`, `DESIGN` | `core` + `database-change`, `frontend-ui` |

Combine any profiles with commas when needed, e.g. `-Profile backend,mobile` or `--profile backend,mobile`.

---

## How Token Efficiency Works (3-Tier Protocol)

| Tier | Files | Line Cap | When Loaded |
| :--- | :--- | :---: | :--- |
| **Tier 0 (Always)** | `AGENTS.md` | ≤80 | Always loaded by Antigravity — acts as a compact router & guardrail sheet |
| **Tier 1 (Hot)** | `docs/ai/HANDOFF.md`, `docs/ai/TASKS.md` | ≤50 / ≤70 | Read at session start; overwritten/pruned at every handoff |
| **Tier 2 (Warm)** | `docs/ai/CODEBASE_MAP.md` | ≤60 | Read before searching the repo to avoid expensive exploratory greps |
| **Tier 3 (Cold)** | `ARCHITECTURE.md`, `REQUIREMENTS.md`, `DATABASE.md`, `DESIGN.md`, `DECISIONS.md` | ≤80–100 | Loaded **only** when the task touches that layer |

Layout, web animation, and mobile gesture guides live under `skills/*/references/` so they consume **zero tokens** until a UI/motion task explicitly needs them.

---

## Daily Workflow in Antigravity

1. **First time on a project:** Paste or reference `docs/ai/prompts/initialize-project.md` — activates `bootstrap-context` to scan the repo once and fill `AGENTS.md` + `docs/ai/*`.
2. **Start a session:** Paste or reference `docs/ai/prompts/start-session.md` — loads only Tier 1 (`HANDOFF.md` + `TASKS.md`).
3. **Build / Debug / Test:** Work normally — Antigravity automatically discovers and loads matching skills in `.agents/skills/` only when needed.
4. **End a session:** Paste or reference `docs/ai/prompts/end-session.md` — activates `session-handoff` to overwrite `HANDOFF.md`, prune `TASKS.md`, log ADRs, and enforce line budgets.

---

## Repository Structure

```text
Ai-developemnt-context-kit/
├── kit.json                         # Profile manifest
├── scripts/
│   ├── apply.ps1                    # Windows installer (works in CMD & PowerShell, remote + local)
│   └── apply.sh                     # POSIX shell installer (remote + local)
├── templates/
│   ├── root/                        # AGENTS.md, CLAUDE.md, .aiignore
│   └── docs-ai/                     # Tier 1-3 memory templates (incl. DESIGN.md & DATABASE.md)
├── skills/                          # Antigravity SKILL.md workflows + progressive references/
└── prompts/                         # Thin 3-5 line trigger prompts (installed to docs/ai/prompts/)
```

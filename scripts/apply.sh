#!/usr/bin/env sh
set -eu

# Apply the AI Development Context Kit to a new or existing project (Antigravity-ready).
# Remote one-liner:
#   curl -fsSL https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.sh | sh -s -- --profile mobile
#   curl -fsSL https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.sh | sh -s -- --profile backend,mobile

REPO_SLUG="militantezeandrei-ops/Ai-developemnt-context-kit"
PROFILE="${AI_KIT_PROFILE:-core}"
TARGET="${AI_KIT_TARGET:-$(pwd)}"
REF="${AI_KIT_REF:-main}"
INCLUDE_CLAUDE="${AI_KIT_CLAUDE:-0}"
FORCE="${AI_KIT_FORCE:-0}"
DRY_RUN="${AI_KIT_DRY_RUN:-0}"
LIST_PROFILES=0

usage() {
  cat <<'EOF'
Usage: apply.sh [options]

Options:
  -p, --profile <list>   Profile(s): core (default), frontend, mobile, backend, fullstack
                         Combine with commas, e.g. --profile backend,mobile
  -t, --target <dir>     Target project directory (default: current directory)
  -r, --ref <git-ref>    GitHub branch or tag when fetching remotely (default: main)
      --include-claude   Also install CLAUDE.md (@AGENTS.md pointer)
  -f, --force            Overwrite existing files
  -n, --dry-run          Preview files without writing
      --list-profiles    List available profiles and exit
  -h, --help             Show this help message
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    -p|--profile)
      PROFILE="$2"
      shift 2
      ;;
    -t|--target)
      TARGET="$2"
      shift 2
      ;;
    -r|--ref)
      REF="$2"
      shift 2
      ;;
    --include-claude)
      INCLUDE_CLAUDE=1
      shift
      ;;
    -f|--force)
      FORCE=1
      shift
      ;;
    -n|--dry-run)
      DRY_RUN=1
      shift
      ;;
    --list-profiles)
      LIST_PROFILES=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Error: unknown option: %s\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [ "$LIST_PROFILES" -eq 1 ]; then
  cat <<'EOF'
Available profiles:
  - core       Minimal stack-agnostic kit for maximum token efficiency
  - frontend   Core kit + DESIGN.md + web UI skill (anti-slop, layout, motion references)
  - mobile     Core kit + DESIGN.md + mobile UI skill (native ergonomics, anti-slop, motion)
  - backend    Core kit + DATABASE.md + database change skill
  - fullstack  Core kit + DATABASE.md + DESIGN.md + database change and web UI skills
  Tip: Combine profiles with commas, e.g. --profile backend,mobile
EOF
  exit 0
fi

# Validate comma-separated profiles and set feature flags
WANT_FRONTEND=0
WANT_MOBILE=0
WANT_BACKEND=0

OLD_IFS="$IFS"
IFS=","
for raw_p in $PROFILE; do
  p=$(printf '%s' "$raw_p" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')
  [ -z "$p" ] && continue
  case "$p" in
    core) ;;
    frontend) WANT_FRONTEND=1 ;;
    mobile) WANT_MOBILE=1 ;;
    backend) WANT_BACKEND=1 ;;
    fullstack)
      WANT_BACKEND=1
      WANT_FRONTEND=1
      ;;
    *)
      IFS="$OLD_IFS"
      printf "Error: unknown profile '%s'. Valid: core, frontend, mobile, backend, fullstack\n" "$p" >&2
      exit 1
      ;;
  esac
done
IFS="$OLD_IFS"

# Detect local clone vs remote piped execution
LOCAL_ROOT=""
if [ -n "${0:-}" ] && [ -f "$0" ]; then
  SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
  CANDIDATE_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
  if [ -f "$CANDIDATE_ROOT/kit.json" ]; then
    LOCAL_ROOT="$CANDIDATE_ROOT"
  fi
fi

RAW_BASE="https://raw.githubusercontent.com/$REPO_SLUG/$REF"

if [ -z "$LOCAL_ROOT" ]; then
  if command -v curl >/dev/null 2>&1; then
    FETCH_TOOL="curl"
  elif command -v wget >/dev/null 2>&1; then
    FETCH_TOOL="wget"
  else
    printf 'Error: curl or wget is required for remote installation.\n' >&2
    exit 1
  fi
fi

if [ ! -d "$TARGET" ]; then
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '[dry-run] Would create target directory: %s\n' "$TARGET"
  else
    mkdir -p "$TARGET"
  fi
fi

if [ -n "$LOCAL_ROOT" ]; then
  SOURCE_MODE="local ($LOCAL_ROOT)"
else
  SOURCE_MODE="remote ($REPO_SLUG@$REF)"
fi

printf 'Applying AI Development Context Kit\n'
printf '  Source:  %s\n' "$SOURCE_MODE"
printf '  Profile: %s\n' "$PROFILE"
printf '  Target:  %s\n' "$TARGET"
if [ "$DRY_RUN" -eq 1 ]; then
  printf '  Mode:    DRY RUN (no files will be written)\n'
fi
printf '\n'

WRITTEN=0
SKIPPED=0

install_file() {
  src="$1"
  dest="$2"
  dest_full="$TARGET/$dest"

  if [ -f "$dest_full" ] && [ "$FORCE" -ne 1 ]; then
    printf '  [skip]      %s (already exists; use --force to overwrite)\n' "$dest"
    SKIPPED=$((SKIPPED + 1))
    return
  fi

  action="[write]"
  if [ -f "$dest_full" ]; then
    action="[overwrite]"
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    printf '  %-11s %s\n' "$action" "$dest"
    WRITTEN=$((WRITTEN + 1))
    return
  fi

  mkdir -p "$(dirname -- "$dest_full")"
  if [ -n "$LOCAL_ROOT" ]; then
    cp "$LOCAL_ROOT/$src" "$dest_full"
  elif [ "$FETCH_TOOL" = "curl" ]; then
    curl -fsSL "$RAW_BASE/$src" -o "$dest_full"
  else
    wget -qO "$dest_full" "$RAW_BASE/$src"
  fi

  printf '  %-11s %s\n' "$action" "$dest"
  WRITTEN=$((WRITTEN + 1))
}

# Core files (always included)
install_file "templates/root/AGENTS.md" "AGENTS.md"
install_file "templates/root/.aiignore" ".aiignore"
install_file "templates/docs-ai/HANDOFF.md" "docs/ai/HANDOFF.md"
install_file "templates/docs-ai/TASKS.md" "docs/ai/TASKS.md"
install_file "templates/docs-ai/CODEBASE_MAP.md" "docs/ai/CODEBASE_MAP.md"
install_file "templates/docs-ai/ARCHITECTURE.md" "docs/ai/ARCHITECTURE.md"
install_file "templates/docs-ai/REQUIREMENTS.md" "docs/ai/REQUIREMENTS.md"
install_file "templates/docs-ai/DECISIONS.md" "docs/ai/DECISIONS.md"
install_file "prompts/initialize-project.md" "docs/ai/prompts/initialize-project.md"
install_file "prompts/start-session.md" "docs/ai/prompts/start-session.md"
install_file "prompts/end-session.md" "docs/ai/prompts/end-session.md"
install_file "skills/bootstrap-context/SKILL.md" ".agents/skills/bootstrap-context/SKILL.md"
install_file "skills/implement-feature/SKILL.md" ".agents/skills/implement-feature/SKILL.md"
install_file "skills/debug-issue/SKILL.md" ".agents/skills/debug-issue/SKILL.md"
install_file "skills/testing/SKILL.md" ".agents/skills/testing/SKILL.md"
install_file "skills/session-handoff/SKILL.md" ".agents/skills/session-handoff/SKILL.md"

if [ "$WANT_BACKEND" -eq 1 ]; then
  install_file "templates/docs-ai/DATABASE.md" "docs/ai/DATABASE.md"
  install_file "skills/database-change/SKILL.md" ".agents/skills/database-change/SKILL.md"
fi

if [ "$WANT_FRONTEND" -eq 1 ] || [ "$WANT_MOBILE" -eq 1 ]; then
  install_file "templates/docs-ai/DESIGN.md" "docs/ai/DESIGN.md"
fi

if [ "$WANT_FRONTEND" -eq 1 ]; then
  install_file "skills/frontend-ui/SKILL.md" ".agents/skills/frontend-ui/SKILL.md"
  install_file "skills/frontend-ui/references/layout-responsive.md" ".agents/skills/frontend-ui/references/layout-responsive.md"
  install_file "skills/frontend-ui/references/animations-motion.md" ".agents/skills/frontend-ui/references/animations-motion.md"
fi

if [ "$WANT_MOBILE" -eq 1 ]; then
  install_file "skills/mobile-ui/SKILL.md" ".agents/skills/mobile-ui/SKILL.md"
  install_file "skills/mobile-ui/references/mobile-motion-layout.md" ".agents/skills/mobile-ui/references/mobile-motion-layout.md"
fi

if [ "$INCLUDE_CLAUDE" -eq 1 ]; then
  install_file "templates/root/CLAUDE.md" "CLAUDE.md"
fi

printf '\nDone. Written: %d | Skipped: %d\n' "$WRITTEN" "$SKIPPED"
printf 'Next step in Antigravity: run the prompt in docs/ai/prompts/initialize-project.md\n'

#!/bin/bash
# ~/work-brain/.export/export.sh
#
# Airlock export for the work-brain mirror.
#
# Policy:
#   - Only files under work-brain/public/ are eligible to cross.
#   - The glossary is a safety net — any hit HARD-FAILS the export.
#   - Default mode is dry-run. --push is explicit and will abort if the
#     mirror remote is not configured.
#
# Exit codes:
#   0 = clean (dry-run or push)
#   1 = configuration error
#   2 = glossary hit — export blocked
#   3 = push requested but remote not configured

set -euo pipefail

WORK_BRAIN="${WORK_BRAIN:-$HOME/work-brain}"
PUBLIC="$WORK_BRAIN/public"
GLOSSARY="$WORK_BRAIN/.export/glossary.txt"
STAGING="$WORK_BRAIN/.export/staging"
MIRROR_REMOTE="${WORK_BRAIN_MIRROR_REMOTE:-}"

MODE="dry-run"
VERBOSE=0
for arg in "$@"; do
  case "$arg" in
    --push) MODE="push" ;;
    --dry-run) MODE="dry-run" ;;
    -v|--verbose) VERBOSE=1 ;;
    -h|--help)
      cat <<EOF
Usage: $0 [--dry-run|--push] [-v]

  --dry-run   (default) Scan public/ against glossary, stage to .export/staging, no push.
  --push      Same scan, then push staging to the configured mirror remote.
              Requires WORK_BRAIN_MIRROR_REMOTE env var.
  -v          Show per-pattern matches (not just per-file verdict).

Env:
  WORK_BRAIN                  default: \$HOME/work-brain
  WORK_BRAIN_MIRROR_REMOTE    git URL of the mirror repo (required for --push)
EOF
      exit 0
      ;;
    *) echo "Unknown arg: $arg"; exit 1 ;;
  esac
done

hr() { printf '%*s\n' "${1:-60}" '' | tr ' ' '='; }

hr
echo "work-brain mirror export"
hr
echo "Mode:      $MODE"
echo "Public:    $PUBLIC"
echo "Glossary:  $GLOSSARY"
echo "Staging:   $STAGING"
[[ -n "$MIRROR_REMOTE" ]] && echo "Mirror:    $MIRROR_REMOTE" || echo "Mirror:    (not configured)"
echo

[[ -d "$PUBLIC" ]] || { echo "ERROR: $PUBLIC does not exist"; exit 1; }
[[ -f "$GLOSSARY" ]] || { echo "ERROR: $GLOSSARY missing"; exit 1; }

# Collect files (portable: no mapfile)
FILES=()
while IFS= read -r f; do FILES+=("$f"); done < <(find "$PUBLIC" -type f \( -name "*.md" -o -name "*.txt" \) | sort)
echo "Files in public/: ${#FILES[@]}"
if [[ "${#FILES[@]}" -eq 0 ]]; then
  echo
  echo "Nothing to export. Add generalized files under $PUBLIC/ and re-run."
  exit 0
fi

# Load glossary patterns (portable)
PATTERNS=()
while IFS= read -r p; do PATTERNS+=("$p"); done < <(grep -v '^\s*#' "$GLOSSARY" | grep -v '^\s*$' || true)
echo "Glossary patterns: ${#PATTERNS[@]}"
echo

# Scan
FAIL_COUNT=0
for file in "${FILES[@]}"; do
  rel="${file#$PUBLIC/}"
  HITS=()
  for pat in "${PATTERNS[@]}"; do
    [[ -z "$pat" ]] && continue
    if [[ "$pat" == re:* ]]; then
      rx="${pat#re:}"
      if grep -Eqi -- "$rx" "$file"; then
        HITS+=("[regex] $rx")
      fi
    else
      if grep -qiF -- "$pat" "$file"; then
        HITS+=("[term]  $pat")
      fi
    fi
  done
  if [[ "${#HITS[@]}" -gt 0 ]]; then
    FAIL_COUNT=$((FAIL_COUNT + 1))
    echo "FAIL  public/$rel  (${#HITS[@]} hit(s))"
    if [[ "$VERBOSE" -eq 1 ]]; then
      for h in "${HITS[@]}"; do echo "        $h"; done
    fi
  else
    echo "OK    public/$rel"
  fi
done

echo
if [[ "$FAIL_COUNT" -gt 0 ]]; then
  hr
  echo "BLOCKED: $FAIL_COUNT file(s) hit the forbidden-term glossary."
  echo "Re-run with -v to see specific matches, then edit the files."
  exit 2
fi
echo "All clean."

# Stage — preserves .git metadata so the mirror repo history survives runs.
# --delete cleans files that were removed from public/.
# --exclude='.git' keeps the staging git dir intact across runs.
mkdir -p "$STAGING"
rsync -a --delete --exclude='.git' "$PUBLIC/" "$STAGING/"
echo "Staged to: $STAGING"
echo

if [[ "$MODE" = "dry-run" ]]; then
  hr
  echo "Dry-run complete. Review $STAGING, then run with --push when ready."
  exit 0
fi

# --push path
if [[ -z "$MIRROR_REMOTE" ]]; then
  hr
  echo "PUSH requested but WORK_BRAIN_MIRROR_REMOTE is not set."
  echo "Set the env var to the mirror repo git URL, then re-run."
  exit 3
fi

cd "$STAGING"
if [[ ! -d .git ]]; then
  git init -q -b main
  git remote add origin "$MIRROR_REMOTE"
elif ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "$MIRROR_REMOTE"
fi
git add -A
if git diff --cached --quiet; then
  echo "No changes since last push."
  exit 0
fi
TS=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
git commit -q -m "mirror export $TS"
git push -q -u origin main
echo "Pushed to $MIRROR_REMOTE"

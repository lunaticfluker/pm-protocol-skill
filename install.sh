#!/usr/bin/env bash
set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SKILL_DIR="${CLAUDE_DIR}/skills/pm-protocol"
CLAUDE_MD="${CLAUDE_DIR}/CLAUDE.md"
REPO="lunaticfluker/pm-protocol-skill"
RAW="https://raw.githubusercontent.com/${REPO}/main"

echo "Installing pm-protocol..."

mkdir -p "${SKILL_DIR}"

# Install skill (always overwrite — updates are safe)
curl -fsSL "${RAW}/SKILL.md" -o "${SKILL_DIR}/SKILL.md"
echo "  [ok] skill: ${SKILL_DIR}/SKILL.md"

# Install global CLAUDE.md (back up if exists)
#
# The prompt reads from /dev/tty, not stdin. The documented install path is
#   curl -fsSL .../install.sh | bash
# and under a pipe bash's stdin IS the script, so a bare `read` consumes the
# next line of the script instead of the user's answer — silently taking the
# skip branch and never installing the global protocol at all.
#
# If there is no terminal (CI, non-interactive), default to SKIP: never
# overwrite a protocol file nobody was there to approve. Force with FORCE=1.
if [ -f "${CLAUDE_MD}" ]; then
  BACKUP="${CLAUDE_MD}.backup.$(date +%s)"
  echo "  [warn] ~/.claude/CLAUDE.md exists"

  if [ "${FORCE:-0}" = "1" ]; then
    yn="y"
    echo "         FORCE=1 — overwriting"
  elif [ -r /dev/tty ]; then
    read -r -p "         Overwrite? Existing will be backed up to ${BACKUP} (y/N) " yn < /dev/tty
  else
    yn="n"
    echo "         no terminal available — skipping (re-run with FORCE=1 to overwrite)"
  fi

  if [[ "${yn}" != "y" && "${yn}" != "Y" ]]; then
    echo "  [skip] global CLAUDE.md not modified"
    echo ""
    echo "Done. Skill installed. Global protocol not installed."
    exit 0
  fi
  cp "${CLAUDE_MD}" "${BACKUP}"
  echo "  [ok] backed up existing → ${BACKUP}"
fi
curl -fsSL "${RAW}/CLAUDE.md.template" -o "${CLAUDE_MD}"
echo "  [ok] global: ${CLAUDE_MD}"

echo ""
echo "pm-protocol installed."
echo ""
echo "Next steps:"
echo "  1. Start a Claude Code session in any project"
echo "  2. The protocol loads automatically — it will read your project CLAUDE.md + memory"
echo "  3. At session end, it auto-writes session log + blog draft + memory cleanup"
echo ""
echo "Docs: https://github.com/${REPO}"

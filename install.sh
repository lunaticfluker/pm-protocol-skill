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
if [ -f "${CLAUDE_MD}" ]; then
  BACKUP="${CLAUDE_MD}.backup.$(date +%s)"
  echo "  [warn] ~/.claude/CLAUDE.md exists"
  read -p "         Overwrite? Existing will be backed up to ${BACKUP} (y/N) " yn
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

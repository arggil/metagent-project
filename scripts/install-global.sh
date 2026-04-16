#!/usr/bin/env bash
set -euo pipefail

OPENCODE_GLOBAL_DIR="${HOME}/.config/opencode"
AGENTS_DIR="${OPENCODE_GLOBAL_DIR}/agents"
SKILLS_DIR="${OPENCODE_GLOBAL_DIR}/skills"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "========================================="
echo "  Metagent — Global Install"
echo "========================================="
echo ""

echo "Installing Metagent agent globally..."
echo "Target directory: ${AGENTS_DIR}"
echo ""

mkdir -p "$AGENTS_DIR"
mkdir -p "$SKILLS_DIR"

if [ -f "${PROJECT_DIR}/.opencode/agents/metagent.md" ]; then
  cp "${PROJECT_DIR}/.opencode/agents/metagent.md" "${AGENTS_DIR}/metagent.md"
  echo "✅ Agent installed: ${AGENTS_DIR}/metagent.md"
else
  echo "❌ Agent file not found: ${PROJECT_DIR}/.opencode/agents/metagent.md"
  exit 1
fi

echo ""
echo "Installing scaffold-logic skill globally..."
echo "Target directory: ${SKILLS_DIR}/scaffold-logic"
echo ""

mkdir -p "${SKILLS_DIR}/scaffold-logic"

if [ -f "${PROJECT_DIR}/.opencode/skills/scaffold-logic/SKILL.md" ]; then
  cp "${PROJECT_DIR}/.opencode/skills/scaffold-logic/SKILL.md" "${SKILLS_DIR}/scaffold-logic/SKILL.md"
  echo "✅ Skill installed: ${SKILLS_DIR}/scaffold-logic/SKILL.md"
else
  echo "❌ Skill file not found: ${PROJECT_DIR}/.opencode/skills/scaffold-logic/SKILL.md"
  exit 1
fi

echo ""
echo "========================================="
echo "  Global installation complete!"
echo "========================================="
echo ""
echo "Installed files:"
echo "  • ${AGENTS_DIR}/metagent.md"
echo "  • ${SKILLS_DIR}/scaffold-logic/SKILL.md"
echo ""
echo "The @metagent agent and scaffold-logic skill are now"
echo "available in any OpenCode project on this machine."
echo ""
echo "Note: The agent uses <provider/model> as a placeholder."
echo "Edit ${AGENTS_DIR}/metagent.md to set your preferred LLM model."
echo "For example, change the model line to:"
echo "  model: anthropic/claude-sonnet-4-20250514"
echo "  model: openai/gpt-4o"
echo "  model: opencode/gpt-4o"
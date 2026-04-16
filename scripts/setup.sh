#!/usr/bin/env bash
set -euo pipefail

echo "========================================="
echo "  Metagent — Setup"
echo "========================================="
echo ""

REQUIRED_TOOLS=("git" "node" "npm")
MISSING=0

for tool in "${REQUIRED_TOOLS[@]}"; do
  if ! command -v "$tool" &>/dev/null; then
    echo "❌ $tool is not installed. Please install it before continuing."
    MISSING=1
  else
    echo "✅ $tool found"
  fi
done

if [ "$MISSING" -eq 1 ]; then
  echo ""
  echo "Install the missing tools and run this script again."
  exit 1
fi

echo ""
echo "Creating directory structure..."

mkdir -p .opencode/agents
mkdir -p .opencode/skills
mkdir -p .github/workflows
mkdir -p scripts

echo "✅ Directory structure verified"
echo ""

echo "Configuring API keys..."
echo ""
echo "For OpenCode to work with GitHub Actions, you need to configure"
echo "the following secrets in your repository:"
echo ""
echo "  1. Go to Settings > Secrets and variables > Actions"
echo "  2. Add your provider's API keys (e.g., ANTHROPIC_API_KEY, OPENAI_API_KEY)"
echo "  3. Add OPENCODE_MODEL with your preferred model (e.g., anthropic/claude-sonnet-4-20250514)"
echo ""
echo "To configure OpenCode locally, run:"
echo "  opencode"
echo "  Then use /connect to link your LLM provider"
echo ""

echo "========================================="
echo "  Setup complete"
echo "========================================="
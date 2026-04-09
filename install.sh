#!/bin/bash
# second-brain-starter installer
# Downloads the /second-brain-setup wizard command into ~/.claude/commands/
# Run: curl -sL https://raw.githubusercontent.com/indecisiveid/second-brain-starter/main/install.sh | bash

set -e

REPO_RAW="https://raw.githubusercontent.com/indecisiveid/second-brain-starter/main"
COMMANDS_DIR="$HOME/.claude/commands"
WIZARD_FILE="$COMMANDS_DIR/second-brain-setup.md"

echo "→ second-brain-starter installer"
echo

# Check Claude Code is installed
if ! command -v claude &> /dev/null; then
  echo "✗ Claude Code not found."
  echo "  Install it first: https://claude.ai/code"
  echo "  Then re-run this installer."
  exit 1
fi
echo "✓ Claude Code detected: $(command -v claude)"

# Create commands directory if it doesn't exist
mkdir -p "$COMMANDS_DIR"
echo "✓ Commands directory ready: $COMMANDS_DIR"

# Warn if wizard already exists
if [ -f "$WIZARD_FILE" ]; then
  echo
  echo "⚠  $WIZARD_FILE already exists."
  read -p "   Overwrite? [y/N] " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted. Existing file preserved."
    exit 0
  fi
fi

# Download the wizard
echo "→ Downloading wizard..."
if curl -sSL -f "$REPO_RAW/commands/second-brain-setup.md" -o "$WIZARD_FILE"; then
  echo "✓ Installed: $WIZARD_FILE"
else
  echo "✗ Download failed. Check your internet connection and the repo URL."
  exit 1
fi

echo
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Done. Next steps:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo
echo "  1. cd into your projects folder"
echo "     (e.g.  cd ~/Projects  )"
echo
echo "  2. Start Claude Code:"
echo "     claude"
echo
echo "  3. Run the wizard:"
echo "     /second-brain-setup"
echo
echo "  The wizard takes ~5 minutes. Have fun."
echo

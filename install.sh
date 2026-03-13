#!/bin/bash

# Install script for CC_stateline
# This script installs the statusline script to Claude Code

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "🚀 Installing CC_stateline..."

# Check for jq dependency
if ! command -v jq &> /dev/null; then
    echo "⚠️  jq is not installed. Please install it first:"
    echo "   brew install jq  # macOS"
    echo "   sudo apt install jq  # Ubuntu/Debian"
    exit 1
fi

# Copy statusline script
cp "$SCRIPT_DIR/statusline-command.sh" "$CLAUDE_DIR/statusline-command.sh"
chmod +x "$CLAUDE_DIR/statusline-command.sh"

# Update settings.json if it exists
SETTINGS_FILE="$CLAUDE_DIR/settings.json"
if [ -f "$SETTINGS_FILE" ]; then
    echo "📝 Updating settings.json..."
    # Add statusLine configuration if not already present
    if ! grep -q '"statusLine"' "$SETTINGS_FILE"; then
        # Use a temporary file to modify JSON
        temp_file=$(mktemp)
        jq '. + {"statusLine": {"command": "~/.claude/statusline-command.sh"}}' "$SETTINGS_FILE" > "$temp_file"
        mv "$temp_file" "$SETTINGS_FILE"
    fi
else
    echo "📝 Creating settings.json..."
    echo '{"statusLine": {"command": "~/.claude/statusline-command.sh"}}' > "$SETTINGS_FILE"
fi

echo "✅ Installation complete!"
echo ""
echo "The statusline will show:"
echo "  [directory] model | session_name | @time"
echo ""
echo "Restart Claude Code to see the changes."

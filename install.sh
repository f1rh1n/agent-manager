#!/bin/bash

set -e

AGENT_DIR="$HOME/.claude/agents"
AGENT_FILE="agent-manager.md"
REPO_URL="https://raw.githubusercontent.com/pa1ncakes/agent-manager/main/agent-manager.md"

echo "🤖 Installing Agent Manager..."

# Create agents directory if it doesn't exist
if [ ! -d "$AGENT_DIR" ]; then
    echo "📁 Creating $AGENT_DIR..."
    mkdir -p "$AGENT_DIR"
fi

# Download the agent file
echo "⬇️  Downloading agent-manager.md..."
if command -v curl &> /dev/null; then
    curl -fsSL "$REPO_URL" -o "$AGENT_DIR/$AGENT_FILE"
elif command -v wget &> /dev/null; then
    wget -q "$REPO_URL" -O "$AGENT_DIR/$AGENT_FILE"
else
    echo "❌ Error: Neither curl nor wget is installed."
    echo "Please install curl or wget and try again."
    exit 1
fi

# Set proper permissions
chmod 644 "$AGENT_DIR/$AGENT_FILE"

echo "✅ Agent Manager installed successfully!"
echo ""
echo "📍 Location: $AGENT_DIR/$AGENT_FILE"
echo ""
echo "🚀 Usage:"
echo "   Open Claude Code and run:"
echo '   "Use agent-manager to create a [your-agent-name]"'
echo ""
echo "📚 Documentation: https://github.com/pa1ncakes/agent-manager"

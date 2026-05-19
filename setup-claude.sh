#!/bin/bash
# Run this once in the Replit shell to set up Claude Code

set -e

echo "Setting up Claude Code for Replit..."

# 1. Set CLAUDE_CONFIG_DIR so config persists in the workspace
export CLAUDE_CONFIG_DIR=/home/runner/workspace/.claude-user

# 2. Install claude-code locally (if not already in node_modules)
if ! command -v claude &> /dev/null && [ ! -f ./node_modules/.bin/claude ]; then
  echo "Installing @anthropic-ai/claude-code..."
  npm i @anthropic-ai/claude-code
else
  echo "Claude Code already installed."
fi

# 3. Add .claude-user to .gitignore if not already there
if [ -f .gitignore ]; then
  if ! grep -q ".claude-user" .gitignore; then
    echo "**/.claude-user" >> .gitignore
    echo "Added .claude-user to .gitignore"
  fi
else
  echo "**/.claude-user" > .gitignore
  echo "Created .gitignore with .claude-user entry"
fi

echo ""
echo "Done! Now run: CLAUDE_CONFIG_DIR=/home/runner/workspace/.claude-user npx claude"
echo "Complete the OAuth login, then you're set."

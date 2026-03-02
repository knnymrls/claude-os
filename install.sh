#!/bin/bash

# Claude OS Installer
# Sets up the personal OS for Claude Code

set -e

echo ""
echo "  ┌──────────────────────────────┐"
echo "  │        CLAUDE OS SETUP       │"
echo "  └──────────────────────────────┘"
echo ""

# Get the script's directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# --- Step 1: Get user info ---
read -p "  Your first name: " USER_NAME
read -p "  Your timezone (e.g., America/Chicago): " USER_TZ
USER_TZ=${USER_TZ:-"America/Chicago"}

read -p "  Obsidian vault path (leave blank to skip): " VAULT_PATH
if [ -n "$VAULT_PATH" ]; then
  # Expand ~ if present
  VAULT_PATH="${VAULT_PATH/#\~/$HOME}"
fi

echo ""

# --- Step 2: Copy slash commands ---
echo "  [1/4] Installing slash commands..."
mkdir -p ~/.claude/commands
cp "$SCRIPT_DIR"/commands/*.md ~/.claude/commands/

# Replace {{NAME}} placeholder in all command files
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS sed
  find ~/.claude/commands -name "*.md" -exec sed -i '' "s/{{NAME}}/$USER_NAME/g" {} +
  find ~/.claude/commands -name "*.md" -exec sed -i '' "s/{{TIMEZONE}}/$USER_TZ/g" {} +
else
  # Linux sed
  find ~/.claude/commands -name "*.md" -exec sed -i "s/{{NAME}}/$USER_NAME/g" {} +
  find ~/.claude/commands -name "*.md" -exec sed -i "s/{{TIMEZONE}}/$USER_TZ/g" {} +
fi
echo "  ✓ Commands installed to ~/.claude/commands/"

# --- Step 3: Detect auto-memory directory ---
echo "  [2/4] Setting up memory files..."

# Claude Code stores auto-memory based on the working directory.
# For home directory usage, the path pattern is:
# ~/.claude/projects/-Users-{username}/memory/
USERNAME=$(whoami)
MEMORY_DIR="$HOME/.claude/projects/-Users-$USERNAME/memory"

mkdir -p "$MEMORY_DIR"
for f in "$SCRIPT_DIR"/memory/*.md; do
  filename=$(basename "$f")
  if [ ! -f "$MEMORY_DIR/$filename" ]; then
    cp "$f" "$MEMORY_DIR/$filename"
  else
    echo "  ⚠ $filename already exists, skipping"
  fi
done

# Replace placeholders in memory files
if [[ "$OSTYPE" == "darwin"* ]]; then
  find "$MEMORY_DIR" -name "*.md" -exec sed -i '' "s/{{NAME}}/$USER_NAME/g" {} +
else
  find "$MEMORY_DIR" -name "*.md" -exec sed -i "s/{{NAME}}/$USER_NAME/g" {} +
fi
echo "  ✓ Memory files at $MEMORY_DIR"

# --- Step 4: Set up Obsidian vault ---
if [ -n "$VAULT_PATH" ]; then
  echo "  [3/4] Setting up Obsidian vault structure..."
  mkdir -p "$VAULT_PATH"/{Daily,Sessions,Projects,People,Captures,Templates}
  echo "  ✓ Vault structure created at $VAULT_PATH"

  # Update vault path in commands
  ESCAPED_VAULT=$(echo "$VAULT_PATH" | sed 's/\//\\\//g')
  if [[ "$OSTYPE" == "darwin"* ]]; then
    find ~/.claude/commands -name "*.md" -exec sed -i '' "s/{{VAULT_PATH}}/$ESCAPED_VAULT/g" {} +
    find "$MEMORY_DIR" -name "*.md" -exec sed -i '' "s/{{VAULT_PATH}}/$ESCAPED_VAULT/g" {} +
  else
    find ~/.claude/commands -name "*.md" -exec sed -i "s/{{VAULT_PATH}}/$ESCAPED_VAULT/g" {} +
    find "$MEMORY_DIR" -name "*.md" -exec sed -i "s/{{VAULT_PATH}}/$ESCAPED_VAULT/g" {} +
  fi
else
  echo "  [3/4] Skipping Obsidian vault (no path provided)"
fi

# --- Step 5: Generate CLAUDE.md ---
echo "  [4/4] Setting up CLAUDE.md..."
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
if [ ! -f "$CLAUDE_MD" ]; then
  cp "$SCRIPT_DIR/CLAUDE.md" "$CLAUDE_MD"
  if [[ "$OSTYPE" == "darwin"* ]]; then
    sed -i '' "s/{{NAME}}/$USER_NAME/g" "$CLAUDE_MD"
    sed -i '' "s/{{TIMEZONE}}/$USER_TZ/g" "$CLAUDE_MD"
    if [ -n "$VAULT_PATH" ]; then
      sed -i '' "s|{{VAULT_PATH}}|$VAULT_PATH|g" "$CLAUDE_MD"
    fi
  else
    sed -i "s/{{NAME}}/$USER_NAME/g" "$CLAUDE_MD"
    sed -i "s/{{TIMEZONE}}/$USER_TZ/g" "$CLAUDE_MD"
    if [ -n "$VAULT_PATH" ]; then
      sed -i "s|{{VAULT_PATH}}|$VAULT_PATH|g" "$CLAUDE_MD"
    fi
  fi
  echo "  ✓ CLAUDE.md created at $CLAUDE_MD"
else
  echo "  ⚠ CLAUDE.md already exists — not overwriting"
  echo "    See $SCRIPT_DIR/CLAUDE.md for the template"
fi

echo ""
echo "  ┌──────────────────────────────┐"
echo "  │          ALL SET!            │"
echo "  └──────────────────────────────┘"
echo ""
echo "  Next steps:"
echo "  1. Edit ~/.claude/CLAUDE.md with your info"
echo "  2. Connect MCP servers (calendar, project tracker, etc.)"
echo "  3. Open Claude Code and run /morning"
echo ""
echo "  Run /os anytime to see all available commands."
echo ""

#!/bin/bash
#
# StarCraft sounds for Claude Code
# Copies sound files and prints hook config for ~/.claude/settings.json
#
# What this script does (and nothing else):
#   1. Copies .mp3 files to ~/.claude/sounds/starcraft/
#   2. Prints the JSON hooks block to add to ~/.claude/settings.json
#
# What this script does NOT do:
#   - Modify your shell (.bashrc, .zshrc)
#   - Download anything from the internet
#   - Compile any binaries
#   - Modify ~/.claude/settings.json (you do that yourself, or ask your agent)
#

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOUND_DIR="$HOME/.claude/sounds/starcraft"

echo "StarCraft sounds for Claude Code"
echo "================================"
echo ""

# Detect OS for audio player
if [[ "$OSTYPE" == "darwin"* ]]; then
    PLAYER="afplay -v"
elif command -v paplay &>/dev/null; then
    PLAYER="paplay --volume"
elif command -v aplay &>/dev/null; then
    PLAYER="aplay"
else
    echo "Warning: No audio player found. Install pulseaudio or alsa-utils on Linux."
    echo "On macOS, afplay is built in."
    exit 1
fi

# Copy sounds
echo "Copying sounds to $SOUND_DIR ..."
mkdir -p "$SOUND_DIR"/{session-start,prompt-submit,task-complete,task-error,input-required}

cp "$SCRIPT_DIR"/sounds/session-start/*.mp3  "$SOUND_DIR/session-start/"
cp "$SCRIPT_DIR"/sounds/prompt-submit/*.mp3  "$SOUND_DIR/prompt-submit/"
cp "$SCRIPT_DIR"/sounds/task-complete/*.mp3  "$SOUND_DIR/task-complete/"
cp "$SCRIPT_DIR"/sounds/task-error/*.mp3     "$SOUND_DIR/task-error/"
cp "$SCRIPT_DIR"/sounds/input-required/*.mp3 "$SOUND_DIR/input-required/"

TOTAL=$(find "$SOUND_DIR" -name "*.mp3" | wc -l | tr -d ' ')
echo "Copied $TOTAL sound files."
echo ""

# Build the play command based on OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    PLAY_CMD_TEMPLATE='d=~/.claude/sounds/starcraft/FOLDER; f=\$(ls "\$d"/*.mp3 | sort -R | head -1); afplay -v VOL "\$f" &'
else
    PLAY_CMD_TEMPLATE='d=~/.claude/sounds/starcraft/FOLDER; f=\$(ls "\$d"/*.mp3 | shuf | head -1); paplay "\$f" &'
fi

echo "Done! Now add these hooks to ~/.claude/settings.json"
echo ""
echo "You can either:"
echo "  1. Copy the JSON below into your settings manually"
echo "  2. Ask your Claude Code agent: \"read install.sh and configure my hooks\""
echo ""
echo "--- Add this to ~/.claude/settings.json ---"
echo ""

if [[ "$OSTYPE" == "darwin"* ]]; then
cat << 'HOOKS'
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/session-start; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.5 \"$f\" &"
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/prompt-submit; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.3 \"$f\" &"
          }
        ]
      }
    ],
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-complete; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.5 \"$f\" &"
          }
        ]
      }
    ],
    "PostToolUseFailure": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-error; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.4 \"$f\" &"
          }
        ]
      }
    ],
    "Notification": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/input-required; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.5 \"$f\" &"
          }
        ]
      }
    ],
    "SubagentStop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-complete; f=$(ls \"$d\"/*.mp3 | sort -R | head -1); afplay -v 0.3 \"$f\" &"
          }
        ]
      }
    ]
  }
}
HOOKS
else
cat << 'HOOKS'
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/session-start; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/prompt-submit; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ],
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-complete; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ],
    "PostToolUseFailure": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-error; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ],
    "Notification": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/input-required; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ],
    "SubagentStop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "d=~/.claude/sounds/starcraft/task-complete; f=$(ls \"$d\"/*.mp3 | shuf | head -1); paplay \"$f\" &"
          }
        ]
      }
    ]
  }
}
HOOKS
fi

echo ""
echo "--- End hooks config ---"
echo ""
echo "Test a sound:  afplay ~/.claude/sounds/starcraft/session-start/GoodToGoSir.mp3"

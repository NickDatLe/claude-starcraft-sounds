# StarCraft Sounds for Claude Code

StarCraft: Brood War voice lines as audio feedback for [Claude Code](https://claude.ai/code) hooks. No install scripts piped from the internet, no shell modifications, no compiled binaries. Just `.mp3` files and JSON config.

Hear "SCV good to go, sir" when you start a session. "Job's finished" when a task completes. "I can't build there" when something fails. "Orders, Cap'n?" when Claude needs your input.

## Quick Setup

**One command for your agent:**

> Read the install.sh in this repo and set up StarCraft sounds for my Claude Code hooks.

Or do it manually:

### 1. Clone

```bash
git clone https://github.com/YOUR_USERNAME/claude-starcraft-sounds.git ~/dev/claude-starcraft-sounds
```

### 2. Copy sounds

```bash
chmod +x install.sh
./install.sh
```

This copies 36 `.mp3` files to `~/.claude/sounds/starcraft/` and prints the hooks JSON. It does **not** modify any config files — you do that.

### 3. Add hooks to `~/.claude/settings.json`

Merge the `hooks` block from the install output into your settings. If you already have a `~/.claude/settings.json`, add the hooks alongside your existing config:

<details>
<summary>macOS hooks config (click to expand)</summary>

```json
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
```

</details>

<details>
<summary>Linux hooks config (click to expand)</summary>

```json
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
```

</details>

### 4. Restart Claude Code

You should hear a StarCraft greeting on startup.

## How It Works

Claude Code [hooks](https://docs.anthropic.com/en/docs/claude-code/hooks) trigger shell commands at lifecycle events. Each hook picks a random `.mp3` from the matching folder and plays it in the background with `afplay` (macOS) or `paplay` (Linux).

```
Hook fires → ls sounds/*.mp3 | sort -R | head -1 → afplay → you hear a voice line
```

No network calls. No background processes. No dependencies beyond your OS audio player.

## Event Mapping

| Hook Event | When It Fires | Sound Folder | Volume | SC Equivalent |
|---|---|---|---|---|
| `SessionStart` | Open Claude Code / resume | `session-start/` | 50% | Unit produced |
| `UserPromptSubmit` | You send a message | `prompt-submit/` | 30% | Move order acknowledged |
| `Stop` | Claude finishes (with tool use) | `task-complete/` | 50% | Build complete |
| `PostToolUseFailure` | A tool call fails | `task-error/` | 40% | "Can't build there" / unit death |
| `Notification` | Claude needs permission/input | `input-required/` | 50% | Idle unit clicked |
| `SubagentStop` | A subagent finishes | `task-complete/` | 30% | Build complete (quieter) |

Note: `Stop` only fires when Claude used tools (ran commands, edited files, etc.). Pure text responses don't trigger it.

## Sound Library

### session-start/ — "Reporting for duty"

| File | Voice Line | Unit |
|---|---|---|
| `BattlecruiserOperational.mp3` | "Battlecruiser operational" | Battlecruiser |
| `DoctorIsIn.mp3` | "The doctor is in" | Medic |
| `ExplorerReporting.mp3` | "Explorer reporting" | Science Vessel |
| `GoodToGoSir.mp3` | "SCV good to go, sir" | SCV |
| `KerriganReporting.mp3` | "Lieutenant Kerrigan reporting" | Kerrigan |
| `ReadyToRollOut.mp3` | "Ready to roll out" | Siege Tank |
| `ReportinForDuty.mp3` | "Reportin' for duty" | SCV |

### prompt-submit/ — "Order acknowledged"

| File | Voice Line | Unit |
|---|---|---|
| `Absolutely.mp3` | "Absolutely" | Siege Tank |
| `Affirmative.mp3` | "Affirmative" | SCV |
| `BeAPleasure.mp3` | "It'd be a pleasure" | Kerrigan |
| `Engage.mp3` | "Engage" | Battlecruiser |
| `GoGoGo.mp3` | "Go go go!" | Marine |
| `IGotcha.mp3` | "I gotcha" | Kerrigan |
| `LetsMove.mp3` | "Let's move!" | Marine |
| `MakeItHappen.mp3` | "Make it happen" | Battlecruiser |
| `OrdersReceived.mp3` | "Orders received" | SCV |
| `Outstanding.mp3` | "Outstanding!" | Marine |
| `ReadyToRoast.mp3` | "Ready to roast" | Firebat |
| `RightAwaySir.mp3` | "Right away, sir" | SCV |
| `RockAndRoll.mp3` | "Rock 'n' roll!" | Marine |
| `RogerThat.mp3` | "Roger that" | SCV |
| `SetACourse.mp3` | "Set a course" | Battlecruiser |

### task-complete/ — "Job's done"

| File | Voice Line | Unit |
|---|---|---|
| `DoneAndDone.mp3` | "Done and done" | Siege Tank |
| `JobsFinished.mp3` | "Job's finished" | SCV |
| `PatchedUp.mp3` | "All patched up!" | Medic |

### task-error/ — "Something's wrong"

| File | Voice Line | Unit |
|---|---|---|
| `CantBuildThere.mp3` | "I can't build there" | SCV |
| `Death1.mp3` | Marine death grunt | Marine |
| `KerriganDeath.mp3` | Kerrigan death sound | Kerrigan |
| `SomethingsInTheWay.mp3` | "Something's in the way" | SCV |
| `WayBehindSchedule.mp3` | "Way behind schedule" | Battlecruiser |

### input-required/ — "Awaiting orders"

| File | Voice Line | Unit |
|---|---|---|
| `Commander.mp3` | "Commander?" | Marine |
| `OrdersCapn.mp3` | "Orders, Cap'n?" | SCV |
| `StandinBy.mp3` | "Standin' by" | Marine |
| `WaitingOnYou.mp3` | "I'm waiting on you" | Kerrigan |
| `WhatNow.mp3` | "What now?" | Kerrigan |
| `YesSir.mp3` | "Yes, sir?" | SCV |

## Customization

### Volume

Edit the `-v` value in `~/.claude/settings.json` (0.0 to 1.0):

```
afplay -v 0.5  →  50% volume
afplay -v 0.3  →  30% volume (subtle)
afplay -v 1.0  →  full blast
```

### Add/remove sounds

Drop `.mp3` files into or remove them from `~/.claude/sounds/starcraft/<event>/`. The hook picks randomly from whatever's in the folder. No config changes needed.

### Disable temporarily

Remove or comment out the `hooks` block in `~/.claude/settings.json`. Or delete specific events you don't want.

### Add more events

See [sound-mapping.md](sound-mapping.md) for all 17 available Claude Code hook events you can wire up.

## Unmapped Hook Events

These events have no sounds assigned but could be mapped:

| Hook Event | When It Fires | Idea |
|---|---|---|
| `PreToolUse` | Before a tool runs | Nuclear launch detected? |
| `PostToolUse` | After a tool succeeds | Subtle click/confirmation |
| `SubagentStart` | Subagent spawned | "Additional supply depots required" |
| `SessionEnd` | Session closes | "Carrier has arrived" (farewell) |
| `PreCompact` | Context compaction | "Not enough minerals" (running low) |
| `TaskCompleted` | Tracked task done | Same as task-complete |

## Credits

Sound files sourced from [PeonPing/og-packs](https://github.com/PeonPing/og-packs) (StarCraft packs: `sc_battlecruiser`, `sc_firebat`, `sc_kerrigan`, `sc_marine`, `sc_medic`, `sc_scv`, `sc_tank`, `sc_terran`, `sc_vessel`).

StarCraft and Brood War are trademarks of Blizzard Entertainment. Sound files are used under fair use for personal/educational purposes.

## License

MIT

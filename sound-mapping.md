# StarCraft Sound Mapping

## Active Mapping

| Hook Event | Sound Folder | Volume | SC Equivalent |
|---|---|---|---|
| `SessionStart` | `session-start/` (7 sounds) | 50% | Unit produced / selected |
| `UserPromptSubmit` | `prompt-submit/` (15 sounds) | 30% | Move/attack order acknowledged |
| `Stop` | `task-complete/` (3 sounds) | 50% | Build complete |
| `PostToolUseFailure` | `task-error/` (5 sounds) | 40% | "Can't build there" / unit death |
| `Notification` | `input-required/` (6 sounds) | 50% | Idle unit clicked |
| `SubagentStop` | `task-complete/` (3 sounds) | 30% | Build complete (quieter) |

## All Hook Events (17 total)

| # | Hook Event | When It Fires | Status |
|---|---|---|---|
| 1 | `SessionStart` | You open Claude Code or resume a session | ACTIVE |
| 2 | `UserPromptSubmit` | You hit enter on a message | ACTIVE |
| 3 | `Stop` | Claude finishes a response (with tool use) | ACTIVE |
| 4 | `PostToolUseFailure` | A tool call fails (command error, file not found, etc.) | ACTIVE |
| 5 | `Notification` | Claude needs permission or shows a prompt | ACTIVE |
| 6 | `SubagentStop` | A subagent (Task tool) finishes its work | ACTIVE |
| 7 | `PreToolUse` | Right before a tool executes (Bash, Edit, Read, etc.) | unmapped |
| 8 | `PostToolUse` | Right after a tool succeeds | unmapped |
| 9 | `SubagentStart` | A subagent is spawned | unmapped |
| 10 | `PreCompact` | Context window is being compacted | unmapped |
| 11 | `SessionEnd` | Session terminates (exit, /clear, logout) | unmapped |
| 12 | `TaskCompleted` | A tracked task is marked done | unmapped |
| 13 | `PermissionRequest` | Permission dialog about to show | unmapped |
| 14 | `ConfigChange` | A config file changes during session | unmapped |
| 15 | `TeammateIdle` | A teammate agent goes idle | unmapped |
| 16 | `WorktreeCreate` | A git worktree is created | unmapped |
| 17 | `WorktreeRemove` | A git worktree is removed | unmapped |

## Sound Inventory (36 total)

| # | File | Voice Line | Unit | Folder |
|---|---|---|---|---|
| 1 | `BattlecruiserOperational` | "Battlecruiser operational" | Battlecruiser | session-start |
| 2 | `DoctorIsIn` | "The doctor is in" | Medic | session-start |
| 3 | `ExplorerReporting` | "Explorer reporting" | Science Vessel | session-start |
| 4 | `GoodToGoSir` | "SCV good to go, sir" | SCV | session-start |
| 5 | `KerriganReporting` | "Lieutenant Kerrigan reporting" | Kerrigan | session-start |
| 6 | `ReadyToRollOut` | "Ready to roll out" | Siege Tank | session-start |
| 7 | `ReportinForDuty` | "Reportin' for duty" | SCV | session-start |
| 8 | `Absolutely` | "Absolutely" | Siege Tank | prompt-submit |
| 9 | `Affirmative` | "Affirmative" | SCV | prompt-submit |
| 10 | `BeAPleasure` | "It'd be a pleasure" | Kerrigan | prompt-submit |
| 11 | `Engage` | "Engage" | Battlecruiser | prompt-submit |
| 12 | `GoGoGo` | "Go go go!" | Marine | prompt-submit |
| 13 | `IGotcha` | "I gotcha" | Kerrigan | prompt-submit |
| 14 | `LetsMove` | "Let's move!" | Marine | prompt-submit |
| 15 | `MakeItHappen` | "Make it happen" | Battlecruiser | prompt-submit |
| 16 | `OrdersReceived` | "Orders received" | SCV | prompt-submit |
| 17 | `Outstanding` | "Outstanding!" | Marine | prompt-submit |
| 18 | `ReadyToRoast` | "Ready to roast" | Firebat | prompt-submit |
| 19 | `RightAwaySir` | "Right away, sir" | SCV | prompt-submit |
| 20 | `RockAndRoll` | "Rock 'n' roll!" | Marine | prompt-submit |
| 21 | `RogerThat` | "Roger that" | SCV | prompt-submit |
| 22 | `SetACourse` | "Set a course" | Battlecruiser | prompt-submit |
| 23 | `DoneAndDone` | "Done and done" | Siege Tank | task-complete |
| 24 | `JobsFinished` | "Job's finished" | SCV | task-complete |
| 25 | `PatchedUp` | "All patched up!" | Medic | task-complete |
| 26 | `CantBuildThere` | "I can't build there" | SCV | task-error |
| 27 | `Death1` | Marine death grunt | Marine | task-error |
| 28 | `KerriganDeath` | Kerrigan death sound | Kerrigan | task-error |
| 29 | `SomethingsInTheWay` | "Something's in the way" | SCV | task-error |
| 30 | `WayBehindSchedule` | "Way behind schedule" | Battlecruiser | task-error |
| 31 | `Commander` | "Commander?" | Marine | input-required |
| 32 | `OrdersCapn` | "Orders, Cap'n?" | SCV | input-required |
| 33 | `StandinBy` | "Standin' by" | Marine | input-required |
| 34 | `WaitingOnYou` | "I'm waiting on you" | Kerrigan | input-required |
| 35 | `WhatNow` | "What now?" | Kerrigan | input-required |
| 36 | `YesSir` | "Yes, sir?" | SCV | input-required |

## File Locations

- Sounds: `~/.claude/sounds/starcraft/<event-folder>/`
- Hook config: `~/.claude/settings.json`
- Source repo: `~/dev/claude-starcraft-sounds/`

## Sound Source

All sounds from [PeonPing/og-packs](https://github.com/PeonPing/og-packs) StarCraft packs:
`sc_battlecruiser`, `sc_firebat`, `sc_kerrigan`, `sc_marine`, `sc_medic`, `sc_scv`, `sc_tank`, `sc_terran`, `sc_vessel`

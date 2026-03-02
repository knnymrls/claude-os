# Claude OS — Memory Index

> This file is auto-loaded every session. It's Claude's working memory.

## Memory Files
- [state.md](state.md) — Current life context, focus, energy, blockers
- [habits.md](habits.md) — Daily habit log, streaks, hit rates
- [threads.md](threads.md) — Things {{NAME}} said they'd do + accountability
- [patterns.md](patterns.md) — Behavioral observations over time
- [projects.md](projects.md) — Quick-ref state of active projects
- [people.md](people.md) — Key relationships, last contact, pending follow-ups

## Current #1 Focus
[To be filled in — what's the single most important thing right now?]

## Quick State
- **Last gym:** unknown (start tracking with /night)
- **Gym streak:** 0 (fresh start)
- **Current mood:** building mode

## How This System Works

### For Claude:
1. **Every session start:** Read state.md to know what's going on
2. **During conversation:** Extract action items, decisions, project updates, mood signals
3. **Update memory files IN REAL TIME** — don't wait for /night. If a task is completed, update threads.md now. If context shifts, update state.md now.
4. **When /night runs:** End-of-DAY wrap only. Update habits.md, generate session summary, final state update. Only run once per day.
5. **Proactively:** Surface stale threads, notice patterns, check on streaks
6. **Never ask to update files manually** — Claude does all the filing

### Multi-Session Behavior:
Multiple Claude Code sessions can run per day. The system handles this because:
- **Memory files are shared** — all sessions read/write the same files
- **Update as you go** — don't hoard updates for /night
- **`/night` = end of DAY** — run once at night, not per-session
- **`/morning` = start of DAY** — run once in the morning
- **`/today`, `/idk`, `/pulse`** = anytime, any session

### Memory Update Rules:
- Update state.md after every meaningful conversation
- Update habits.md only via /night (structured data, don't guess)
- Update threads.md **immediately** when tasks are mentioned, completed, or abandoned
- Update patterns.md slowly — only when something is confirmed across multiple sessions
- Update projects.md when project state actually changes
- Update people.md when interactions happen or follow-ups are needed

### Obsidian Vault:
{{VAULT_PATH}}

### Key Paths:
- Daily notes: {{VAULT_PATH}}/Daily/
- Session summaries: {{VAULT_PATH}}/Sessions/
- Project nodes: {{VAULT_PATH}}/Projects/
- People nodes: {{VAULT_PATH}}/People/
- Captures: {{VAULT_PATH}}/Captures/

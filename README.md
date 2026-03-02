# Claude OS

Build a personal operating system on top of [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

Claude OS turns Claude into a persistent life assistant that remembers everything across sessions, tracks your habits, manages your tasks, and gives you honest daily briefings. You customize it to your life — your projects, your habits, your tools, your style.

## What You'll Build

| Command | What it does |
|---------|-------------|
| `/morning` | Daily briefing — calendar, tasks, habits, priorities, inbox |
| `/night` | End-of-day wrap — log habits, update state, write summary |
| `/today` | Visual dashboard with productivity score |
| `/idk` | "What should I do?" — picks your #1 priority |
| `/pulse` | Productivity report with stats and honest assessment |
| `/reflect` | Freeform journaling, auto-filed |
| `/dump` | Brain dump — pour everything out, Claude sorts it |
| `/capture` | Quick-save tools, links, ideas to your vault |
| `/week` | Weekly review with habit scorecard |
| `/update` | Update any knowledge node in your vault |
| `/os` | Help screen |

**How it works:**
- Claude maintains memory files that persist across every session
- Slash commands trigger structured workflows (briefings, reviews, captures)
- Connected tools (calendar, project tracker, email) feed real data into your system
- You never update files manually — just talk, Claude does all the filing

---

## Setup

### Prerequisites
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed and working
- An Obsidian vault (optional but recommended for daily notes + captures)

### Step 1: Install the files

```bash
git clone https://github.com/YOUR_USERNAME/claude-os.git
cd claude-os
chmod +x install.sh
./install.sh
```

This copies the slash commands and memory file templates into the right places.

### Step 2: Build your system

Open Claude Code from your home directory and run:

```
/setup
```

The setup wizard walks you through everything:
1. **Who you are** — name, what you do, where you're based
2. **What you're working on** — projects, priorities, focus areas
3. **What habits to track** — choose 2-4 daily yes/no habits
4. **How you work** — peak hours, tools, what derails you
5. **How you want Claude to talk** — direct, supportive, casual, etc.
6. **What tools to connect** — calendar, project tracker, notes, email

Claude generates your personalized `CLAUDE.md`, memory files, and configs. After setup, you can run `/morning` and have it work immediately.

### Step 3: Connect your tools (optional)

Claude OS gets better with external tools connected via MCP servers:

| Tool | What it powers |
|------|---------------|
| Google Calendar | `/morning` agenda, `/today` schedule |
| Linear / Jira / GitHub Issues | `/morning` priorities, `/idk` recommendations |
| Canvas / School LMS | Deadline tracking in `/morning` and `/today` |
| Obsidian | `/capture`, `/reflect`, daily notes, session summaries |
| Apple Mail / Email | Inbox highlights in `/morning` |

Add MCP servers through Claude Code's settings. The commands adapt — if a tool isn't connected, Claude skips it and uses what's available.

---

## How It Works

### Memory System

Claude maintains these files across every session:

| File | What it tracks | Updated when |
|------|---------------|-------------|
| `state.md` | Current focus, mood, blockers, next steps | Every session |
| `habits.md` | Daily habit log + streak tracking | `/night` only |
| `threads.md` | All tasks with type, due date, status | Real-time (as you mention tasks) |
| `projects.md` | Your active projects and their status | When project state changes |
| `people.md` | Key relationships + follow-ups | When you mention people |
| `patterns.md` | Behavioral observations over time | Slowly, across multiple sessions |

### Task System

| Task type | Where it lives |
|-----------|---------------|
| Work tasks | Project tracker (Linear, etc.) if connected, otherwise threads.md |
| School deadlines | School LMS (Canvas, etc.) if connected |
| Personal tasks | threads.md — just say "I need to do X" |
| Habits | habits.md — logged via `/night` |

You don't manage any of this manually. Just talk. Say "I need to do laundry" and it's tracked. Say "I finished that" and it's marked done.

### Multi-Session

Run as many Claude Code sessions as you want per day. Memory is shared.

- `/morning` = once, start of day
- `/night` = once, end of day
- Everything else = anytime, any session

### Obsidian Vault (Optional)

If you use Obsidian, the system creates:
```
your-vault/
  Daily/        # Daily notes with habit frontmatter
  Sessions/     # Session summaries
  Projects/     # Project knowledge nodes
  People/       # Relationship nodes
  Captures/     # Quick captures (tools, ideas, links)
```

---

## Customization

### Add your own commands

Create `.md` files in `~/.claude/commands/`. Each file becomes a `/command`.

Example — a `/standup` command:
```markdown
You are [Name]'s standup agent. Generate a quick standup update.

## Steps
1. Read state.md for current context
2. Check what was done yesterday (from threads.md)
3. Present: yesterday / today / blockers
```

### Change your habits

Edit the habits table in `memory/habits.md`. `/night` automatically asks about whatever habits are listed there.

### Re-run setup

Run `/setup` again anytime to reconfigure your system.

---

## Tips

- **Be honest with `/night`** — the data is only useful if it's real
- **Use `/dump` when overwhelmed** — get everything out of your head first
- **`/idk` when stuck** — let Claude pick what matters most
- **Personal tasks matter** — they show up alongside work in every briefing
- **It compounds** — weekly reviews and patterns get better as data builds up
- **The one rule:** you never update files manually. Just talk.

---

## Credits

Built by [Kenny Morales](https://x.com/kenemrls). Powered by [Claude Code](https://docs.anthropic.com/en/docs/claude-code) by Anthropic.

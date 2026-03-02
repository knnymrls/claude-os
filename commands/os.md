When /os is run, display this help guide. Render it exactly as written below — don't modify or summarize it. Just output it.

```
+------------------------------------------------------------------------------+
|                              CLAUDE OS                                        |
|                     Your system. Here's how it works.                        |
+------------------------------------------------------------------------------+

  DAILY COMMANDS (run once per day)
  ---------------------------------
  /morning     Start of day. Pulls calendar, tasks, email.
               Shows: agenda, habits, priorities, personal tasks.
               Creates today's daily note if needed.

  /night       End of day. Asks yes/nos for each habit.
               Updates habits, streaks, state. Writes session summary.
               Wraps everything up for tomorrow.

  ON-DEMAND (any session, anytime)
  ---------------------------------
  /today       Visual dashboard. Agenda + tasks + productivity score.
  /idk         "What should I do?" — picks your #1 priority + alternatives.
  /pulse       Productivity report (today/week/month). Stats + honest take.
  /dump        Pour out everything in your head. Claude sorts it all.
  /capture     Quick-save a tool, link, idea, inspo to Obsidian.
  /reflect     Journal freely. Claude files the important stuff.
  /update      Update an Obsidian node. Usage: /update [topic]

  WEEKLY
  ---------------------------------
  /week        Full weekly review. Habit scores, work output, assessment.

  HOW TASKS WORK
  ---------------------------------
  Work tasks (projects)      -> Project tracker (Linear, etc.) if connected
  School deadlines           -> School LMS (Canvas, etc.) if connected
  Personal tasks             -> threads.md — just say "I need to do X"
  One-off work tasks         -> threads.md — just mention it
  Habits                     -> habits.md — updated via /night

  Every thread has: type (work/personal/school), due date, status.
  Claude adds threads automatically when you mention tasks.
  Claude marks them done when you say you finished something.

  HOW MEMORY WORKS
  ---------------------------------
  Claude remembers everything across sessions. These files persist:

  state.md     What you're focused on, mood, blockers
  habits.md    Daily habit log + streaks
  threads.md   All your tasks with types + due dates
  projects.md  Your active projects and their status
  people.md    Key relationships + follow-ups
  patterns.md  Things Claude notices about you over time

  Memory updates happen IN REAL TIME during conversations.
  You never update files manually. Just talk.

  MULTI-SESSION
  ---------------------------------
  Run as many Claude Code sessions as you want per day.
  Memory is shared across all of them.
  /morning = once, first thing.  /night = once, end of day.
  Everything else = anytime, any session.

  THE ONE RULE
  ---------------------------------
  You never update files manually. Just talk. Claude does the filing.
```

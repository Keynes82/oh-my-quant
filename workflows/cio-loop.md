---
name: cio-loop
description: Fully autonomous multi-agent CIO system with kanban tracking and PM approval gate
version: 1.0.0
tags: [autonomous, cio, workflow, quant, kanban, agents]
---

# Workflow: CIO Loop

Five specialized agents, one CIO orchestrating. The portfolio manager sees a kanban board and gets a plain-English message when something needs approval. Nothing goes live without a human YES.

## Agents

| Agent | Role | Triggers |
|---|---|---|
| **CIO Agent** | Orchestrates, monitors, escalates | Always running |
| **PM Agent** | Triages factor backlog → kanban tickets | Hourly cron |
| **Research Agent** | Implements factors → backtests | PM assigns |
| **Risk Agent** | Reviews backtests → PM summary | Research completes |
| **Trading Agent** | Deploys, monitors, notifies | Merge + scheduled |
| **Data Agent** | Data quality, pipeline health | Scheduled + alerts |

## The Loop

```
CRON — every hour
  │
  ▼
PM AGENT: auto-factor-triage
  ├─ No actionable factors → "All caught up" → sleep
  ├─ Factor info incomplete → ask Research Agent to supplement → sleep
  └─ Factor scored + ticketed → kanban-task (backlog)
        │
        ▼
CIO AGENT: reviews backlog, assigns to Research Agent

RESEARCH AGENT: picks top backlog ticket
  ├─ kanban-task (in-progress)
  ├─ choose-engine → implement
  ├─ factor-qa-review
  ├─ backtest-run
  └─ ic-analysis
        │ kanban-task (review)
        ▼
RISK AGENT: overfitting-review + risk-exposure-check
  ├─ FAIL → kanban-task (blocked) → feedback to Research → Research fixes
  └─ PASS → CIO summary
        │ kanban-task (awaiting-approval)
        ▼
CIO AGENT: cio-approval
  ├─ YES → paper-trading / live-trading
  │     │
  │     ▼
  │  TRADING AGENT: post-live-monitoring
  │     ├─ health check PASS → kanban-task (done) → notify PM
  │     └─ health check FAIL → incident → alert PM → kanban-task (blocked)
  │
  ├─ NO  → feedback saved → redesign → kanban-task (backlog) → loop
  └─ LATER → remind in 2h → loop
```

## Kanban Board (what the PM sees)

```
Backlog       In Progress    Review         Awaiting Approval    Done
──────────    ───────────    ──────         ─────────────────    ────
#42 A03 v3.8  #38 A05 fix    A04 backtest   A01: Add to live     #39 A02 sunset
#44 New factor #45 A07 param  A06 IC drop    → Reply YES/NO       #37 A04 v2.1
#46 Data issue                                                   #35 A03 v3.7
```

## Monitoring (Trading Agent + Data Agent, always on)

Cron jobs Hermes sets up automatically:

```bash
hermes cron add "*/15 * * * *" "Run strategy-health-check on [live-strategy]"
hermes cron add "0 * * * *"    "Run auto-factor-triage for [repo]"
hermes cron add "0 9 * * *"    "Send cio-status-report to portfolio manager"
hermes cron add "0 6 * * *"    "Run data-quality-check"
```

## Multi-agent Execution

Hermes supports spawning up to 3 parallel sub-agents. In the CIO loop:
- The **CIO Agent** (main session) orchestrates and monitors
- It spawns **PM**, **Research**, **Risk**, **Trading** as sub-agents when assigning work
- Sub-agents share memory and kanban with the main session
- Max 3 parallel tasks at once (Hermes default)

## Setup

Run `scripts/setup-cio.sh` first (creates profiles, kanban, crons). Then tell Hermes:

```
Set up the CIO loop for [owner/repo].
Send approvals to me on [Telegram / Slack / Discord / WhatsApp].
```

Then lock persistent focus with `/goal` (Hermes v0.13+):

```
/goal Manage [owner/repo] as CIO. Triage factors hourly, implement top priority, send PM approval before going live. Never trade without YES.
```

`/goal` prevents context drift across long sessions — without it agents lose focus after many turns. Re-run `/goal` any time you restart the CIO session.

What Hermes does on setup:
1. Saves `quant-repo` and `approval-platform` to memory
2. Runs `hermes cron add` for triage, health check, and morning report
3. Confirms setup and shows the live kanban board

## Live Board

```bash
hermes kanban watch    # live dashboard — see all tasks in real time
hermes kanban list     # snapshot of current tasks
```

## Customization (tell Hermes anytime)

```
pause the CIO loop until Monday
only work on factor improvements this week
skip factor A03, it's blocked on data
make triage run every 30 minutes
show me the kanban board
what is the Research Agent working on right now?
```

Use `/steer` (v0.13+) to course-correct mid-run without interrupting the current task:
```
/steer prioritize the A05 fix above everything else
/steer skip backtests this sprint, we need to ship
```

## What the portfolio manager actually does

Receive a message. Read 10 lines. Reply YES or NO. That's it.

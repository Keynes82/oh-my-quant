---
name: auto-factor-triage
version: 1.0.0
description: Automatically triage and prioritize factors in the backlog
---

# Skill: Auto Factor Triage

## When to use

Hourly cron job or when asked to review the factor backlog.

## Input

- GitHub repo with factor library
- Factor metadata (IC, IR, version, last update, README sync status)
- Current kanban state

## Scoring Rules

| Condition | Score | Reason |
|-----------|-------|--------|
| \|IC\| < 2% or IR < 0.3 | +5 | Urgent improvement needed |
| Backtest failed or OOS degradation | +4 | Quality issue |
| PM recently mentioned | +3 | Business priority |
| README out of sync with code | +2 | Documentation debt |
| One factor already "In Progress" | Block | Focus constraint |
| Labeled "blocked" | Skip | External dependency |
| Live factor with drawdown > 5% | +10 | Emergency |

## Process

1. Fetch all factors from repo
2. Calculate score for each
3. Sort by score (descending)
4. Update kanban:
   - Score >= 8: Move to "urgent" column
   - Score 4-7: Keep in "backlog"
   - Score < 4: Move to "icebox"
5. Report top 5 to CIO Agent

## Output

```
Factor Triage Report — 2026-05-24 10:00

Urgent (action required):
#1 A03 球队硬币 v3.7 | Score: 8 | IC dropped to 1.8%, needs investigation
#2 A05 云开雾散 v2.1 | Score: 6 | README out of sync, OOS IC degraded

Backlog (ready to work):
#3 A07 草木皆兵 v1.0 | Score: 5 | New factor, needs backtest
#4 A01 适度冒险 v2.3 | Score: 4 | PM requested review

Icebox (low priority):
#5 A04 多空博弈 v2.1 | Score: 2 | Stable, no issues
```

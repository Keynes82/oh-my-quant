---
name: cio-status-report
version: 1.0.0
description: Daily status report for portfolio manager
---

# Skill: CIO Status Report

## When to use

Every morning at 9am, or when asked by portfolio manager.

## Format

```
📊 CIO Daily Report — 2026-05-24

═══════════════════════════════════════

🟢 LIVE STRATEGIES

A01 适度冒险    IC: 3.2%  PnL: +0.8%  Status: Normal
A03 球队硬币    IC: 2.9%  PnL: +1.2%  Status: Normal
A05 云开雾散    IC: 1.8%  PnL: -0.3%  Status: ⚠️ Watch

═══════════════════════════════════════

📋 IN PROGRESS

#38 A05 云开雾散 v2.2
  Research Agent fixing IC degradation
  ETA: Today 14:00

#42 A07 草木皆兵 v1.0
  Backtest running (65% complete)
  ETA: Tomorrow 10:00

═══════════════════════════════════════

⏳ AWAITING APPROVAL

#40 A01 适度冒险 v2.4
  Risk review passed. Ready for live.
  → Reply YES to deploy, NO to reject

═══════════════════════════════════════

🔴 BLOCKED

#45 A04 多空博弈 v2.2
  Blocked: Data source missing for 2024 Q4
  Data Agent investigating

═══════════════════════════════════════

📈 METRICS

- Factors in library: 15
- Live: 3
- Paper trading: 2
- Backlog: 5
- Average IC (live): 2.6%
- Portfolio Sharpe: 1.4
- Max drawdown: 8.2%

═══════════════════════════════════════

⚠️ ALERTS

1. A05 IC dropped below 2% threshold. Monitoring closely.
2. Data delay for cn_stock_bar1d yesterday. Resolved at 07:30.

═══════════════════════════════════════

Next: A07 backtest completion expected tomorrow.
```

## Rules

- Keep under 30 lines
- Lead with what matters
- Use emojis for quick scanning
- Never include code, file names, or error traces
- Always include one clear action item for PM

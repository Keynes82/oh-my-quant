---
name: strategy-health-check
version: 1.0.0
description: Real-time health monitoring for live trading strategies
---

# Skill: Strategy Health Check

## When to use

Every 15 minutes for live strategies, or when investigating an alert.

## Checks

### 1. P&L Status
```
- Daily P&L: [X]%
- MTD P&L: [Y]%
- YTD P&L: [Z]%
- vs Benchmark: [B]%

Alerts:
- Daily loss > 2%: 🟡 Warning
- Daily loss > 5%: 🔴 Critical
- 3 consecutive losing days: 🟡 Warning
```

### 2. Position Status
```
- Target positions: [N] stocks
- Actual positions: [M] stocks
- Deviation: [D]%

Alerts:
- Deviation > 10%: 🟡 Warning
- Missing position for > 1 hour: 🔴 Critical
```

### 3. Execution Quality
```
- Avg slippage: [S] bps
- Fill rate: [F]%
- Order rejection rate: [R]%

Alerts:
- Slippage > 5 bps: 🟡 Warning
- Fill rate < 90%: 🟡 Warning
- Rejection rate > 5%: 🔴 Critical
```

### 4. Factor Performance
```
- Live IC (5-day): [IC]%
- Backtest IC: [BT_IC]%
- Deviation: [DEV]%

Alerts:
- |Deviation| > 30%: 🟡 Warning
- Live IC < 0 for 5 days: 🔴 Critical
```

### 5. System Health
```
- Data latency: [L] seconds
- Last data update: [T]
- API response time: [R] ms

Alerts:
- Data latency > 5 min: 🔴 Critical
- API timeout: 🔴 Critical
```

## Output

```
Strategy Health Check — [Strategy Name]
Time: 2026-05-24 14:30:00

┌─────────────────┬──────────┬──────────┬──────────┐
│ Check           │ Value    │ Threshold│ Status   │
├─────────────────┼──────────┼──────────┼──────────┤
│ Daily P&L       │ +0.5%    │ > -2%    │ 🟢 OK    │
│ Position dev    │ 3%       │ < 10%    │ 🟢 OK    │
│ Slippage        │ 2 bps    │ < 5 bps  │ 🟢 OK    │
│ Fill rate       │ 98%      │ > 90%    │ 🟢 OK    │
│ Live IC         │ 2.8%     │ > 0%     │ 🟢 OK    │
│ Data latency    │ 12s      │ < 5min   │ 🟢 OK    │
└─────────────────┴──────────┴──────────┴──────────┘

Status: 🟢 ALL CLEAR
```

## Emergency Procedures

### 🔴 Critical Alert
1. Immediately notify CIO Agent
2. CIO Agent notifies portfolio manager
3. Consider reducing position by 50%
4. Investigate root cause
5. Document incident

### 🟡 Warning
1. Log to monitoring dashboard
2. Notify CIO Agent in next status report
3. Research Agent investigates if factor-related
4. Trading Agent investigates if execution-related

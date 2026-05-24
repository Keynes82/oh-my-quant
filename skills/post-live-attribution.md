---
name: post-live-attribution
version: 1.0.0
description: Performance attribution after strategy goes live
---

# Skill: Post-Live Attribution

## When to use

Daily, weekly, and monthly for live strategies.

## Daily Attribution

```
Daily P&L Attribution — [Strategy Name] — 2026-05-24

Total return: +0.45%
Benchmark return: +0.30%
Excess return: +0.15%

Attribution:
┌─────────────────┬──────────┬──────────┐
│ Factor          │ Return   │ Weight   │
├─────────────────┼──────────┼──────────┤
│ A01 适度冒险     │ +0.20%   │ 25%      │
│ A03 球队硬币     │ +0.18%   │ 25%      │
│ A05 云开雾散     │ -0.05%   │ 25%      │
│ Market beta      │ +0.12%   │ —        │
│ Execution cost   │ -0.08%   │ —        │
│ Other            │ +0.08%   │ —        │
└─────────────────┴──────────┴──────────┘
```

## Weekly Report

```
Weekly Performance — Week of 2026-05-19

Return: +2.1%
Benchmark: +1.5%
Alpha: +0.6%
Sharpe (weekly): 1.8
Max drawdown: -0.8%

Factor contribution:
- A01: +0.8% (IC: 3.2%)
- A03: +0.6% (IC: 2.9%)
- A05: -0.2% (IC: 1.8%) ⚠️

Risk metrics:
- Beta: 1.05
- Volatility: 12% annualized
- VaR (95%): -1.2%

Actions:
- Monitor A05 closely. IC below 2% threshold.
```

## Monthly Review

```
Monthly Review — May 2026

Performance:
- Return: +4.5%
- Benchmark: +3.2%
- Alpha: +1.3%
- Sharpe: 1.6
- Max drawdown: -3.2%
- Calmar: 1.4

Factor health:
┌──────┬────────┬────────┬────────┬──────────┐
│Factor│ Weight │ Live IC│ BT IC  │ Status   │
├──────┼────────┼────────┼────────┼──────────┤
│ A01  │  25%   │  3.1%  │  3.2%  │ 🟢 Healthy│
│ A03  │  25%   │  2.8%  │  2.9%  │ 🟢 Healthy│
│ A05  │  25%   │  1.7%  │  2.1%  │ 🟡 Degrade│
│ A07  │  25%   │  2.5%  │  2.6%  │ 🟢 Healthy│
└──────┴────────┴────────┴────────┴──────────┘

Decisions:
1. Reduce A05 weight from 25% to 15%
2. Increase A01 weight from 25% to 30%
3. Research new factor candidate (A09)

Next month focus:
- A05 investigation (Research Agent)
- A09 backtest (Research Agent)
- Risk model update (Risk Agent)
```

## Sunset Criteria

A factor should be considered for sunset when:
- Live IC < 1% for 3 consecutive months
- Sharpe < 0.5 for 6 months
- Max drawdown > 20%
- Correlation with existing factors > 0.8 (redundant)
- Capacity constraint reached

Sunset process:
1. Research Agent writes sunset report
2. Risk Agent reviews impact on portfolio
3. CIO Agent presents to portfolio manager
4. Gradual wind-down over 1 month
5. Post-mortem analysis

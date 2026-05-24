---
name: ic-analysis
version: 1.0.0
description: IC/IR analysis for factor quality assessment
---

# Skill: IC Analysis

## When to use

After backtest completion to evaluate factor predictive power.

## Metrics

### 1. IC (Information Coefficient)
```
IC = corr(factor_value, future_return, method='spearman')

Mean IC: Average IC across all periods
IC Std: Standard deviation of IC
IR = Mean IC / IC Std (Information Ratio)
```

### 2. IC by Period
```
- Yearly IC breakdown
- Monthly IC heatmap
- IC decay (1-day, 5-day, 10-day, 20-day)
```

### 3. IC by Group
```
- By industry
- By market cap quintile
- By volatility quintile
```

### 4. IC Distribution
```
- Histogram
- % of periods with IC > 0
- % of periods with |IC| > 2%
```

### 5. Turnover Analysis
```
- Weekly turnover
- Annual turnover
- Turnover vs IC correlation
```

## Output

```
IC Analysis Report — [Factor Name] v[Version]

Overall:
- Mean IC: [X]%
- IC Std: [Y]%
- IR: [Z]
- IC > 0: [P]%

By Year:
┌──────┬────────┬────────┬──────┐
│ Year │ Mean IC│ IC Std │  IR  │
├──────┼────────┼────────┼──────┤
│ 2022 │  2.5%  │  8.1%  │ 0.31 │
│ 2023 │  3.1%  │  7.5%  │ 0.41 │
│ 2024 │  2.8%  │  8.3%  │ 0.34 │
│ 2025 │  3.5%  │  7.2%  │ 0.49 │
└──────┴────────┴────────┴──────┘

Decay:
- 1-day IC:  [D1]%
- 5-day IC:  [D5]%
- 10-day IC: [D10]%
- 20-day IC: [D20]%

Assessment: [Strong / Moderate / Weak]
```

## Thresholds

| Metric | Strong | Moderate | Weak |
|--------|--------|----------|------|
| Mean IC | > 3% | 2-3% | < 2% |
| IR | > 0.4 | 0.3-0.4 | < 0.3 |
| IC > 0% | > 55% | 50-55% | < 50% |

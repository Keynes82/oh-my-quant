---
name: risk-exposure-check
version: 1.0.0
description: Risk exposure analysis for portfolio and factors
---

# Skill: Risk Exposure Check

## When to use

Before paper trading or live trading, and monthly for live strategies.

## Checks

### 1. Industry Exposure
```
Target: Neutral (equal to benchmark)
Limit: ±5% deviation

Report:
┌─────────────┬──────────┬──────────┬──────────┐
│ Industry    │ Portfolio│ Benchmark│ Deviation│
├─────────────┼──────────┼──────────┼──────────┤
│ 制造业       │   18%    │   15%    │  +3% ✅  │
│ IT互联网     │   12%    │   10%    │  +2% ✅  │
│ 金融         │    8%    │   12%    │  -4% ✅  │
└─────────────┴──────────┴──────────┴──────────┘
```

### 2. Market Cap Exposure
```
Target: Neutral
Limit: ±0.5 standard deviations

Report:
- Portfolio avg market cap: [X]B
- Benchmark avg market cap: [Y]B
- Z-score: [Z]
```

### 3. Beta Exposure
```
Target: 1.0 (market neutral if hedge)
Limit: ±0.3

Report:
- Portfolio beta: [B]
- Status: [Within limit / Exceeds limit]
```

### 4. Liquidity Exposure
```
- Avg daily turnover: [T]%
- Min daily turnover: [min]%
- Limit: All positions > 1% daily turnover
```

### 5. Concentration Risk
```
- Max single stock: [X]%
- Limit: < 20%
- Top 5 concentration: [Y]%
- Limit: < 60%
```

### 6. Turnover
```
- Annual turnover: [T]x
- Limit: < 10x
- Weekly turnover: [W]%
```

## Output

```
Risk Exposure Report — [Strategy Name]

┌─────────────────────┬──────────┬──────────┬──────────┐
│ Check               │ Value    │ Limit    │ Status   │
├─────────────────────┼──────────┼──────────┼──────────┤
│ Industry deviation  │ ±3%      │ ±5%      │ ✅ PASS  │
│ Market cap z-score  │ 0.2      │ ±0.5     │ ✅ PASS  │
│ Beta                │ 1.1      │ ±0.3     │ ✅ PASS  │
│ Min liquidity       │ 2.1%     │ > 1%    │ ✅ PASS  │
│ Max concentration   │ 18%      │ < 20%   │ ✅ PASS  │
│ Annual turnover     │ 8x       │ < 10x   │ ✅ PASS  │
└─────────────────────┴──────────┴──────────┴──────────┘

Overall: ✅ PASS — Safe to proceed
```

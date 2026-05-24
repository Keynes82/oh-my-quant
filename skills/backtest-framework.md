---
name: backtest-framework
version: 1.0.0
description: Standardized backtest execution for A-share factors
---

# Skill: Backtest Framework

## When to use

When Research Agent needs to run a factor backtest.

## Standards

### Entry/Exit Rules
```
Entry: First trading day of week, opening price
Exit: Last trading day of week, closing price
Rebalance: Weekly
```

### Capital & Position
```
Initial capital: 200,000 CNY
Max holdings: 5 stocks
Position sizing: Equal weight (20% each)
```

### Costs
```
Commission: 0.02% (万2)
Slippage: 0.01% (optional, for sensitivity test)
Tax: Not included (simplified)
```

### Data Sources
```
Factor data: daikin01 (wide table)
Price data: cn_stock_bar1d
Period: 20220101 - 20251231
```

### Universe
```
A-share main board
Exclude: ST, *ST, suspended, newly listed (< 60 days)
```

## Execution Steps

1. Load factor values from daikin01
2. Load price data from cn_stock_bar1d
3. Merge and align dates
4. Apply universe filters
5. Rank stocks by factor value
6. Select top 5 (or bottom 5 for short)
7. Simulate weekly rebalancing
8. Calculate returns, costs, NAV
9. Output metrics

## Output Metrics

```
Backtest Report — [Factor Name] v[Version]

Performance:
- Total return: [X]%
- Annualized return: [Y]%
- Sharpe ratio: [Z]
- Max drawdown: [D]%
- Calmar ratio: [C]

Factor Quality:
- IC mean: [IC]%
- IC std: [IC_std]%
- IR: [IR]
- IC > 0 ratio: [R]%

Turnover:
- Annual turnover: [T]x
- Average holding period: [H] days

Risk:
- Beta: [B]
- Alpha: [A]%
- Information ratio: [IR]
```

## Files

- Input: `因子代码.py`
- Output: `backtests/[factor_name]_v[version]_backtest.csv`
- Summary: Append to `因子回测结果记录.json`

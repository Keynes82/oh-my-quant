---
name: factor-to-live
description: Full lifecycle from a raw factor idea to live trading
version: 1.0.0
tags: [quant, workflow, factor, backtest, live-trading]
---

# Workflow: Factor to Live

Full lifecycle from a raw factor idea to a running, monitored live strategy.

## Invoke

```
tell hermes: start a new factor
tell hermes: run the factor-to-live workflow
```

## Steps

### 1. clarify-requirements
Ask 7 structured questions. Save answers to Hermes memory.
Do not proceed until all 7 are answered.

Key questions for quant factors:
- What is the economic intuition behind this factor?
- What data sources are needed?
- What is the expected IC/IR?
- What is the target turnover?
- What is the expected capacity?
- What are the risk constraints?
- What is the sunset criteria?

### 2. factor-design-doc
Generate FACTOR_SPEC.md from requirements. Save to memory and project directory.
If there are open questions, resolve them before continuing.

Factor spec must include:
- Mathematical definition
- Input data requirements
- Calculation steps
- Expected correlation with existing factors
- Parameter space

### 3. implement-with-claude-code or implement-with-codex
Pass full context (spec + data requirements) to the coding engine.
Wait for implementation to complete.

### 4. factor-qa-review
Research Agent self-check:
- No future functions
- Consistent baseline
- Parameter sanity
- Code style

### 5. backtest-run
Run autonomous backtest following standards:
- Entry: First trading day of week, opening price
- Exit: Last trading day of week, closing price
- Capital: 200,000
- Holdings: 5 stocks
- Commission: 0.02%
- Period: 20220101-20251231

### 6. ic-analysis
Calculate and report:
- IC mean, std, IR
- IC by year, by industry
- Turnover analysis
- Decile spread

### 7. overfitting-review
Risk Agent statistical tests:
- Out-of-sample vs in-sample IC deviation < 30%
- Bonferroni correction for multiple testing
- CSCV (if applicable)
- Parameter sensitivity

### 8. risk-exposure-check
Risk Agent checks:
- Industry deviation < ±5%
- Market cap exposure < ±0.5 std
- Beta exposure < ±0.3
- Turnover < 10x annual

### 9. cio-approval
CIO Agent compiles report and submits to portfolio manager for approval.

Report format:
```
Factor: [Name] v[Version]
IC: [X]% (in-sample), [Y]% (out-of-sample)
IR: [Z]
Sharpe: [S]
Max Drawdown: [D]%
Capacity: [C]M
Risk Level: Green/Yellow/Red
Recommendation: Approve / Reject / More Testing
```

### 10. paper-trading
Run on simulated account for 1-3 months.
Compare live results with backtest.
Acceptable deviation: < 5%

### 11. live-trading
Deploy to live account with position limits.
Trading Agent monitors execution.

### 12. post-live-monitoring
- Daily P&L attribution
- Weekly factor performance report
- Monthly strategy review
- Quarterly rebalancing decision

## Resuming

If the session ends mid-workflow:
```
tell hermes: we were running factor-to-live for [factor-name].
We completed [last step]. Continue from [next step].
```

Hermes loads prior memory and continues.

## Variations

**Factor iteration (existing factor):** Start at step 3.
**Emergency fix (live factor bug):** Start at step 3, skip to step 11 after fix.
**Factor sunset:** Start at step 12, decision to wind down.

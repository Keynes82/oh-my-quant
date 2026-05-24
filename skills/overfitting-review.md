---
name: overfitting-review
version: 1.0.0
description: Statistical tests to detect overfitting in backtest results
---

# Skill: Overfitting Review

## When to use

After backtest is complete, before strategy goes to paper trading.

## Tests

### 1. Out-of-Sample Validation
```
In-sample IC:     [X]%
Out-of-sample IC: [Y]%
Retention:        [Y/X * 100]%

Threshold: >= 70%
```

### 2. Bonferroni Correction
```
Number of combinations tested: [N]
Best Sharpe ratio: [S]
p-value (uncorrected): [p]
p-value (Bonferroni): [p * N]

Threshold: p > 0.05
```

### 3. CSCV (Combinatorially Symmetric Cross-Validation)
```
If available, run CSCV to estimate probability of backtest overfitting.
PBO (Probability of Backtest Overfitting): [PBO]%

Threshold: PBO < 50%
```

### 4. Parameter Sensitivity
```
Test factor with ±10%, ±20% parameter variation.
IC stability: [stable / unstable]

Threshold: IC change < 30% for ±20% parameter change
```

### 5. Subsample Stability
```
Test on random 50% subsamples (10 iterations).
IC mean: [mean], std: [std]

Threshold: std/mean < 0.5
```

## Output

```
Overfitting Review Report

Factor: [Name] v[Version]
Date: [Date]

┌─────────────────────────────┬──────────┬──────────┐
│ Test                        │ Result   │ Status   │
├─────────────────────────────┼──────────┼──────────┤
│ OOS Validation              │ 75%      │ PASS     │
│ Bonferroni Correction       │ p=0.03   │ FAIL     │
│ CSCV PBO                    │ N/A      │ SKIP     │
│ Parameter Sensitivity       │ Stable   │ PASS     │
│ Subsample Stability         │ 0.4      │ PASS     │
└─────────────────────────────┴──────────┴──────────┘

Overall: FAIL (Bonferroni correction failed)
Recommendation: Reduce parameter space or increase holdout period.
```

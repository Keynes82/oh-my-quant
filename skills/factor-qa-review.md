---
name: factor-qa-review
version: 1.0.0
description: Pre-backtest checklist for factor code quality
---

# Skill: Factor QA Review

## When to use

Before running backtest on any new or modified factor.

## Checklist

### Code Quality
- [ ] No future functions (using data not available at decision time)
- [ ] Consistent baseline used (single source of truth for overall metrics)
- [ ] Parameter values within reasonable range
- [ ] Code style follows project conventions
- [ ] Comments explain economic intuition

### Data Integrity
- [ ] Factor values within reasonable range (no NaN, inf, extreme outliers)
- [ ] Coverage ratio > 80% (stocks with valid factor value)
- [ ] No look-ahead bias
- [ ] Data frequency matches intended use

### Documentation
- [ ] README.md synced with code version
- [ ] Version number matches code header
- [ ] File list in README is complete
- [ ] "Recommended version" label is correct
- [ ] Changelog updated

### Performance Sanity
- [ ] Expected IC range: 1% - 8%
- [ ] Expected IR range: 0.2 - 1.0
- [ ] Turnover < 20x annual
- [ ] Max drawdown < 30%

## Output

```
Factor QA Review — A03 球队硬币 v3.7

Status: PASS / FAIL / NEEDS_FIX

Issues:
- [ ] Issue 1 (severity: high/medium/low)
- [ ] Issue 2

Recommendations:
- Fix issue 1 before backtest
- Consider parameter tuning for issue 2
```

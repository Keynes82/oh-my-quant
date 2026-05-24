---
name: onboarding
version: 1.0.0
description: Onboard a new quant researcher to the team
---

# Skill: Onboarding

## When to use

When a new researcher joins the team.

## Steps

### 1. Environment Setup
```bash
# Clone repos
git clone git@github.com:[owner]/quant-factor-research.git
git clone git@github.com:[owner]/group-insurance-quoter.git

# Python environment
cd quant-factor-research
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Verify
python -m pytest tests/ -v
```

### 2. Data Access
- BigQuant account setup
- daikin00/daikin01 access
- cn_stock_bar1d access
- Alternative data sources

### 3. Workflow Training
- Read `factor-to-live` workflow
- Read `cio-loop` workflow
- Practice with A01 factor (simplest)
- Shadow a senior researcher for one factor cycle

### 4. Standards
- Coding style guide
- Backtest standards
- README sync requirements
- Version control conventions

### 5. First Task
- Improve an existing factor (not create new)
- Run full `factor-to-live` workflow
- Get approval from CIO Agent

## Checklist

- [ ] GitHub access granted
- [ ] BigQuant account created
- [ ] Python environment working
- [ ] First backtest run successfully
- [ ] First factor QA review passed
- [ ] First PR merged
- [ ] CIO loop orientation complete

---
name: clarify-requirements
version: 1.0.0
description: Ask 7 structured questions before starting any quant project
---

# Skill: Clarify Requirements

## When to use

At the start of any new factor, strategy, or quant project.

## The 7 Questions

1. **What problem does this solve? Who encounters it and how often?**
   - Example: "Manual backtest result merging takes 2 hours every week"

2. **Who are the primary users?**
   - Example: "Quant researchers, portfolio managers, traders"

3. **What are the top 3 features for V1, in priority order?**
   - Example: "1) Auto-merge backtest CSV 2) Factor combination optimizer 3) Performance visualization"

4. **What is explicitly OUT of scope for V1?**
   - Example: "No real-time trading, no minute-level data, no ML"

5. **Tech stack preferences or constraints?**
   - Example: "Must use BigQuant/daikin, Python only, Streamlit for UI"

6. **Hard constraints: deadline, budget, mandatory integrations?**
   - Example: "MVP in 2 weeks, must connect to existing factor library"

7. **How do we measure success after 30 days?**
   - Example: "Save 3 hours/week manual work, 50% faster factor onboarding"

## Output

Save answers to Hermes memory and generate `PRODUCT_BRIEF.md`.

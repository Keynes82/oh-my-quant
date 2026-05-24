#!/usr/bin/env bash
set -e

PROJECT_DIR="$(pwd)"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OMQ_DIR="$(dirname "$SCRIPT_DIR")"

echo "Oh My Quant — Project Bootstrap"
echo "================================="
echo "Project: $PROJECT_DIR"
echo ""

# Guard: don't bootstrap oh-my-quant itself
if [ "$PROJECT_DIR" = "$OMQ_DIR" ]; then
  echo "[ERROR] Run bootstrap-quant.sh from your project directory, not from oh-my-quant."
  exit 1
fi

CREATED=0

# ── AGENTS.md ────────────────────────────────────────────────────────────────
if [ ! -f "$PROJECT_DIR/AGENTS.md" ]; then
  cat > "$PROJECT_DIR/AGENTS.md" << 'AGENTS_EOF'
# AGENTS

This file is for AI agents (Hermes, Claude Code, Codex) working in this quant project.

## Project Overview

TODO: Describe what this quant project does, what factors it covers, and what problem it solves.

## Build Commands

```bash
source venv/bin/activate
python -m pytest tests/ -v
python src/main.py
```

## Architecture

TODO: Describe data flow and factor ownership.

## Data Sources

- Factor data: daikin01 (BigQuant)
- Price data: cn_stock_bar1d
- Alternative data: TODO

## Backtest Standards

- Entry: First trading day of week, opening price
- Exit: Last trading day of week, closing price
- Capital: 200,000 CNY
- Holdings: 5 stocks
- Commission: 0.02%
- Period: 20220101-20251231

## Engine Guidance

- Complex multi-file changes, new factors → Claude Code
- Quick targeted fixes, single-file changes → Codex
- Deploy, monitor, notify, schedule → Hermes
- Not sure? Tell Hermes: run choose-engine

## Monitoring

- Health check: Run backtest on A01 weekly
- Error tracking: Backtest result validation
- Data quality: Daily data completeness check

## Commit Conventions

- One commit per meaningful change
- Never commit API keys or credentials
- Include backtest results in commit message for factor changes
AGENTS_EOF
  echo "[CREATED] AGENTS.md"
  CREATED=$((CREATED + 1))
else
  echo "[SKIP]    AGENTS.md already exists"
fi

# ── .env.example ─────────────────────────────────────────────────────────────
if [ ! -f "$PROJECT_DIR/.env.example" ]; then
  cat > "$PROJECT_DIR/.env.example" << 'ENV_EOF'
# BigQuant
BIGQUANT_USERNAME=your-username
BIGQUANT_PASSWORD=your-password

# Data paths
FACTOR_DATA_PATH=/path/to/daikin01
PRICE_DATA_PATH=/path/to/cn_stock_bar1d

# Backtest config
INITIAL_CAPITAL=200000
MAX_HOLDINGS=5
COMMISSION_RATE=0.0002

# Notifications
SLACK_WEBHOOK_URL=your-slack-webhook

# GitHub
GITHUB_TOKEN=your-token
GITHUB_REPO=owner/repo
ENV_EOF
  echo "[CREATED] .env.example"
  CREATED=$((CREATED + 1))
else
  echo "[SKIP]    .env.example already exists"
fi

# ── .gitignore ───────────────────────────────────────────────────────────────
if [ ! -f "$PROJECT_DIR/.gitignore" ]; then
  cat > "$PROJECT_DIR/.gitignore" << 'GITIGNORE_EOF'
# Environment
.env
venv/
__pycache__/
*.pyc

# Data
data/raw/
data/processed/
*.db

# Results
backtests/*.csv
results/*.png

# IDE
.vscode/
.idea/
*.swp

# OS
.DS_Store
GITIGNORE_EOF
  echo "[CREATED] .gitignore"
  CREATED=$((CREATED + 1))
else
  echo "[SKIP]    .gitignore already exists"
fi

# ── Project structure ────────────────────────────────────────────────────────
mkdir -p "$PROJECT_DIR"/{factors,backtests,results,tests,docs,data}

echo ""
echo "Created $CREATED file(s)."
echo ""
echo "Next steps:"
echo "  1. Edit AGENTS.md — fill in Project Overview and Architecture"
echo "  2. cp .env.example .env && add real values"
echo "  3. Tell Hermes: 'set up the CIO loop for [owner/repo]'"

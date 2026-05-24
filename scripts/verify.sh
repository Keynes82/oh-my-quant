#!/usr/bin/env bash

HERMES_DIR="$HOME/.hermes"
SKILLS_DIR="$HERMES_DIR/skills"
WORKFLOWS_DIR="$HERMES_DIR/workflows"
AGENTS_DIR="$HERMES_DIR/agents"
PASS=0
FAIL=0

check() {
  local label="$1"
  local path="$2"
  if [ -e "$path" ]; then
    echo "[OK]      $label"
    PASS=$((PASS + 1))
  else
    echo "[MISSING] $label → $path"
    FAIL=$((FAIL + 1))
  fi
}

echo "Oh My Quant — Verify Install"
echo "============================="
echo ""

if command -v hermes &>/dev/null; then
  echo "[OK]      hermes command found"
  PASS=$((PASS + 1))
else
  echo "[MISSING] hermes not in PATH — install Hermes Agent first"
  FAIL=$((FAIL + 1))
fi

check "~/.hermes/"            "$HERMES_DIR"
check "~/.hermes/skills/"     "$SKILLS_DIR"
check "~/.hermes/workflows/"  "$WORKFLOWS_DIR"
check "~/.hermes/agents/"     "$AGENTS_DIR"

echo ""
echo "Skills:"
check "clarify-requirements"       "$SKILLS_DIR/clarify-requirements.md"
check "auto-factor-triage"         "$SKILLS_DIR/auto-factor-triage.md"
check "factor-qa-review"           "$SKILLS_DIR/factor-qa-review.md"
check "overfitting-review"         "$SKILLS_DIR/overfitting-review.md"
check "cio-status-report"          "$SKILLS_DIR/cio-status-report.md"
check "backtest-framework"         "$SKILLS_DIR/backtest-framework.md"
check "ic-analysis"                "$SKILLS_DIR/ic-analysis.md"
check "risk-exposure-check"        "$SKILLS_DIR/risk-exposure-check.md"
check "strategy-health-check"      "$SKILLS_DIR/strategy-health-check.md"
check "post-live-attribution"      "$SKILLS_DIR/post-live-attribution.md"
check "onboarding"                 "$SKILLS_DIR/onboarding.md"

echo ""
echo "Workflows:"
check "factor-to-live"     "$WORKFLOWS_DIR/factor-to-live.md"
check "cio-loop"           "$WORKFLOWS_DIR/cio-loop.md"

echo ""
echo "Agents:"
check "cio"       "$AGENTS_DIR/cio.md"
check "pm"        "$AGENTS_DIR/pm.md"
check "research"  "$AGENTS_DIR/research.md"
check "risk"      "$AGENTS_DIR/risk.md"
check "trading"   "$AGENTS_DIR/trading.md"
check "data"      "$AGENTS_DIR/data.md"

echo ""
echo "============================="
echo "Passed: $PASS   Failed: $FAIL"
if [ "$FAIL" -eq 0 ]; then
  echo ""
  echo "Oh My Quant install looks good."
  echo "Next: cd into your quant project and run scripts/bootstrap-quant.sh"
else
  echo ""
  echo "Install incomplete — run install.sh to fix missing items."
fi

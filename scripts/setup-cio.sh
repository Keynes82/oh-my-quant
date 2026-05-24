#!/usr/bin/env bash
# setup-cio.sh — creates Hermes profiles for quant agents,
# initializes kanban, and sets up crons.
# Run once after install.sh. Safe to re-run (idempotent).

set -e

HERMES_DIR="$HOME/.hermes"
AGENTS_DIR="$HERMES_DIR/agents"

PASS=0
FAIL=0
WARN=0

ok()   { echo "  [OK]   $1"; PASS=$((PASS+1)); }
fail() { echo "  [FAIL] $1"; FAIL=$((FAIL+1)); }
warn() { echo "  [WARN] $1"; WARN=$((WARN+1)); }
step() { echo ""; echo "── $1"; }

echo ""
echo "Oh My Quant — CIO Loop Setup"
echo "═════════════════════════════"

# ── 1. Prerequisites ──────────────────────────────
step "1. Checking prerequisites"

if ! command -v hermes &>/dev/null; then
  echo ""
  echo "[ERROR] hermes not found. Install Hermes Agent first."
  exit 1
fi
ok "hermes: $(hermes --version 2>/dev/null || echo 'found')"

if [ ! -d "$AGENTS_DIR" ]; then
  echo "[ERROR] ~/.hermes/agents/ not found — run install.sh first"
  exit 1
fi
ok "~/.hermes/agents/ exists"

MISSING_AGENTS=0
for agent in cio pm research risk trading data; do
  if [ -f "$AGENTS_DIR/$agent.md" ]; then
    ok "agent definition: $agent.md"
  else
    fail "missing: $agent.md — run install.sh first"
    MISSING_AGENTS=$((MISSING_AGENTS+1))
  fi
done

if [ "$MISSING_AGENTS" -gt 0 ]; then
  echo ""
  echo "Run: bash install.sh"
  exit 1
fi

# ── 2. Create Hermes profiles ─────────────────────
step "2. Creating Hermes profiles (cio, pm, research, risk, trading, data)"

for profile in cio pm research risk trading data; do
  if hermes profile list 2>/dev/null | grep -qw "$profile"; then
    ok "profile '$profile' already exists"
  else
    if hermes profile create "$profile" 2>/dev/null; then
      ok "profile '$profile' created"
    else
      warn "Could not create profile '$profile'"
    fi
  fi
done

# ── 3. Inject agent roles into profiles ───────────
step "3. Injecting agent role definitions into profiles"

for agent in cio pm research risk trading data; do
  PROFILE_DIR="$HERMES_DIR/profiles/$agent"
  AGENT_FILE="$AGENTS_DIR/$agent.md"

  if [ -d "$PROFILE_DIR" ]; then
    cp "$AGENT_FILE" "$PROFILE_DIR/agent-role.md"
    ok "role injected: $agent"
  else
    warn "Profile dir ~/.hermes/profiles/$agent/ not created yet"
    echo "         This is normal — it will be created when you first run:"
    echo "         hermes profile use $agent"
  fi
done

# ── 4. Kanban board ───────────────────────────────
step "4. Initializing kanban board"

if hermes kanban list &>/dev/null 2>&1; then
  ok "kanban board accessible"
else
  if hermes kanban init &>/dev/null 2>&1; then
    ok "kanban board initialized"
  else
    warn "hermes kanban init failed — board may not need explicit init"
  fi
fi

# ── 5. GitHub credentials ─────────────────────────
step "5. Checking GitHub credentials"

if [ -z "$GITHUB_TOKEN" ]; then
  warn "GITHUB_TOKEN not set"
  echo "         Create a token at github.com → Settings → Developer settings"
else
  if command -v gh &>/dev/null; then
    if gh auth status &>/dev/null 2>&1; then
      GH_USER=$(gh api user --jq '.login' 2>/dev/null || echo 'unknown')
      ok "gh CLI authenticated as: $GH_USER"
    else
      echo "  Authenticating gh CLI..."
      if echo "$GITHUB_TOKEN" | gh auth login --with-token 2>/dev/null; then
        ok "gh CLI authenticated"
      else
        fail "gh auth failed"
      fi
    fi
  else
    fail "gh CLI not installed"
  fi
fi

[ -z "$GITHUB_REPO" ] && \
  warn "GITHUB_REPO not set — CIO loop has no repo to manage" || \
  ok "GITHUB_REPO: $GITHUB_REPO"

# ── 6. Cron jobs ──────────────────────────────────
step "6. Setting up cron jobs"

if [ -n "$GITHUB_REPO" ]; then
  if hermes cron add "0 * * * *" "Run auto-factor-triage for $GITHUB_REPO" 2>/dev/null; then
    ok "cron: factor triage every hour"
  else
    warn "Could not add triage cron"
  fi
else
  warn "GITHUB_REPO not set — skipping triage cron"
fi

if hermes cron add "0 9 * * *" "Send cio-status-report to portfolio manager" 2>/dev/null; then
  ok "cron: daily status report at 9am"
else
  warn "Could not add status report cron"
fi

if hermes cron add "0 6 * * *" "Run data-quality-check" 2>/dev/null; then
  ok "cron: daily data quality check at 6am"
else
  warn "Could not add data quality cron"
fi

# ── Summary ───────────────────────────────────────
echo ""
echo "═════════════════════════════"
printf "Passed: %d   Warned: %d   Failed: %d\n" $PASS $WARN $FAIL
echo ""

if [ "$FAIL" -gt 0 ]; then
  echo "Setup incomplete. Fix failures above and re-run."
  exit 1
elif [ "$WARN" -gt 0 ]; then
  echo "Setup mostly complete. Address warnings for full functionality."
else
  echo "CIO loop fully configured. Start with:"
  echo ""
  echo "  hermes profile use cio"
  echo "  hermes kanban watch"
  echo ""
  echo "Then set persistent focus:"
  if [ -n "$GITHUB_REPO" ]; then
    echo "  /goal Manage $GITHUB_REPO as CIO. Triage factors hourly, implement top priority, get PM approval before going live. Never trade without YES."
  else
    echo "  /goal Manage [owner/repo] as CIO. Triage factors hourly, implement top priority, get PM approval before going live. Never trade without YES."
  fi
fi

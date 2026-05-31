#!/usr/bin/env bash
# Install all Claude Code skills for .NET backend development
set -euo pipefail

echo "Installing Claude Code skills for .NET backend development..."

# ── dotnet/skills (official Microsoft .NET team) ────────────────────────────
echo "[1/6] dotnet/skills..."
npx skills add dotnet/skills -g -y

# ── managedcode/dotnet-skills ───────────────────────────────────────────────
echo "[2/6] managedcode/dotnet-skills..."
npx skills add managedcode/dotnet-skills@aspnet-core -g -y
npx skills add managedcode/dotnet-skills@dotnet -g -y
npx skills add managedcode/dotnet-skills@entity-framework-core -g -y
npx skills add managedcode/dotnet-skills@run-tests -g -y
npx skills add managedcode/dotnet-skills@code-review -g -y

# ── Code review ─────────────────────────────────────────────────────────────
echo "[3/6] Code review skills..."
npx skills add wshobson/agents@code-review-excellence -g -y
npx skills add wshobson/agents@e2e-testing-patterns -g -y

# ── Security ────────────────────────────────────────────────────────────────
echo "[4/6] Security skills..."
npx skills add wshobson/agents@security-requirement-extraction -g -y
npx skills add wshaddix/dotnet-skills@dotnet-security-owasp -g -y
npx skills add affaan-m/everything-claude-code@security-review -g -y
npx skills add hoodini/ai-agents-skills@owasp-security -g -y

# ── microsoft/skills (top-level only — nested plugins not supported by CLI) ─
echo "[5/6] microsoft/skills..."
npx skills add microsoft/skills -g -y

# ── Remove non-.NET-backend skills ──────────────────────────────────────────
echo "[6/6] Removing non-.NET-backend skills..."
REMOVE=(
  android-tombstone-symbolication
  apple-crash-symbolication
  author-component
  cloud-solution-architect
  collect-user-input
  continual-learning
  convert-blazor-server-to-webapp
  coordinate-components
  create-blazor-project
  create-custom-agent
  create-skill
  create-skill-test
  dotnet-maui-doctor
  entra-agent-id
  fetch-and-send-data
  kql
  maui-app-lifecycle
  maui-collectionview
  maui-data-binding
  maui-dependency-injection
  maui-safe-area
  maui-shell-navigation
  maui-theming
  mcp-builder
  microsoft-docs
  plan-ui-change
  podcast-generation
  skill-creator
  support-prerendering
  use-js-interop
)
for skill in "${REMOVE[@]}"; do
  npx skills remove "$skill" -g -y 2>/dev/null || true
done

echo ""
echo "Done! Run 'npx skills list -g' to verify."

# Dotfiles

Personal dotfiles for macOS development environment.

## Quick Start

```bash
git clone https://github.com/tanguyen/Dotfiles.git ~/Workspaces/Psnl/Github/Dotfiles
cd ~/Workspaces/Psnl/Github/Dotfiles
bash install.sh
```

## Structure

```
Dotfiles/
├── install.sh              # Main bootstrap — run this on a new machine
└── claude/
    ├── settings.json       # Claude Code settings (plugins, marketplaces, permissions)
    └── install-skills.sh   # Installs all .NET backend skills
```

## What Gets Installed

### Claude Code Settings (`~/.claude/settings.json`)
Symlinked from `claude/settings.json`. Includes:
- **Plugins**: superpowers, code-review, feature-dev, commit-commands, csharp-lsp, microsoft-docs, mcp-server-dev, sonatype-guide
- **Marketplace**: `dotnet-agent-skills` → `dotnet/skills`
- **Theme**: dark-daltonized

### Claude Code Skills (`~/.agents/skills/`)
.NET backend-focused skills from multiple sources:

| Source | Skills |
|--------|--------|
| `dotnet/skills` | ~90 skills (ASP.NET, EF Core, testing, MSBuild, migrations, diagnostics) |
| `managedcode/dotnet-skills` | aspnet-core, dotnet, entity-framework-core, run-tests, code-review |
| `wshobson/agents` | code-review-excellence, e2e-testing-patterns, security-requirement-extraction |
| `wshaddix/dotnet-skills` | dotnet-security-owasp |
| `affaan-m/everything-claude-code` | security-review |
| `hoodini/ai-agents-skills` | owasp-security |
| `microsoft/skills` | cloud-solution-architect, kql, mcp-builder (top-level only) |

## Manual Steps After Bootstrap

After running `install.sh`, Claude Code plugins need to be enabled once manually:

```
# In Claude Code, run:
/plugin install superpowers
/plugin install code-review
/plugin install feature-dev
/plugin install commit-commands
/plugin install csharp-lsp
/plugin install microsoft-docs
/plugin install mcp-server-dev
/plugin install sonatype-guide
/plugin install skill-creator
/plugin install claude-md-management
```

> **Note**: `settings.json` is safe to commit — it contains no secrets or tokens.
> Never commit `~/.claude/projects/` (contains conversation memory).

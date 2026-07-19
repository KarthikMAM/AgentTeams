# AgentTeams

A Claude Code plugin marketplace. The catalog lives at [.claude-plugin/marketplace.json](.claude-plugin/marketplace.json); each plugin lives in its own directory under [plugins/](plugins/).

## Using this marketplace

```bash
# Add the marketplace (from a local clone)
claude plugin marketplace add /path/to/AgentTeams

# Or, once pushed to GitHub:
# claude plugin marketplace add <owner>/AgentTeams

# Install a plugin from it
claude plugin install team-starter@agent-teams
```

Inside a Claude Code session the equivalents are `/plugin marketplace add …` and `/plugin install team-starter@agent-teams`.

## Plugins

| Plugin | Description |
|---|---|
| [team-starter](plugins/team-starter/) | Starter plugin demonstrating skills, agents, and hooks |

## Adding a new plugin

1. Create `plugins/<plugin-name>/` with a `.claude-plugin/plugin.json` manifest (`name` is the only required field; kebab-case, no spaces).
2. Put components at the plugin **root** (`skills/`, `agents/`, `hooks/`, `.mcp.json`) — never inside `.claude-plugin/`.
3. Add an entry to `.claude-plugin/marketplace.json` with `"source": "./plugins/<plugin-name>"`.
4. Validate from the repo root:

   ```bash
   claude plugin validate .
   ```

5. Test locally before publishing:

   ```bash
   claude --plugin-dir ./plugins/<plugin-name>
   ```

## Versioning note

If you set `version` in a plugin's manifest, users only receive updates when that string changes — bump it every release. Omit it during active development and each git commit is treated as a new version.

# team-starter

Starter Claude Code plugin demonstrating the three main component types.

## Layout

```
team-starter/
├── .claude-plugin/
│   └── plugin.json          # manifest — the ONLY file that goes in .claude-plugin/
├── skills/
│   └── hello/
│       └── SKILL.md         # invoked as /team-starter:hello (name = directory name)
├── agents/
│   └── example-reviewer.md  # subagent, shown as team-starter:example-reviewer
├── hooks/
│   └── hooks.json           # PostToolUse hook wired to scripts/post-edit.sh
└── scripts/
    └── post-edit.sh         # must be executable (chmod +x)
```

## Try it locally

```bash
claude --plugin-dir ./plugins/team-starter
```

Then run `/team-starter:hello` in the session. SKILL.md edits are picked up live; changes to hooks or agents need `/reload-plugins` or a restart.

## Validate

```bash
claude plugin validate ./plugins/team-starter
```

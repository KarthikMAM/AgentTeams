---
description: Example skill that greets the user and shows plugin skill mechanics. Use when the user runs /team-starter:hello or asks to test the team-starter plugin.
argument-hint: [name]
---

# Hello skill

Greet the person named in `$ARGUMENTS` (default to "world" if empty), then briefly explain that this skill lives at `skills/hello/SKILL.md` inside the team-starter plugin and was invoked as `/team-starter:hello`.

## Notes for authors

- The invocation name comes from the **directory name** (`hello/`), not frontmatter.
- `description` is how Claude decides when to auto-invoke this skill — put the trigger conditions there.
- Keep SKILL.md under 500 lines; move detail into supporting files next to it and reference them with `${CLAUDE_SKILL_DIR}`.

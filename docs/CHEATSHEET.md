# Claude Code cheat sheet

Features evolve quickly: confirm with `claude --help`, `/help` and the
[official docs](https://code.claude.com/docs).

## Sessions and safety

| Need | How |
|------|-----|
| Start | `claude` in the repo root |
| Read-only exploration | Plan mode: `Shift+Tab` (cycles default, auto-accept edits, plan) or `claude --permission-mode plan` |
| Allow edits | Auto-accept edits mode, or approve each edit in default mode |
| Allow/deny specific commands | `/permissions` |
| Continue earlier work | `claude --continue` (latest) or `claude --resume` (pick one) |
| Undo | `git restore .` (commit between steps) |

## Memory and context

| Need | How |
|------|-----|
| Project memory | `CLAUDE.md` (root and nested folders); `/init` drafts it; `/memory` edits and shows what loaded |
| Import another file | `@path/to/file` inside `CLAUDE.md` (for example `@docs/architecture.md`) |
| See context use | `/context` |
| Shrink or reset | `/compact` (summarise) or `/clear` (fresh start) |
| Guideline | Keep `CLAUDE.md` short (about 200 lines or less); move reference material into skills |

## Extending it

| Feature | What it is | Where |
|---------|------------|-------|
| Skills | Reusable instructions and workflows; load on demand or via `/name` | `.claude/skills/<name>/SKILL.md` |
| Subagents | Isolated workers that return a summary; keep main context clean | `.claude/agents/*.md`, `/agents` |
| Hooks | Scripts that run on lifecycle events (deterministic, unlike memory) | `.claude/settings.json`, `/hooks` |
| MCP | Connect external tools and data | `claude mcp add`, project `.mcp.json`, `/mcp` |
| Plugins | Bundle the above for sharing | plugin marketplace |

Rule of thumb: **memory is advisory; hooks are deterministic.**

## Headless / CI

`claude -p "prompt" --permission-mode plan` runs once, prints the answer, and edits nothing.
Add output options (see `claude --help`) for machine-readable results.

## Prompt pattern

> **Goal:** the outcome in one sentence. **Context:** files/tests to read first.
> **Constraints:** layering, no new deps, SQL parameters only. **Done when:** exact commands that must pass.
> **Ask first:** "Show your plan before editing."

## Habits worth keeping

- Put the failing test in the prompt; it is the best spec you have.
- Plan, refine, then execute. The moment something goes sideways, go back to plan mode.
- Commit between steps. Review every diff.

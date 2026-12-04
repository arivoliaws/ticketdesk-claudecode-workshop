# Lab 6 (stretch): Make it a team practice (20 min, pick one)

Labs 0 to 5 were about you and the agent. This lab is about making good habits repeatable for a
whole team. Pick **one** track. Assets are in [`lab6_assets/`](lab6_assets/).

## Track A: Package a workflow as a skill

Copy `lab6_assets/skills/add-endpoint/` to `.claude/skills/add-endpoint/`. Ask for a small new
endpoint (for example `GET /tickets/{id}/sla`). Does Claude load the skill on its own, or only
when you type `/add-endpoint`? Edit the skill's `description` until it triggers when it should
and not otherwise.

## Track B: Enforce a rule with a hook

`CLAUDE.md` asks; a hook enforces. Merge `lab6_assets/claude-settings.example.json` into
`.claude/settings.json` so `ruff` runs after every edit. Introduce a lint error on purpose and
watch the failure come back to Claude. Then decide: which of your team's rules deserve a hook
rather than a sentence in `CLAUDE.md`?

## Track C: A reviewer subagent

Copy `lab6_assets/agents/layering-reviewer.md` to `.claude/agents/`. Run `/agents` to confirm it
is listed, make a change, and ask for the reviewer. Compare its findings with `/review`-style
feedback from the main session. What did isolation buy you?

## Track D: Headless review in CI

```bash
bash scripts/ci_review.sh origin/main
```

This runs `claude -p` in plan mode against a diff. Why is it read-only? What would you add
before posting its output on a pull request (secrets handling, least privilege, a human in the loop)?

## Track E: Connect data with MCP

Run `make pipeline` to create `ticketdesk.db`. Connect a SQLite MCP server your organization
approves, **read-only**, with `claude mcp add ...` (or a project `.mcp.json`). Ask business
questions ("which customer has the most urgent open tickets?"), then compare with having Claude
write a script. Which is easier to audit? Use `/mcp` to check status.

## Debrief

- What is the smallest guardrail that would have prevented the worst mistake you saw today?
- What goes into your team's shared `CLAUDE.md` next week?

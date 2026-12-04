# TicketDesk: hands-on Claude Code workshop repo

A small but realistic Python project (REST API + SQL + data pipeline + tool-calling agent) used
for a hands-on workshop on working with a coding agent as an **engineering partner**, not an
autocomplete. You will use the agent to navigate an existing repo, debug across files, build a
feature, fix a data pipeline, harden SQL, and make an AI agent safe to run unattended.

Everything runs **offline**: the "LLM" inside the project is a deterministic script, so the only
model you need is the coding agent you are learning (Claude Code).

## Quick start

```bash
bash scripts/setup.sh        # venv, install, git baseline commit, progress board
source .venv/bin/activate
make progress                # shows which labs are done
```

You should see all labs unchecked and `make test -m baseline` green. Run `bash scripts/preflight.sh`
first to check your tools (Python, git, Claude Code) before the session.

## The labs

| Lab | Topic | Time | Check |
|-----|-------|------|-------|
| 0 | Orient in an unfamiliar repo and write the agent's project memory | 20 min | `make lab0` |
| 1 | Debug bugs whose root causes span several files | 30 min | `make lab1` |
| 2 | Build a feature across schema, repository, service and API | 40 min | `make lab2` |
| 3 | Fix and refactor a data pipeline | 30 min | `make lab3` |
| 4 | SQL injection, N+1 queries, missing index | 25 min | `make lab4` |
| 5 | Make a tool-calling agent safe (budgets, errors, approvals) | 30 min | `make lab5` |
| 6 | Stretch: skills, guardrails, headless/CI, MCP | 20 min | n/a |

Handouts are in [`labs/`](labs/). Each one ends with a **Claude Code in this lab** section with the
exact commands and habits to practise. A quick reference is in [`docs/CHEATSHEET.md`](docs/CHEATSHEET.md).

## Your agent: Claude Code

```bash
cd agentic-coding-workshop
claude                      # first run: sign in, accept the trust prompt for this folder
```

| Do this | How |
|---------|-----|
| Explore without any risk of edits | Plan mode: `Shift+Tab` cycles modes, or start with `claude --permission-mode plan` |
| Let it edit after you agree a plan | Switch to auto-accept edits (`Shift+Tab`), or approve each edit in default mode |
| Give it project memory | `CLAUDE.md` at the repo root (`/init` drafts one; `/memory` shows what loaded) |
| See what fills the context window | `/context`, then `/compact` or `/clear` |
| Stop being asked about safe commands | `/permissions` (allow `Bash(make:*)`, `Bash(python -m pytest:*)`) |

More in [`docs/CHEATSHEET.md`](docs/CHEATSHEET.md).

## Ground rules

1. **You own the diff.** Read every change before you accept it. Run the tests yourself.
2. **Start safe.** Use read-only / plan behaviour for exploration; allow edits once you agree with the plan.
3. **Commit between labs** (`git add -A && git commit -m "lab N"`) so any agent mistake is one `git restore` away.
4. **Never put secrets in prompts or files.** This repo needs none.
5. Stuck for more than 5 minutes? Ask the facilitator rather than fighting the agent.

## Project map

```
src/ticketdesk/
  api.py            FastAPI app (thin: validate, call service, map errors)
  service.py        business rules (SLA, validation, state changes)
  repository.py     ALL SQL lives here
  db.py             connection + schema
  config.py         priorities, SLA table, agent roster, agent step cap
  seed.py           deterministic demo data (used by tests)
  pipeline/         ingest.py -> transform.py -> load.py (run.py orchestrates)
  agents/           llm.py (scripted model), tools.py, triage.py (agent loop)
tests/              baseline (always green) + one test file per lab
data/sample_tickets.csv
labs/               lab handouts
```

## API (keep this table up to date as you add endpoints)

| Method | Path | Purpose |
|--------|------|---------|
| POST | `/tickets` | Create a ticket (`customer_id`, `subject`, `body`, `priority`) |
| GET | `/tickets` | List tickets; filters `status`, `assignee`, `priority` |
| GET | `/tickets/search?q=` | Substring search over subject and body |
| GET | `/tickets/{id}` | Fetch one ticket |
| PATCH | `/tickets/{id}/assign` | Assign to an agent (`assignee`) |
| POST | `/tickets/{id}/close` | Close a ticket |
| GET | `/reports/board` | Tickets with customer details |

Run it: `make run` then open <http://127.0.0.1:8000/docs>.

## Useful commands

```bash
make test        # whole suite (lab tests fail until you complete the labs)
make labN        # one lab (N = 0..5)
make lint        # ruff
make pipeline    # run the CSV pipeline against ticketdesk.db
```

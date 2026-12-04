#!/usr/bin/env bash
# One-shot setup: virtualenv, install, git baseline commit, progress board.
set -euo pipefail
cd "$(dirname "$0")/.."

python3 -m venv .venv
# shellcheck disable=SC1091
. .venv/bin/activate
pip install -q -e ".[dev]"

# Agents work best inside a git repo: diffs to review and an easy undo.
if [ ! -d .git ]; then
  git init -q
  git add -A
  git -c user.name="workshop" -c user.email="workshop@example.com" commit -qm "workshop baseline"
  echo "Created a git repo with a baseline commit."
fi

echo
echo "Baseline tests (should all pass):"
python -m pytest -q -m baseline 2>&1 | tail -1
echo
echo "Lab progress (all unchecked is correct right now):"
make progress
echo
echo "Next: source .venv/bin/activate"

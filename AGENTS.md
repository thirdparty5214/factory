# AGENTS.md
# Software Factory (OpenCode)

This repo is set up to run an OpenCode-adapted software factory (based on
`zazencodes/zazencodes-season-3` `software-factory-claude-code-v2`).

## How it works
- Label a GitHub issue with `factory`.
- In OpenCode, run `/factory run` (drains queue) or `/factory run <issue-number>`.
- The orchestrator uses `.opencode/commands/factory.md` and delegates work to
  `.opencode/agents/factory-*.md` subagents.
- State is written to `factory/jobs/` (gitignored). Only `factory/bin/job` mutates job state.

## Pipeline
intake -> route -> spec -> build -> gate -> review(s) -> approve/merge (or escalate).

## Commands / scripts
- `python factory/bin/job queue` - show queue/status
- `python factory/bin/job run`-related orchestration is done by `/factory` command
- `python factory/bin/gate <job-id>` - run checks for a job worktree
- `python factory/bin/route <job-id>` - compute reviewers/models from intake

## Validation
Run from repo root:
- `bash factory/checks.sh`

`factory/checks.sh` is the gate. Keep it deterministic and non-interactive.
Update it when real application code/tests are added.

## Safety / rules
- Only issues labeled `factory` are processed.
- One PR per issue; max rounds from `factory/config.json`.
- Agents should only push `factory/<job-id>` branches.
- Merges happen via `python factory/bin/job merge <id>` (uses `gh pr merge`).
- Never deploy from the factory.

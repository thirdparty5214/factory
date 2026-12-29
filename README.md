# factory

This repository is an OpenCode-adapted software factory setup based on the `zazencodes/zazencodes-season-3` `software-factory-claude-code-v2` concept. It processes GitHub issues labeled `factory` through an intake, spec, build, and review pipeline (including route, gate, and approve/merge stages as described in `AGENTS.md`), with one pull request per issue.

## How to run

### Prerequisites
- OpenCode
- Python
- Git
- GitHub CLI (`gh`) installed and authenticated (for example, `gh auth login`)
- A GitHub repository/checkout using the `factory` label workflow (only issues labeled `factory` are processed)

### Commands
- `/factory run` - Drains the queue of open `factory`-labeled issues and resumes queued work.
- `/factory run <issue-number>` - Runs or resumes one specific issue by number.

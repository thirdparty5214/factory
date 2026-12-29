#!/usr/bin/env bash
# Repo checks run by the factory gate.
# The gate executes this file from the main checkout, with the job worktree as CWD.
# Keep it fast, deterministic, and non-interactive. Exit non-zero on failure.
set -eu
if (set -o pipefail) 2>/dev/null; then
  set -o pipefail
fi

PY=python
if ! command -v python >/dev/null 2>&1; then
  PY=python3
fi

# Bootstrap/factory-repo checks. Replace/extend with real project checks
# (install deps, lint, typecheck, tests, build) as application code is added.
"$PY" -m py_compile factory/bin/job factory/bin/gate factory/bin/route
"$PY" - <<'PY'
import json
from pathlib import Path
cfg = json.loads(Path('factory/config.json').read_text(encoding='utf-8'))
for k in ("concurrency","max_rounds","base_branch","merge_method","labels","routing","surface_reviewers","protected_paths","ports"):
    assert k in cfg, f"missing config key: {k}"
assert cfg["base_branch"], "base_branch required"
assert cfg["merge_method"] in {"merge","squash","rebase"}
print("factory config ok")
PY

echo "factory checks passed"

#!/bin/bash
# scripts/check.sh
# Fast checks that must pass before a PR. Runs on every Claude stop (cloud sessions)
# and in CI, from a fresh clone. Deploys are never run from this script.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

if [ ! -d node_modules ]; then
  echo "Installing dependencies (npm ci)..."
  npm ci --no-audit --no-fund || { echo "npm ci failed"; exit 1; }
fi

failed=()
run() {
  local name="$1"; shift
  echo "==> $name"
  if "$@"; then
    echo "PASS: $name"
  else
    echo "FAIL: $name"
    failed+=("$name")
  fi
}

run "typecheck (lint)" npm run lint
run "tests" npm test
run "build" npm run build

echo
if [ "${#failed[@]}" -gt 0 ]; then
  echo "Checks failed: ${failed[*]}"
  exit 1
fi
echo "All checks passed"
exit 0

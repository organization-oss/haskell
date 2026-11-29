#!/usr/bin/env bash
set -euo pipefail
ROOT="${CI_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"
cd "$ROOT"
"$ROOT/infra/scripts/ci/validate-repo.sh" --root "$ROOT"
"$ROOT/infra/scripts/ci/check-size.sh" --root "$ROOT"
if ! command -v runghc >/dev/null 2>&1; then
  if command -v sudo >/dev/null 2>&1; then
    sudo apt-get update -qq
    sudo apt-get install -y -qq ghc
  else
    echo "runghc is required" >&2
    exit 1
  fi
fi
runghc -isrc tests/Spec.hs
out="$(runghc -isrc src/Main.hs)"
[[ "$out" == "hello, haskell" ]]
for f in infra/scripts/*.sh; do bash -n "$f"; done
echo "haskell checks ok"

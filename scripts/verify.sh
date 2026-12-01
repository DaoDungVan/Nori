#!/usr/bin/env bash
# Full quality-gate suite (docs/ENGINEERING.md). Usage: bun run verify
set -uo pipefail
cd "$(dirname "$0")/.."
FAILED=0
SUMMARY=()

run_gate() {
  local name="$1"
  shift
  echo "▶ GATE: $name"
  if "$@"; then
    SUMMARY+=("PASS: $name")
  else
    SUMMARY+=("FAIL: $name")
    FAILED=1
  fi
}

in_mobile() { (cd apps/mobile && "$@"); }

run_gate "Lint (Biome)" bun run lint
run_gate "Boundary" bun run boundary
run_gate "Typecheck" bun run typecheck
run_gate "Test (bun)" bun run test
run_gate "Build (api)" bun run build

if command -v flutter >/dev/null 2>&1; then
  run_gate "Flutter deps" in_mobile flutter pub get
  run_gate "Dart format" in_mobile dart format --output=none --set-exit-if-changed lib test
  run_gate "Flutter analyze" in_mobile flutter analyze
  run_gate "Flutter test" in_mobile flutter test
else
  SUMMARY+=("UNVERIFIED: Flutter gates (flutter not found on PATH)")
  FAILED=1
fi

echo "══════════════════════════════"
printf '%s\n' "${SUMMARY[@]}"
[[ $FAILED -eq 0 ]] && echo "ALL GATES PASS" || echo "ONE OR MORE GATES DID NOT PASS"
exit $FAILED

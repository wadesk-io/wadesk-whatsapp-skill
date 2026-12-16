#!/usr/bin/env bash
# Smoke test for scripts/check_wadesk_mcp.sh
# Usage: ./tests/test_check_wadesk_mcp.sh

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHECK="$ROOT/scripts/check_wadesk_mcp.sh"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

[ -x "$CHECK" ] || fail "check script is not executable: $CHECK"

# --help must print usage and exit 0
help_out="$("$CHECK" --help)"
case "$help_out" in
  *Usage*) ;;
  *) fail "--help did not print Usage" ;;
esac

# --json must always emit the six contract fields, whatever the state
json_out="$("$CHECK" --json || true)"
for key in installed running reachable port auth exit; do
  case "$json_out" in
    *"\"$key\""*) ;;
    *) fail "json output missing key: $key (got: $json_out)" ;;
  esac
done

# JSON must be one line
lines="$(printf '%s\n' "$json_out" | wc -l | tr -d ' ')"
[ "$lines" = "1" ] || fail "json output is not a single line"

# Exit code must be one of the documented values
"$CHECK" >/dev/null 2>&1 || code=$?
code="${code:-0}"
case "$code" in
  0|10|11|12|13|14) ;;
  *) fail "unexpected exit code: $code" ;;
esac

echo "PASS: check_wadesk_mcp.sh smoke test (exit=$code)"

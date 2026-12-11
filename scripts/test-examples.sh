#!/bin/sh
# Compile + run every book example with the current compiler.
set -eu
XPHAGE="${XPHAGE:-xphage}"
cd "$(dirname "$0")/.."
fail=0
for f in examples/*.xp; do
  echo "== $f"
  if ! timeout 60 "$XPHAGE" "$f" >/dev/null; then echo "FAIL $f"; fail=1; fi
done
[ "$fail" -eq 0 ] && echo "All examples passed."
exit $fail

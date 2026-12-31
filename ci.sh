#!/bin/sh
# Checks the package: format, types, tests, examples and memory.
# `LIYANA` names the compiler. Without it, this is `liyana`.
set -eu
cd "$(dirname "$0")"
LIYANA="${LIYANA:-liyana}"

"$LIYANA" fmt . --check
"$LIYANA" check .
"$LIYANA" test .
for example in examples/*.liy; do
    echo "run $example"
    "$LIYANA" run "$example" --check-leaks
done
# Lines of eight tasks, longer than the buffer of a stream, on the real streams.
echo "run tests/programs/eight_tasks.liy"
folder="$(mktemp -d)"
trap 'rm -rf "$folder"' EXIT
"$LIYANA" build tests/programs/eight_tasks.liy -o "$folder/eight_tasks"
"$folder/eight_tasks" stderr 2> "$folder/stderr.log"
"$folder/eight_tasks" check "$folder/stderr.log"
"$folder/eight_tasks" stdout > "$folder/stdout.log"
"$folder/eight_tasks" check "$folder/stdout.log"

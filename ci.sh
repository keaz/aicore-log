#!/bin/sh
# Checks the package: format, types, tests, examples and memory.
# `AIC` names the compiler. Without it, this is `aic`.
set -eu
cd "$(dirname "$0")"
AIC="${AIC:-aic}"

"$AIC" fmt . --check
"$AIC" check .
"$AIC" test .
for example in examples/*.aic; do
    echo "run $example"
    "$AIC" run "$example" --check-leaks
done
# Lines of eight tasks, longer than the buffer of a stream, on the real streams.
echo "run tests/programs/eight_tasks.aic"
folder="$(mktemp -d)"
trap 'rm -rf "$folder"' EXIT
"$AIC" build tests/programs/eight_tasks.aic -o "$folder/eight_tasks"
"$folder/eight_tasks" stderr 2> "$folder/stderr.log"
"$folder/eight_tasks" check "$folder/stderr.log"
"$folder/eight_tasks" stdout > "$folder/stdout.log"
"$folder/eight_tasks" check "$folder/stdout.log"

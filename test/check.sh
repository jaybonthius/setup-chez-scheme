#!/bin/sh
# check.sh VERSION CACHE-HIT, with the action's outputs in PREFIX,
# MACHINE_TYPE and HIT.
set -eu
fail() { echo "$*" >&2; exit 1; }
[ "$HIT" = "$2" ] || fail "cache-hit is $HIT, not $2"
[ "$(command -v scheme)" = "$PREFIX/bin/scheme" ] || fail "scheme is $(command -v scheme), not $PREFIX/bin/scheme"
[ "$(scheme --version 2>&1)" = "$1" ] || fail "scheme --version gives $(scheme --version 2>&1), not $1"
[ "$(echo '(machine-type)' | scheme -q)" = "$MACHINE_TYPE" ] || fail "(machine-type) is not $MACHINE_TYPE"
[ "$(echo '(threaded?)' | scheme -q)" = "#t" ] || fail "(threaded?) is not #t"

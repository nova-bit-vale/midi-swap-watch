#!/usr/bin/env sh
set -eu
sock="${1:-/run/swap.sock}"
limit="${2:-80}"
[ -S "$sock" ] || exit 0
nc -U "$sock" | awk -v max="$limit" 'NF>=2 && $2+0 >= max {printf "ALERT %s swap=%s%%\n", $1, $2}'
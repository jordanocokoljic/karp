#!/usr/bin/env sh

set -eo

root=$(git rev-parse --show-toplevel)
session=$(echo "$root" | sed 's|^/||; s|/|-|g')

if kak -l 2>/dev/null | grep -qx "$session"; then
    exec kak -c "$session" "$@"
else
    exec kak -s "$session" "$@"
fi


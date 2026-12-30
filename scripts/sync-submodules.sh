#!/bin/bash
# Moves submodule pointers after a push, from the inside out, and commits them. Pushes nothing.
#   1. every plugin's libs/plugin-core -> the workspace's libs/plugin-core commit
#   2. this repository's pointers      -> the current commit of each submodule, once those are pushed
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
pushed() { git -C "$1" fetch -q origin && [ -n "$(git -C "$1" branch -r --contains HEAD)" ]; }

core=$(git -C "$root/libs/plugin-core" rev-parse HEAD)
pushed "$root/libs/plugin-core" || { echo "libs/plugin-core: push it first"; exit 1; }
waiting=0
for dir in "$root"/plugins/*-plugin; do
    if [ "$(git -C "$dir" ls-files -s libs/plugin-core | cut -d' ' -f2)" != "$core" ]; then
        git -C "$dir" update-index --add --cacheinfo "160000,$core,libs/plugin-core"
        git -C "$dir" commit -qm "Update plugin-core"
        echo "$(basename "$dir"): plugin-core moved"
    fi
    pushed "$dir" || { echo "$(basename "$dir"): push it, then run this again"; waiting=1; }
done
[ $waiting = 0 ] || exit 1
git -C "$root" add libs/plugin-core plugins
git -C "$root" diff --cached --quiet || { git -C "$root" commit -qm "Update submodules"; echo "workspace: pointers moved"; }

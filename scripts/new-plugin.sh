#!/bin/sh
# Creates the build skeleton of a plugin repository: scripts/new-plugin.sh <repo> <Name> <CODE> "<description>" "<VST3 categories>" [SIDECHAIN]
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
dir="$root/plugins/$1"
mkdir -p "$dir/source" "$dir/tests" "$dir/docs"
cp "$root/LICENSE" "$root/libs/plugin-core/.gitignore" "$dir/"
sed -e "s/equalizer-plugin/$1/g" -e "s/NAME \"Equalizer\"/NAME \"$2\"/" -e "s/CODE Eqlz/CODE $3/" \
    -e "s|DESCRIPTION \".*\"|DESCRIPTION \"$4\"|" -e "s/VST3 Fx EQ/VST3 $5${6:+\\
    $6}/" "$root/plugins/equalizer-plugin/CMakeLists.txt" > "$dir/CMakeLists.txt"
[ -d "$dir/.git" ] || git -C "$dir" init -q -b main

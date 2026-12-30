#!/bin/bash
# Format validation of the built plugins.
# Usage: scripts/validate.sh <path to pluginval executable> [--au]
# --au also runs auval (macOS). It copies the Audio Units into the user's plug-in folder for the
# duration, never replaces one that is already there, and removes only what it copied.
set -u
pluginval=${1:?path to the pluginval executable}
root=$(cd "$(dirname "$0")/.." && pwd)
logs=$(mktemp -d)
failed="$logs/failed"
limit() { while [ "$(jobs -rp | wc -l)" -ge 4 ]; do sleep 0.3; done; }

vst3() {
    name=$(basename "$1" .vst3)
    if "$pluginval" --strictness-level 10 --timeout-ms 120000 --validate "$1" > "$logs/$name.vst3.log" 2>&1
    then echo "VST3 $name: passed"; else echo "VST3 $name: FAILED, see $logs/$name.vst3.log" | tee -a "$failed"; fi
}
while IFS= read -r plugin; do limit; vst3 "$plugin" & done < <(find "$root/build/plugins" -maxdepth 6 -name '*.vst3' -prune)
wait

if [ "${2:-}" = --au ]; then
    folder="$HOME/Library/Audio/Plug-Ins/Components"
    mkdir -p "$folder"
    copied=()
    remove() { for c in ${copied[@]+"${copied[@]}"}; do rm -r "$c"; done; }
    trap remove EXIT
    while IFS= read -r plugin; do
        target="$folder/$(basename "$plugin")"
        if [ -e "$target" ]; then echo "AU $(basename "$plugin"): already installed, that copy is tested"; continue; fi
        cp -R "$plugin" "$target" && copied+=("$target")
    done < <(find "$root/build/plugins" -maxdepth 6 -name '*.component' -prune)
    sleep 5   # the system notices new components by itself
    au() {
        if auval -strict -v "$1" "$2" "$3" > "$logs/$2.au.log" 2>&1
        then echo "AU $2: passed"; else echo "AU $2: FAILED, see $logs/$2.au.log" | tee -a "$failed"; fi
    }
    # Names each plugin to auval. Never use `auval -a`: it can open every Audio Unit on the machine.
    list=$(find "$root/build/plugins" -maxdepth 6 -name '*.component' -prune | while IFS= read -r c; do
        for key in type subtype manufacturer; do /usr/libexec/PlistBuddy -c "Print :AudioComponents:0:$key" "$c/Contents/Info.plist"; done | paste -sd' ' -
    done)
    while read -r type code maker _; do limit; au "$type" "$code" "$maker" & done <<< "$list"
    wait
fi
[ ! -e "$failed" ]

#!/bin/bash
# Regenerates everything in the plugin repositories that is measured rather than written:
#   docs/test-results.md  docs/parameters.md  docs/screenshot.png
# Usage: scripts/refresh-docs.sh [plugin ...]     (default: all; build first)
# PC_RECORDINGS=<folder of audio files> adds the real-recordings cases to the reports.
# Suites run one after another because the CPU figures need an otherwise idle machine.
set -u
root=$(cd "$(dirname "$0")/.." && pwd)
[ $# = 0 ] && set -- $(cd "$root/plugins" && ls -d *-plugin | sed 's/-plugin$//')
status=0
for name in "$@"; do
    tests="$root/build/plugins/$name-plugin/$name-plugin-tests"
    cd "$root/plugins/$name-plugin" || exit 1
    "$tests" --parameters=docs/parameters.md && "$tests" --screenshot=docs/screenshot.png || status=1
    "$tests" --report=docs/test-results.md | grep -E 'FAIL|CRASH|checks passed' || status=1
    grep -q 'FAIL' docs/test-results.md && status=1
done
# the landing page shows the same pictures
for name in "$@"; do cp "$root/plugins/$name-plugin/docs/screenshot.png" "$root/docs/images/$name.png"; done
exit $status

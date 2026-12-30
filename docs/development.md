# Development

## Setup

```sh
git clone git@github.com:GiorgosChr/plugins.git && cd plugins
git submodule update --init
cmake -B build
cmake --build build --parallel                                   # everything
cmake --build build --parallel --target limiter-plugin-tests     # one test program
```

Submodules are checked out at a commit, not on a branch. Before editing one: `git -C libs/plugin-core switch main`.

## Trying a plugin

- Standalone: `build/plugins/<name>-plugin/<name>-plugin_artefacts/Release/Standalone/`.
- In a DAW: configure with `-DPC_COPY_PLUGINS=ON`. This installs into your user plugin folders.
- A picture without opening anything: `<name>-plugin-tests --screenshot=/tmp/x.png`.

## Everyday loop

1. Change the code.
2. Build and run that plugin's tests with `--filter=` for the case at hand, then all of them.
3. If `plugin-core` changed, build and test all nine.
4. `scripts/refresh-docs.sh <name>` regenerates results, parameter tables and screenshots.
5. Update `CLAUDE.md`, the manual and the DSP reference if behaviour changed.
6. Commit in the submodule and push it, then commit the new pointers.

## Order of pushes

A pointer to a commit that is not on GitHub breaks every clone. Always push from the inside out:

1. `libs/plugin-core`
2. each plugin, after moving its `libs/plugin-core` pointer to the new commit
3. this repository, after moving its pointers

`scripts/sync-submodules.sh` does the pointer moves for steps 2 and 3 and refuses if something is unpushed.

## Adding a plugin

1. `scripts/new-plugin.sh <repo> <Name> <CODE> "<description>" "<VST3 categories>" [SIDECHAIN]`
2. Write `source/Processor`, `source/Editor`, `tests/Tests.cpp`; the smallest existing example is the [Gate](https://github.com/GiorgosChr/gate-plugin).
3. Build; the common test cases run without further work.
4. Write the documents that the other plugins have, create the GitHub repository, add the submodule here, add the plugin to `README.md` and `docs/index.html`.

## Style

- C++20, four spaces, space before parentheses, braces on their own line for functions.
- Comments say why, not what.
- No abstraction without a second user. Known shortcuts are marked `ponytail:` with their limit.
- DSP comes from a cited source or a derivation in `docs/dsp.md`.

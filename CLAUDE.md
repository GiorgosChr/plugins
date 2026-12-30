# plugins

Workspace, catalogue and landing page for nine JUCE audio plugins by GiorgosChr. Each plugin is its own public repository and a submodule here; shared code is in the `plugin-core` submodule.

Read next: [docs/architecture.md](docs/architecture.md), [docs/development.md](docs/development.md), `libs/plugin-core/CLAUDE.md`, and the `CLAUDE.md` of the plugin at hand.

## Commands

```sh
git submodule update --init                       # never --recursive: it would fetch JUCE ten times
cmake -B build && cmake --build build -j12
./build/plugins/<name>-plugin/<name>-plugin-tests [--filter=text]
scripts/refresh-docs.sh [name ...]                # regenerate results, parameter tables, screenshots
scripts/validate.sh <pluginval> [--au]            # format validation
scripts/sync-submodules.sh                        # move submodule pointers after pushing
scripts/new-plugin.sh ...                         # skeleton for another plugin
```

## Rules

- **Requirements:** FabFilter-like functionality and polish without copying code, branding or assets; accurate DSP; real-time safety; MIT for original code.
- **No GPL or AGPL code** in these repositories, ZL-Audio's included. Ideas and papers are fine, with a citation.
- **Tests:** find the cause of a failure; never relax a limit to pass. Limits come from theory or standards.
- **Saved projects:** parameter IDs, choice orders, plugin codes and bundle IDs are fixed.
- **Pushes go from the inside out:** core, then plugins, then this repository.
- **Generated files** (`docs/test-results.md`, `docs/parameters.md`, `docs/screenshot.png` in each plugin, `docs/images` here) are never edited by hand.
- **Git:** one-line commit messages, no body, no attribution trailers.
- **Documents** describe the code as it is. Update them in the same commit.

## Skills

| Skill | For |
|---|---|
| `juce-plugin` | Adding or changing a plugin: parameters, buses, state, build |
| `dsp` | Designing and changing signal processing |
| `audio-validation` | Writing and running measurements |
| `audio-debugging` | Clicks, wrong levels, NaN, host differences |
| `profiling` | CPU cost |
| `plugin-ui` | Editors, graphs, screenshots |
| `release` | Publishing changes and versions |

## Decisions

| Decision | Reason |
|---|---|
| Submodules, one repository per plugin | Independent builds and versions were required |
| Own DSP instead of ZL-Audio's | Their GPL/AGPL licences exclude MIT source |
| JUCE under AGPLv3 for binaries | No commercial licence assumed; source stays MIT |
| Names state the function | Chosen by the owner |
| Reusable CI workflow in plugin-core | One place to fix, nine users |
| Landing page as one static HTML file | Nothing to build or maintain |

## Status

December 2026, version 1.0.0 of all plugins. 1061 of 1061 checks pass on Apple Silicon; pluginval (strictness 10) and `auval -strict` pass for all nine.

| Plugin | Checks | CPU at 48 kHz |
|---|---|---|
| Equalizer | 200 of 200 | 0.06 % |
| Dynamic EQ | 84 of 84 | 0.05 % |
| Compressor | 127 of 127 | 0.16 % |
| Multiband Compressor | 104 of 104 | 0.63 % |
| Limiter | 189 of 189 | 1.92 % |
| Gate | 85 of 85 | 0.12 % |
| De-Esser | 85 of 85 | 1.00 % |
| Saturation | 100 of 100 | 0.85 % |
| Stereo Imager | 87 of 87 | 0.08 % |

## Known issues

- Binaries are unsigned; there are no published binary releases yet.
- No AAX and no CLAP.
- Validated on macOS by hand. Windows and Linux are covered by CI only.
- No listening tests with people have been done.

## Development history

- December 2026: research (JUCE 9, ZL-Audio's architecture, papers), plugin-core, nine plugins, test suites, documentation, publication. The defects found on the way are listed in `docs/validation.md`.

## Future tasks

- Signed and notarised releases
- CLAP, when JUCE's CMake API supports it
- Per-plugin plans are in each plugin's `CLAUDE.md`

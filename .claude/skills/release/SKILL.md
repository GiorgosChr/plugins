---
name: release
description: Publish changes across the plugin repositories: push order, submodule pointers, CI, version tags.
---

# Release and publishing

Read `docs/releases.md`. Publishing is public and immediate: only push or tag when asked to.

## Publish a change

1. All affected suites pass; `scripts/refresh-docs.sh` for plugins whose results changed; read the diffs.
2. Commit in `libs/plugin-core` and push it.
3. `scripts/sync-submodules.sh` moves each plugin's core pointer and commits. Push the plugins.
4. Run it again to move the pointers of this repository. Push.
5. `for r in ...; do gh run list -R GiorgosChr/$r-plugin -L1; done` until all are green.

One-line commit messages, no body, no attribution trailers.

## Version

Set `VERSION` in the plugin's `CMakeLists.txt`, extend "Development history" in `CLAUDE.md`, commit, wait for CI, then tag `vX.Y.Z`. The tag builds archives for three systems and creates the GitHub release.

## Checks before a tag

- Parameter IDs and choice orders unchanged since the last version (`git diff vLAST -- docs/parameters.md`).
- State saved by the last version loads.
- Archives contain `AGPL-3.0.txt`, `SOURCE.txt`, `LICENSE`, `THIRD_PARTY.md` and `Inter-OFL.txt`.

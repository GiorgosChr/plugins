# Releases

Versions follow semantic versioning per plugin. A change that alters the sound of existing projects, or removes a parameter, is a major version.

## Steps for one plugin

1. Build and run all tests, `scripts/validate.sh` included.
2. `scripts/refresh-docs.sh <name>`; read the diff of `docs/test-results.md` for changes you did not intend.
3. Set `VERSION` in the plugin's `CMakeLists.txt` and add an entry to "Development history" in its `CLAUDE.md`.
4. Commit, push, wait for CI to pass on all three systems.
5. Tag: `git tag v1.1.0 && git push origin v1.1.0`. CI builds the archives again and attaches them to a GitHub release.
6. Move the pointer in this repository.

## Licence of binaries

The archives contain JUCE and are therefore distributed under the AGPLv3 unless you hold a commercial JUCE licence. CI adds the AGPL text, a link to the exact source commit, the MIT licence, the Inter licence and `THIRD_PARTY.md` to each archive.

## Signing

Builds are not signed. macOS then blocks downloaded plugins until the quarantine flag is removed (`xattr -dr com.apple.quarantine <plugin>`), and Windows shows a warning. Signing needs an Apple Developer ID and a Windows certificate, stored as repository secrets.

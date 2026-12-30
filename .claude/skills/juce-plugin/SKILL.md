---
name: juce-plugin
description: Add a plugin or change parameters, buses, state, presets or build files in this workspace. Use for any JUCE work outside the DSP itself.
---

# JUCE plugin work

Everything common is in `pc::PluginBase` (`libs/plugin-core/plugin_core/plugin`). A plugin contains only its parameters, `render()` and layout. Read `plugins/gate-plugin/source` first; it is the smallest complete example.

## New plugin

1. `scripts/new-plugin.sh <name>-plugin "<Name>" <CODE> "<description>" "Fx <Category>" [SIDECHAIN]`. The code has four characters, at least one upper case, unused in `docs/architecture.md`.
2. `Processor`: constructor passes `PluginInfo { name, accent, sidechain, presets }` and `layout()`; keep a `pc::ParamRef` per parameter from `ref ("id")`.
3. Override `prepare`, `clear`, `render`, `latency`, `maxLatency`, `createEditor`; end the file with `createPluginFilter()`.
4. `Editor`: see the `plugin-ui` skill. `tests/Tests.cpp`: see `audio-validation`.
5. `cmake -B build` again, so that the new folder is found.

## Parameters

- Use the factories in `param::`. `db`, `percent` and `stepped` snap exactly; a raw `NormalisableRange` with an interval does not (0 dB becomes -5e-7 dB) and breaks null tests.
- IDs and the order of choices are stored in projects. Append only.
- Banded parameters end in the band number, starting at 1.

## Traps

- `latency()` must depend on parameters and rate only; the base class reports changes from the message thread.
- `render()` gets at most 64 samples and works in place. The sidechain pointer may be null.
- `juce::AudioProcessor::createEditor` is called by hosts; in tests use `createEditorAndMakeActive()`.
- `AudioBuffer::clear()` sets a flag that `getWritePointer()` resets: call `clear()` before taking the pointer.
- Plugins skip `add_subdirectory` when the workspace already has JUCE. Do not check out their nested submodules here.

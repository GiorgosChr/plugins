# Architecture

```
plugins (this repository)
├── libs/JUCE                    submodule, pinned to 9.0.7
├── libs/plugin-core             submodule: shared module, test harness, pc_add_plugin
└── plugins/<name>-plugin        submodules, one repository each
    ├── libs/JUCE                submodule, used only when built alone
    └── libs/plugin-core         submodule, used only when built alone
```

## Why this shape

- **One repository per plugin** keeps each independently buildable, versioned and documented.
- **A shared module as a submodule** gives all of them the same DSP, look and tests. Every plugin pins the exact commit it was tested with, so a change in the core cannot break a plugin that has not moved yet.
- **A workspace** that builds everything with a single JUCE. Each plugin's `CMakeLists.txt` adds its own submodules only `if(NOT TARGET ...)`, so the workspace leaves them empty and compiles against its own copies.

## Layers

| Layer | Where | Knows about |
|---|---|---|
| DSP | `plugin_core/dsp` | Nothing but maths and audio buffers |
| Plugin base | `plugin_core/plugin` | DSP helpers, JUCE's plugin API |
| UI kit | `plugin_core/ui` | Parameters and lock-free taps of the base class |
| Plugin | `source/Processor`, `source/Editor` | All of the above |
| Tests | `testing`, `tests` | The complete plugin |

## Audio path

```
host block (any size, float or double)
  -> cut on a 64-sample grid anchored to the stream start, converted to double
  -> non-finite input replaced by silence
  -> render() of the plugin, in place
  -> non-finite output: silence, clear, count a fault
  -> crossfade with the latency-matched dry signal for bypass
  -> meters and analyser taps
```

The grid is what makes the output independent of the buffer size.

## Threads

| Thread | Does | Never |
|---|---|---|
| Audio | `render()` | Allocates, locks, waits, logs |
| Message | UI, state, reporting latency | |
| Kernel design (low priority) | FIR kernels for linear-phase modes | Touches a kernel in use; hand-over is one atomic slot |

## Identity

Company `GiorgosChr`, manufacturer code `Gchr`, bundle IDs `io.github.giorgoschr.<name>-plugin`. These and the four-letter plugin codes identify plugins in saved projects and must never change:

| Plugin | Code | Accent |
|---|---|---|
| Equalizer | `Eqlz` | `#5ac8fa` |
| Dynamic EQ | `Dyeq` | `#b79cff` |
| Compressor | `Comp` | `#ffb340` |
| Multiband Compressor | `Mbcp` | `#ff8f5e` |
| Limiter | `Limt` | `#4fe0c8` |
| Gate | `Gate` | `#7ee081` |
| De-Esser | `Dees` | `#ff7eb6` |
| Saturation | `Satr` | `#ff6b5e` |
| Stereo Imager | `Imag` | `#f5e663` |

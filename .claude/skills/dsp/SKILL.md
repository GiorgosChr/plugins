---
name: dsp
description: Design or change signal processing in this project (filters, dynamics, oversampling, crossovers, saturation). Use before writing any audio-rate code.
---

# DSP work

## Before writing

1. Look in `libs/plugin-core/plugin_core/dsp`; `docs/dsp.md` there describes each block. Most needs are met by `FilterDesign`, `EqEngine`, `Dynamics`, `Oversampler`, `CrossoverBank`, `LinearPhase`, `TruePeak`.
2. Write down the ideal result as a formula. It becomes the test.
3. Take algorithms from papers or standards and cite them. No GPL or AGPL source.

## Rules for audio-rate code

- `double` throughout. Allocate in `prepare()` for all modes; nothing in `render()`.
- Smooth every gain with `pc::Ramp`, every filter with `EqEngine` or `Svf::lerp`. Structural changes (band count, oversampling) go behind a 4 ms dip.
- Mix inside the gain, `x * (1 + mix * (g - 1))`, never against a separately delayed or filtered copy.
- Neutral settings must be an exact wire.
- Guard square roots and logarithms: fused multiply-add can turn an exact zero into -1e-17.
- Nothing may depend on where a block starts. State advances per sample or on a fixed control grid.
- Expensive design work goes to a `DesignThread`, handed over through one atomic slot.

## Known-good choices

| Need | Use |
|---|---|
| Accurate EQ near Nyquist | Matched sections (`FilterDesign::make`), not bilinear, not oversampling |
| Bands that sum flat | Linkwitz-Riley tree, or differences of linear-phase low-passes |
| Low-distortion gain reduction on bass | Detector fall plus hold longer than half a period |
| Guaranteed ceiling | Sliding minimum, then averaging over the same window |
| Whole-sample latency when oversampling | `pc::Oversampler`; JUCE's version bends the phase |

## Afterwards

Add the measurement to the plugin's tests, run all suites if the core changed, and update `docs/dsp.md`.

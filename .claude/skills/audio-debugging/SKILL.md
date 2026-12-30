---
name: audio-debugging
description: Track down clicks, wrong levels, NaN, latency errors, buffer-size or host-dependent behaviour in these plugins.
---

# Audio debugging

Reproduce in a test first: `tk::render` with the settings, rate and block pattern of the report.

| Symptom | Look at |
|---|---|
| Clicks on automation | A coefficient or gain without a ramp; a linear ramp where a smoothstep is needed (corners measured -66 dBFS, smoothstep -94) |
| Output depends on the buffer size | State not cleared, a value read once per block, a control counter not on the 64-sample grid |
| Second render differs from the first | State missing in `clear()` |
| Null test ends near -150 dB | A gain that is almost 1: parameter snapping, `dbToGain` of nearly 0 |
| Null test ends near -130 dB | 32-bit convolution in the linear-phase path; expected |
| `faults` is not 0 | NaN: square root or logarithm of a rounding error, unstable coefficients at extreme settings |
| Latency off by a few samples | Delay of FIR stages; compare `latency()` with the impulse position |
| Peaks above the ceiling | Detector resolution near Nyquist; the sliding window shorter than the smoothing |
| Allocation reported | First call of a function that designs kernels; do it in `prepare()` |
| Works in tests, fails in a host | Bus layout, `prepareToPlay` called twice, offline flag. Run pluginval |

## Tools

- `--case=N` with `--fragment=/tmp/x.md` runs one case in the current process, which suits a debugger: `lldb -- <tests> --case=3 --fragment=/tmp/x.md`.
- Sanitizers: `cmake -B build-asan -DCMAKE_BUILD_TYPE=Debug -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined"`. The tests replace `operator new`, so expect no allocation-mismatch reports.
- To see a signal, write it with `juce::WavAudioFormat` and open it in an editor.

Fix the cause where all callers pass, usually in `plugin-core`, then run every suite.

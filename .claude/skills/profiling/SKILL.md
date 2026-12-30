---
name: profiling
description: Measure and reduce the CPU cost of these plugins.
---

# Profiling

## Measure

```sh
./build/plugins/<name>-plugin/<name>-plugin-tests --filter=CPU
```

Release build, nothing else running, three runs. Figures are shares of one core in real time. Record before and after.

Find the hot spot on macOS: start the CPU case, then `sample <pid> 5 -file /tmp/profile.txt`; or `xctrace record --template 'Time Profiler' --launch -- <tests> --case=N --fragment=/tmp/x.md`.

## Where the time goes

| Plugin | Main cost |
|---|---|
| Limiter | Three 8x true-peak interpolators per channel (detector, guard, meter) |
| Saturation | Oversampling, then the curve; grows linearly with the factor |
| De-Esser | Shelf redesign every 16 samples |
| Dynamic EQ | Redesign of each moving band every 16 samples |
| Others | Below 1 % at default settings |

## Reduce

1. Do less: skip bands at rest, skip work the settings do not need.
2. Move design work to the control rate or to the design thread.
3. Let the compiler vectorise: contiguous arrays, two accumulators in sums, no branches inside. `-ffast-math` is not allowed; it breaks the non-finite guard.
4. Only then write SIMD by hand, with the scalar version kept as the test reference.

Accuracy tests must give the same figures afterwards. `EditorBase` runs at display rate on the message thread; profile it separately with the standalone build.

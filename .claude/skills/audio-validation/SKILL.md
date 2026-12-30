---
name: audio-validation
description: Write or run audio measurements for these plugins, regenerate reports, or validate formats with pluginval and auval.
---

# Audio validation

`libs/plugin-core/docs/testing.md` lists the helpers and the common cases.

## Run

```sh
cmake --build build -j12 --target <name>-plugin-tests
./build/plugins/<name>-plugin/<name>-plugin-tests --filter=text      # options need the equals sign
```

After a change in the core run all nine suites. They use all cores, so start at most three at once, with `--no-timing`; run `--filter=CPU` alone afterwards.

`PC_RECORDINGS=<folder>` adds real audio through every preset. Never commit recordings.

`scripts/validate.sh <pluginval> --au` checks the formats. It installs the Audio Units for the duration and removes them; it refuses to overwrite anything that is already installed. Do not call `auval -a`: it can open every Audio Unit on the machine, other vendors' included. Do not kill `AudioComponentRegistrar` either; it notices new components by itself.

## Write a measurement

1. Expected value from theory, tolerance from what matters to the ear or from a standard.
2. Distortion: `f = sig::onBin (1000, sr, size)`, render `size` samples after settling, then `sig::residualDb (sig::spectrum (...), { bins })`.
3. Response: `tk::response (p, f, sr)`, or an impulse and `sig::fft` when only linear processing is involved.
4. Compensate latency with `getLatencySamples()`.
5. Cover sub-bass (40), low mids (250), mids (1k), upper mids (4k) and highs (12k), and the rates 44.1, 48, 96 and 192 kHz.
6. Put long loops over rates into separate `TEST`s: they run in parallel.

## Interpret a failure

Assume a defect. Check in this order: is the expected value right for the discrete-time system (a bilinear crossover follows a tan-warped axis)? Has the signal settled? Is there leakage from an off-bin tone? Only then change the test, with a comment that says why. Never widen a limit just to pass.

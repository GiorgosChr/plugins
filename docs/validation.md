# Validation

1061 automated checks across nine plugins, plus format validators. The latest results are in each plugin's `docs/test-results.md`.

## What is covered

| Subject | How |
|---|---|
| Frequency response | Against the analogue prototype or crossover law, 20 Hz to 20 kHz, 44.1 to 192 kHz |
| Phase | Linear-phase modes and oversampling stages against pure delay |
| Distortion | THD+N of on-bin sines under steady gain reduction; saturation harmonics against the Fourier integral of the curve |
| Aliasing | Strongest inharmonic component per style and oversampling factor |
| Transients | Overshoot with and without lookahead, attack and release times, energy of gated drum hits |
| Gain reduction | Static curves at several levels, ratios and frequencies |
| Limiter ceiling | Ten kinds of difficult material, five styles, two lookahead settings, four rates; an independent 16x true-peak meter |
| Multiband | Flat sum, exact null in linear phase, crossover slopes, band isolation, moving crossovers |
| Loudness | EBU Tech 3341 and 3342 cases, BS.1770 calibration |
| Stereo | Mono sum unchanged, width law, correlation |
| Latency | Reported against measured, in every mode |
| Buffer sizes | 16 to 2048 and irregular sequences with single samples; outputs agree to 1e-9 |
| Robustness | Every parameter jumping every block, NaN, infinity, +60 dBFS, corrupt state |
| Real-time safety | No allocation during processing, counted by a replaced `operator new` |
| Recordings | Speech, drums, bass, guitar, piano, strings, synths through every preset |

## Running

```sh
./build/plugins/limiter-plugin/limiter-plugin-tests
PC_RECORDINGS=~/samples ./build/plugins/limiter-plugin/limiter-plugin-tests --filter=recordings
scripts/validate.sh /path/to/pluginval           # VST3 at strictness 10
scripts/validate.sh /path/to/pluginval --au      # and AU, installed only for the duration
```

The recorded results used ten clips: nine excerpts of loops that ship with Apple's music apps, converted to rates between 44.1 and 192 kHz, and one line of synthesised speech. They cannot be redistributed; any folder of audio files works.

## When something fails

Find the cause before touching the limit. Some failures that turned out to be real defects:

| Symptom | Cause |
|---|---|
| Null test at -148 dBFS instead of silence | Interval snapping made 0 dB come out as -5e-7 dB |
| True peak 0.8 dB over on white noise | Interpolation filter too short near Nyquist |
| Different output for different buffer sizes in the imager | One filter kept its state across `prepareToPlay` |
| Phase bent by 63 degrees at 18 kHz | All-pass used for integer latency in the stock oversampler |
| Feedback compressor 1.8 dB off inside the knee | Approximate instead of exact inverse of the curve |

## Not covered

- Listening tests by people. Measurements do not replace them.
- AAX, and hosts other than pluginval, auval and the standalone wrapper.
- Surround layouts.

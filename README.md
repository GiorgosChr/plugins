# plugins

Nine audio plugins for mixing and mastering, built with JUCE. VST3, Audio Unit, LV2 and standalone, for macOS, Windows and Linux. Open source, documented down to the formulas, with every measurement published.

**[Landing page](https://giorgoschr.github.io/plugins/)**

| Plugin | Latency at 48 kHz | CPU | Checks passed | CI |
|---|---|---|---|---|
| [Equalizer](https://github.com/GiorgosChr/equalizer-plugin) | 0, or 64 to 256 ms in linear-phase modes | 0.06 % | 200 of 200 | [![Build](https://github.com/GiorgosChr/equalizer-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/equalizer-plugin/actions/workflows/build.yml) |
| [Dynamic EQ](https://github.com/GiorgosChr/dynamic-eq-plugin) | 0 | 0.05 % | 84 of 84 | [![Build](https://github.com/GiorgosChr/dynamic-eq-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/dynamic-eq-plugin/actions/workflows/build.yml) |
| [Compressor](https://github.com/GiorgosChr/compressor-plugin) | 0, or 20 ms with lookahead | 0.16 % | 127 of 127 | [![Build](https://github.com/GiorgosChr/compressor-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/compressor-plugin/actions/workflows/build.yml) |
| [Multiband Compressor](https://github.com/GiorgosChr/multiband-compressor-plugin) | 0; +10 ms lookahead, +128 ms linear phase | 0.63 % | 104 of 104 | [![Build](https://github.com/GiorgosChr/multiband-compressor-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/multiband-compressor-plugin/actions/workflows/build.yml) |
| [Limiter](https://github.com/GiorgosChr/limiter-plugin) | 6.2 ms | 1.92 % | 189 of 189 | [![Build](https://github.com/GiorgosChr/limiter-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/limiter-plugin/actions/workflows/build.yml) |
| [Gate](https://github.com/GiorgosChr/gate-plugin) | 0, or 10 ms with lookahead | 0.12 % | 85 of 85 | [![Build](https://github.com/GiorgosChr/gate-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/gate-plugin/actions/workflows/build.yml) |
| [De-Esser](https://github.com/GiorgosChr/de-esser-plugin) | 12 ms, or 0 without lookahead | 1.00 % | 85 of 85 | [![Build](https://github.com/GiorgosChr/de-esser-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/de-esser-plugin/actions/workflows/build.yml) |
| [Saturation](https://github.com/GiorgosChr/saturation-plugin) | 1.9 ms at 8x, 0 without oversampling | 0.85 % | 100 of 100 | [![Build](https://github.com/GiorgosChr/saturation-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/saturation-plugin/actions/workflows/build.yml) |
| [Stereo Imager](https://github.com/GiorgosChr/stereo-imager-plugin) | 0, or 128 ms linear phase | 0.08 % | 87 of 87 | [![Build](https://github.com/GiorgosChr/stereo-imager-plugin/actions/workflows/build.yml/badge.svg)](https://github.com/GiorgosChr/stereo-imager-plugin/actions/workflows/build.yml) |

CPU is the share of one Apple Silicon core at default settings, stereo, 48 kHz.

## Catalogue

### [Equalizer](https://github.com/GiorgosChr/equalizer-plugin)

<a href="https://github.com/GiorgosChr/equalizer-plugin"><img src="docs/images/equalizer.png" width="560" alt="Equalizer"></a>

24-band parametric equaliser with zero-latency and linear-phase modes.

- 24 bands: bell, low and high shelf, low and high cut, notch, band pass, tilt
- Slopes from 6 to 96 dB/oct on cuts and shelves
- Each band on stereo, left, right, mid or side
- Zero-latency mode that follows the analogue curve up to Nyquist, without cramping
- Three linear-phase modes
- Input and output spectrum, band listening, gain scale

[Repository](https://github.com/GiorgosChr/equalizer-plugin) · [Manual](https://github.com/GiorgosChr/equalizer-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/equalizer-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/equalizer-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/equalizer-plugin/blob/main/docs/test-results.md)

### [Dynamic EQ](https://github.com/GiorgosChr/dynamic-eq-plugin)

<a href="https://github.com/GiorgosChr/dynamic-eq-plugin"><img src="docs/images/dynamic-eq.png" width="560" alt="Dynamic EQ"></a>

12-band equaliser whose bands move with the signal.

- 12 bands: bell, low and high shelf, plus static low and high cut
- Each band has a static gain and a dynamic range that cuts or boosts
- Threshold, ratio, attack and release per band
- Stereo, left, right, mid or side per band
- External sidechain
- No latency in any setting
- The graph shows the momentary curve live

[Repository](https://github.com/GiorgosChr/dynamic-eq-plugin) · [Manual](https://github.com/GiorgosChr/dynamic-eq-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/dynamic-eq-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/dynamic-eq-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/dynamic-eq-plugin/blob/main/docs/test-results.md)

### [Compressor](https://github.com/GiorgosChr/compressor-plugin)

<a href="https://github.com/GiorgosChr/compressor-plugin"><img src="docs/images/compressor.png" width="560" alt="Compressor"></a>

Compressor with eight characters, lookahead and sidechain filtering.

- Eight styles: Clean, Classic, Opto, Vocal, Master, Bus, Punch, Pump
- Feed-forward and feedback detection
- Knee, range, hold, automatic release
- Lookahead up to 20 ms
- Sidechain low and high cut, external sidechain, sidechain listening
- 2x and 4x oversampling of the gain path
- Auto gain and parallel mix
- Scrolling level history and live transfer curve

[Repository](https://github.com/GiorgosChr/compressor-plugin) · [Manual](https://github.com/GiorgosChr/compressor-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/compressor-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/compressor-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/compressor-plugin/blob/main/docs/test-results.md)

### [Multiband Compressor](https://github.com/GiorgosChr/multiband-compressor-plugin)

<a href="https://github.com/GiorgosChr/multiband-compressor-plugin"><img src="docs/images/multiband-compressor.png" width="560" alt="Multiband Compressor"></a>

Up to six bands of compression, expansion and upward compression.

- 1 to 6 bands with draggable crossovers
- Each band compresses, expands or compresses upward
- Full controls per band: threshold, ratio, knee, range, attack, release, level
- Minimum-phase crossovers without latency, or linear-phase crossovers
- Lookahead, external sidechain, stereo link
- Bypass, mute and solo per band
- Phase-coherent mix

[Repository](https://github.com/GiorgosChr/multiband-compressor-plugin) · [Manual](https://github.com/GiorgosChr/multiband-compressor-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/multiband-compressor-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/multiband-compressor-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/multiband-compressor-plugin/blob/main/docs/test-results.md)

### [Limiter](https://github.com/GiorgosChr/limiter-plugin)

<a href="https://github.com/GiorgosChr/limiter-plugin"><img src="docs/images/limiter.png" width="560" alt="Limiter"></a>

True-peak limiter with loudness metering.

- True-peak limiting measured on the reconstructed waveform
- Never exceeds the ceiling on sample peaks, at any setting
- Five release characters
- Lookahead from 0.1 to 5 ms with constant latency
- Loudness metering: integrated, short-term, momentary, range, true-peak maximum
- Unity-gain monitoring and delta listening
- 16, 20 and 24 bit dither

[Repository](https://github.com/GiorgosChr/limiter-plugin) · [Manual](https://github.com/GiorgosChr/limiter-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/limiter-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/limiter-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/limiter-plugin/blob/main/docs/test-results.md)

### [Gate](https://github.com/GiorgosChr/gate-plugin)

<a href="https://github.com/GiorgosChr/gate-plugin"><img src="docs/images/gate.png" width="560" alt="Gate"></a>

Gate and expander with hysteresis, hold and lookahead.

- Five styles: Classic, Vocal, Drums, Guitar, Expander
- Hysteresis against chattering
- Lookahead up to 10 ms
- Sidechain low and high cut, external sidechain, sidechain listening
- Ratio from gentle expansion to a hard gate, adjustable range
- Scrolling level history and live transfer curve

[Repository](https://github.com/GiorgosChr/gate-plugin) · [Manual](https://github.com/GiorgosChr/gate-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/gate-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/gate-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/gate-plugin/blob/main/docs/test-results.md)

### [De-Esser](https://github.com/GiorgosChr/de-esser-plugin)

<a href="https://github.com/GiorgosChr/de-esser-plugin"><img src="docs/images/de-esser.png" width="560" alt="De-Esser"></a>

De-esser that tells sibilants from bright vowels.

- Voice detection that weighs the band against the whole signal
- A second detection mode for cymbals, guitars and mixes
- Split-band processing with a dynamic high shelf, or wide-band
- Lookahead up to 12 ms
- Three speeds, range limit, stereo link
- External sidechain and detector listening

[Repository](https://github.com/GiorgosChr/de-esser-plugin) · [Manual](https://github.com/GiorgosChr/de-esser-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/de-esser-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/de-esser-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/de-esser-plugin/blob/main/docs/test-results.md)

### [Saturation](https://github.com/GiorgosChr/saturation-plugin)

<a href="https://github.com/GiorgosChr/saturation-plugin"><img src="docs/images/saturation.png" width="560" alt="Saturation"></a>

Multiband saturation in eight styles, with up to 16x oversampling.

- Tape, Tube, Transformer, Soft clip, Hard clip, Diode, Fold and Rectify
- 1 to 4 bands with draggable crossovers
- Drive, dynamics, tone, mix and level per band
- Automatic level compensation
- Linear-phase oversampling up to 16x
- Live curve display

[Repository](https://github.com/GiorgosChr/saturation-plugin) · [Manual](https://github.com/GiorgosChr/saturation-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/saturation-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/saturation-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/saturation-plugin/blob/main/docs/test-results.md)

### [Stereo Imager](https://github.com/GiorgosChr/stereo-imager-plugin)

<a href="https://github.com/GiorgosChr/stereo-imager-plugin"><img src="docs/images/stereo-imager.png" width="560" alt="Stereo Imager"></a>

Multiband stereo width that never changes the mono sum.

- 1 to 4 bands with draggable crossovers
- Width from mono to 200 % per band
- Stereoize: width from mono material, cancelling completely in mono
- Bass mono with adjustable frequency
- Rotation of the stereo image
- Vectorscope, correlation and balance meters, correlation per band
- Minimum-phase or linear-phase crossovers

[Repository](https://github.com/GiorgosChr/stereo-imager-plugin) · [Manual](https://github.com/GiorgosChr/stereo-imager-plugin/blob/main/docs/manual.md) · [Parameters](https://github.com/GiorgosChr/stereo-imager-plugin/blob/main/docs/parameters.md) · [DSP reference](https://github.com/GiorgosChr/stereo-imager-plugin/blob/main/docs/dsp.md) · [Measurements](https://github.com/GiorgosChr/stereo-imager-plugin/blob/main/docs/test-results.md)

## Build everything

You need CMake 3.22 or newer and a C++20 compiler.

```sh
git clone https://github.com/GiorgosChr/plugins.git
cd plugins
git submodule update --init        # not --recursive: all plugins share one JUCE
cmake -B build
cmake --build build --config Release --parallel
```

Every plugin repository also builds on its own; see its README.

## Repository layout

| Path | Contents |
|---|---|
| `plugins/*-plugin` | The nine plugins, as submodules |
| `libs/plugin-core` | [Shared DSP, UI kit and test harness](https://github.com/GiorgosChr/plugin-core), submodule |
| `libs/JUCE` | JUCE 9.0.7, submodule |
| `docs` | Landing page and guides |
| `scripts` | Workspace scripts |
| `.claude/skills` | Skills for Claude Code |

## Guides

- [Architecture](docs/architecture.md)
- [Development](docs/development.md)
- [Validation](docs/validation.md)
- [Releases](docs/releases.md)
- [CLAUDE.md](CLAUDE.md)

## Licence

The source is under the [MIT licence](LICENSE). **Compiled plugins contain JUCE** and, without a commercial JUCE licence, may be distributed only under the AGPLv3. Details and attributions: [THIRD_PARTY.md](THIRD_PARTY.md).

# Third-party software

Dependencies are Git submodules and keep their own licences. The landing page includes a copy of the Inter typeface (`docs/fonts`).

| Component | Used for | Licence |
|---|---|---|
| [JUCE 9.0.7](https://github.com/juce-framework/JUCE) (`libs/JUCE`) | Plugin formats, UI, FFT | AGPLv3 or commercial [JUCE 9 licence](https://juce.com/legal/juce-9-licence/) |
| [plugin-core](https://github.com/GiorgosChr/plugin-core) (`libs/plugin-core`) | Shared DSP, UI kit, test harness | MIT |
| [Inter 4.1](https://github.com/rsms/inter), inside plugin-core | Typeface, embedded in the binaries | SIL Open Font License 1.1, copyright The Inter Project Authors |

JUCE itself bundles further components, among them the VST3 SDK (MIT, Steinberg), the AudioUnit SDK (Apache 2.0, Apple), and the LV2 libraries (ISC). JUCE's `JUCE.spdx.json` holds the complete inventory with versions and licences.

## What this means for binaries

- The source here is MIT: reuse it freely, keeping the copyright notice.
- A compiled plugin is a combined work with JUCE. If you distribute it without a commercial JUCE licence, the AGPLv3 applies to that binary: ship the licence text and offer the complete corresponding source, including `libs/`.
- Include the Inter licence (`libs/plugin-core/plugin_core/fonts/OFL.txt`) with binaries.

## Prior art

[ZL-Audio](https://github.com/ZL-Audio)'s plugins were studied as an architectural reference: separation of parameter control and DSP, 64-bit processing, de-cramped filters, a shared UI library. They are published under the GPL and AGPL, which are not compatible with MIT-licensed source, so **no ZL-Audio code is used**. Algorithms come from the papers and standards cited in the DSP references.

VST is a registered trademark of Steinberg Media Technologies GmbH. Audio Units is a trademark of Apple Inc. This project is not affiliated with any of the companies or projects named here.

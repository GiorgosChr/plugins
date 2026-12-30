---
name: plugin-ui
description: Build or change plugin editors, graphs and controls, and check them by screenshot.
---

# Plugin UI

`libs/plugin-core/docs/ui.md` describes the components. Reuse them; a plugin's `Editor.cpp` should contain layout and little else.

## Conventions

- Colours, fonts and wells from `pc::theme`; one accent per plugin, band colours from `theme::band`.
- Main display on top, the selected band's or the main controls below, switches for the whole plugin in the footer.
- Captions in sentence case. A tooltip where the name does not explain the effect.
- Minimum size in the `EditorBase` constructor must still show every label in full.
- `open()` is the last statement of the constructor.
- Data from the audio thread only through atomics, `AnalyserTap` and `ScopeFifo`.
- Changes from a drag use `beginChangeGesture` and `endChangeGesture`, so hosts record them as one move.

## Check by eye

```sh
<tests> --screenshot=/tmp/ui.png
```

Open the image and look for clipped text, uneven spacing, overlapping labels and displays that show nothing. `showcase()` in the tests chooses the settings; pick ones that make the display meaningful. Repeat with the minimum size when the layout changed.

The landing page is `docs/index.html`, one static file. Check it at 390 and 1440 pixels width.

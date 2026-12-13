# Documentation Screenshots

These images show AMP's Svelte interface with original demo songs and two fictional catalogs, **AMP Demo Catalog** and **Community Piano Vault**. The playlist and sheet examples use **Moonlight Etude**, a 128-bar demo arrangement from the **After Hours** playlist. The captures use simulated playback with MIDI input set to **None**. They contain no personal library data and do not exercise native game or MIDI-device input.

The `*-annotated.svg` files are the images embedded in the README and Wiki. They embed the original screenshot, keep the numbered callouts editable, and use a rounded clipping mask with transparent outer corners. The source PNGs stay separate from these annotated versions. The audio screenshot is cropped to the real **Audio Synthesizer** section, and the guitar and chord-pad screenshots show the NTE Guitar radial wheel, fretboard view, and Genshin Impact Ukulele pad-only chord layout. `capture-provenance.json` records the capture date, app version, and other details.

To regenerate the editable callouts after replacing a source PNG, run:

```bash
node Assets/Screenshots/annotate-screenshots.mjs
```

Check the regenerated SVGs for readable text, correct callout placement, and transparent rounded corners before replacing the published images. There is no PNG export step.

Keep the filenames stable when updating screenshots so the README and Wiki links continue to work. These files live in the Wiki repository and can be replaced or removed like any other tracked file. Deleting or untracking them later still leaves previously committed versions in Git history.

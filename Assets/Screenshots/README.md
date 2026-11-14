# Documentation Screenshots

These images show the current rewrite's Svelte interface with a small, self-authored **AMP Demo** song. They are renderer walkthrough captures, not native game or MIDI-device acceptance tests. MIDI input is set to **None**; no real user library, device, or game input was used.

The source PNGs stay untouched. The `*-annotated.svg` files embed their matching PNG and add editable numbered callouts, so each illustration works as a single image. The audio screenshot is cropped to the real **Audio Synthesizer** section. `capture-provenance.json` records the capture details.

To regenerate the callouts after replacing a PNG, run:

```bash
node Assets/Screenshots/annotate-screenshots.mjs
```

Keep the filenames stable when updating screenshots so the README and Wiki links continue to work. These files live in the Wiki repository and can be replaced or removed like any other tracked file. Deleting or untracking them later still leaves previously committed versions in Git history.

# Screenshots and walkthroughs

These images show AMP's Svelte interface with original demo songs and two fictional catalogs, **AMP Demo Catalog** and **Community Piano Vault**. The playlist and sheet examples use **Moonlight Etude**, a 128-bar demo arrangement from the **After Hours** playlist. The captures use simulated playback with MIDI input set to **None**. They contain no personal library data and do not exercise native game or MIDI-device input.

The project README and wiki guides use GIF walkthroughs. The README links to the [interactive walkthroughs](https://jed556.github.io/AutoMidiPlayer/#walkthroughs). Keep the SVGs and their source PNGs available for existing links. The SVGs embed the original screenshot, keep the numbered callouts editable, and use a rounded clipping mask with transparent outer corners. The source PNGs stay separate from these annotated versions. The audio screenshot is cropped to the real **Audio Synthesizer** section, and the guitar and chord-pad screenshots show the NTE Guitar radial wheel, fretboard view, and Genshin Impact Ukulele pad-only chord layout. `capture-provenance.json` records the capture date, app version, and other details.

## Wiki walkthroughs

[Getting Started](../../Getting-Started.md) and [How to Use](../../How-to-Use.md) embed [animated GIFs](https://github.com/Jed556/AutoMidiPlayer/tree/pages/docs/gifs) inside **Watch** sections. Each demo shows one task with numbered captions, an animated pointer, click feedback and camera movement. The samples use simulated file choices, catalogs, game state, MIDI input and device responses. The eyedropper samples the example screen.

Publish walkthroughs in `docs/gifs/` on the `pages` branch. Use `https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/<name>.gif` for both the wiki and the project README. Direct branch links let GitHub display large GIFs that its image proxy rejects. Keep unpublished recordings local and list their descriptions under `walkthroughs.unpublished` in the capture metadata.

Keep each GIF at 50 frames per second (20 ms per frame), with a repeating loop and transparent corners.

- Center each outline on the visible text, artwork or control. Check all four margins after the zoom settles. Move the pointer clear so readers can see the result.
- When the interface changes, switch directly to the new screen. Keep the motion in the camera and pointer. Blending two screens can leave overlapping text.
- Reuse a pixel from the previous frame only when its displayed color is identical. Keep neutral grays in the palette and inspect the exported GIF during pans and zooms for color shifts or trails.

Check the pointer against the control at each click and verify the result after menus close, including any sidebar or status change. Update the text alternative and `walkthroughs.files` in [capture-provenance.json](capture-provenance.json) together. The top-level version and viewport refer to the original still captures.

## Maintaining annotated screenshots

Run this command to regenerate the editable callouts after replacing a source PNG.

```bash
node Assets/Screenshots/annotate-screenshots.mjs
```

Check the regenerated SVGs for readable text, correct callout placement, and transparent rounded corners before replacing the published images. There is no PNG export step.

Keep filenames stable so existing README and wiki links continue to work. These files live in the Wiki repository and can be replaced or removed like any other tracked file. Deleting or untracking them later still leaves previously committed versions in Git history.

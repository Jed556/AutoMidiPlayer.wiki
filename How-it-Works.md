This page takes a look under the hood of AMP's Svelte 5 / Tauri v2 / Rust desktop app. The legacy .NET/WPF app works differently.

## Contents

1. [The app's main pieces](#application-architecture)
2. [Playback pipeline](#pipeline)
3. [Key offsets and automatic detection](#key-offset)
4. [Transposition](#transpose)
5. [Note timing, merging, chord pads, and guitar arrangement](#note-timing)
6. [Game keys and focus](#keypress-backends)
7. [Library and file changes](#advanced-file-handling)
8. [SoundFonts and live MIDI](#audio-and-live-midi)
9. [Discovery architecture](#discovery-architecture)

## Application Architecture

The Svelte frontend handles the library, controls, Studio, Piano Sheet, Instrument page, and settings. Tauri commands and events connect it to Rust services:

- `crates/amp-core` handles MIDI and Guitar Pro parsing, library data, pitch mapping, chord/guitar arrangement, playback timing, synthesis, and ownership of notes and keys.
- `src-tauri` connects those services to the desktop: MIDI devices, game process/window checks, tray actions, and media controls.

Preferences live in `settings.json`. `AutoMidiPlayer.db` stores the library, queue/playlist records, and per-instrument song settings. Your game, instrument, and keyboard definitions are editable JSON files in `Games` and `KeyboardLayouts`. See [[Getting Started|Getting-Started]] for paths and examples.

The frontend calls the native backend rather than supplying a browser-only player. Running Vite by itself doesn't provide library, settings, or playback services; use the Tauri app for those.

<a name='pipeline'/>

## Playback Pipeline

Here's the journey from a MIDI or Guitar Pro file to a note in your game:

1. Parse the file's tracks, tempo changes, notes, controllers, and program changes. For Guitar Pro files (`.gp` ZIP/GPIF, `.gpx` BCFZ/BCFS/GPIF, and `.gp3`–`.gp5` binary; up to 64 MB, 25,000 bars, and 150,000 notes), AMP expands repeats, alternate endings, and Da Capo / Dal Segno / Coda jumps into a unified timeline while preserving written chord marks and brush/strum directions.
2. Load your selected instrument, input mode (**Keyboard**, **Chords**, **Frets**, or **Mixed**), layout, and the song settings saved for that context.
3. Apply track choices, volume, optional note merging, and playback speed.
4. At each note (or chord/guitar onset), use the current key offset, transpose mode, and any enabled timeline marker to find a playable pitch, chord pad, or guitar wheel/string action.
5. In game mode, press the matching key, chord pad, or radial wheel selection + strum/string pluck. In Listen Mode, play the raw or adapted pitch through the software synthesizer.
6. Release notes at the right time, update the player display, and move through the queue.

Tempo events turn MIDI ticks into time; playback speed changes how quickly that time passes. Key markers can change the offset and transpose mode mid-song. Seeking or resuming restores notes that should still be held, without replaying old taps or chord-button attacks.

<a name='key-offset'/>

## Key Offsets and Automatic Detection

<a name='base-vs-key'/>

### Base Key vs Key Offset

**Base Key** supplies a detected correction toward C. **Key Offset** is your extra semitone adjustment. These values are offsets, rather than the MIDI pitch number of a root note.

When Smart transpose is selected and Auto Correct covers the instrument's key count:

<a name='key-offset-flow'/>

```text
effective offset = Base Key offset + Key Offset
```

Otherwise AMP uses only Key Offset. For example, a D-major signature produces a base correction of `-2`. With your Key Offset at `+1`, the effective correction becomes `-1` while Auto Correct is active.

An enabled key marker supplies its own offset for that segment instead. It can also override the song's transpose mode.

<a name='auto-key-detection'/>

### Where the detected key comes from

With **Auto Detect Base Key** enabled, new imports first use a MIDI key signature when available. Otherwise AMP estimates the tonic using pitch-class profiles. A successful detection sets the base correction and starts the extra Key Offset at zero.

Studio's **Scan Keys** is a separate action. It reads key-signature changes or analyzes time windows to create timeline markers. Adding a song doesn't automatically fill its timeline with markers.

<a name='auto-correct'/>

### Auto Correct threshold

Auto Correct applies the base correction only in **Smart** mode when the instrument's playable key count is at or below the threshold. The bundled value is 24 keys, but existing settings can differ and the app can choose an initial threshold from available instruments. Set it to zero to disable the base correction.

This is useful for small diatonic instruments. It still can't give the game pitches it doesn't have, so listen to the adapted result and adjust when needed.

<a name='transpose'/>

## Transposition

AMP uses the pitches defined by the selected instrument:

<a name='transpose-ignore'/>
<a name='transpose-up-down'/>
<a name='transpose-smart'/>

| Mode | What happens |
|---|---|
| **Ignore** | Apply the offset, then skip notes outside the playable range or missing from the instrument. |
| **Up** / **Down** | Fold notes into range by octaves; skip a pitch if it still isn't available. These modes currently share this octave-folding behavior. |
| **Smart** | Fold by octaves, keep an exact playable match, or choose a nearby playable note using the instrument's inferred scale. |

Smart checks seven musical modes internally: Ionian, Dorian, Phrygian, Lydian, Mixolydian, Aeolian, and Locrian. It builds candidates from the instrument's playable pitches around the target note, then favors nearby pitches with a small octave penalty. You don't have to choose these modes yourself.

**Full Chromatic (Raw)** keeps the original pitches in Listen Mode. **Game Preview (Adapted)** follows the instrument mapping, so notes can change or disappear where the game can't play them.

<a name='note-timing'/>

## Note Timing, Merging, Chord Pads, and Guitar Arrangement

- **Hold Notes** follows note lengths instead of tapping every note. With holds enabled, **Tap Threshold** can still turn short notes into taps; **Keypress Delay** sets the tap length. Playback speed is taken into account.
- **Overlap behavior** handles another note arriving on an already-held key. Retriggering can add the configured repress gap so the game recognizes a fresh attack.
- **Merge Notes** joins overlapping or nearby notes of the same pitch within the same track and channel. It keeps the first attack and furthest release, averaging the attack velocities. Repeated notes can sound quite different afterward, so try it on a song where it helps.
- **Chord Pads mode (`chordMode: "pads"`)** replaces individual melody keys with dedicated pad-only accompaniment (e.g., Genshin's Ukulele and Lingering Euphonia). Exact chord pitch-class matches within **Strum tolerance** trigger their matching pad directly; beats without an exact match automatically select the closest-fitting pad from the instrument's chord palette using sounding pitch weights, bass weight, and neighboring-beat context.
- **Guitar Chord, Fret, and Mixed modes (`chordMode: "wheel"`)** run a bounded-lookahead beam search across available chord strums (down via right-click, up via left-click), 6-string Frets strums, individual string plucks, shared-fret voicings, Clean/Distortion timbre switches (`V` in NTE — automatic from GM `ProgramChange` 29–30 or manually overridden), and (in **Mixed** mode) mode switches (`Z` in NTE). The planner accounts for real-time page-turn, mode-switch, and timbre-switch timing budgets at the current playback speed, prefers written Guitar Pro chord marks and brush directions (or infers strum direction from rolled plain MIDI onsets), and prepares the wheel page and selector click ahead of each musical onset.

These settings change playback data without rewriting your source file. Live MIDI input doesn't use song-only merging, pad/guitar arrangement, key offsets, or timeline markers.

<a name='keypress-backends'/>

## Game Keys and Focus

AMP uses one shared native keyboard-output service. Windows, macOS, and X11 use Enigo; Wayland uses an authorized keyboard portal session. The old WPF SendInput/PostMessage selector doesn't support this implementation, and background window-message playback isn't available in the current app.

On Windows, macOS, and X11, AMP checks the selected game's process/window profile and foreground focus. It tries to activate the game before playing. Switching away pauses playback and releases its keys. An administrator-level Windows game may need AMP running at the same level. macOS needs Accessibility permission, and profiles that filter by window title may also need Screen Recording permission to read it.

On Wayland, song playback can request keyboard access through the Remote Desktop portal independently of live MIDI input. After authorization, AMP waits up to **30 seconds** for its window to lose focus. The portal cannot identify or activate the game, so **keys go to whichever application has focus**. Returning to AMP suspends game output. Global hotkeys use a separate Global Shortcuts portal. See [[Platform requirements|Getting-Started#platforms]].

<a name='safety'/>

Song notes, song pedals, live input, and local previews keep separate ownership. Stopping one source releases its notes without cutting off another source still holding the same pitch or key. Panic and app exit clear active output. Games can still differ in how they handle simulated input and note releases.

<a name='advanced-file-handling'/>

## Library and File Changes

Your library references MIDI and Guitar Pro files at their original paths. Folder scans look through `.mid`, `.midi`, `.gp`, `.gpx`, `.gp5`, `.gp4`, and `.gp3` files, read their metadata, and compare paths and file hashes. Filesystem watchers wait for a burst of changes to settle before rescanning.

| What changes? | What AMP does |
|---|---|
| A new valid MIDI or Guitar Pro file appears in the scan folder | Imports it unless it's excluded or another existing file already has the same hash. |
| A known file's contents change | Refreshes its hash, duration, and native BPM while keeping the song record. |
| The same content moves and the old path no longer exists | Can update the existing record to the new path, preserving its identity and settings. |
| Two existing files have identical contents | Lists the extra file as a duplicate for review. |
| A file can't be parsed | Lists an invalid-file issue instead of treating it as a playable song. |
| A referenced file disappears | Marks it missing and reconciles unavailable library and queue entries. |
| You remove a song but leave its file in the scan folder | Excludes it from automatic reimport until you restore it through File Issues. |
| You restore or delete a File Issues entry | Applies that entry's action. Deleting a source file requires confirmation. |

Manual scans and File Issues help you recover if automatic watching isn't available. A permission or traversal error is reported rather than treated as an empty folder. Changing a file's contents can prevent restoration by its old hash.

### Song details and playback settings

AMP keeps title, artist, album, and cover art with the library entry. You can save playback settings for an instrument, a whole game, or every game. A change to playback settings leaves **Last edited by** unchanged. **File source** records the add-on used for a download. Matching an existing local file to catalog metadata does not change its origin.

The database stores songs, their custom order, playlists, and normal and shuffled queue positions. AMP keeps preferences and the current session in separate files. See [[Storage|How-to-Use#settings-folder-data]] for the file list and reset options.

<a name='audio-and-live-midi'/>

## SoundFonts and Live MIDI

The software synthesizer uses SoundFonts for Listen Mode. Their order and **gap filling** determine which font supplies a preset. Bundled choices are GeneralUser GS and Roland GM. Custom fonts stay at their original paths: removing one from AMP unregisters it without deleting the source file. AMP watches for missing or restored fonts so the available stack can refresh.

On **Instrument**, picking a MIDI device remembers your choice and connects automatically. AMP also tries the remembered device at startup and after Refresh when it is available. Select **None** to stop input. Listen Mode routes it to the synthesizer, while game mode uses exact pitches from your selected instrument. Live input handles velocity, Note Off, sustain, sostenuto, and soft pedal. Program changes, pitch bend, aftertouch, other controllers, and SysEx are ignored.

You can play live alongside a backing song. Changing pages, minimizing, or closing to the tray doesn't end the session. A disconnected device releases its output. After reconnecting, reselect it or use Refresh to connect again. With Hold Notes enabled, live holds follow Note Off. The song Tap Threshold can't apply because the note's length isn't known until you release it.

See [[MIDI Devices|How-to-Use#play-midi-input]] and [[Platform requirements|Getting-Started#platforms]] for live MIDI controls and OS permission requirements.

<a name='discovery-architecture'/>

## Discovery Architecture

**Discover** uses a version 1 JSON manifest to find each catalog’s supported operations. Official presets and custom add-ons share the same interface. AMP starts with nanoMIDI and BitMidi enabled.

- **Manifest & origin enforcement:** Custom sources require a public HTTPS URL (`manifest.json`), disallow embedded credentials, URL fragments, redirects, and private/loopback DNS targets, and restrict all catalog, preview, and download endpoints to the manifest origin. Official presets may declare reviewed media CDN origins.
- **Byte & media validation:** Downloaded MIDI payloads are checked for valid headers (`MThd`) and image assets for supported formats before playback, display, or library import.
- AMP groups matching files on one card when it can confirm the same SHA-256 from a published hash, cached MIDI, or download. The highest-ranked enabled source appears first. Equal song titles alone do not establish a match.
- With automatic song details enabled, AMP checks enabled catalogs in order for **each field**. It can use a title from one source and a cover from another. Matching uses public cached entries and published hashes without downloading extra previews. Manual edits and deliberately cleared covers take priority.
- The Rust synthesizer streams preview audio to a separate Web Audio queue. Seeking in a preview leaves the library queue intact. AMP caches public previews locally for **Recents**. Previews from sources that use accounts stay in memory.
- **Health** reports the add-on’s response and, when supplied, the upstream catalog’s status. A supported source may request an interactive verification window. Sign-in is a separate feature offered by some sources. See [[MIDI Sources|How-to-Use#settings-midi-sources]].
- Downloads use the configured library folder when enabled, or `MIDIs` under app data. AMP saves artwork in `Album Art`. Downloaded MIDI files survive cache cleanup and **Clear Data**.

For the exact HTTP endpoint contract and add-on builder guide, see the [AMP Discovery Source Template](https://github.com/Jed556/amp-source-template). For everyday controls, see [[Discover Songs|How-to-Use#discover]].

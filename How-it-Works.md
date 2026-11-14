This page takes a look under the hood of the Svelte 5 / Tauri v2 / Rust rewrite on `rewrite-experimental`. The older .NET/WPF app works differently.

## Contents

1. [The app's main pieces](#application-architecture)
2. [Playback pipeline](#pipeline)
3. [Key offsets and automatic detection](#key-offset)
4. [Transposition](#transpose)
5. [Note timing, merging, and chord pads](#note-timing)
6. [Game keys and focus](#keypress-backends)
7. [Library and file changes](#advanced-file-handling)
8. [SoundFonts and live MIDI](#audio-and-live-midi)
9. [Discovery status](#discovery-architecture)

## Application Architecture

The Svelte frontend handles the library, controls, Studio, Piano Sheet, Instrument page, and settings. Tauri commands and events connect it to Rust services:

- `crates/amp-core` handles MIDI parsing, library data, pitch mapping, playback timing, synthesis, and ownership of notes and keys.
- `src-tauri` connects those services to the desktop: MIDI devices, game process/window checks, tray actions, and media controls.

Preferences live in `settings.json`. `AutoMidiPlayer.db` stores the library, queue/playlist records, and per-instrument song settings. Your game, instrument, and keyboard definitions are editable JSON files in `Games` and `KeyboardLayouts`. See [[Getting Started|Getting-Started]] for paths and examples.

The frontend calls the native backend rather than supplying a browser-only player. Running Vite by itself doesn't provide library, settings, or playback services; use the Tauri app for those.

<a name='pipeline'/>

## Playback Pipeline

Here's the journey from a MIDI file to a note in your game:

1. Parse the file's tracks, tempo changes, notes, controllers, and program changes.
2. Load your selected instrument/layout and the song settings saved for that context.
3. Apply track choices, volume, optional note merging, and playback speed.
4. At each note, use the current key offset, transpose mode, and any enabled timeline marker to find a playable pitch.
5. In game mode, press the matching key or chord button. In Listen Mode, play the raw or adapted pitch through the software synthesizer.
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

Studio's **Detect Key Changes** is a separate action. It reads key-signature changes or analyzes time windows to create timeline markers. Adding a song doesn't automatically fill its timeline with markers.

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

**Raw** Listen Mode keeps the original pitches. **Adapted** follows the instrument mapping, so notes can change or disappear where the game can't play them.

<a name='note-timing'/>

## Note Timing, Merging, and Chord Pads

- **Hold Notes** follows MIDI note lengths instead of tapping every note. With holds enabled, **Tap Threshold** can still turn short notes into taps; **Keypress Delay** sets the tap length. Playback speed is taken into account.
- **Overlap behavior** handles another note arriving on an already-held key. Retriggering can add the configured repress gap so the game recognizes a fresh attack.
- **Merge Notes** joins overlapping or nearby notes of the same pitch within the same track and MIDI channel. It keeps the first attack and furthest release, averaging the attack velocities. Repeated notes can sound quite different afterward, so try it on a song where it helps.
- **Auto Chord** can replace a group of at least three note attacks with a game's chord button when their pitch-class set matches exactly within the detection window. It needs matching instrument `chordPads` and layout `chordKeys`. Chord replacement affects game output; the synthesizer still plays note pitches.

These settings change playback data without rewriting your MIDI file. Live MIDI input doesn't use song-only merging, Auto Chord, key offsets, or timeline markers.

<a name='keypress-backends'/>

## Game Keys and Focus

The rewrite uses one shared native keyboard-output service. Windows, macOS, and X11 use Enigo; Wayland uses an authorized keyboard portal session. The old WPF SendInput/PostMessage selector doesn't support this implementation, and background window-message playback isn't available in the rewrite.

On Windows, macOS, and X11, AMP checks the selected game's process/window profile and foreground focus. It tries to activate the game before playing. Switching away pauses playback and releases its keys. An administrator-level Windows game may need AMP running at the same level. macOS needs Accessibility permission, and profiles that filter by window title may also need Screen Recording permission to read it.

Wayland works differently: the RemoteDesktop portal can't identify or activate your game. Game keys need the authorized session opened by selecting a MIDI device on **Instrument**. They go to whichever application has focus. Returning to AMP suspends output and pauses backing game playback; ending or revoking the session stops authorization. AMP doesn't treat XWayland's active-window state as reliable Wayland focus information.

<a name='safety'/>

Song notes, song pedals, live input, and local previews keep separate ownership. Stopping one source releases its notes without cutting off another source still holding the same pitch or key. Panic and app exit clear active output. Games can still differ in how they handle simulated input and note releases.

<a name='advanced-file-handling'/>

## Library and File Changes

Your library references MIDI files at their original paths. Folder scans look through `.mid` and `.midi` files, read their metadata, and compare paths and file hashes. Filesystem watchers wait for a burst of changes to settle before rescanning.

| What changes? | What AMP does |
|---|---|
| A new valid MIDI appears in the scan folder | Imports it unless it's excluded or another existing file already has the same hash. |
| A known file's contents change | Refreshes its hash, duration, and native BPM while keeping the song record. |
| The same content moves and the old path no longer exists | Can update the existing record to the new path, preserving its identity and settings. |
| Two existing files have identical contents | Lists the extra file as a duplicate for review. |
| A file can't be parsed | Lists an invalid-file issue instead of treating it as playable MIDI. |
| A referenced file disappears | Marks it missing and reconciles unavailable library and queue entries. |
| You remove a song but leave its file in the scan folder | Excludes it from automatic reimport until you restore it through File Issues. |
| You restore or delete a File Issues entry | Applies that entry's action. Deleting a source file requires confirmation. |

Manual scans and File Issues help you recover if automatic watching isn't available. A permission or traversal error is reported rather than treated as an empty folder. Changing a file's contents can prevent restoration by its old hash.

<a name='audio-and-live-midi'/>

## SoundFonts and Live MIDI

The software synthesizer uses SoundFonts for Listen Mode. Their order and **gap filling** determine which font supplies a preset. Bundled choices are GeneralUser GS and Roland GM. Custom fonts stay at their original paths: removing one from AMP unregisters it without deleting the source file. AMP watches for missing or restored fonts so the available stack can refresh.

On **Instrument**, picking a MIDI device remembers your choice and connects automatically. AMP also tries the remembered device at startup and after Refresh when it is available. Select **None** to stop input. Listen Mode routes it to the synthesizer, while game mode uses exact pitches from your selected instrument. Live input handles velocity, Note Off, sustain, sostenuto, and soft pedal. Program changes, pitch bend, aftertouch, other controllers, and SysEx are ignored.

You can play live alongside a backing song. Changing pages, minimizing, or closing to the tray doesn't end the session. A disconnected device releases its output. After reconnecting, reselect it or use Refresh to connect again. With Hold Notes enabled, live holds follow Note Off. The song Tap Threshold can't apply because the note's length isn't known until you release it.

See the [native MIDI notes](https://github.com/Jed556/AutoMidiPlayer/blob/rewrite-experimental/docs/native-midi-input.md) for platform requirements and the real-device acceptance checklist.

<a name='discovery-architecture'/>

## Discovery Status

**Discover** and **New Playlist** show under-construction screens in this rewrite. The native online-MIDI adapter currently returns empty searches and doesn't implement provider downloads or previews. Legacy account rotation, encrypted provider credentials, and remote preview/cache features haven't been ported here yet.

For now, use local MIDI imports, folder scanning, and the queue. [[How to Use|How-to-Use]] walks through the available controls.

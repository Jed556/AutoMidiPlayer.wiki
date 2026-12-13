<a name='basics'/>

# Basics

See [[Getting Started|Getting-Started]] for installation and first-run setup.

Ready to play? Start with a local MIDI or Guitar Pro file, check the tracks in Listen Mode, then choose your game, instrument, and input mode. You can fine-tune the arrangement as you go.

<a name='add'/>

## Prepare and Add a Song

AMP supports standard **MIDI** files (`.mid`, `.midi`) and **Guitar Pro** tabs (`.gp`, `.gpx`, `.gp5`, `.gp4`, `.gp3`).

1. Use **Import MIDI / Guitar Pro files** (**+**) in **Songs** or drag and drop supported files directly onto **Songs** or a playlist to import one or more songs.
2. For a whole library, choose **Settings > Locations > MIDI Library Folder**, then scan the folder. Enable **Auto Scan MIDI Folder** to keep the library synchronized with file changes across both MIDI and Guitar Pro files.
3. Select a song, choose the tracks you want, and preview it in [Listen Mode](#listen).

Imported songs retain a link to their source files. Keep those files available when moving or backing up your library. Press the **File Issues** (Warning Button) in the title bar to inspect missing, invalid, or removed library entries and restore eligible entries.

> [!TIP]
> **Guitar Pro files** work across Tracks, Studio, Piano Sheet, Listen Mode, and game playback just like MIDI files. When playing a guitar instrument in **Chords** or **Mixed** mode, AMP also reads written chord marks and brush/strum directions from Guitar Pro files for more accurate chord choices and up/down strumming.

<a name='discover'/>

## Discover Songs (Online MIDI)

Use **Discover** to browse online MIDI catalogs, preview full arrangements with SoundFonts, and add downloaded `.mid` files straight into your library.

### Before you start

Enable at least one catalog under **[Settings → MIDI Sources](#settings-midi-sources)** first. If no sources are enabled yet, Discover shows a prompt pointing you back to Settings.

### Browse, search, and filter

- **Browse** combines songs from all enabled catalogs. The header shows the number of active sources. To change which catalogs appear, open [Settings → MIDI Sources](#settings-midi-sources).
- **Recents** shows songs you previewed recently.
- **Search** queries all catalogs that support it. The **Sort** menu lets you order results by title, date, likes, views, or downloads when the results include those details.

### Preview before downloading

Click the circular play button on any card (white by default; turns green while that card is playing) to stream a full SoundFont preview right inside AMP:

- The lower-left player bar displays a **PREVIEWING** badge along with the preview song's title, artist/uploader credit, and cover art without overwriting your main library queue.
- The seekbar becomes green-tinted so you can scrub anywhere inside the preview, and a compact green preview play/pause bubble appears beside the main Play button.

### Inspect details and filter by creator

Click any card to open the **Details** sidebar; click the same card again (or use the sidebar toggle) to close it. When a source provides **Artist**, **Arranger**, or **Uploader** entries alongside search support, click any name in Details to filter the catalog for more MIDIs by that creator.

### Download and save to your library

Click the **Download button** on a card to save the MIDI and automatically import it into **Songs**:

- AMP saves downloaded MIDIs into your selected **MIDI Library Folder** when **Save Discovery downloads to the MIDI library folder** is enabled in **Settings → Locations**; otherwise they go into the `MIDIs` folder inside [app data](#settings-folder-data).
- Source-provided **title**, **artist**, and **cover art** are saved to the new song entry automatically, with downloaded cover images stored in an `Album Art` subfolder alongside your MIDIs.
- If a file with the same name already exists, choose **Overwrite**, **Keep both (add a number)**, or **Cancel**. Downloaded MIDIs remain safe during cache cleanups and **Clear Data**, and can be re-imported later.

![Discover showing two active catalogs, search and sort controls, song previews, downloads, and creator details](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-discover-annotated.svg)

Want to publish or connect your own catalog add-on? Follow the **[AMP Discovery Source Template](https://github.com/Jed556/amp-source-template)** guide on GitHub.

<a name='song-list'/>

## Song List and Playlists

Use **Songs** to search your library, organize songs into **Playlists** or **Liked Songs**, and load, play, queue, edit, or remove songs. Song edits are saved per song; changing one song does not retune the rest of the library.

The edit dialog also lets you keep different playback settings for each instrument. **Save** applies them to the selected instrument; open its arrow menu to save for the whole game or all games instead. Song details such as title, artist, and album are shared across these choices.

Sort by custom order, title, artist, date added, or duration. To drag songs into a custom order, select **Custom order** and clear the search filter. The library remembers that order. Removing a song from the library does not delete its original file.

![After Hours demo playlist with the library expanded, playback controls, and custom song order](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-playlist-annotated.svg)

<a name='tuning'/>

## Let's Tune It

Start with one melodic track and preview the result using the selected game instrument. A small change can make a big difference, so try one setting at a time. You can edit song settings from the song's edit dialog or the **Studio > Song Settings** panel.

<a name='tuning-transpose'/>

### Transposition

Choose **Ignore**, **Up**, **Down**, or **Smart** to control how notes are fitted to the instrument's playable pitches. **Ignore** leaves incompatible pitches unplayed in game output. **Smart** adapts notes to the selected instrument; compact instruments can also use pitch auto-correction according to the **Auto Correct Threshold** in Settings.

<a name='tuning-key-offsets'/>

### Key Offsets

**Key Offset** is the song's pitch adjustment. **Base Key Offset** provides the pitch anchor used by auto-correction when **Smart** transpose is selected and the instrument's key count is at or below the configured threshold. Outside that case, the normal key offset is used without the base-key shift.

Use **Auto Detect Base Key** for new songs or edit the base key yourself. See [[How it Works|How-it-Works#base-vs-key]] for the pitch-processing details.

<a name='tuning-bpm'/>

### BPM Adjustments

A song's BPM override changes playback tempo relative to its detected native BPM. Reset the override to return to the MIDI file's tempo. The **Speed** multiplier applies on top of this adjustment.

<a name='tuning-speed'/>

### Speed Multiplier

Use **Speed** in the bottom control panel or song settings to slow down or speed up playback. Slowing a song can make dense passages easier to inspect and easier for a game to register.

<a name='tuning-merge'/>

### Merge Notes

**Merge Notes** joins overlapping or closely separated notes of the same pitch within the same MIDI track and channel. **Tolerance** sets the maximum gap between them. The first attack and the latest release are kept, so repeated attacks may become one longer note.

Try this with repeated or fragmented notes, then compare the result in-game. It changes playback preparation without rewriting your MIDI file.

<a name='tuning-hold'/>

### Hold Notes and Tap Threshold

With **Hold Notes** off, notes use short key presses controlled by **Settings > Player > Keypress Delay**. With it on, notes longer than **Tap threshold** are held for their MIDI duration; notes at or below the threshold still use short presses. Classification takes playback speed into account.

A threshold around **400–460 ms** is a suggested starting point. Adjust it for the game and arrangement: each game's instruments respond differently to held keys.

<a name='tuning-reset'/>

### Reset to Defaults

In the song edit dialog, **Reset Defaults** restores the values you opened the dialog with and refreshes the base key: it rescans when **Auto Detect Base Key** is enabled, or clears the key offsets when it is disabled. Review the result and use **Save** to keep it. **Cancel** closes the dialog without saving your draft.

**New Song Defaults** in Settings controls newly imported songs. You can still edit existing songs individually.

<a name='tuning-tips'/>

### Tips for Tuning

1. Choose the correct game, instrument, and keyboard layout before judging the result.
2. Start with the main melody; add accompaniment tracks one at a time.
3. Compare **Smart** with **Up** or **Down**, then adjust the key offset by ear.
4. Test Hold Notes, tap threshold, and merging on a short passage before using them throughout a song. Some songs sound better when merged, check out the Hold Notes example from the OG ([GenshinLyreMidiPlayer #4](https://github.com/sabihoshi/GenshinLyreMidiPlayer/issues/4))
5. Compare the adapted Listen Mode preview with actual game playback. SoundFont audio helps with preparation, but the game's own sounds and timing determine the final result.

<a name='tracks'/>

## Manage Tracks

**Tracks** shows each MIDI track and its musical statistics. Enable the parts you want and mute noisy, redundant, percussion, or incompatible parts. You can change track selection during playback and use the Studio sidebar to mute or solo individual tracks.

Track volume affects synthesized playback. Game output uses keyboard events, so a game's instrument may not respond to MIDI velocity or volume in the same way as a synthesizer.

<a name='studio'/>

## Studio View

Open a song and select **Studio** to inspect its notes on a piano roll.

* Scrub the timeline, zoom, and follow or unlock the playhead to inspect a passage.
* Use the display-mode selector to inspect automatic output adaptation, transposition, note-duration modifiers, or song defaults.
* Use the **Tracks**, **Song Settings**, and **Timeline Markers** panels to prepare the song without leaving Studio.

### Key Changes

Add a key-change marker at the playhead, update its key offset, or select and remove an existing marker. You can also detect key changes from the MIDI file. Enable **Key Change Markers** to apply them during playback; the Studio header identifies the active pitch setting.

Markers and song settings are saved with the song. They do not modify the source MIDI file.

![Studio walkthrough: key-change markers, side-panel settings, timeline scrubbing, and marker tools](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-studio-annotated.svg)

<a name='sheet'/>

## Piano Sheet

**Piano Sheet** generates text notation for the loaded song's enabled tracks using the selected instrument and keyboard layout.

* **Delimiter** controls rhythmic spacing; the default is `·`. Each delimiter represents a sixteenth-note step before shortening.
* Simultaneous keys appear in brackets, such as `[QET]`.
* **Bars** and **Beats** set line grouping, and **Shorten** reduces spacing.
* The layout selector changes the active keyboard mapping.
* **Legend** explains the notation and lists the current key-to-note bindings, including modifiers.
* **Copy** copies the generated text to the clipboard. **Reset** restores the formatting defaults.

The sheet highlights active keys in green during playback. Turn on **Follow active row** to keep the playing line in view. Use **Fit sheet to width** to fit the notation to the window, or adjust the zoom with the minus and plus buttons.

![Piano Sheet with highlighted keys, row following, zoom controls, and Copy sheet](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-sheet-annotated.svg)

<a name='listen'/>

## Use Listen Mode

The headphones button in the bottom control panel toggles **Listen Mode**. Enabled, it plays through your device's speakers instead of sending game keys. Choose the synthesis mode under **Settings > Audio Synthesizer**:

* **Game Preview** adapts pitches to the selected instrument. **Play In-Game Durations** also applies Hold Notes, Tap threshold, and Keypress Delay; turning it off keeps MIDI note durations.
* **Full Chromatic** plays original MIDI pitches for comparison with the adapted arrangement.

Both modes use the configured SoundFonts. See [Audio and SoundFonts](#settings-audio) for changing sounds and fallback priority. A SoundFont preview does not reproduce a game's audio engine exactly, and chord-pad or guitar-wheel arrangements apply to game key/mouse output.

<a name='queue'/>

## Use the Queue

Add songs from the library to the **Queue** for continuous playback. In the Queue view, you can play entries, edit their song settings, remove selected songs, or clear the queue. Queue removal leaves the library entries and MIDI files available.

Drag entries to rearrange playback order. Clear the queue's search filter before reordering. Use **Next**, **Previous**, **Shuffle**, and the loop control to choose how the queue plays.

<a name='controls'/>

## Control Panel

The bottom control panel remains available while you navigate:

* **Play/Pause** starts or pauses the current song.
* **Next/Previous** navigates the queue.
* **Loop** cycles between off, repeating the queue, and repeating one song.
* **Shuffle** changes queue playback order.
* The **seek bar** moves to a different point in the song.
* **Listen Mode** switches between local audio and game key output.
* **Key Offset**, **Speed**, and **Transpose** adjust the active song.
* **Pedals** enables or disables pedal events. Hover to view sustain, sostenuto, and soft-pedal activity.

Supported operating-system media controls and the tray menu also provide playback actions while the app is minimized.

<a name='play'/>

# Getting Ready to Play

<a name='play-game'/>

### Selecting Game

Choose the target game with the game selector at the bottom left. Running games aren’t greyed out. Open the instrument interface in the game before starting playback.

<a name='play-instrument'/>

### Selecting Instrument

Select the instrument in **Instrument**. The available instruments depend on the selected game. Use the **In-game** and **Piano** stage controls to inspect the game layout and chromatic piano representation where available.

![Instrument walkthrough: instrument and layout selection, pedal controls, scheduling, and MIDI input](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-instrument-annotated.svg)

<a name='play-keyboard-layout'/>

### Keyboard Layout

Choose the layout that matches your in-game bindings. This is a good first thing to check if the notes sound wrong! Available layouts depend on the instrument. Check the displayed keys before playing, especially when the game uses Shift or Ctrl modifiers or a regional keyboard layout.

For custom game, instrument, and keyboard configuration, see [[Getting Started|Getting-Started]].

<a name='play-pedal-bindings'/>

### Pedal Bindings

Supported instruments can map these MIDI controls to game keys:

* **Sustain / Damper** - CC 64.
* **Sostenuto** - CC 66.
* **Soft / Una Corda** - CC 67.

Choose the game, instrument, and layout, then click the gear beside **Pedals** in the Instrument footer. Record each game's pedal key in **Pedal Bindings**. Edits save immediately; **Clear** removes a binding, and **Reset** restores the bundled pedal bindings for that layout.

Bindings belong to the keyboard layout and are shared by instruments using that layout. Resetting pedal bindings preserves other layout fields. The Pedals toggle controls whether pedal events are enabled; the bottom player button provides the same playback toggle and a live activity display. These controls are disabled for instruments without pedal support.

<a name='play-chords'/>

### Chord Pads Mode (Pad-Only Chords)

Instruments with dedicated chord pads such as **Genshin Impact → Ukulele** and **Lingering Euphonia** offer a separate **Chords** input mode that uses only chord pads instead of individual melody keys.

1. Select the instrument in **Instrument** (for example, **Genshin Impact → Ukulele**).
2. In the top-right **Mode** selector, switch from **Keyboard** to **Chords** (pause playback before switching modes). AMP automatically selects the chord-pad layout (such as **QWERTY (Chords)**).
3. Open the matching chord-pad mode in your game so the in-game keys match AMP's pads (for Genshin's Ukulele and Lingering Euphonia: `C = q`, `Dm = w`, `Em = e`, `F = r`, `G = t`, `Am = y`, `G7 = u`).
4. Adjust **Strum tolerance** (`ms`, 0–500 ms) in the bottom-left footer if chord attacks in your song begin slightly apart.
5. Click any pad on screen (or press its physical key `q`–`u`) to preview its chord audio, then turn off Listen Mode and press **Play**.

During playback in pad-only **Chords** mode, AMP matches exact chord pitch classes within the strum tolerance to their corresponding pad. For beats that do not exactly match a defined chord, AMP automatically picks the best-fitting pad from the instrument's chord palette using the beat's sounding notes, bass note, and neighboring-beat context. Switch **Mode** back to **Keyboard** whenever you want to play individual melody notes again.

![Chord Pads walkthrough: Keyboard/Chords mode toggle, pad-only layout with key bindings, piano strip preview, and strum tolerance](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-chord-pads-annotated.svg)

<a name='play-guitar'/>

### Guitar Modes (Keyboard, Chords, Frets, and Mixed)

Guitar instruments with chord and fret wheels such as **Neverness to Everness (NTE) → Guitar** provide up to four input modes in the top-right **Mode** switcher:

| Mode | Layout | How it plays |
| --- | --- | --- |
| **Keyboard** | `NTE_QWERTY_Guitar` | 36-key chromatic keyboard mode (`E3–D#6`), matching NTE's piano-style guitar layout. |
| **Chords** | `NTE_Chord_Wheel` | 24 chords across 4 radial wheel pages (6 chords per page). Supports down-strums (right-click), up-strums (left-click), individual string plucking (`6` high E down to `1` low E), and Clean/Distortion timbre switching (`V`). |
| **Frets** | `NTE_Fret_Wheel` | Frets **I–XXIV** across pages 1–4 plus **Open** strings (fret 0) on page 5. Selects one shared fret for all six strings, supporting 6-string up/down strumming, individual string plucks (`6–1`), and Clean/Distortion timbre switching (`V`). |
| **Mixed** | `NTE_Chord_Wheel` + `NTE_Fret_Wheel` | Automatically switches between **Chords** and **Frets** (`Z`) and between **Clean** and **Distortion** timbre (`V`) during playback. |

#### Setup and Synchronization

1. Select **Neverness to Everness → Guitar**, then choose **Keyboard**, **Chords**, **Frets**, or **Mixed** in the top-right **Mode** selector. Pause playback before changing modes.
2. Open the matching guitar screen in NTE before pressing Play.
   - **Keyboard** requires opening NTE's chromatic/keyboard guitar mode manually in-game.
   - Switching directly between **Chords** and **Frets** while NTE is running focuses the game and sends its configured `Z` key. Switching while the game is closed updates AMP only.
3. In **Chords**, **Frets**, or **Mixed** mode, synchronize the wheel page using **`[R] Previous`**, the **page dots**, or **`Next [T]`** below the wheel so AMP matches the page currently visible in NTE. Clicking these controls updates AMP's tracked page **without** sending keys to the game.
4. In **Mixed** mode, also set **`Current Mode`** (`[Z] Current Mode`, `Chords` or `Frets`) below the wheel to match the mode currently visible in NTE before starting playback.
5. Choose **`Timbre`** (`[V] Timbre`) below the wheel: **Auto** switches between Clean and Distortion from MIDI program changes (GM Distorted Guitar `29`–`30`), or pick **Clean** / **Distortion** to force one timbre. Set **`Game timbre`** to match the timbre currently active in NTE before playing — AMP updates `Game timbre` automatically whenever it switches timbre for you.
6. In **Chords**, **Frets**, and **Mixed** modes, adjust **Strum tolerance** (`ms`) in the bottom-left footer to control how closely spaced note starts are grouped into a single strum, and use the **`↑`** / **`↓`** strum buttons below the wheel (or left/right-click the soundhole) to preview up/down strums.
7. Turn off Listen Mode and press **Play**. During playback, AMP automatically navigates to the required page via the shortest wrapped route and reuses the selected chord or fret for repeated attacks.

![Guitar Chords walkthrough: input mode switcher, radial Chord Wheel and center strings, page/timbre/strum controls, and strum tolerance](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-guitar-chords-annotated.svg)

![Guitar Frets and Mixed walkthrough: Frets and Mixed modes, radial Fret Wheel I–XXIV and Open, 5-page sync bar, and Current Mode / Timbre / Strum controls](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-guitar-frets-annotated.svg)

#### Wheel, Fretboard, and Physical Keyboard Preview

Use the **View** toggle (**In-game** / **Guitar**) at the top right to switch between:

* **In-game**: The interactive radial **Chord Wheel** or **Fret Wheel** with 6 clickable center strings, page sync, **`[Z] Current Mode`**, **`[V] Timbre`**, and **`↑` / `↓`** strum preview buttons. Click any wedge, string, or strum button to preview audio.
* **Guitar**: A six-string, 24-fret **Fretboard** (`E4` string 1 down to `E2` string 6) with chord badges (in Chords mode), active chord/fret status (including `↓` / `↑` strum arrows and timbre label), finger markers, and a live **String / fret** readout.

You can also preview **Chords**, **Frets**, and **Mixed** modes directly from your physical keyboard in Instrument View (matching **Keyboard** mode's physical key preview):

* **`6`–`1`**: Pluck and hold strings 1 (high `E4`) down to 6 (low `E2`) for the active chord or fret, lighting both the Wheel hub strings and Fretboard positions.
* **`↑` / `↓` (`ArrowUp` / `ArrowDown`)** or custom keyboard `strumButtons`: Trigger cascading up- or down-strum previews.
* **`←` / `→` (`ArrowLeft` / `ArrowRight`)**: Step counter-clockwise or clockwise across the 6 wedges on the current page.
* **`R` / `T`** (`pageKeys`): Step wheel pages silently.
* **`Z`** (`modeKey`, in **Mixed** mode): Toggle **`Current Mode`** silently (`Chords` ↔ `Frets`).
* **`V`** (`timbreKey`): Toggle **`Timbre`** (`Clean` ↔ `Distortion`).

![Guitar Fretboard walkthrough: View switcher, 24-fret board across strings 1–6, active chord or fret indicator, and String / fret readout](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-guitar-fretboard-annotated.svg)

#### Guitar Limitations and Calibration

* **Windows-only mouse output:** Radial wheel cursor movement and strum clicks are currently supported on Windows only.
* **Manual re-synchronization:** AMP does not read the game screen. Re-sync the current page, **`Current Mode`** (in Mixed mode), and **`Game timbre`** if you change them directly in-game, reopen the instrument, or interrupt a page switch.
* **Shared-fret constraint:** In **Frets** mode, simultaneous notes at the same onset must fit on distinct strings at one shared fret. Notes that cannot be voiced together (or cannot be reached within page/mode transition timings at the current speed) are skipped (reported beneath the fretboard) or pause playback. Lower playback **Speed** for dense passages.
* **Guitar Pro and rolled MIDI strums:** Importing `.gp` / `.gpx` / `.gp5` / `.gp4` / `.gp3` tabs provides written chord marks and brush/strum directions; for plain MIDI files, AMP infers up/down strum direction from the pitch order of rolled chord onsets.
* **Screen calibration and timing:** Wheel coordinates (`positions`, `strumPosition`), `pageKeys`, `modeKey`, `timbreKey`, `strumButtons` (mouse buttons or keyboard keys), `stringKeys`, and transition delays are stored in `KeyboardLayouts/NTE_Chord_Wheel.json` and `NTE_Fret_Wheel.json`. Coordinates use thousandths of the foreground game window's client width and height (`[693, 255]` means 69.3% across, 25.5% down). Defaults target a 16:9 game area; adjust them if your aspect ratio or UI layout differs, then reload configs in **Settings → Locations**.

<a name='play-listening'/>

### Listening

Turn on the headphones button before pressing Play to preview locally. Select **Game Preview** for an adapted arrangement or **Full Chromatic** to compare the source pitches. See [Listen Mode](#listen).

<a name='play-notes'/>

### Notes

Use the song edit dialog or **Studio > Song Settings** for per-song note, timing, and transposition controls. The Instrument footer provides quick **Strum tolerance** (for chord-capable modes) and **Pedals** controls. See [tuning](#tuning) for how those settings affect playback.

<a name='play-schedule'/>

### Schedule a Playback

Open **Schedule** in the Instrument footer and enter a local time in 24-hour format. **Start Timer** captures the action at the time you arm it:

* If a song is playing, the timer will **pause** playback.
* If playback is paused, the timer will **play** the loaded song or available queue. A playable song is required.

A time that has already passed is scheduled for the next day. The countdown continues when you navigate to another page, and **Cancel** cancels it. Leave the app running; the timer is a session timer and is not restored after exit. Game output still requires the usual platform permissions and game-focus conditions.

![Scheduled playback walkthrough: local time, Now, Start Timer, and reopening the timer](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-schedule-annotated.svg)

<a name='play-midi-input'/>

### MIDI Device Input

Connect a MIDI keyboard or controller and choose it from **MIDI Input** in the Instrument footer. Selecting a device starts input automatically. **Refresh Devices** rescans ports and retries the selected available device; selecting **None** disconnects it. The selected device is remembered and available selections are started when the app initializes.

* In **Listen Mode**, the controller plays the SoundFont synthesizer. Full Chromatic uses original pitches; Game Preview uses the selected instrument's exact playable pitches.
* With Listen Mode off, it sends the selected instrument's mapped game keys. Live input uses exact pitches rather than the song's key offsets, markers, or Smart transpose.
* **Hold Notes** uses MIDI Note Off to end live holds. With Hold Notes off, live notes use Keypress Delay. The tap threshold does not apply to live input because future note lengths are unknown.
* Velocity and sustain, sostenuto, and soft pedals are supported. Program changes, pitch bend, aftertouch, other controllers, and SysEx are ignored.
* You can play along with a backing song. Navigating, minimizing, or hiding the app in the tray keeps an active input session running. Disconnecting a device, Panic, or exiting releases its notes.

> [!NOTE]
> I don't have a MIDI device to test this feature, so it may be buggy. If you have one and want to help test or improve this feature, contributions are welcome! 💖

On Windows, macOS, and Linux X11, keep the selected game in the foreground for game output. macOS may request Accessibility access. Wayland uses the desktop's keyboard-sharing portal: approve it when requested, keep the intended game focused, and return to AMP or end the desktop session to suspend output. See [[FAQ General|FAQ-General]] for platform troubleshooting.

<a name='play-play'/>

### Let's Play!

You already know how the control panel works, turn off Listen Mode and hit that Play button!

What? you already forgot? No worries, here's a link to the [Control Panel](#controls) section.

<a name='settings'/>

# Settings

Use the Settings navigation to jump between Player, Audio, Hotkeys, New Song Defaults, MIDI Sources, Style, System, Updates, Locations, Storage, Crash Reporting, Alerts, and Debug.

<a name='settings-player'/>

## Player

These are advanced playback options applied globally.

<a name='settings-auto-listen'/>

### Auto Enable Listen Mode

Enable this to preview songs locally when the selected game is not running. Check the headphones button before playing to confirm the active output mode.

<a name='settings-auto-detect-base-key'/>
<a name='settings-auto-detect-default-key'/>

### Auto Detect Base Key

Under **New Song Defaults**, enable this to detect the base key when importing songs or resetting song settings. You can override the saved base key in a song's settings.

<a name='settings-auto-correct-threshold'/>

### Auto Correct Threshold

This controls which instruments receive pitch auto-correction with **Smart** transpose. Instruments at or below the selected key count use the base-key pitch anchor; **Off** disables this correction. See [Key Offsets](#tuning-key-offsets).

<a name='settings-keypress-method'/>

### Keypress Method

The native app uses the platform's keyboard simulation backend. Windows SendInput, macOS input permissions, X11, and Wayland portal requirements differ; the earlier Windows keypress-method selector is not present in the current Settings page. See [[FAQ General|FAQ-General]] for the relevant platform setup.

<a name='settings-keyup'/>

### Key-up Events and Overlaps

**Enable Key-up** controls release events for short presses. **Keypress Delay** sets the delay between press and release. Held song notes follow Hold Notes and the tap threshold as described [above](#tuning-hold).

**Overlap Behavior** determines what happens when another note needs a key that is already held: **Keep held** ignores overlapping presses, while **Release and re-press** retriggers the key and keeps it held until the overlapping notes end. **Re-press Gap** sets the gap used for retriggering.

<a name='settings-audio'/>

## Audio and SoundFonts

Choose **Game Preview** or **Full Chromatic**, adjust master volume, and optionally enable volume normalization for synthesized playback. These controls affect Listen Mode audio.

The bundled SoundFonts are **GeneralUser GS** and **Roland GM**. Use **Add** to register a custom `.sf2` from its existing location. Keep that source file available; AMP references its original path. Removing a custom SoundFont unregisters it without deleting the source.

With **Gap Filling** disabled, select one SoundFont. With it enabled, drag the SoundFonts into priority order so later fonts fill missing instruments or notes. Missing or deleted files are reflected in the available list.

![Audio walkthrough: adapted and raw mode, in-game durations, SoundFont priority, gap filling, and normalization](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-audio-annotated.svg)

<a name='settings-defaults'/>

## New Song Defaults

Set the starting key offsets, transpose mode, playback speed, key-change-marker preference, Hold Notes and tap threshold, and Merge Notes and tolerance for newly imported songs. Reset controls restore the app's default choices. Edit existing songs individually to change their saved playback settings.

<a name='settings-midi-sources'/>

## MIDI Sources

Add and manage the catalog add-ons shown on the **Discover** page from **Settings → MIDI Sources**.

### Add an official preset or custom add-on

1. Open **Settings → MIDI Sources**.
2. Click the **Source manifest URL** box to pick an **Official** directory preset from suggestions, or paste a public HTTPS URL for a custom add-on (either an origin like `https://example.com` or a direct `https://example.com/manifest.json` link). Bare origins automatically check `/manifest.json`.
3. Click **+** (**Add source**). AMP fetches and validates the version 1 manifest before adding the entry.
4. Confirm the status indicators under the added entry:
   - **Official** (verified directory preset) or **Custom** (self-added manifest URL).
   - **Connected** when the manifest endpoint responds cleanly.
5. Use the toggle switch on any row to show or hide that source in **Discover**, or click the trash button to remove it.

![MIDI Sources walkthrough: manifest URL input, add button, trust badges and connection status, and enable or remove controls](https://raw.githubusercontent.com/wiki/Jed556/AutoMidiPlayer/Assets/Screenshots/rewrite-midi-sources-annotated.svg)

> [!CAUTION]
> **Source trust and network rules:** Only add Custom MIDI sources from hosts you trust. AMP accepts public HTTPS URLs only—manifest and endpoint URLs cannot use HTTP, local/private IP addresses, embedded credentials, URL fragments, or HTTP redirects, and custom sources are locked to their manifest origin. Downloaded MIDI and image bytes are validated before playback, display, or import.

Only add-ons marked as **Official** are made and maintained by Jed556; all other sources are independently operated by their respective owners. Direct copyright, DMCA, or takedown requests to the respective add-on owner — see [[MIDI Source Add-ons & DMCA|Disclaimer#addons-dmca]] for details.

To create and host your own Discovery add-on, use the **[AMP Discovery Source Template](https://github.com/Jed556/amp-source-template)**.

<a name='settings-hotkeys'/>

## Hotkeys

Enable and customize **Play/Pause**, **Next**, **Previous**, **Speed Up**, **Speed Down**, and **Panic**. Panic stops output and releases held notes and keys. You can also choose **Left Click**, **Right Click**, or **Any Click** for the mouse-stop action, or leave it disabled. Availability of system-wide shortcuts and mouse detection depends on the operating system and desktop session.

<a name='settings-locations'/>

## Locations

<a name='settings-locations-game'/>

### Game Locations

Set an installation or executable location for a supported game when needed by its profile. Running-game detection also uses the profile's process and window rules; a location does not remove those matching requirements.

The configuration controls let you open the app's game and keyboard-layout folders, reload configurations, or reset bundled configurations. Back up custom configuration changes before resetting them.

<a name='settings-locations-midi'/>

### MIDI Library Folder

Choose the root folder for your MIDI collection. Scan it on demand or enable automatic scanning so the library reflects file additions, renames, and removals. Use **File Issues** when files are missing or a removed library entry needs attention.

Enable **Save Discovery downloads to the MIDI library folder** to store songs downloaded from **Discover** directly in this folder (with cover art saved in an `Album Art` subfolder). When disabled or when no folder is chosen, downloads go to the `MIDIs` and `Album Art` folders inside app data instead.

<a name='settings-folder-data'/>

## Storage

The application data folder contains the library database, saved settings, game/layout configurations, logs, and other app-owned data:

| Platform | Data folder |
| --- | --- |
| Windows | `%LOCALAPPDATA%\Jed556\AutoMIDIPlayer` |
| macOS | `~/Library/Application Support/Jed556/AutoMIDIPlayer` |
| Linux | `$XDG_DATA_HOME/Jed556/AutoMIDIPlayer`, or `~/.local/share/Jed556/AutoMIDIPlayer` when unset |

**Storage** shows disk usage and provides cache cleanup and **Clear Data**. Read Clear Data's confirmation carefully: it clears library records, settings, queue, custom game/layout configurations, and app-owned downloads/cache, then returns to setup. Original MIDI files outside app storage and installed SoundFonts are preserved.

**Clear Cache** moves temporary **Discover** catalog, preview, and artwork cache files to the Recycle Bin while keeping your downloaded MIDIs and saved `Album Art`. Enable **Auto-clean cache** to trim old temporary Discovery cache data automatically.

<a name='settings-updates'/>

## Updates

View the current version, check for updates, choose an automatic check frequency, enable background downloads, or include beta releases. When an update is available, open its update dialog to review and install it. Package type, platform, and release assets determine the available update path.

<a name='settings-customization'/>

## Style

Choose **Light**, **Dark**, or **System** theme, the interface language, accent color, and animation timing. Current translations include English and Simplified Chinese.

<a name='settings-system'/>

## System and Tray

**System** shows runtime and platform information and controls **Minimize to Tray** and **Close to Tray**. When enabled and a tray icon is available, those actions hide the window while the app keeps running.

Use the tray menu for **Play/Pause**, **Next**, **Show Window**, and **Exit**. Choose **Exit** to quit completely. Launching AMP again brings the existing instance forward.

<a name='settings-diagnostics'/>

## Diagnostics and Debug

**Crash Reporting** controls optional diagnostic telemetry. In **Debug**, unlock controls to choose log verbosity, log played notes, open or clear logs, and use diagnostic tools. Log detail and diagnostic reports depend on those settings; review logs before attaching them to a public issue.

When reporting a problem, include the app version, platform, selected game/instrument/layout, reproduction steps, and a small MIDI example when relevant. State whether the issue occurs in Listen Mode, game output, or live MIDI input.

<a name='about'/>

## About Page

The **About** page provides application and version information, release notes, issue and feature-request links, the wiki, third-party licenses, project attribution, and contributor credits.

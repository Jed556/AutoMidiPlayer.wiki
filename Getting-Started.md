AMP is built with Svelte 5, Tauri v2, and Rust. Older releases used the Windows-only .NET/WPF app, so make sure the instructions match the version you're running.

<a name='download'/>

## Get the App

Start with the project's [Releases](https://github.com/Jed556/AutoMidiPlayer/releases) page and check the release notes. The packaging workflow supports these options; the packages available depend on the release:

| Platform | Package | What to do |
|---|---|---|
| Windows x64 | `AutoMidiPlayer_v<version>_windows-x64-setup.exe` | Run the installer. |
| Windows x64 | `AutoMidiPlayer_v<version>_windows-x64-portable.zip` | Extract everything, then run `Auto MIDI Player.exe`. Keep the `resources` folder alongside it. |
| macOS | DMG for Intel x64 or Apple silicon arm64 | Pick the one matching your Mac, then see [First launch on macOS](#macos-first-launch). |
| Linux x64 | AppImage or deb | Pick the format suitable for your distribution. |

> [!NOTE]
> If you get a SmartScreen popup, click on "More info" and then "Run anyway"
> The reason this appears is because the application is not signed. Signing costs money which can get very expensive.

<a name='macos-first-launch'/>

### First launch on macOS

The macOS builds aren't notarized by Apple (that needs a paid Apple Developer membership), so Gatekeeper blocks the first launch with a message like *"Apple could not verify Auto MIDI Player is free of malware"*. You only need to do this once per install:

1. Drag **Auto MIDI Player** from the DMG into **Applications**, then open it once and dismiss the warning.
2. Go to **System Settings → Privacy & Security**, scroll down, and click **Open Anyway** next to the Auto MIDI Player message. Confirm with your password.

Or, from Terminal:

```sh
xattr -cr "/Applications/Auto MIDI Player.app"
```

On macOS 14 and earlier, you can also right-click the app and choose **Open**.

> [!IMPORTANT]
> Because the app isn't signed with an Apple Developer certificate, macOS may treat each update as a new app. If game keys stop working after an update, open **System Settings → Privacy & Security → Accessibility**, remove Auto MIDI Player with **−**, then add it again (or toggle it off and on).

<a name='first-run'/>

## Set up AMP on first launch

Choose a language and review the optional [[diagnostic reports|How-to-Use#settings-reporting]]. If AMP finds data from an older installation, review the migration choices before continuing.

Choose a **MIDI Library Folder** if you already have music to import. Turn on automatic scanning to keep it up to date. You can also choose a folder later under [[Locations|How-to-Use#settings-locations-midi]].

<details open>
<summary><strong>Watch · Choose a language and music folder</strong></summary>

![Set up your library and decide whether AMP should look for new files automatically.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/first-run.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#first-run)

</details>

Set the defaults for new songs, review the playback and update options, and choose your appearance. **Skip to finish** takes you to the review screen when available. Check the folder and preferences, then select **Finish**. AMP saves the choices before scanning the folder, so the new defaults apply to imported songs.

Both demos use sample files. The game, device, and folder choices on your computer may differ.

<details>
<summary><strong>Watch · Review playback, updates and appearance</strong></summary>

![Choose how AMP starts playback, checks for updates and displays your accent color.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/finish-setup.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#finish-setup)

</details>

<a name='first-song'/>

## Play Your First Song

1. Complete [first-run setup](#first-run).
2. Open **All Songs** and select **+** to import a MIDI or Guitar Pro file. You can also drop files onto a playlist or scan a folder under **Settings → Locations**. No file yet? Open [[Discover|How-to-Use#discover]], preview a song, and select **Add to library**. Fresh installs include **nanoMIDI** and **BitMidi**.
3. Pick your game, instrument, mode (such as **Keyboard**, **Chords**, **Frets**, or **Mixed** where available), and layout. Open the matching instrument and mode in the game and check that its bindings match.
4. Open **Tracks** and enable the parts you want. A melody track is a good starting point; every track in a full arrangement can get busy!
5. Turn on **Listen Mode** with the headphones button and press **Play**. Under **Settings → Audio Synthesizer**, **Game Preview (Adapted)** maps pitches to your instrument. Choose **Full Chromatic (Raw)** to hear the original pitches.
6. Ready to play in-game? Turn Listen Mode off, open the game's instrument screen, and press Play. On Windows, macOS, and X11, AMP tries to focus your selected game and pauses when that game loses focus.

On **Wayland**, approve keyboard access when prompted and switch to your game within **30 seconds**. Read the [platform notes](#platforms) before sending game keys.

Try the [[bottom controls|How-to-Use#controls]] and [[track controls|How-to-Use#tracks]]. The guide also covers [[Chord Pads|How-to-Use#play-chords]], [[Guitar Modes|How-to-Use#play-guitar]], note timing, SoundFonts, live MIDI input, and more.

<a name='platforms'/>

## A Quick Platform Check

AMP can build for Windows, macOS, and Linux. A bundled game profile doesn't mean that the game itself is available or tested on every platform, though.

> [!NOTE]
> macOS and Linux support should work in theory, however it isn't tested due to my system's limitations, so help in testing would be appreciated!

- **Windows:** the current build requests administrator permission at launch. Game input needs the appropriate privilege level, including when the game itself runs as administrator.
- On **macOS**, choose **Open System Settings** when AMP asks for Accessibility access. Under **Privacy & Security → Accessibility**, enable **Auto MIDI Player**. Use **+** to add it if needed. Return to AMP and press **Play** again. See [First launch on macOS](#macos-first-launch) if access stops working after an update. You can also cancel and use Listen Mode. Profiles that check window titles may need Screen Recording access. If a key is unavailable, match the active macOS input source to the layout in AMP.
- **Linux X11:** game keys need a working X11 input connection; native MIDI device discovery uses ALSA.
- On **Linux Wayland**, press **Play** with Listen Mode off and allow keyboard access through the desktop's **Remote Desktop** prompt. A physical MIDI device is optional. Switch to the game within **30 seconds**. Playback waits for AMP to lose focus. **Keys go to whichever app has focus.** AMP cannot identify the game on Wayland. Return to AMP to suspend game output.
- Wayland **global hotkeys** use a separate **Global Shortcuts** prompt. Check **Settings → Hotkeys** for the bindings your desktop approved. If either portal is unavailable, AMP reports which feature it cannot use. You can still preview songs in Listen Mode.

See [[MIDI Devices|How-to-Use#play-midi-input]] and [[SoundFonts and Live MIDI|How-it-Works#audio-and-live-midi]] for live MIDI input details and platform behavior. Automated builds and tests don't replace checking a real MIDI device or desktop session.

<a name='build'/>

## Build From Source

<a name='requirements'/>

### What you'll need

- [Git](https://git-scm.com).
- [Node.js](https://nodejs.org) 24, as used by the release workflow, and the [pnpm](https://pnpm.io) version recorded in `package.json`.
- A stable [Rust](https://www.rust-lang.org/tools/install) toolchain. On Windows, use MSVC and the C++ build tools.
- The [Tauri platform prerequisites](https://v2.tauri.app/start/prerequisites/) for your OS, including WebView2 on Windows or WebKitGTK on Linux. Linux also needs the ALSA, udev, X11, and keyboard development libraries listed in the repository's release workflow.

### Build and run

```bash
git clone --branch main https://github.com/Jed556/AutoMidiPlayer.git
cd AutoMidiPlayer
pnpm install --frozen-lockfile

# Run the desktop app (Vite + Rust)
pnpm dev

# Start Vite alone (native app services still require Tauri)
pnpm dev:frontend

# Build native packages for your current platform
pnpm build
```

`pnpm dev:frontend` starts Vite alone for frontend development. The app's library, settings, and playback require the Tauri backend, so it isn't a standalone browser app. Use `pnpm dev` to try the working desktop app.

`pnpm build` builds packages for your current platform. Release naming, signing, updater manifests, and the Windows portable ZIP are handled separately by the release workflow and packaging scripts.

For development checks, the project uses:

```bash
pnpm build:frontend
cargo test --workspace --lib --locked
node --test tests/*.test.mjs
```

Pick the checks relevant to your change. On Windows, the desktop test executable inherits AMP's administrator manifest. If you see **OS error 740**, Windows stopped the executable before any desktop tests ran. You can run the core tests separately with `cargo test -p amp-core --tests --locked`. The [release workflow](https://github.com/Jed556/AutoMidiPlayer/blob/main/.github/workflows/release.yml) and [native MIDI workflow](https://github.com/Jed556/AutoMidiPlayer/blob/main/.github/workflows/native-midi.yml) show the platform build matrix.

<a name='addding'/>

## Add Games, Instruments, or Keyboard Mappings

Mappings are JSON files now! So you can customize your installed app without rebuilding it. To contribute a bundled mapping, edit the matching files under `src-tauri/resources/defaults/` in the source tree.

### Find your config folders

Use **Settings → Locations** to open **Games Folder** or **Keyboard Layouts**. They live under this application-data root:

| Platform | Application-data root |
|---|---|
| Windows | `%LOCALAPPDATA%\Jed556\AutoMIDIPlayer` |
| macOS | `~/Library/Application Support/Jed556/AutoMIDIPlayer` |
| Linux | `$XDG_DATA_HOME/Jed556/AutoMIDIPlayer`, or `~/.local/share/Jed556/AutoMIDIPlayer` when unset |

AMP fills in missing bundled files at startup without overwriting existing ones. When bundled defaults change or duplicate IDs are detected on launch, a configuration review screen lets you inspect JSON diffs and choose whether to adopt updates or back up and remove duplicates before the player initializes. AMP also watches your active config folders for changes and reports malformed or duplicate definitions. If a save is malformed, an already loaded valid mapping is kept where possible; a deleted mapping becomes unavailable.

Stop playback and live MIDI input before editing, keep IDs unique, and back up your custom files before resetting configurations.

### 1. Add a game

Create `Games/My Game/game.json`:

```json
{
  "id": "my-game",
  "displayName": "My Game",
  "processNames": ["MyGame"],
  "icon": "icon.png",
  "defaultInstrument": "my-harp",
  "defaultLayout": "MyGame_QWERTY"
}
```

Put the optional icon in the same folder. `processNames` identifies the executable; an optional `windowNames` array limits matches to exact window titles. You may need different executable names on another OS. A game profile can't make a game accept simulated keys if the game doesn't support them.

### 2. Add an instrument

Create `Games/My Game/Instruments/Strings/MyHarp.json`:

```json
{
  "id": "my-harp",
  "name": "My Harp",
  "category": "Strings",
  "layoutStyle": "genshin",
  "keys": [[60, 62, 64, 65, 67, 69, 71]],
  "keyboardLayouts": ["MyGame_QWERTY"],
  "chordLayouts": [],
  "fretLayouts": []
}
```

`keys` contains rows of MIDI pitches (`60` is C4). Their order pairs pitches with the keyboard bindings, so it doesn't have to run from lowest to highest. A `null` cell leaves a visual gap. Pitches must be unique and between 0 and 127. Categories can come from the instrument's subfolder. Valid `layoutStyle` values are `genshin`, `sky`, `heartopia`, `drums`, `guitar`, and `none`. Instruments with switchable pages or playing styles omit top-level `keys` and use `pages` and `defaultPage` instead (see [Paged and toggle-style instruments](#paged-and-toggle-style-instruments)).

Instruments declare three layout groups:
- `keyboardLayouts`: standard note-key layouts (melody/chromatic grids).
- `chordLayouts`: pad-only chord layouts (`chordMode: "pads"`) or calibrated chord-wheel layouts (`chordMode: "wheel"`).
- `fretLayouts`: guitar string bindings and fret wheel references.

Older `supportedLayouts` and `chordPads` fields are still readable for existing user configs, while canonical configs use `keyboardLayouts` / `chordLayouts` / `fretLayouts` and `chords`.

### 3. Add a keyboard, chord, or fret layout

Create `KeyboardLayouts/MyGame_QWERTY.json`:

```json
{
  "id": "MyGame_QWERTY",
  "name": "QWERTY",
  "keys": [["q", "w", "e", "r", "t", "y", "u"]],
  "sustainKey": "Space"
}
```

Match the instrument and keyboard matrices by row and column. A flat key array also works. Binding examples:

- `q`: a normal key.
- `Q` or `!`: Shift+Q or Shift+1.
- `^a`: Ctrl+A. `^` by itself means the caret key (Shift+6).
- `Space` or `Enter`: named keys.
- `mouseLeft`, `mouseRight`, or `mouseMiddle` (Windows only; aliases `LMB`/`RMB`/`MMB`, `leftClick`/`rightClick`/`middleClick`): mouse-button note triggers. Clicks are skipped while AMP itself has focus.

Optional pedal fields are `sustainKey`, `sostenutoKey`, and `unaCordaKey`. Pedal bindings belong to the layout, so every instrument using it shares them.

#### Paged and toggle-style instruments

Use `pages` (instead of top-level `keys`) when an instrument switches octaves, banks, or playing styles in-game—for example, a multi-page piano or a percussion instrument with a style toggle key:

```json
{
  "id": "my-percussion",
  "name": "My Percussion",
  "category": "Percussion",
  "layoutStyle": "drums",
  "defaultPage": 0,
  "pages": [
    { "id": "style-1", "name": "Style 1", "slot": 0, "keys": [[60, 62, 64]] },
    { "id": "style-2", "name": "Style 2", "slot": 1, "keys": [[65, 67, 69]] }
  ],
  "keyboardLayouts": ["MyGame_Percussion"]
}
```

- Each entry in `pages` defines `id`, display `name`, optional ascending `slot` index (defaults to array order), and its own `keys` matrix.
- Every MIDI pitch across all pages must be unique and between `0` and `127`. `defaultPage` is the 0-based page index assumed on load.

Pair the instrument with a `keyPages` block in the matching `KeyboardLayouts/*.json`:

```json
{
  "id": "MyGame_Percussion",
  "name": "QWERTY + Mouse",
  "keys": [["f", "j", "mouseLeft"]],
  "keyPages": {
    "mode": "relative",
    "cycleKey": "t",
    "wrap": true,
    "pageHoldMs": 20,
    "pageWaitMs": 25
  }
}
```

- `mode`: `"direct"` (default; uses `directKeys` when available) or `"relative"` (steps with `pageKeys` or `cycleKey`).
- `directKeys`: per-slot direct jump keys (e.g. `["F1", "F2", "F3"]`, mapped by each page's `slot`).
- `pageKeys`: `[previousKey, nextKey]` pair (e.g. `[",", "."]`).
- `cycleKey`: single forward-wrapping toggle/cycle key (e.g. `"t"`). When cycling across 3 or more pages without `pageKeys`, AMP always steps forward.
- `wrap`: whether `pageKeys` wrap past the first/last page (`true`/`false`).
- `pageHoldMs` / `pageWaitMs`: hold duration and post-switch settle delay (`0`–`1000` ms; defaults `20` and `25`).

AMP automatically switches pages during song playback and live MIDI input, and displays page/style tabs (plus a Switch button when `cycleKey` is set) in **Instrument** across both In-Game and Piano views. See BPSR's bundled `PianoLv4.json` and `BPSR_QWERTY_Piano.json` for a multi-page `directKeys` + `pageKeys` example.

#### Chord-pad and guitar-wheel configs

##### Pad-only chords (`chordMode: "pads"`)

Add `chords` and `chordLayouts` to the instrument JSON:

```json
{
  "id": "my-ukulele",
  "name": "My Ukulele",
  "category": "Strings",
  "layoutStyle": "genshin",
  "keys": [[60, 62, 64, 65, 67, 69, 71]],
  "keyboardLayouts": ["MyGame_QWERTY"],
  "chordLayouts": ["MyGame_QWERTY_Chords"],
  "fretLayouts": [],
  "chordMode": "pads",
  "pluckStrings": false,
  "chords": [
    { "name": "C", "pitchClasses": [0, 4, 7] },
    { "name": "Dm", "pitchClasses": [2, 5, 9] },
    { "name": "G7", "pitchClasses": [2, 5, 7, 11] }
  ]
}
```

Then pair it with a chord-pad layout in `KeyboardLayouts/` (`"keys": []` with `"chordKeys"` in the same order as `chords`):

```json
{
  "id": "MyGame_QWERTY_Chords",
  "name": "QWERTY (Chords)",
  "keys": [],
  "chordKeys": ["q", "w", "e"]
}
```

- `pitchClasses` uses semitones relative to C (`0` = C, `1` = C#, ..., `11` = B).
- For examples, see Genshin's bundled `Ukulele.json` and `Genshin_QWERTY_Chords.json`. Petit Planet’s Melody Mini Guitar uses an empty `keyboardLayouts` array with `PetitPlanet_QWERTY_Chords` in `chordLayouts` for a chords-only instrument.

##### Guitar chord & fret wheels (`chordMode: "wheel"`, `layoutStyle: "guitar"`)

Create `Games/My Game/Instruments/Strings/MyGuitar.json`. This example defines two chords to show how to set the bass of a slash chord and the pitch of each string. Add the rest of your game's chords in wheel order.

```json
{
  "id": "my-guitar",
  "name": "My Guitar",
  "category": "Strings",
  "layoutStyle": "guitar",
  "guitar": { "tuning": [64, 59, 55, 50, 45, 40], "fretCount": 24 },
  "keys": [
    [76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87],
    [64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75],
    [52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63]
  ],
  "keyboardLayouts": ["MyGame_QWERTY_Guitar"],
  "chordLayouts": ["MyGame_Chord_Wheel"],
  "fretLayouts": ["MyGame_Fret_Wheel"],
  "chordMode": "wheel",
  "pluckStrings": true,
  "pagedChords": true,
  "pagedFrets": true,
  "chords": [
    { "name": "C", "pitchClasses": [0, 4, 7], "stringPitches": [64, 60, 55, 52, 48, "muted"] },
    { "name": "G/B", "pitchClasses": [2, 7, 11], "bassPitchClass": 11, "stringPitches": [67, 62, 55, 50, 47, "muted"] }
  ]
}
```

For **Keyboard** mode, save the matching 36-key layout as `KeyboardLayouts/MyGame_QWERTY_Guitar.json`.

```json
{
  "id": "MyGame_QWERTY_Guitar",
  "name": "QWERTY",
  "keys": [
    ["1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "="],
    ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "[", "]"],
    ["a", "s", "d", "f", "g", "h", "j", "k", "l", ";", "'", "Enter"]
  ]
}
```

For **Chords** mode, save `KeyboardLayouts/MyGame_Chord_Wheel.json`. Mouse coordinates run from `0` to `1000` in thousandths of the game client area. Adjust the positions to match your game's wheel and set the delays in milliseconds.

```json
{
  "id": "MyGame_Chord_Wheel",
  "name": "Chord Wheel",
  "keys": [],
  "chordWheel": {
    "positions": [[693, 255], [786, 352], [786, 532], [693, 631], [599, 532], [599, 352]],
    "strumPosition": [910, 670],
    "moveDelayMs": 30,
    "selectHoldMs": 15,
    "afterSelectMs": 15,
    "pageCount": 4,
    "pageKeys": ["r", "t"],
    "pageHoldMs": 35,
    "pageWaitMs": 145,
    "strumButtons": { "up": "mouseLeft", "down": "mouseRight" },
    "modeKey": "z",
    "timbreKey": "v"
  }
}
```

For **Frets** mode, save `KeyboardLayouts/MyGame_Fret_Wheel.json`. Link it to the wheel and bind strings 1–6 from highest to lowest pitch, matching `guitar.tuning`.

```json
{
  "id": "MyGame_Fret_Wheel",
  "name": "Fret Wheel",
  "keys": [],
  "fretboard": {
    "stringKeys": ["6", "5", "4", "3", "2", "1"],
    "wheelLayout": "MyGame_Chord_Wheel",
    "modeKey": "z",
    "pageKeys": ["r", "t"],
    "strumButtons": { "up": "mouseLeft", "down": "mouseRight" },
    "timbreKey": "v"
  }
}
```

- `stringPitches` and `stringKeys` are ordered from string 1 (highest open pitch) to string 6 (lowest); `stringPitches` accepts a MIDI pitch (`0`–`127`), `null` (unknown), or `"muted"`.
- In `fretboard`, `modeKey`, `pageKeys`, `strumButtons`, and `timbreKey` are optional overrides—omit them to inherit from the linked `wheelLayout` (though at least one of the two must define `modeKey`).
- See NTE's bundled `Guitar.json`, `NTE_Chord_Wheel.json`, and `NTE_Fret_Wheel.json`.

See [[Support]] for bundled mappings, [[How to Use|How-to-Use#play-guitar]] for guitar mode setup, and [[How it Works|How-it-Works]] for what happens during playback.

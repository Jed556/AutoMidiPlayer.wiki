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

<a name='first-song'/>

## Play Your First Song

1. Finish the first-run setup. If AMP finds legacy data, review the migration choice before importing it.
2. Use **Import MIDI / Guitar Pro files** (**+**) in **Songs** (or drag and drop files) to add `.mid`, `.midi`, `.gp`, `.gpx`, `.gp5`, `.gp4`, or `.gp3` files, or set a MIDI folder in **Settings → Locations** for folder scanning.
3. Pick your game, instrument, mode (such as **Keyboard**, **Chords**, **Frets**, or **Mixed** where available), and layout. Open the matching instrument and mode in the game and check that its bindings match.
4. Open **Tracks** and enable the parts you want. A melody track is a good starting point; every track in a full arrangement can get busy!
5. Turn on **Listen Mode** to try it through your speakers. **Raw** plays the original pitches; **Adapted** previews pitches mapped to your selected instrument.
6. Ready to play in-game? Turn Listen Mode off, open the game's instrument screen, and press Play. On Windows, macOS, and X11, AMP tries to focus your selected game and pauses when that game loses focus.

Or enable a catalog in [[Settings → MIDI Sources|How-to-Use#settings-midi-sources]] and browse, preview, and download songs directly from [[Discover|How-to-Use#discover]].

Head over to [[How to Use|How-to-Use]] for track controls, [[Chord Pads|How-to-Use#play-chords]], [[Guitar Modes|How-to-Use#play-guitar]], note timing, SoundFonts, live MIDI input, and more.

<a name='platforms'/>

## A Quick Platform Check

AMP can build for Windows, macOS, and Linux. A bundled game profile doesn't mean that the game itself is available or tested on every platform, though.

> [!NOTE]
> macOS and Linux support should work in theory, however it isn't tested due to my system's limitations, so help in testing would be appreciated!

- **Windows:** the current build requests administrator permission at launch. Game input needs the appropriate privilege level, including when the game itself runs as administrator.
- **macOS:** allow AMP in **System Settings → Privacy & Security → Accessibility** for game keys. Re-check this after updating, since unsigned updates can lose the permission (see [First launch on macOS](#macos-first-launch)). Profiles that match a window title may also need Screen Recording permission to read it. Listen Mode and MIDI device discovery don't require game key output.
- **Linux X11:** game keys need a working X11 input connection; native MIDI device discovery uses ALSA.
- **Linux Wayland:** game keys need the XDG RemoteDesktop keyboard portal and an authorized MIDI input session opened by selecting a device on **Instrument**. The portal sends keys to whichever app has focus and cannot check that it's your game. Returning to AMP suspends output. Try X11 or Listen Mode if your desktop doesn't provide the portal.

See [[MIDI Devices|How-to-Use#play-midi-input]] and [[SoundFonts and Live MIDI|How-it-Works#audio-and-live-midi]] for live MIDI input details and platform behavior. Automated builds and tests don't replace checking a real MIDI device or desktop session.

<a name='build'/>

## Build From Source

<a name='requirements'/>

### What you'll need

- [Git](https://git-scm.com).
- [Node.js](https://nodejs.org) 24 or later and [pnpm](https://pnpm.io). The project's pnpm version is recorded in `package.json`.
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

Pick the checks relevant to your change. The [release workflow](https://github.com/Jed556/AutoMidiPlayer/blob/main/.github/workflows/release.yml) and [native MIDI workflow](https://github.com/Jed556/AutoMidiPlayer/blob/main/.github/workflows/native-midi.yml) show the platform build matrix.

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

`keys` contains rows of MIDI pitches (`60` is C4). Their order pairs pitches with the keyboard bindings, so it doesn't have to run from lowest to highest. A `null` cell leaves a visual gap. Pitches must be unique and between 0 and 127. Categories can come from the instrument's subfolder.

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

Optional pedal fields are `sustainKey`, `sostenutoKey`, and `unaCordaKey`. Pedal bindings belong to the layout, so every instrument using it shares them.

#### Chord-pad and guitar-wheel configs

- **Pad-only chords (`chordMode: "pads"`):** Add `chords` (for example `{ "name": "C", "pitchClasses": [0, 4, 7] }`) and `chordLayouts` to the instrument JSON, then create a chord layout with `"keys": []` and `"chordKeys": ["q", "w", "e", ...]` in the same order. See Genshin's bundled `Ukulele.json` and `Genshin_QWERTY_Chords.json`.
- **Guitar chord & fret wheels (`chordMode: "wheel"`, `layoutStyle: "guitar"`):** Add `"guitar": { "tuning": [64, 59, 55, 50, 45, 40], "fretCount": 24 }` (ordered high string 1 to low string 6) and `chords` (optionally with `bassPitchClass` for slash chords and `stringPitches` for individual string plucks). Reference a `chordWheel` layout (cursor `positions`, `strumPosition`, `pageKeys`, `strumButtons`, `modeKey`, `timbreKey`, and timings in thousandths of the game client area) in `chordLayouts`, and a `fretboard` layout (`stringKeys`, `wheelLayout`, and optional overrides for `modeKey`, `pageKeys`, `strumButtons`, `timbreKey`) in `fretLayouts`. See NTE's bundled `Guitar.json`, `NTE_Chord_Wheel.json`, and `NTE_Fret_Wheel.json`.

See [[Support]] for bundled mappings, [[How to Use|How-to-Use#play-guitar]] for guitar mode setup, and [[How it Works|How-it-Works]] for what happens during playback.

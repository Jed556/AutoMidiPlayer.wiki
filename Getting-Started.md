Well, technically, you *could* manually press the keys in-game, but that’s tricky. Let’s get you set up!

<a name='download'/>

## Get the App

Download the latest release from the project [Releases](https://github.com/Jed556/AutoMidiPlayer/releases) page. You have several options:
* **Installer** (`AutoMidiPlayer_<version>_setup.exe`): Guided installation with desktop and start menu shortcuts.
* **Portable** (`AutoMidiPlayer_<version>_win-x64-portable.zip`): Recommended for a zero-install, standalone experience that includes all necessary runtimes. Extract it and run `AutoMidiPlayer.exe`.
* **Framework-dependent** (`AutoMidiPlayer_<version>_win-x64-net-install.zip`): Compact package for systems that already have the .NET 10 Desktop Runtime installed.

> [!NOTE]
> If you get a SmartScreen popup, click on "More info" and then "Run anyway"
> The reason this appears is because the application is not signed. Signing costs money which can get very expensive.

<a name='build'/>

## Build From Source

<a name='requirements'/>

### Requirements
* [Git](https://git-scm.com) for cloning the project
* [.NET 10.0](https://dotnet.microsoft.com/download) SDK or later

#### Publish a single binary for Windows
```bat
git clone https://github.com/Jed556/AutoMidiPlayer.git
cd AutoMidiPlayer

dotnet publish AutoMidiPlayer.WPF -r win-x64 -c Release --self-contained false -p:PublishSingleFile=true
```
> For other runtimes, visit the [RID Catalog](https://docs.microsoft.com/en-us/dotnet/core/rid-catalog) and change the runtime value.

#### Build the project (not necessary if you published)
```bat
git clone https://github.com/Jed556/AutoMidiPlayer.git
cd AutoMidiPlayer

dotnet build
```

#### Publish the project using defaults
```bat
git clone https://github.com/Jed556/AutoMidiPlayer.git
cd AutoMidiPlayer

dotnet publish
```

<a name='addding'/>

## Add Notes/Keyboard Mappings
The process for adding or adjusting notes and keyboard mappings has a few discrete steps. Below is a friendly checklist along with example snippets to help you get started.

1. **Create or select a game folder**
   - Go to `AutoMidiPlayer.WPF/Core/Games/` and either open the existing game directory or create a new one with the game's name.

2. **Prepare layout & instruments subfolders**
   - In the game folder make sure you have two items:
     * `KeyboardLayout.cs` – holds any custom key‑assignment maps.
     * `Instruments` directory – contains one `.cs` file for each instrument.
   - Look at `Heartopia/` or `Genshin/` for real examples; the structure is identical.

3. **Add or edit instrument config files**
   - Inside `Instruments`, you can copy and paste an existing config (e.g. `Piano.cs`) and then adjust fields such as `game`, `name`, and the `notes` list.
   - Specify additional `keyboardLayouts` if the instrument uses a different mapping.

   ```csharp
   public static readonly InstrumentConfig MyNewInstrument = new(
       game: "MyGame",
       name: "Special Harp",
       notes: [ 60, 62, 64, 65, 67 ], // C4,D4,E4,F4,G4
       keyboardLayouts: [ MyGameLayouts.QWERTY ]
   );
   ```

4. **Create a keyboard layout (if necessary)**
   - Edit `KeyboardLayout.cs` and add a `KeyboardLayoutConfig` with string entries for each note.
   - Use plain strings like `"q"` for normal keys, `"^a"` for Ctrl+A, and `"^"` for the caret key itself.
   - Use a single uppercase character like `"A"` when you want Shift+A. Shifted symbols like `"!"` also work through the character map.
   - If the game has pre-composed chord keys, define them separately with `chordKeyStrokes`. These keys do not add entries to the one-key-per-note `keys` mapping.

      ```csharp
      internal static readonly KeyboardLayoutConfig QWERTY = new(
         name: "QWERTY",
         keys: ["q", "w", "e", "r", "t", "y", "u"],
         sustainKey: VirtualKeyCode.SPACE // Optional: define pedal keys
      );
      ```

   If you need a Ctrl modifier, keep the same `keys` array and prefix the note with `^` in the entry, for example `"^a"`.

   For chord keys, pass the corresponding virtual keys in a separate `chordKeyStrokes` list. The `keyIndex` used by each chord must match its position in that list:

   ```csharp
   internal static readonly KeyboardLayoutConfig QWERTYMelody = new(
       name: "QWERTY (Melody)",
       keys: ["a", "s", "d", "f", "g", "h", "j"],
       chordKeyStrokes: [
           new(VirtualKeyCode.VK_Q),
           new(VirtualKeyCode.VK_W),
           new(VirtualKeyCode.VK_E),
       ]
   );
   ```

   Then declare the chords on the instrument with pitch classes (`0` = C, `2` = D, etc.). Pitch classes are octave-independent, so `[0, 4, 7]` matches any C-major chord:

   ```csharp
   chordPads: [
       new("C", [0, 4, 7], keyIndex: 0),
       new("G", [2, 7, 11], keyIndex: 1),
       new("Am", [0, 4, 9], keyIndex: 2),
   ]
   ```

5. **Register the game in `GameRegistry.cs`**
   - Add a new `GameDefinition` entry to the `AllGames` list so the app knows about your game.  For example:

   ```csharp
   new GameDefinition(
       id: "MyGame",
       displayName: "My Game Title",
       instrumentGameName: "MyGame",
       imageResourcePath: "pack://application:,,,/Resources/MyGame.png",
       processNames: ["MyGameExe"],
       defaultExeName: "MyGame.exe",
       defaultSearchPaths: [
           @"C:\Program Files\MyGame\MyGame.exe",
       ],
       getLocation: () => Settings.MyGameLocation,
       setLocation: v => Settings.Modify(s => s.MyGameLocation = v),
       getIsActive: () => Settings.ActiveMyGame,
       setIsActive: v => Settings.Modify(s => s.ActiveMyGame = v)
   ),
   ```

<a name='first-song'/>

## Play Your First Song

You might be wondering… “so where’s the part where I actually play a song?” 😅  
Don’t worry, this is it.

1. Add a song from a MIDI file (or explore the **Discover** tab to download one in-app).
2. Enable only the tracks you want.
3. Select target game, instrument, and keyboard layout.
4. Adjust speed or transpose if needed.
5. Press Play!

> No Preview yet

But if your song doesn’t sound quite right or isn’t playing properly, don’t worry, that’s normal at first.
Head over to [[How To Use|How-to-Use]] to learn how to properly configure songs and get the best playback.

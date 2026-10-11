<a name='basics'/>

# Basics

<a name='add'/>

## Prepare and Add a Song

You have two easy ways to get songs into the player:
1. **Open Local MIDI Files**: Click the **+** button at the top-left or drag and drop `.mid` files directly into the player. To import entire folders automatically, configure your `Settings > Locations > MIDI Folder` (see [Locations](#settings-locations)).
2. **Browse Online Repositories**: Head to the **Discover** view to find and download thousands of community songs directly in-app without downloading them from a browser.

<a name='discover'/>

## Discover Songs (Online MIDI)

Don't have MIDI files on hand? The **Discover** view lets you browse, search, preview, and download songs directly inside Auto MIDI Player.

### Available Repositories
The app supports multiple online providers, selectable from the repository dropdown:
* **nanoMIDI**: A free, open community repository. Requires **no account**—you can browse, search, preview, and download tracks immediately with a single click. Displays BPM, uploader, views, download counts, and file size.
* **MidiShow**: A vast repository featuring thousands of community-uploaded arrangements. You can freely browse and search without an account; downloading requires configuring one or more MidiShow accounts. Displays categories, tags, star ratings, play counts, and full track channel breakdowns.

### Searching and Filtering
* **Search Bar**: Search songs by title, artist, arranger, or keywords with instant debounced queries.
* **Categories**: When using MidiShow, filter results by genre (Anime/Game music, Pop, Classical, etc.).
* **Sorting**: Sort listings by *Newest*, *Oldest*, *Downloads*, or *Most viewed*.

### In-App Synthesizer Preview
Before downloading a song or adding it to your library, click the **Preview** button on any song card. Auto MIDI Player uses its built-in software synthesizer to stream an audio preview directly in the app. You can monitor playback with the interactive progress bar and seek to any part of the song without sending inputs to any game.

### Song Details and Track Breakdown
Click on any song card to expand its detailed breakdown accordion:
* Duration, BPM, note count, and file size.
* Full track list detailing track numbers, MIDI channels, instruments/programs, and note density.
* Tags, uploader notes, and rating distribution.

### One-Click Library Import
When you find a song you like, click **Add to Songs** (or the download button). Auto MIDI Player will:
1. Download the MIDI file securely.
2. Preserve original MIDI track names and metadata.
3. Automatically import the track into your local song library and database.
4. If configured, apply your [Song Defaults](#settings-defaults) and auto-detected base key.

### Multi-Account Management (MidiShow)
For MidiShow downloads, click the account icon at the top right of the Discover page to open the account management panel:
* **Multiple Accounts**: Add multiple MidiShow accounts (via username/password or by importing browser session cookies).
* **Automatic Failover**: When an account reaches its daily download quota or encounters temporary risk-control limits, the download engine automatically rotates to the next healthy account in your pool.
* **Live Health Monitoring**: Real-time statuses for each account (*Active*, *Limited*, *RiskControlled*, *AuthFailed*, *NotActivated*).
* **Security**: All credentials and tokens are encrypted locally on your computer using Windows Data Protection API (DPAPI).



<a name='song-list'/>

## Song List

Already added a song? Check out the song list.

1. Select a song to load its settings.
2. Remove songs you no longer need.
3. Edit per-song settings without affecting others.

> No Preview yet

<a name='tuning'/>

## Let's Tune It

To get the best sound, you might need to adjust some settings based on your MIDI file and instrument.

<a name='tuning-transpose'/>

### Transposition
Transpose to match instrument range.

**Smart Transpose** uses auto-correct pitch for instruments at or below the Auto-Correct Threshold in Settings.
when it kicks in. When it does, the detected `BaseKey` is used as a pitch anchor.

> No Preview yet

<a name='tuning-key-offsets'/>

### Key Offsets
Adjust the song's key or pitch. **Base Key Offset** sets the song's detected key center, while **Key Offset** is the quick per-song tweak you can change from the [Control Panel](#controls).

When transpose is set to Smart, the Auto-Correct Threshold decides whether the app uses
`BaseKey + KeyOffset` as an auto-corrected pitch anchor for instruments.

More details in [[How it Works|How-it-Works#base-vs-key]].

> No Preview yet

<a name='tuning-bpm'/>

### BPM Adjustments
Set custom BPM where needed for stable timing.

> No Preview yet

<a name='tuning-speed'/>

### Speed Multiplier
Adjust the overall speed of the playback.

> No Preview yet

<a name='tuning-merge'/>

### Merge Notes
Combine notes that are close together for cleaner playback.

> No Preview yet

<a name='tuning-hold'/>

### Hold Notes
Hold keyboard keys matching how notes are held.

> No Preview yet

<a name='tuning-reset'/>

### Reset to Defaults
Quickly revert all settings to their original state.

> No Preview yet

You can set defaults for songs in the settings.

The **Base Key Offset** setting default is determined by `Settings > Auto Detect Base Key`, see this in [Settings view](#settings-auto-detect-base-key).

<a name='tuning-tips'/>

### Tips for Tuning

1. Try adjusting transposition first to fit the instrument's range.
2. Use key offsets to fix pitch issues to make the song sound correct by ear.
  * For me, an instrument with a limited range like the **Heartopia Lute** sounds better when I use the **Auto Detect Base Key** feature along with a `Smart` transpose mode.
  * And for the **Roblox Piano**, I usually leave the **Base Key Offset** at 0 and just set the transpose mode to `Up` or `Smart` to avoid obvious pitch changes.
3. Adjust BPM or speed multiplier if the timing feels off. These usually don't need to be changed.
4. Some songs sound better when merged, check out the Hold Notes example from the OG ([GenshinLyreMidiPlayer #4](https://github.com/sabihoshi/GenshinLyreMidiPlayer/issues/4))
5. Use Hold Notes for instruments that support sustained notes, like Sky instruments with the 𝄐 (Fermata) logo ...or if you just want to see the keys being held like a real piano.
6. Toggle tracks in [Tracks view](#tracks) on and off to find the best combination of parts for your song and instrument. Sometimes less is more!
7. Don't be afraid to experiment with settings to find what sounds best for your specific song, instrument, and playing style.

<a name='tracks'/>

## Manage Tracks

In this view, you can enable or disable individual MIDI tracks to control which parts of a song get played. You’ll also see useful stats for each track such as playable notes, total notes, black keys, average duration, and frequency to help decide what to include. The total count of playable notes across all tracks gives a sense of the song's overall complexity.

A rule of thumb is to:
1. Enable only musical parts you want to hear.
2. Disable noisy, redundant, or incompatible tracks.
3. You can adjust tracks in real time while previewing to get the sound just right.

> No Preview yet

<a name='studio'/>

## Studio View

The **Studio** view is an interactive workspace for inspecting and preparing a song before playback. Open a song from your library or queue, then select **Studio** from the navigation.

### Piano Roll

The piano roll displays the song's MIDI notes on a timeline:

* Scroll through the song and zoom the timeline to inspect dense or fast passages.
* Follow the playhead while the song is playing.
* Click or scrub on the piano roll to jump to a specific position.
* Use the keyboard guide and note highlighting to compare the MIDI notes with the selected instrument's playable range.

### Key Changes

Use the timeline controls to add key-change markers when a song modulates during playback. Markers can be selected, edited, or removed. When available, key changes can also be detected from the MIDI file automatically. The active key is shown in the Studio header and is used when the song is played from that point.

### Tracks and Song Settings

The **Tracks** drawer provides the same per-track enable/disable controls as the Tracks view. The **Song Settings** drawer provides quick access to key offset, playback speed, transpose mode, Hold Notes, and **Auto Chord Detection** without leaving the piano roll.

<a name='sheet'/>

## Piano Sheet

The **Piano Sheet** view turns any loaded song and its enabled tracks into a clean, human-readable text notation sheet mapped specifically to your selected instrument and keyboard layout.

It's perfect if you want to:
* Learn to play songs manually on your keyboard.
* Share readable song sheets with friends or in Discord communities.
* Study the rhythmic spacing and chord patterns of complex songs.

### Formatting Options
* **Delimiter**: Sets the character used to separate simultaneous notes / chords (default is `_`).
* **Bars & Beats**: Controls the length and rhythmic split grouping per line so the sheet reads like traditional music measures.
* **Shorten Factor**: Condenses extended rests or blank spaces for easier reading.
* **Layout Mapping**: The sheet dynamically updates whenever you switch keyboard layouts (e.g., QWERTY, QWERTZ, AZERTY, or special instrument grids).

### Exporting
Click the **Copy** button to copy the entire generated sheet text to your clipboard for instant sharing or saving.

> No Preview yet

<a name='listen'/>

## Use Listen Mode

Before jumping into the game, try Listen Mode to preview your song and make sure it sounds right. This mode plays the MIDI file through your computer’s speakers without sending any keyboard input to the game. It’s perfect for checking your track selection, key mapping, and timing before you start playing in-game.

> No Preview yet

<a name='queue'/>

## Use the Queue

In the **Queue** view, you can:
* Add or remove multiple songs to the queue for continuous playback.
* Rearrange song order with drag-and-drop. *(Currently bugged, fix coming soon!)*
* Similar to the song list, you can also edit per-song settings and remove songs in the **[Song List view](#song-list)**.

> No Preview yet

<a name='controls'/>

## Control Panel

No matter which **view** you're in, the control panel is always there for quick access to playback controls and song settings.

If you play music, you already know how a control panel works, but here’s a quick refresher:

* **Play/Pause** buttons start or pause playback.
* **Next/Previous** buttons moves between songs in the queue.
* **Loop** button cycles between looping the current song, the entire queue, or just stopping as soon as the queue ends.
* **Shuffle** button randomizes the order of songs in the queue for a fresh listening experience.
* **Seek bar** lets you jump to a specific point in the song.

> No Preview yet

Here's some bonus accessibility buttons for you:
* **Listen Mode** button quickly switches to previewing songs or sending keypresses.
* **Key offset** dropdown adjusts pitch without going into song settings.
* **Speed Up/Down** dropdown adjusts playback speed on the fly.
* **Transpose** dropdown shifts the song up, down, or smartly for better instrument compatibility.
* **Pedal Button** toggles pedal input on or off. Hover over it to see a real-time indicator of which pedals are currently held during playback.

> No Preview yet

<a name='play'/>

# Getting Ready to Play

<a name='play-game'/>

### Selecting Game

Pick your target game at the bottom left. Running games show as "Running" and aren’t greyed out, so you know which one is ready for playback.

> No Preview yet

<a name='play-instrument'/>

### Selecting Instrument

Instruments are grouped by game, make sure to select your target game first so instruments are displayed for that game, then choose the instrument you want to play.

> No Preview yet

<a name='play-keyboard-layout'/>

### Keyboard Layout

Choose the keyboard layout you use in-game. This ensures the MIDI notes are mapped to the correct keyboard keys for accurate playback. Each instrument has a collection of supported keyboard layouts, so some layouts may not be available for certain instruments.

> No Preview yet

<a name='play-pedal-bindings'/>

### Pedal Bindings

Some instruments support three MIDI pedal controls:

* **Sustain** (Damper, MIDI CC 64) holds notes while the pedal is active.
* **Sostenuto** (MIDI CC 66) holds notes selected by the game while the pedal is active.
* **Una Corda** or **Soft** (MIDI CC 67) activates the instrument's soft-pedal effect.

To configure them:

1. Select the game, instrument, and keyboard layout.
2. Open the instrument settings and find **Pedal Bindings**.
3. Use each key field to press or enter the key used by the game for **Sustain**, **Sostenuto**, and **Una Corda**.
4. Use the toggle in the section header to enable or disable pedal playback for the instrument.
5. Use **Reset** to restore the default bindings and instrument pedal setting.

The **Pedal** button in the control panel enables or disables pedal events for the current playback. Its live indicator shows the soft, sostenuto, and sustain pedals while a MIDI file is playing. Pedal controls are disabled when the selected instrument does not support them.

> No Preview yet

<a name='play-chords'/>

### Chord Support

Some game instruments expose keys that play a complete chord. Auto MIDI Player can match simultaneous MIDI notes to those pre-composed game chords instead of pressing each note individually.

1. Select an instrument that supports chord pads.
2. In the instrument settings, open **Auto Chord** and enable **Detect and play chords**.
3. Adjust the **Chord onset tolerance (ms)** if the MIDI file's notes start slightly apart. A larger tolerance groups notes that begin within that interval.
4. Start playback or use the Studio view to verify the detected chords.

Chord detection matches the notes' pitch classes, so the same chord can be recognized across octaves and inversions when it is supported by the instrument. Notes that do not match a configured chord continue to use the normal keyboard layout mapping.

<a name='play-listening'/>

### Listening

This section is for testing and previewing songs before playing them in-game.

Listen Mode plays the MIDI file through your computer’s speakers without sending any keyboard input to the game. It’s perfect for checking your track selection, key mapping, and timing before you start playing in-game. Turn this off when you're ready to play in-game.

Sometimes I would like to hear the sound of all MIDI notes so I added the toggle to play unplayable notes when transposition is set to ignore, you can turn this off if you want to only hear the playable notes.

> No Preview yet

<a name='play-notes'/>

### Notes

The Notes section exposes the same per-song note settings you’ll find in the Song List view’s edit dialog, but with the advantage of adjusting them quickly while previewing or even during playback to get the best sound.

Don't forget the tips on using these settings in the [Tuning section](#tuning).

> No Preview yet

<a name='play-schedule'/>

### Schedule a Playback

Optionally, set a specific start/stop time for your song.

> No Preview yet

<a name='play-midi-input'/>

### MIDI Device Input

If you have a physical MIDI keyboard or controller, you can use it to trigger key presses in the game. This is great for live performances or testing specific parts of a song.

> [!NOTE]
> I don't have a MIDI device to test this feature, so it may be buggy. If you have one and want to help test or improve this feature, contributions are welcome! 💖

> No Preview yet

<a name='play-play'/>

### Let's Play!

You already know how the control panel works, turn off Listen Mode and hit that Play button!

What? you already forgot? No worries, here's a link to the [Control Panel](#controls) section.

<a name='settings'/>

# Settings

Here, you can configure global settings that affect how the app behaves during playback and in general.

<a name= 'settings-player'/>

## Player

These are advanced playback options applied globally.

<a name='settings-auto-listen'/>

### Auto Enable Listen Mode

You can toggle **Auto Enable Listen Mode** to automatically preview songs when a game isn't running. Great for quick previews, saving you those precious clicks.

<a name='settings-auto-detect-default-key'/>

### Auto Detect Base Key
You can also toggle **Auto Detect Base Key** to automatically set the best song base key for newly added songs. This helps improve how out-of-range notes are remapped, especially for instruments with limited range.

This detected base key is also used for **auto-correct pitch** when Smart transpose is selected and the instrument is at or below the Auto Correct Threshold.

> [!NOTE]
> You can override this by editing a song's base key offset in the queue or song list views.
> Resetting a song will set its base key offset back to 0 if this setting is disabled.

<a name='settings-auto-correct-threshold'/>

### Auto Correct Threshold
Controls which instruments use auto-correct pitch when Smart transpose is selected.
If transpose is not Smart, auto-correct is off.

* Instruments with key counts **<= the threshold** use `BaseKey + KeyOffset`.
* Instruments **above the threshold**, or non-Smart modes, use `KeyOffset` only (no base key shift).

<a name='settings-keypress-method'/>

### Keypress Method

Choose between two APIs for sending keypresses to the game:
* **Direct Input (SendInput)** *(Default & Recommended)*: Uses Win32 `SendInput` for low-level global key injection. This is the most reliable, lowest-latency option for modern games and anti-cheat systems.
* **Window Message (PostMessage)**: Sends `WM_KEYDOWN` and `WM_KEYUP` messages directly to the active game window. Use this for games that intercept or block injected global keystrokes.

<a name='settings-keyup'/>

### Key-up Events

By default, the app sends key-up events to simulate clean key presses. You can customize the **Key Hold Duration (ms)** slider to specify how long keys should be held down before being released. This helps songs and instruments that require longer keypresses for proper audio triggering.

> [!IMPORTANT]
> If `Hold Notes` is enabled for an active song, this setting is bypassed and the actual MIDI note durations from the file are used.

<a name='settings-defaults'/>

## Song Defaults

Configure default settings applied automatically whenever a new song is imported into your library (via local folder sync, manual file opening, or the Discover tab):

* **Default Base Key Offset**: Set the default pitch anchor (-12 to +12 semitones) for new tracks, or let auto-detection determine it if `Auto Detect Base Key` is turned on.
* **Default Key Offset**: Set the initial per-song tweak applied on top of the base key.
* **Default Merge Notes**: When enabled, nearby notes occurring within a short time frame are automatically combined for newly imported songs.
* **Merge Tolerance (ms)**: The millisecond threshold for merging close notes.

<a name='settings-hotkeys'/>

## Hotkeys

Customize hotkeys to control playback without switching to the player window. Supported actions include Play/Pause, Next/Previous Song, Speed Up/Down, and a Panic Hotkey (instantly stops all playback and releases all keys).

You can also assign a mouse button (**Left Click**, **Right Click**, or **Middle Click**) to instantly stop playback on mouse click.

> No Preview yet

<a name='settings-locations'/>

## Locations & Storage

<a name='settings-locations-game'/>

### Game Executables

Set the target game executable for playback. Running games are detected automatically, but configuring an explicit executable path ensures the correct client is targeted if you have multiple game installations.

> No Preview yet

<a name='settings-locations-midi'/>

### MIDI Folder

Set a default folder for syncing local MIDI files.

* New `.mid` files added to this folder will automatically appear in your song list.
* The application monitors this directory for file creations, renames, and deletions. Deleted library songs whose files still reside in this folder can be inspected and restored under **File Issues**.

> No Preview yet

<a name='settings-folder-data'/>

### App Data & Storage Management

Your saved songs database, per-song configurations, downloaded tracks, and logs are stored in the App Data folder (`%LOCALAPPDATA%\AutoMidiPlayer`).

The app provides live disk usage indicators and storage maintenance controls:
* **App Data**: Database, configuration, and log file size.
* **Online MIDI Folder**: Total size of downloaded songs from Discover.
* **Discover Cache**: Total size of cached song cards, search queries, and thumbnail images.
* **Auto-clean cache**: Automatically purges stale cache data to keep disk usage lean.
* **Max cache size**: Configurable slider to limit the maximum disk space used by Discovery cache before older files are removed.

> No Preview yet

<a name='settings-updates'/>

## Updating

In the **Version** section, you can:
* View your current application version and distribution type.
* Check for updates on demand or set an automatic check frequency (*10 Minutes*, *Hourly*, *Daily*, *Weekly*, or *On Launch*).
* **Download in Background**: Automatically downloads new updates silently in the background when available so they are ready to install with zero wait time.
* **Beta Channel**: Opt into beta releases to test newly supported games, instruments, and features early.

> No Preview yet

<a name='settings-customization'/>

## Customization

In the **Style** section, you can customize the app's appearance:
* **Theme**: Light, Dark, or follow Windows system theme.
* **Accent Colors**: Choose from vibrant Mica accent colors (Green, Blue, Purple, Red, Orange, Pink, Teal, Yellow, Indigo, Cyan).
* **Animations**: Toggle smooth UI transitions and animations.

> No Preview yet

<a name='settings-diagnostics'/>

## Diagnostics & Debug

* **Crash Log Verbosity**: Set logging verbosity (*Errors*, *Warnings + Errors*, or *All Steps*) to diagnose playback or window detection issues.
* **Sentry Crash Reporting**: Anonymous error telemetry helps find and fix edge cases across different PC configurations. No personal data or keystroke information is ever sent.

<a name='about'/>

## About Page

Accessible from the navigation footer, the **About** view provides:
* Application branding, version details, and distribution mode (installer vs. portable).
* Links to repository release notes, issue tracker, and wiki documentation.
* Third-party licenses, trademarks, and GNU General Public License v3.0 attribution.
* Real-time list of GitHub open-source contributors.

<a name='basics'/>

# Basics

<a name='add'/>

## Prepare and Add a Song

Add a song from a MIDI file.

Want to add all songs in a folder? See `Settings > Locations > MIDI Folder`, Here's a quick link to [Locations](#settings-locations).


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

Choose between different APIs for sending keypresses to the game. The default method **Direct Input** is designed to work well with most games, but you can experiment with other methods if you encounter issues.

<a name='settings-keyup'/>

### Key-up Events

By default, the app sends key-up events to simulate key presses. You can disable this if you want to hold keys down, but keep in mind that this may cause issues with some games or instruments that expect key releases.

You can also set a custom key hold duration to specify how long keys should be held down before being released. This helps songs that require longer or shorter key presses for better sound.

> [!IMPORTANT]
> If `Hold Notes` is enabled for a song, this setting is ignored and actual MIDI note durations are used.

## Song Defaults

Set default settings applied to new songs. This is useful for maintaining consistent playback behavior across your song library without having to adjust settings for each song upon adding it.

> Not yet implemented, but coming soon!

<a name='settings-hotkeys'/>

## Hotkeys

Of course, you can customize hotkeys to your liking. This includes playback controls like Play/Pause, Next/Previous Song, Speed Up/Down, and a Panic Hotkey (You don't want to get caught by your friend when you're pretending to play a song right? 🫣).

You can also assign a mouse button to instantly stop playback in case of misclicks.

> No Preview yet

<a name='settings-locations'/>

## Locations

<a name='settings-locations-game'/>

### Game Executables

Set the target game executable for playback. This is optional since the app can detect running processes automatically, but useful if you have multiple versions of the same game.

> No Preview yet

<a name='settings-locations-midi'/>

### MIDI Folder

Set a default folder for syncing MIDI files.

* New songs added to this folder will automatically appear in the song list following the defaults for new songs.
* When the app launches, it will also check this folder for new MIDI files and add them to the song list if they aren't already there. Thus, removing a song from the song list adds it back on the next launch if the MIDI file is still in this folder.

> No Preview yet

<a name='settings-folder-data'/>

### App Data Folder

Your saved songs, settings, and logs are stored in the App Data folder. You can open this folder directly from the app to back up your data or troubleshoot issues by sharing logs when reporting bugs.

> No Preview yet

<a name='settings-updates'/>

## Updating

In the **Version** section, you can:
* Check your current version
* Check for updates
* Enable automatic update checks
* Opt into beta versions (early features, but possibly less stable)

> No Preview yet

<a name='settings-customization'/>

## Customization

In the **Style** section, you can customize the app's appearance and behavior to your liking. You can choose between:
* Light and Dark Modes
* Accent colors
* Animations

Make it look how you want while you’re vibing with your songs.

> No Preview yet

<a name='basics'/>

# Basics

See [[Getting Started|Getting-Started]] for installation and first-run setup.

Start with a [local file](#add) or [find a song online](#discover). Choose an [instrument](#play-instrument), switch on [Listen Mode](#listen), and [pick the tracks](#tracks) you want to hear. Keep Listen Mode on while you try different arrangements.

Open a **Watch** section to play a demo, or [browse the walkthroughs](https://jed556.github.io/AutoMidiPlayer/#walkthroughs) to compare each step before and after a change. The examples use a sample library, simulated catalogs and devices, and the Windows interface. Button labels may differ on macOS and Linux.

[Discover](#discover) · [Library](#song-list) · [Tracks](#tracks) · [Studio](#studio) · [Sheet](#sheet) · [Instrument](#play) · [Queue](#queue) · [Bottom controls](#controls) · [Settings](#settings) · [About](#about)

<a name='add'/>

## Prepare and Add a Song

AMP supports standard **MIDI** files (`.mid`, `.midi`) and **Guitar Pro** tabs (`.gp`, `.gpx`, `.gp5`, `.gp4`, `.gp3`).

1. Open **All Songs** or a playlist and click **+** (**Import MIDI / Guitar Pro files**). You can also drop files directly onto the list.
2. For a folder, select **Settings → Locations → MIDI Library Folder**. Browse to your music and scan the folder. Turn on **Auto-scan folder for new MIDI files** to pick up changes.
3. Select a song and the tracks you want to hear. Turn on [Listen Mode](#listen) before pressing **Play**.

<details>
<summary><strong>Watch · Import songs into your library</strong></summary>

![Add local music files and find the imported songs in All Songs.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/import.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#import)

</details>

Imported songs retain a link to their source files. Keep those files available when moving or backing up your library. Press the **File Issues** (Warning Button) in the title bar to inspect missing, invalid, or removed library entries and restore eligible entries.

> [!TIP]
> **Guitar Pro files** work across Tracks, Studio, Piano Sheet, Listen Mode, and game playback just like MIDI files. When playing a guitar instrument in **Chords** or **Mixed** mode, AMP also reads written chord marks and brush/strum directions from Guitar Pro files for more accurate chord choices and up/down strumming.

<a name='discover'/>

## Discover Songs (Online MIDI)

Open **Discover** in the left sidebar to find, preview, and download MIDI files. AMP enables **nanoMIDI** and **BitMidi** on a fresh install. If you see **No MIDI sources enabled**, connect a catalog in [Settings → MIDI Sources](#settings-midi-sources). If a source **needs attention**, select that message to [check its health](#source-health).

### Compare matching results

When two catalogs offer the same verified MIDI, AMP groups them on one card. The [highest-priority catalog](#source-priority) appears first.

1. Select the card or its source badge to open **Details** on the right.
2. Click the **two arrows** beside the download button. Watch the source name and artwork change at the top of **Details**.
3. Compare the credits before saving. In the demo the same file has two different arranger credits. Click the arrows again to switch back.

<details open>
<summary><strong>Watch · Compare versions of a song</strong></summary>

![Switch catalogs on a song card to compare the artwork and credits in the Details panel.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/discover.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#discover)

</details>

<a name='discover-search'/>

### Browse, search, and filter

- **Browse** combines enabled catalogs. Use the magnifying glass to search catalogs that support search.
- **Newest first** is the default. The sort menu orders the results already loaded. Choose **Title** or, when the catalog supplies the data, sort by date, likes, views, or downloads.
- **Recents** lists recent previews. AMP caches public previews locally. Previews from sources that use accounts stay in memory.

<details>
<summary><strong>Watch · Search and sort songs</strong></summary>

![Use a keyword to find songs in a catalog. Sort the results by title or another available field.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/search-catalog.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#search-catalog)

</details>

<a name='discover-details'/>

### Inspect details and filter by creator

Select an **Artist**, **Arranger**, or **Uploader** in **Details** to see more of their work when the catalog supports search. Click **×** on the filter to return to all results. To close **Details**, select the same card again or click the sidebar toggle.

<details>
<summary><strong>Watch · Find more songs by the same artist</strong></summary>

![Use the artist’s name in Details to filter a catalog, then clear the filter to browse all results.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/creator.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#creator)

</details>

<a name='discover-preview'/>

### Preview before downloading

Click **Play Preview** on a card. While the preview is playing, the bottom seek bar follows it. Use the small play/pause button attached to the main **Play** button to pause or resume the preview. The large button controls the loaded library song.

### Download and save to your library

Click the **download arrow** (**Add to library**). AMP saves the MIDI and imports it into **All Songs**. A checkmark means the song has been added.

- Check [MIDI Library Folder](#settings-locations-midi) to see where AMP saves downloads and artwork. [Song Details](#settings-song-details) controls automatic credits and cover art.
- If the filename already exists, **Keep both (add a number)** preserves the existing file. **Cancel** stops the download. **Overwrite**, when available, replaces the existing file.

<details>
<summary><strong>Watch · Preview and save a song</strong></summary>

![Listen to a catalog preview, skip to a passage and save the song to your library.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/preview.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#preview)

</details>

Want to publish or connect your own catalog add-on? Follow the **[AMP Discovery Source Template](https://github.com/Jed556/amp-source-template)** guide on GitHub.

<a name='song-list'/>

## Song List and Playlists

Open **All Songs** to see your library. Use the magnifying glass to search by title, artist, or album. Spaces, hyphens, and underscores match each other, so searching for `Moon Light` also finds `Moon-Light` and `Moon_Light`. This works in playlists and the [Queue](#queue) too.

<details>
<summary><strong>Watch · Search a playlist</strong></summary>

![Filter a playlist by song title without changing which songs it contains.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/library-search.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#library-search)

</details>

### Create and fill a playlist

1. Click **New playlist** beside the library search box.
2. Name the playlist, choose a color and icon, then click **Create**.
3. Return to the song list. Hover over a song and open **… → Add to playlist**. Pick the destination, then open it to check the song is there.

Use **Add to Liked Songs** to mark a favorite. Removing a song from a playlist leaves it in the library. Removing it from the library leaves the original file on disk.

<details>
<summary><strong>Watch · Create a playlist</strong></summary>

![Give a playlist a name, banner color and icon so it’s easy to spot in your library.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/new-playlist.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#new-playlist)

</details>

<details>
<summary><strong>Watch · Add a song to a playlist</strong></summary>

![Use a song’s menu to add it to an existing playlist.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/playlist-add.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#playlist-add)

</details>

### Change the order

Choose **Title**, **Artist**, **Duration**, or **Date Added** to sort the current list. To drag songs into your own order, choose **Custom order** and clear the search first.

**Date Added** starts with the file’s last modified date when you first import it. Rescans and edits keep that date.

<details>
<summary><strong>Watch · Sort a playlist or use a custom order</strong></summary>

![Sort by song title or return to Custom order to arrange songs by dragging.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/sort-library.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#sort-library)

</details>

<a name='song-details'/>

### Edit a song’s details and cover

1. Open **… → Edit details** on a song. In **Edit Song Metadata**, change the title, artist, or album.
2. Click the cover to preview a PNG, JPEG, WebP, or GIF. To remove the current cover, click its trash button.
3. Select **Save Changes**. AMP copies new artwork into `Album Art`. When you remove a cover, it recycles the saved copy if no other song uses it.

<details>
<summary><strong>Watch · Change a song’s cover</strong></summary>

![Replace the artwork for a library song across games and instruments.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/cover.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#cover)

</details>

**Saved Globally** means the title, artist, album, and cover follow this song across games and instruments. **Last edited by** records changes to those fields. **File source** identifies the catalog that supplied a download. Matching a local file to a catalog for its details leaves the file source blank.

**Playback settings** have a separate scope. **Save Changes** applies the arrangement to the selected instrument. Use the arrow beside it to apply the arrangement to every instrument in the selected game or to all games. Other songs keep their own settings.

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

<details>
<summary><strong>Watch · Set a song’s key and transpose mode</strong></summary>

![Adjust the song’s pitch in Studio and choose how to handle notes outside the instrument’s range.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/tune-key.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#tune-key)

</details>

<a name='tuning-bpm'/>

### BPM Adjustments

A song's BPM override changes playback tempo relative to its detected native BPM. Reset the override to return to the MIDI file's tempo. The **Speed** multiplier applies on top of this adjustment.

<a name='tuning-speed'/>

### Speed Multiplier

Use **Speed** in the bottom control panel or song settings to slow down or speed up playback. Slowing a song can make dense passages easier to inspect and easier for a game to register.

<details>
<summary><strong>Watch · Set tempo and playback speed</strong></summary>

![Change the tempo in beats per minute or use a multiplier to adjust playback independently.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/tune-speed.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#tune-speed)

</details>

<a name='tuning-merge'/>

### Merge Notes

**Merge Notes** joins overlapping or closely separated notes of the same pitch within the same MIDI track and channel. **Tolerance** sets the maximum gap between them. The first attack and the latest release are kept, so repeated attacks may become one longer note.

Try this with repeated or fragmented notes, then compare the result in-game. It changes playback preparation without rewriting your MIDI file.

<a name='tuning-hold'/>

### Hold Notes and Tap Threshold

With **Hold Notes** off, notes use short key presses controlled by **Settings > Player > Keypress Delay**. With it on, notes longer than **Tap threshold** are held for their MIDI duration; notes at or below the threshold still use short presses. Classification takes playback speed into account.

A threshold around **400–460 ms** is a suggested starting point. Adjust it for the game and arrangement: each game's instruments respond differently to held keys.

<details>
<summary><strong>Watch · Adjust tap and merge timing for a song</strong></summary>

![Decide when AMP holds a note and how closely repeated notes must fall to merge.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/tune-notes.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#tune-notes)

</details>

<a name='tuning-reset'/>

### Reset to Defaults

In the song editor, **Reset Defaults** restores the values you opened the dialog with and refreshes the base key. AMP rescans when **Auto Detect Base Key** is enabled and clears the key offsets when it is disabled. Review the result and select **Save Changes** to keep it. **Cancel** closes the dialog without saving your draft.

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

Open **Tracks** with a song loaded. Start with the melody and add one part at a time. You can change the selection during playback.

* Use the **switch** beside a track to include or exclude it. A dimmed row means that part is muted.
* Expand a track with its arrow to inspect its time and pitch range. Use **Show/hide empty tracks** to reveal tracks that have no notes. Hiding them keeps the track numbers intact.
* Use the **volume slider** to balance the synthesized parts. Setting it to zero also disables the track. Raising it above zero enables the track again. Game key presses have no volume setting.

<details>
<summary><strong>Watch · Mute and restore tracks</strong></summary>

![Control which parts of a song play without removing their notes.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/tracks.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#tracks)

</details>

<details>
<summary><strong>Watch · Compare track ranges</strong></summary>

![See when each part plays and how high or low its notes go.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/track-details.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#track-details)

</details>

<details>
<summary><strong>Watch · Show or hide empty tracks</strong></summary>

![Include tracks with no playable notes when reviewing a file, or hide them for a shorter list.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/empty-tracks.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#empty-tracks)

</details>

<a name='studio'/>

## Studio View

Open a song and select **Studio** to inspect its notes on a piano roll.

* In the **Tracks** panel, click a track name to bring its notes to the front. Use the speaker to mute it or **S** to solo it. Click **S** again to leave solo.
* Scrub the timeline to jump to a passage. Unlock the playhead to look around, then lock it again to follow playback.
* Use the display selector to compare output adaptation, transposition, and note durations. Open **Song Settings** to adjust the arrangement.

<details>
<summary><strong>Watch · Isolate a track in Studio</strong></summary>

![Use Solo to hear a single part and see its notes on the piano roll.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/studio.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#studio)

</details>

<details>
<summary><strong>Watch · Zoom and fit the piano roll</strong></summary>

![Adjust the timeline and note height to examine a passage or fit the song’s pitch range on screen.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/studio-zoom.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#studio-zoom)

</details>

| To change the view | Shortcut |
| --- | --- |
| Stretch or compress the timeline | **Ctrl + mouse wheel** |
| Reset horizontal zoom | **Ctrl + 0** |
| Change the height of the keys | **Alt + mouse wheel** |
| Fit and center the notes | **Alt + 0** |

Switching songs resets the timeline to 80 pixels per second and fits the unmuted notes vertically. Pausing, resuming, and seeking keep your zoom. To hide glow and particles, turn on [Reduce Piano Roll Effects](#settings-customization).

<a name='studio-markers'/>

### Key Changes

Position the playhead, choose a **Key Offset** below the piano roll, and select **Add**. Select a marker and choose **Set** to change it. Use `[` and `]` to jump between markers, or open **Markers** to see the list.

**Scan Keys** reads key signatures embedded in the file. Turn on **Follow key markers** to use the changes during playback. The Studio header shows the active pitch setting.

Markers and song settings are saved with the song. They do not modify the source MIDI file.

<details>
<summary><strong>Watch · Add a key change at the playhead</strong></summary>

![Place a marker where the key should change, then move between markers to review each section.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/add-marker.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#add-marker)

</details>

<details>
<summary><strong>Watch · Navigate key change markers</strong></summary>

![Use the Markers list to jump to a different section or select a key change for editing.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/markers.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#markers)

</details>

<a name='sheet'/>

## Piano Sheet

**Piano Sheet** generates text notation for the loaded song's enabled tracks using the selected instrument and keyboard layout.

* **Delimiter** controls spacing. Each `·` stands for a sixteenth note before shortening.
* Brackets group keys played together. For example, press **Q**, **E**, and **T** together for `[QET]`.
* **Bars** and **Beats** set line length. Increase **Shorten every** to condense runs of timing marks. **Reset defaults** restores the sheet format.

<details>
<summary><strong>Watch · Adjust sheet spacing and line length</strong></summary>

![Make the sheet more compact by shortening runs of timing marks and changing the number of bars per line.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/sheet-format.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#sheet-format)

</details>

Choose the keyboard **Layout** you use in the game, then open **Legend**. It maps the printed keys to notes and explains modifiers such as Shift and Ctrl.

<details>
<summary><strong>Watch · Read the piano sheet legend</strong></summary>

![Look up symbols, modifier keys and the notes assigned to each key in the current layout.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/sheet-legend.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#sheet-legend)

</details>

The sheet highlights active keys in green during playback. Turn on **Follow active row** to keep the playing line in view. Use **Fit sheet to width** to fit the notation to the window, or adjust the zoom with the minus and plus buttons.

Click **Copy sheet** to put the generated text on the clipboard. Look for **Copied!** before pasting.

<details>
<summary><strong>Watch · Zoom, fit and copy a sheet</strong></summary>

![Set a comfortable text size, control whether the sheet follows playback and copy the generated text.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/sheet-tools.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#sheet-tools)

</details>

<a name='listen'/>

## Use Listen Mode

Turn on the **headphones** in the bottom bar before pressing **Play** to hear the synthesizer locally. Check that the icon is highlighted in your accent color. When you turn it off, AMP can send keys to the selected game. Pause first if you only want to inspect the controls.

<details>
<summary><strong>Watch · Switch between Listen Mode and game output</strong></summary>

![Check the headphones before you play. Listen Mode uses the local synthesizer, and game output sends notes to the selected game.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/listen.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#listen)

</details>

Choose the sound under **Settings → Audio Synthesizer**.

* **Game Preview** adapts pitches to the selected instrument. **Play In-Game Durations** also applies Hold Notes, Tap threshold, and Keypress Delay; turning it off keeps MIDI note durations.
* **Full Chromatic** plays original MIDI pitches for comparison with the adapted arrangement.

Both modes use the configured SoundFonts. See [Audio and SoundFonts](#settings-audio) for changing sounds and fallback priority. A SoundFont preview does not reproduce a game's audio engine exactly, and chord-pad or guitar-wheel arrangements apply to game key/mouse output.

<a name='queue'/>

## Use the Queue

Add songs from the library to the **Queue** for continuous playback. In the Queue view, you can play entries, edit their song settings, remove selected songs, or clear the queue. Queue removal leaves the library entries and MIDI files available.

Choose **Play Next** on a song to put it next in line, or **Add to Queue** to append it. Use the magnifying glass to filter the queue. Clear the filter before dragging rows into a new order.

<details>
<summary><strong>Watch · Search the queue</strong></summary>

![Find a queued song by title without rearranging the playback order.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/queue-filter.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#queue-filter)

</details>

<details>
<summary><strong>Watch · Use a queued song’s menu</strong></summary>

![Set a song to play next or open it in Studio to inspect its notes.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/queue-menu.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#queue-menu)

</details>

Turn on **Autoplay** to keep playing when the queue runs out. Upcoming automatic picks appear below the **Autoplay** divider. Turn **Loop** off to use Autoplay. **Settings → Player → Do not repeat played songs** keeps Autoplay from picking songs already played in this session.

<a name='controls'/>

## Control Panel

The bottom bar stays with you as you change pages. The loaded song and artwork are on the left, playback and queue controls are in the middle, and pedal, pitch, speed, and volume controls are on the right.

[Play and seek](#controls-transport) · [Queue order](#controls-order) · [Listen Mode](#listen) · [Pedals](#controls-pedals) · [Pitch](#controls-key) · [Speed](#controls-speed) · [Volume](#controls-volume)

<a name='controls-transport'/>

### Play, seek and change songs

1. Load a song. Turn on the **headphones** for a [local preview](#listen).
2. Click the large **Play** button. Click it again to **Pause** without losing your place.
3. Drag the seek bar or click a point on it. The elapsed time on the left tells you where playback will resume.

While a [Discover preview](#discover-preview) is playing, the seek bar follows the preview. Pause it with the small button attached to **Play** to use the bar for your loaded song again.

<details open>
<summary><strong>Watch · Play, pause and seek</strong></summary>

![Use the playback controls and timeline to start a song, pause or jump to another passage.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/transport.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#transport)

</details>

**Next** advances through the queue. If more than three seconds have elapsed, **Previous** restarts the current song. Click **Previous** again near the beginning to go back to the preceding song.

<details>
<summary><strong>Watch · Move between queued songs</strong></summary>

![Use Next and Previous to move through the queue. The title and artwork identify the current song.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/next-track.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#next-track)

</details>

<a name='controls-order'/>

### Autoplay, Shuffle and Loop

| Button | What to expect |
| --- | --- |
| **Autoplay** | Keeps music playing after the queue ends. Look below the **Autoplay** divider in [Queue](#queue) for upcoming picks. |
| **Shuffle** | Changes the playback order. Add another song or enable Autoplay if Shuffle is unavailable. |
| **Loop** | Click once to repeat the queue, again to repeat one song, and a third time to turn looping off. |

If **Autoplay** is dimmed, cycle **Loop** back to **Off**. AMP remembers whether you had Autoplay enabled.

<details>
<summary><strong>Watch · Autoplay, Shuffle and Loop</strong></summary>

![Choose how AMP orders songs, repeats them and continues when the queue ends.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/order.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#order)

</details>

<a name='controls-pedals'/>

### Pedals

Hover over **Pedals** to check soft, sostenuto, and sustain activity. Click the button to disable or allow pedal events. A greyed-out button means the selected instrument lacks pedal support. To change what each pedal sends, open [Pedal Bindings](#play-pedal-bindings).

<details>
<summary><strong>Watch · Control pedal output</strong></summary>

![Check pedal activity and choose whether playback includes pedal events.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/pedal-output.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#pedal-output)

</details>

<a name='controls-key'/>

### Key Offset and Transpose

Open the **note name** beside the pedals to shift the song in semitones. From **C3**, selecting **−7** moves down to **F2**. Return the offset to **0** to remove the manual shift. See [Key Offsets](#tuning-key-offsets) for base key correction.

<details>
<summary><strong>Watch · Shift the key of a song</strong></summary>

![Move all notes up or down by a number of semitones from the playback bar.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/offset.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#offset)

</details>

Open the **transpose mode** beside Speed to choose how AMP handles notes outside the instrument’s range. Choose **Ignore** to skip them or **Smart** to adapt them. [Transposition](#tuning-transpose) also explains **Up** and **Down**.

<details>
<summary><strong>Watch · Handle out-of-range notes</strong></summary>

![Choose how AMP handles pitches beyond the range of your instrument.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/transpose.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#transpose)

</details>

<a name='controls-speed'/>

### Speed

Select the **1×** multiplier to change playback speed. Choose **0.5×** to play at half speed or **0.6×** to speed it up slightly. Return to **1×** to play at the song’s set tempo. To change that tempo, use [BPM in Song Settings](#tuning-bpm).

<details>
<summary><strong>Watch · Adjust playback speed</strong></summary>

![Slow down a dense passage or speed up a song with the multiplier on the playback bar.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/speed.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#speed)

</details>

<a name='controls-volume'/>

### Master Volume

Drag the slider or roll the mouse wheel over it. The slider snaps to **100%** and permits a boost up to **200%**. Click the speaker to mute or restore the previous level. In a narrow window, click the volume button first to open the slider and mute control.

Master Volume changes synthesized audio. Use the game’s own audio controls for in-game sound.

<details>
<summary><strong>Watch · Adjust or mute the volume</strong></summary>

![Set the volume for local playback and mute the synthesizer without losing your volume setting.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/volume.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#volume)

</details>

Supported operating-system media controls and the tray menu also provide playback actions while the app is minimized.

<a name='play'/>

# Getting Ready to Play

<a name='play-game'/>

### Selecting Game

Select the game icon near the bottom of the left sidebar, or open **Instrument** and click the game icon above the keyboard. Choose the game you intend to use. Before sending keys, open its instrument screen and match the instrument, layout, and mode.

<details>
<summary><strong>Watch · Choose a game and instrument</strong></summary>

![Select the game you’re playing and the instrument you want AMP to control. The keyboard shows the matching layout.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/games.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#games)

</details>

<a name='play-instrument'/>

### Selecting Instrument

Open **Instrument** and choose an instrument for the selected game. Use **In-game** or **Piano** to inspect the layout where available.

For **Blue Protocol: Star Resonance**, choose the piano level that matches your unlocks. **Lv1** has 24 notes on a single page. **Lv2** uses **F2** and **F3**. **Lv3** and **Lv4** use **F1**, **F2**, and **F3**. Select a page to check its keys. AMP switches pages during playback. The same key can play different notes on different pages, so check the matching row in the [[piano key maps|Support#game-bpsr]].

<details>
<summary><strong>Watch · Switch between instrument ranges</strong></summary>

![On instruments with multiple pages, check which notes each page maps to the same keys.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/key-pages.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#key-pages)

</details>

<a name='play-keyboard-layout'/>

### Keyboard Layout

Choose the layout that matches your in-game bindings. This is a good first thing to check if the notes sound wrong! Available layouts depend on the instrument. Check the displayed keys before playing, especially when the game uses Shift or Ctrl modifiers or a regional keyboard layout.

For custom game, instrument, and keyboard configuration, see [[Getting Started|Getting-Started]].

<details>
<summary><strong>Watch · Choose a keyboard layout</strong></summary>

![Match AMP’s key labels to the physical keyboard you use with the game.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/layouts.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#layouts)

</details>

<a name='play-pedal-bindings'/>

### Pedal Bindings

On instruments that support pedals, AMP can map **Sustain / Damper** (CC 64), **Sostenuto** (CC 66), and **Soft / Una Corda** (CC 67) to individual game keys.

1. In **Instrument**, choose the game, instrument, and keyboard layout.
2. Click the gear next to **Pedals**. Select the pencil beside the pedal and press its in-game key. The assigned key appears beside the pedal.
3. Check the saved key in the row. **Clear** removes it. **Reset** restores the bundled pedal bindings for this layout.

Every instrument using that layout shares the bindings. Use the [pedal button on the bottom bar](#controls-pedals) to turn pedal events on or off.

<details>
<summary><strong>Watch · Assign a pedal key</strong></summary>

![Map a MIDI pedal to the key your game uses for that pedal.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/pedal-bindings.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#pedal-bindings)

</details>

<a name='play-chords'/>

### Chord Pads Mode (Pad-Only Chords)

Pause playback, then choose your instrument in **Instrument**.

* For **Genshin Impact → Ukulele** or **Lingering Euphonia**, switch **Mode** to **Chords**. The pads use `q w e r t y u`. Switch back to **Keyboard** for individual notes.
* For **Petit Planet → Melody Mini Guitar**, the only mode is **Chords**. The pads use `a s d f j k l`.

Both sets follow the chord order **C, Dm, Em, F, G, Am, G7**. See [[Chord Pads|Support#chord-pads]] for each binding.

1. Open the matching chord pads in your game. In AMP, click a pad or press its displayed key to preview the chord.
2. Adjust **Strum tolerance** if the notes in a chord start slightly apart.
3. Turn off **Listen Mode** and press **Play**.

AMP plays the matching pad when the notes form a supported chord. Otherwise it uses the sounding notes, bass, and neighboring beats to choose the closest available chord.

Try **Q → R → T → Q** on the Ukulele for **C → F → G → C**. Watch the piano strip under the pads to see which notes each chord uses.

<details>
<summary><strong>Watch · Preview chords with chord pads</strong></summary>

![Switch a supported instrument to Chords and see which notes each pad plays on the piano strip.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/pads.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#pads)

</details>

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

<details>
<summary><strong>Watch · Preview chords and strum directions</strong></summary>

![Explore the chord wheel and hear how the order of the strings changes with each strum direction.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/chords.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#chords)

</details>

<details>
<summary><strong>Watch · Explore frets and open strings</strong></summary>

![Select a fret on the guitar wheel, preview individual strings and use Open to hear unfretted notes.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/frets.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#frets)

</details>

<details>
<summary><strong>Watch · Keep Mixed mode in sync with the game</strong></summary>

![Tell AMP which guitar wheel is active in the game so it can switch between chords and frets during playback.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/mixed.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#mixed)

</details>

<details>
<summary><strong>Watch · Choose a guitar tone</strong></summary>

![Set the tone you want to hear and tell AMP which tone is already active in the game.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/timbre.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#timbre)

</details>

<a name='play-guitar-board'/>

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

For the first chord on page one of the NTE guitar, switch to **Guitar** view and hold **6**, **5**, and **4** together. The **String / fret** readout shows **3**, **0**, **0** on the first three strings. A zero means an open string. Hover over a fret to see its note name.

<details>
<summary><strong>Watch · Read the guitar fretboard</strong></summary>

![See the notes, strings and fret positions that make up a chord.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/fretboard.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#fretboard)

</details>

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

<details>
<summary><strong>Watch · Group notes into a strum</strong></summary>

![Use Strum tolerance to control how close together notes must start to count as one strum.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/strum-window.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#strum-window)

</details>

<a name='play-schedule'/>

### Schedule a Playback

Open **Schedule** in the Instrument footer and enter a local time in 24-hour format. **Start Timer** captures the action at the time you arm it:

* If a song is playing, the timer will **pause** playback.
* If playback is paused, the timer will **play** the loaded song or available queue. A playable song is required.

A time that has already passed is scheduled for the next day. The countdown continues when you navigate to another page, and **Cancel** cancels it. Leave the app running; the timer is a session timer and is not restored after exit. Game output still requires the usual platform permissions and game-focus conditions.

<details>
<summary><strong>Watch · Schedule playback</strong></summary>

![Set a local start time for playback and cancel a pending timer if your plans change.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/timer.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#timer)

</details>

<a name='play-midi-input'/>

### MIDI Device Input

Connect a MIDI keyboard or controller and choose it from **MIDI Input** in the Instrument footer. Selecting a device starts input automatically. **Refresh Devices** rescans ports and retries the selected available device; selecting **None** disconnects it. The selected device is remembered and available selections are started when the app initializes.

<details>
<summary><strong>Watch · Connect a MIDI input device</strong></summary>

![Choose a MIDI keyboard, check that AMP receives its notes and disconnect it when you’re finished.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/input.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#input)

</details>

* In **Listen Mode**, the controller plays the SoundFont synthesizer. Full Chromatic uses original pitches; Game Preview uses the selected instrument's exact playable pitches.
* With Listen Mode off, it sends the selected instrument's mapped game keys. Live input uses exact pitches rather than the song's key offsets, markers, or Smart transpose.
* **Hold Notes** uses MIDI Note Off to end live holds. With Hold Notes off, live notes use Keypress Delay. The tap threshold does not apply to live input because future note lengths are unknown.
* Velocity and sustain, sostenuto, and soft pedals are supported. Program changes, pitch bend, aftertouch, other controllers, and SysEx are ignored.
* You can play along with a backing song. Navigating, minimizing, or hiding the app in the tray keeps an active input session running. Disconnecting a device, Panic, or exiting releases its notes.

> [!NOTE]
> The demo uses a simulated Stage Piano in Listen Mode. Check the highlighted keys with your own controller before sending input to a game.

On Windows, macOS, and Linux X11, keep the selected game in the foreground for game output. macOS may request Accessibility access. Wayland uses the desktop's keyboard-sharing portal: approve it when requested, keep the intended game focused, and return to AMP or end the desktop session to suspend output. See [[FAQ General|FAQ-General]] for platform troubleshooting.

<a name='play-play'/>

### Let's Play!

Open the matching instrument in the game. Check the layout, turn off **Listen Mode**, and press **Play**. On Wayland, approve keyboard access if prompted and switch to your game within 30 seconds. See [[Platform requirements|Getting-Started#platforms]] and the [Control Panel](#controls) for help.

<a name='settings'/>

# Settings

Choose a section from **Quick Navigation** on the left. The sections below follow the same order as the app.

| Find a setting | Jump to the controls |
| --- | --- |
| Playback | [Player](#settings-player) · [Audio Synthesizer](#settings-audio) · [Hotkeys](#settings-hotkeys) |
| Imports | [New Song Defaults](#settings-defaults) · [MIDI Sources](#settings-midi-sources) |
| Appearance | [Style & Appearance](#settings-customization) · [Theme](#settings-theme) · [Eyedropper](#settings-eyedropper) |
| App and files | [System](#settings-system) · [Updates](#settings-updates) · [Locations](#settings-locations) · [Storage](#settings-folder-data) |
| Privacy | [Crash Reporting & Analytics](#settings-reporting) |

<details>
<summary><strong>Watch · Find a setting with Quick Navigation</strong></summary>

![Jump directly to a section in Settings using the list on the left.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/navigation.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#navigation)

</details>

<a name='settings-player'/>

## Player

Use **Player** for settings that apply across songs. Change a single arrangement in [Studio → Song Settings](#tuning).

<a name='settings-auto-listen'/>

### Auto Enable Listen Mode

Enable this to preview songs locally when the selected game is not running. Check the headphones button before playing to confirm the active output mode.

<a name='settings-auto-correct-threshold'/>

### Auto Correct Threshold

This controls which instruments receive pitch auto-correction with **Smart** transpose. Instruments at or below the selected key count use the base-key pitch anchor; **Off** disables this correction. See [Key Offsets](#tuning-key-offsets).

<details>
<summary><strong>Watch · Set the pitch correction threshold</strong></summary>

![Choose which instrument layouts get automatic pitch correction when Smart transpose is active.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/threshold.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#threshold)

</details>

<a name='settings-keypress-method'/>

### Keypress Method

The native app uses the platform's keyboard simulation backend. Windows SendInput, macOS input permissions, X11, and Wayland portal requirements differ; the earlier Windows keypress-method selector is not present in the current Settings page. See [[FAQ General|FAQ-General]] for the relevant platform setup.

<a name='settings-keyup'/>

### Key-up Events and Overlaps

**Enable Key-up** controls release events for short presses. **Keypress Delay** sets the delay between press and release. Held song notes follow Hold Notes and the tap threshold as described [above](#tuning-hold).

<details>
<summary><strong>Watch · Adjust key release timing</strong></summary>

![Choose whether AMP sends key releases for short presses and set the delay before release.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/key-delay.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#key-delay)

</details>

Under **Overlap Behavior**, watch the silent previews to compare what happens when another note needs the same key.

* **Keep held** ignores new presses until the original note releases.
* **Release and re-press** sends a fresh press for each overlap and holds the key until all overlapping notes end. This is the default. **Re-press gap** appears with this option and starts at **20 ms**. Increase the gap if the game misses repeated attacks.

<details>
<summary><strong>Watch · Handle overlapping notes</strong></summary>

![Compare a continuous hold with separate presses and adjust the gap between repeated notes.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/overlap.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#overlap)

</details>

<a name='settings-audio'/>

## Audio and SoundFonts

In **Settings → Audio Synthesizer**, choose how [Listen Mode](#listen) plays the arrangement. **Game Preview (Adapted)** follows the instrument’s range. **Full Chromatic (Raw)** lets you compare the original pitches. **Play In-Game Durations** is available in Game Preview.

<details>
<summary><strong>Watch · Compare Game Preview and Full Chromatic</strong></summary>

![Hear the original MIDI pitches or preview how the selected instrument handles the notes and their duration.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/synthesis.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#synthesis)

</details>

**Master Volume** also appears in the [bottom bar](#controls-volume). Enable **Volume Normalization** to balance the level of synthesized playback.

<details>
<summary><strong>Watch · Balance and mute synthesized audio</strong></summary>

![Use normalization to even out volume and Master Volume to mute or restore local audio.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/normalization.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#normalization)

</details>

### Choose a SoundFont

The bundled SoundFonts are **GeneralUser GS** and **Roland GM**. Use **Add** to register a custom `.sf2` from its existing location. Keep that source file available; AMP references its original path. Removing a custom SoundFont unregisters it without deleting the source.

With **Automatic gap filling** disabled, select one SoundFont. With it enabled, drag the SoundFonts into priority order so later fonts fill missing instruments or notes. Missing or deleted files are reflected in the available list.

<details>
<summary><strong>Watch · Set SoundFont priority</strong></summary>

![Choose one SoundFont or combine several so lower-priority fonts can supply missing sounds.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/soundfonts.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#soundfonts)

</details>

<a name='settings-hotkeys'/>

## Hotkeys

Turn on **Enable hotkeys**. Select the pencil beside an action and press the key combination you want. Press **Esc** during recording to keep the previous binding. On Wayland, check which shortcuts the desktop approved. See [[Platform requirements|Getting-Started#platforms]].

You can reassign **Play / Pause**, the next and previous song controls, the speed controls, and **Panic**. Keep **Panic** easy to reach. It stops output and releases held notes and keys.

<details>
<summary><strong>Watch · Assign a playback shortcut</strong></summary>

![Record a key combination for a playback action or cancel an edit to keep the existing shortcut.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/hotkeys.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#hotkeys)

</details>

Under **Stop Playback on Mouse Click**, choose **Left Click**, **Right Click**, or **Any Click**. Choose **Disabled** if normal mouse clicks are stopping songs unexpectedly.

<details>
<summary><strong>Watch · Stop playback with a mouse click</strong></summary>

![Choose which mouse buttons can stop playback or disable the shortcut.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/stop-click.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#stop-click)

</details>

<a name='settings-defaults'/>

## New Song Defaults

Choose the starting key offsets, transpose mode, playback speed, marker preference, Hold Notes, and Merge Notes for new imports. Edit existing songs individually to change their saved playback settings.

<details>
<summary><strong>Watch · Set default note timing</strong></summary>

![Choose how new songs handle short taps, sustained notes and repeated pitches.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/defaults.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#defaults)

</details>

<a name='settings-auto-detect-base-key'/>
<a name='settings-auto-detect-default-key'/>

### Auto Detect Base Key

Enable **Auto Detect Base Key** to identify the base key when importing a song or resetting its settings. You can override the result in the [song editor](#tuning-key-offsets).

Use **Key Change Markers** to choose whether new songs follow recorded key changes. See [Key Changes](#studio-markers) to edit them in Studio.

<details>
<summary><strong>Watch · Set key preferences for new songs</strong></summary>

![Choose whether AMP detects a song’s base key and follows key change markers on import.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/default-key.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#default-key)

</details>

<a name='settings-song-details'/>

### Song Details

Both options under **Settings → New Song Defaults → Song Details** start enabled.

* **Fetch missing song details from MIDI sources** uses matching Discover entries. AMP checks enabled sources in [priority order](#source-priority) for each field. One catalog can supply the title while another fills in the artist, album, or cover.
* **Resolve title and artist from filenames** reads new files in `Title - Artist` format. For example, `Moonlight Etude - Clara Vance.mid` supplies a title and an artist when the catalog lacks those details.

[Your edits](#song-details) take priority, including a cover you deliberately removed. Changing the source order can improve automatic matches without replacing those edits.

<details>
<summary><strong>Watch · Choose where song details come from</strong></summary>

![Let AMP look up song information in catalogs, read it from filenames or use both sources for new imports.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/metadata.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#metadata)

</details>

<a name='settings-midi-sources'/>

## MIDI Sources

Open **Settings → MIDI Sources** to manage the catalogs used by [Discover](#discover). New installations start with **nanoMIDI** and **BitMidi** enabled. AMP remembers disconnected or removed sources across launches. **Reset All Defaults** and **Clear Data** restore the default sources.

### Add an official preset or custom add-on

* To restore a missing official preset, open **Default sources** and select it. The menu appears when a preset is available to add.
* For a custom add-on, paste its public HTTPS address in **Source manifest URL** and click **+**. A bare origin such as `https://example.com` checks `/manifest.json`. You can also paste the full manifest URL.
* Use the **plug** to disconnect or reconnect a catalog. Disconnecting keeps its place in the list. The **trash** button removes the entry.

<details>
<summary><strong>Watch · Add a catalog from Default sources</strong></summary>

![Find official catalogs that are missing from your source list and add them to Discover.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/presets.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#presets)

</details>

<a name='source-priority'/>

### Change source priority

Drag the handle beside a source’s number to move it up or down. For keyboard control, focus the handle and press **↑** or **↓**. Rank **01** gets first choice for matching files in Discover. The same order applies to [automatic song details](#settings-song-details).

<details>
<summary><strong>Watch · Set catalog priority</strong></summary>

![Change which source AMP checks first when multiple catalogs have a match.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/priority.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#priority)

</details>

<a name='source-health'/>

### Check health and finish verification

1. Click the **heart** beside the plug on a source that offers health checks. You can check a disconnected source without reconnecting it.
2. Compare **Response time** with **Upstream** and open **Full response** for more detail. A source can respond even when the catalog behind it is unavailable. An **HTTP 5xx** badge indicates a server error. Try another source or check again later.
3. If BitMidi or another supported source requests Cloudflare verification, complete the check in the window AMP opens, or choose **Verify in Auto MIDI Player** from Health. Closing that window cancels the check.

<details>
<summary><strong>Watch · Check catalog health</strong></summary>

![Compare the add-on’s response time with the catalog’s to see where a delay might occur.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/health.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#health)

</details>

<a name='source-account'/>

### Manage a source account

If an add-on supports sign-in, select the **account** icon beside the trash button. Choose **Sign in on website** when offered, or enter the session cookie the source issued for AMP and select **Verify and save**. AMP stores the session in your operating system’s credential store. Reopen the account dialog to check its status or select **Remove saved sign-in**.

Keep session cookies private. Leave them out of screenshots, logs, and bug reports.

> [!CAUTION]
> **Source trust and network rules:** Only add Custom MIDI sources from hosts you trust. AMP accepts public HTTPS URLs only—manifest and endpoint URLs cannot use HTTP, local/private IP addresses, embedded credentials, URL fragments, or HTTP redirects, and custom sources are locked to their manifest origin. Downloaded MIDI and image bytes are validated before playback, display, or import.

Only add-ons marked as **Official** are made and maintained by Jed556; all other sources are independently operated by their respective owners. Direct copyright, DMCA, or takedown requests to the respective add-on owner — see [[MIDI Source Add-ons & DMCA|Disclaimer#addons-dmca]] for details.

To create and host your own Discovery add-on, use the **[AMP Discovery Source Template](https://github.com/Jed556/amp-source-template)**.

<a name='settings-customization'/>

## Style & Appearance

[Theme](#settings-theme) · [Language](#settings-language) · [Accent](#settings-accent) · [HEX, RGB and HSL](#settings-color-values) · [Eyedropper](#settings-eyedropper) · [Motion](#settings-motion)

<a name='settings-theme'/>

### Theme Mode

Open **Theme Mode** and choose **Light** or **Dark**. Choose the system option to follow your desktop instead. In the Windows demo it appears as **Follow Windows System**.

<details>
<summary><strong>Watch · Choose a theme</strong></summary>

![Use a light or dark appearance, or let AMP follow your system theme.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/theme.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#theme)

</details>

<a name='settings-language'/>

### Language

Choose **English (US)** or **简体中文** under **Language**. The labels change immediately. To switch back, reopen the same menu beside **Theme Mode**.

<details>
<summary><strong>Watch · Change the display language</strong></summary>

![Choose the language for menus, labels and settings, and switch back at any time.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/language.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#language)

</details>

<a name='settings-accent'/>

### Pick a custom accent

Click a preset swatch for a quick change. To make your own color, open the **gear** beside the rainbow swatch. Drag the hue slider, select a shade in the square and click **Apply**. If you later use a preset, select the rainbow swatch to reuse your saved color.

<details>
<summary><strong>Watch · Create a custom accent color</strong></summary>

![Mix a color for buttons, highlights and playback progress, then save it for reuse.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/accent.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#accent)

</details>

<a name='settings-color-values'/>

### Enter an exact color

In the custom color picker, choose **HEX**, **RGB**, or **HSL**. Enter a value, check the preview, and click **Apply**. Switch formats to see the same color expressed in different values.

<details>
<summary><strong>Watch · Set an exact accent color</strong></summary>

![Enter a color value and switch between HEX, RGB and HSL to see the same color in different formats.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/exact-color.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#exact-color)

</details>

<a name='settings-eyedropper'/>

### Pick a color from the screen

1. Under **Accent Color**, open the **gear** beside the rainbow swatch.
2. Click the **eyedropper** at the end of the hue slider. The dialog hides so you can reach the screen underneath.
3. Move the pointer until the preview shows the color you want. Click to sample it or press **Esc** to cancel.
4. When the picker returns, check the new value and click **Apply**.

<details open>
<summary><strong>Watch · Pick a color from the screen</strong></summary>

![Use the eyedropper to sample a color from anywhere on screen and apply it as AMP’s accent.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/eyedropper.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#eyedropper)

</details>

<a name='settings-motion'/>

### Adjust motion

* **Animation Speed** changes the timing of popups and transitions. Choose **Off (Instant)** to switch them off.
* Turn off **Smooth Scrolling** for immediate scrolling through lists and Settings.
* Turn on **Reduce Piano Roll Effects** to hide particles and note glow in Studio.

<details>
<summary><strong>Watch · Adjust animations and scrolling</strong></summary>

![Control how quickly the interface moves, simplify piano roll effects and choose how lists scroll.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/motion.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#motion)

</details>

<a name='settings-system'/>

## System and Tray

Check **System** for the operating system, architecture, and availability of audio, keyboard output, media controls, and the tray. **Minimize to System Tray** and **Close to System Tray** work independently when the tray is available. To keep AMP running after you close its window, enable **Close to System Tray**.

<details>
<summary><strong>Watch · Control system tray behavior</strong></summary>

![Choose separately what happens when you minimize the player or close its window.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/tray.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#tray)

</details>

Use the tray menu for **Play/Pause**, **Next**, **Show Window**, and **Exit**. Choose **Exit** to quit completely. Launching AMP again brings the existing instance forward.

<a name='settings-updates'/>

## Updates

Select **Check for updates** for a manual check. Turn on **Auto-check** to choose a **Check Frequency**. Enable **Auto-download** separately to fetch updates in the background. **Beta Updates** includes prerelease builds. Review the update dialog before installing.

<details>
<summary><strong>Watch · Schedule update checks</strong></summary>

![Set how often AMP checks for updates and decide whether to download them automatically.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/updates.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#updates)

</details>

<a name='settings-locations'/>

## Locations

<a name='settings-locations-game'/>

### Game Locations

Set an installation or executable location for a supported game when needed by its profile. Running-game detection also uses the profile's process and window rules; a location does not remove those matching requirements.

<details>
<summary><strong>Watch · Set a game’s location</strong></summary>

![Point AMP to the executable for a supported game on your computer.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/game-folders.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#game-folders)

</details>

The configuration controls let you open the app's game and keyboard-layout folders, reload configurations, or reset bundled configurations. Back up custom configuration changes before resetting them.

<a name='settings-locations-midi'/>

### MIDI Library Folder

Choose the root folder for your MIDI collection. Scan it on demand or enable automatic scanning so the library reflects file additions, renames, and removals. Use **File Issues** when files are missing or a removed library entry needs attention.

Enable **Save Discovery downloads to the MIDI library folder** to store songs downloaded from **Discover** directly in this folder (with cover art saved in an `Album Art` subfolder). When disabled or when no folder is chosen, downloads go to the `MIDIs` and `Album Art` folders inside app data instead.

<details>
<summary><strong>Watch · Choose library and download folders</strong></summary>

![Set a music folder, scan it for new songs and choose where Discover saves downloads.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/folders.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#folders)

</details>

<a name='settings-folder-data'/>

## Storage

Check the usage bar to see which data takes up space. Choose an interval under **Auto-clean cache** and a limit under **Max cache size**. These controls manage temporary Discover data. Your saved songs and covers stay in place.

<details>
<summary><strong>Watch · Manage the Discover cache</strong></summary>

![Set a cleanup schedule and storage limit for temporary files without removing saved songs.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/storage.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#storage)

</details>

### Back up your app data

The application data folder contains AMP’s database, settings, game and layout configurations, and logs.

| Platform | Data folder |
| --- | --- |
| Windows | `%LOCALAPPDATA%\Jed556\AutoMIDIPlayer` |
| macOS | `~/Library/Application Support/Jed556/AutoMIDIPlayer` |
| Linux | `$XDG_DATA_HOME/Jed556/AutoMIDIPlayer`, or `~/.local/share/Jed556/AutoMIDIPlayer` when unset |

When backing up AMP, include your music files, custom configurations, and artwork along with these files.

| File | Contents |
| --- | --- |
| `settings.json` | Preferences, hotkeys, playback defaults, audio, MIDI sources, and reporting choices |
| `state.json` | Last page, scroll positions, selected game and instrument, playback position, and setup history |
| `AutoMidiPlayer.db` | Library, custom song order, song settings, playlists, and queue positions |
| `configuration.json` | Review history for bundled configuration updates |
| `telemetry.json` | Local reporting timestamps and identifiers |
| `legacy-migration.json` | Result and completion time of the legacy setup step |

After an upgrade, AMP moves older preferences and session data automatically. If the move stops, leave recovery files in place and restart AMP.

### Choose the right reset

| Action | What changes |
| --- | --- |
| **Clear Cache** | Recycles temporary Discover data. Downloaded songs and saved `Album Art` stay in place. **Auto-clean cache** can do this periodically. |
| **Reset All Defaults** | Resets preferences, including MIDI sources. Keeps the library and current session. |
| **Clear Data** | Clears library records, song settings, playlists, queue, session, preferences, custom configurations, and Discover cache. Returns to setup. |

> [!WARNING]
> Back up your library and custom mappings before **Clear Data**. AMP keeps downloaded MIDI files, original music files outside app storage, installed SoundFonts, logs, legacy archives, and WebView cache. Reimporting the music files alone won’t restore playlists or song settings.

<a name='settings-diagnostics'/>
<a name='settings-reporting'/>

## Crash Reporting & Analytics

Review **Settings → Crash Reporting & Analytics** before choosing what to share. Opting in sends crash and usage reports that can include system details, song titles, artists, games, and instruments. If you opt out, AMP sends Sentry your choice and a separate random installation ID after setup and every 30 days while active to count installations.

<details>
<summary><strong>Watch · Review crash and usage reporting</strong></summary>

![Check what AMP shares, change your reporting choice and see which installation data is still sent.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/privacy.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#privacy)

</details>

<!-- Hidden walkthroughs. Publish Alerts, Debug and Check Icons on Pages and add image links for the three GIFs before removing this comment wrapper.
<a name='settings-alerts'/>

## Alerts

Open **Alerts** to find **MidiShow account warning**. Enable it to request warnings about download limits on that service. Hover over the setting for a description. Changing this preference does not change your account limits.

<details>
<summary><strong>Watch · Manage account warnings</strong></summary>

`alerts.gif` — Choose whether AMP shows a reminder about account limits.

</details>

<a name='settings-debug'/>

## Debug

In **Debug**, unlock the controls to set log verbosity, log played notes, open or clear logs, and run diagnostics. Review logs for personal information before attaching them to a public issue.

<details>
<summary><strong>Watch · Adjust logging in Debug</strong></summary>

`debug.gif` — Unlock diagnostic settings and choose which messages appear in the log.

</details>

Choose **Check Icons** to open the icon inspector. Filter to **Animated**, select an icon, and click its large preview to replay the animation. Use **Back to Settings** to leave the inspector.

<details>
<summary><strong>Watch · Preview animated icons</strong></summary>

`icons.gif` — Filter the icon gallery and preview an animation.

</details>
-->

<a name='about'/>

## About Page

Use the **About & Licenses** button in the title bar to check the version, read release notes, find the wiki, report an issue, or review licenses and credits. External links open in your default browser.

When reporting a problem, include the app version, platform, selected game/instrument/layout, reproduction steps, and a small MIDI example when relevant. State whether the issue occurs in Listen Mode, game output, or live MIDI input.

<details>
<summary><strong>Watch · View license details</strong></summary>

![Find the app version and read license terms from the About page.](https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/gifs/about.gif)

[Step through this demo](https://jed556.github.io/AutoMidiPlayer/#about)

</details>

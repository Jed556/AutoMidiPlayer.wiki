## Contents
1. <a href="#pipeline">Playback Pipeline</a>
1. <a href="#key-offset">Key Offset Flow</a>
1. <a href="#base-vs-key">Base Key Offset vs Key Offset</a>
1. <a href="#auto-key-detection">Auto-key Detection</a>
1. <a href="#auto-correct">Auto-correct Pitch (Smart only)</a>
1. <a href="#transpose">Transpose Flow (Ignore / Up / Down / Smart)</a>
1. <a href="#keypress-backends">Keypress Backends (Windows APIs)</a>
1. <a href="#advanced-file-handling">Advanced File Handling Scenarios</a>
1. <a href="#discovery-architecture">Online MIDI & Discovery Architecture</a>
1. <a href="#safety">Playback Safety and Focus</a>

<a name='pipeline'/>

# Playback Pipeline

At a high level:

1. Song is loaded and MIDI tracks are parsed.
2. Track filters and song settings are applied.
3. For every note event, key offset and transpose are applied.
4. Converted note is mapped to a key for the selected instrument/layout.
5. Playback emits keyboard events at runtime.
6. UI transport and queue state are updated continuously.

Under the hood, note conversion happens in this order:

```csharp
private int ApplyNoteSettings(string instrumentId, int noteId)
{
    var instrumentKeyCount = Keyboard.GetNotes(instrumentId).Count;
    var threshold = Settings.AutoCorrectThreshold;

    noteId += instrumentKeyCount <= threshold
        ? SongSettings.GetEffectiveKeyOffset(Queue.OpenedFile?.Song)
        : SongSettings.KeyOffset;
    return Settings.TransposeNotes && SongSettings.Transpose is not null
        ? KeyboardPlayer.TransposeNote(instrumentId, ref noteId, SongSettings.Transpose.Value.Key)
        : noteId;
}
```

<a name='key-offset'/>

# Key Offsets

<a name='key-offset-flow'/>

## Key Offset Flow

When a MIDI note comes in, the player first applies the **effective key offset**.

```csharp
public static int GetEffectiveKeyOffset(int keyOffset, int? baseKeyOffset)
{
    if (baseKeyOffset is null)
        return Math.Clamp(keyOffset, MinKeyOffset, MaxKeyOffset);

    return Math.Clamp(baseKeyOffset.Value + keyOffset, MinKeyOffset, MaxKeyOffset);
}
```

After that, the app tries to map the final note to a real key for the selected game + instrument.

<a name='key-offset-vs'/>

## Base Key Offset vs Key Offset

This is the most important part to avoid confusion:

1. **Base Key Offset** (`Song.BaseKey`)
    This is the detected or assigned song key center (root reference).

2. **Key Offset** (`Song.Key`)
   This is your per-song adjustment value.

3. **Effective Key Offset**
   This is what playback actually uses:
    `Effective = BaseKey + KeyOffset` (when `BaseKey` exists).

If `BaseKey` is `null` (legacy songs), `KeyOffset` behaves as an absolute value.

Example:

* `BaseKey = +2 (D3)`
* `KeyOffset = -1`
* `EffectiveKeyOffset = +1 (C#3)`

For new songs, auto-detect usually sets `BaseKey`, and `KeyOffset` starts at `0`.

Quick note:

* In normal playback, the app uses `EffectiveKeyOffset` only when Smart transpose is selected and auto-correct is active; otherwise it uses `KeyOffset` only.
* Listen mode uses the same conversion pipeline, but can optionally play unplayable notes when transpose is set to Ignore.

<a name='auto-key-detection'/>

## Auto-key Detection

When **Auto Detect Base Key** is enabled, newly added songs can automatically get a detected song base key.

Flow summary:

1. Try MIDI key signature first.
2. If missing, fall back to pitch-class profile analysis.
3. Normalize detected tonic around C3-style signed offsets.
4. Store result in `Song.BaseKey` and reset `Song.Key` to `0` (relative mode).

Core detection flow:

```csharp
private static bool TryDetectSongKeyOffset(Melanchall.DryWetMidi.Core.MidiFile midi, out int keyOffset)
{
    if (TryDetectFromKeySignature(midi, out keyOffset))
        return true;

    return TryDetectFromPitchClassProfile(midi, out keyOffset);
}
```

Apply to newly loaded songs:

```csharp
if (!ShouldAutoDetectSongKey(song))
    return;

if (!TryDetectSongKeyOffset(loadedFile.Midi, out var detectedKey))
    return;

song.BaseKey = detectedKey;
song.Key = 0;
```

Why this matters: `BaseKey` becomes the song's center, and `KeyOffset` stays as your relative adjustment on top.
Auto-correct uses this `BaseKey` as a pitch anchor for limited-range instruments when Smart transpose is selected.

<a name='auto-correct'/>

# Auto-correct Pitch (Smart only)

Auto-correction is a Smart transpose feature. It only runs when the song's transpose mode is set to **Smart**.
It uses the detected `BaseKey` as a pitch anchor for instruments before Smart chooses playable notes.

Auto-correct turns on when:

1. Transpose mode is **Smart**.
2. The instrument has <= the Auto Correct Threshold key count.
3. The song has a non-zero `BaseKey` (detected or manually set).

When active, note conversion applies the **effective** key offset (`BaseKey + KeyOffset`).
When Smart is not selected, auto-correct is off and only the **relative** `KeyOffset` is applied.

Why use the detected key for small instruments:

* Small-range instruments (15-22 keys) can only play a narrow slice of a song.
* If that slice is centered on C3 (no `BaseKey`), the whole song can sound sharp/flat.
* Using the detected `BaseKey` recenters the slice, so Smart transpose keeps the melody closer to the intended pitch.

Auto Correct Threshold:

* Lives in **Settings > Player**.
* Only applies when transpose mode is **Smart**.
* Default is **22 keys**, so 15/21/22-key instruments are corrected while wide-range instruments (36/61/88) are not.

<a name='transpose'/>

# Transposition (Ignore / Up / Down / Smart)

<a name='transpose-ignore'/>

## Ignore
No transposition is applied. Out-of-range handling depends on playback settings.

<a name='transpose-up-down'/>

## Up / Down
If a note is out of instrument range, it is first octave-folded toward the playable range.
If it is still not a playable note, it moves semitone-by-semitone in the selected direction until it matches.

```csharp
while (true)
{
    if (noteSet.Contains(noteId))
        return noteId;

    if (noteId < minNote)
        noteId += 12;
    else if (noteId > maxNote)
        noteId -= 12;
    else
        noteId = direction switch
        {
            Transpose.Up => ++noteId,
            Transpose.Down => --noteId,
            _ => noteId
        };
}
```

<a name='transpose-smart'/>

## Smart
Smart mode tries to keep the musical feel better by choosing a note that is both playable and musically close.

When Smart is selected, auto-correct can apply for limited-range instruments so the detected `BaseKey` is applied
before scale selection.

Yes, Smart mode internally evaluates multiple scale modes:

```csharp
private static readonly int[][] SmartModes =
[
    [0, 2, 4, 5, 7, 9, 11], // ionian (major)
    [0, 2, 3, 5, 7, 9, 10], // dorian
    [0, 1, 3, 5, 7, 8, 10], // phrygian
    [0, 2, 4, 6, 7, 9, 11], // lydian
    [0, 2, 4, 5, 7, 9, 10], // mixolydian
    [0, 2, 3, 5, 7, 8, 10], // aeolian (minor)
    [0, 1, 3, 5, 6, 8, 10]  // locrian
];
```

> [!IMPORTANT]
> These are not user-selectable modes in the UI.
> Smart mode automatically tests tonic + mode combinations and picks the best fit from note context.

Selection step (simplified):

```csharp
for (var tonic = 0; tonic < 12; tonic++)
{
    for (var modeIndex = 0; modeIndex < SmartModes.Length; modeIndex++)
    {
        var score = 0.0;
        foreach (var interval in SmartModes[modeIndex])
            score += histogram[(tonic + interval) % 12];

        if (score > bestScore)
        {
            bestScore = score;
            bestTonic = tonic;
            bestMode = modeIndex;
        }
    }
}
```

High-level flow from `KeyboardPlayer.SmartTransposeNote(...)`:

```csharp
private static int SmartTransposeNote(IList<int> notes, HashSet<int> noteSet, int originalNote)
{
    if (noteSet.Contains(originalNote))
        return originalNote;

    var targetNote = FoldNoteIntoRangeByOctaves(originalNote, minNote, maxNote);

    var (tonic, modeIndex) = DetectBestScale(notes, targetNote);
    var scalePitchClasses = BuildScalePitchClassSet(tonic, modeIndex);

    var scaleCandidates = notes.Where(note => scalePitchClasses.Contains(Mod12(note))).ToList();
    var candidates = scaleCandidates.Count > 0 ? scaleCandidates : notes.ToList();

    var best = candidates[0];
    var bestScore = double.PositiveInfinity;

    foreach (var candidate in candidates)
    {
        var targetDistance = Math.Abs(candidate - targetNote);
        var octaveDistance = Math.Abs((candidate / 12) - (targetNote / 12));
        var score = targetDistance + (octaveDistance * 0.15);

        if (score < bestScore)
        {
            bestScore = score;
            best = candidate;
        }
    }

    return best;
}
```

Why this feels more natural than simple up/down transposition:

1. It first octave-folds extreme notes into the playable range.
2. It estimates a best-fit scale/mode from current playable notes.
3. It prefers notes inside that scale before falling back to all notes.
4. It scores by pitch distance, with a small octave penalty to preserve contour.

This helps avoid flattening dense passages into the very top or bottom playable notes.

<a name='keypress-backends'/>

# Keypress Backends (Windows APIs)

The app provides two keypress backends from **Settings > Player**:

1. **Direct Input (SendInput)** *(Default & Recommended)*
   Uses the Win32 `SendInput` API via P/Invoke. It generates low-level hardware keyboard events (`INPUT` structures with `KEYBDINPUT`) containing virtual key codes and hardware scan codes. This is the fastest, lowest-latency path and works seamlessly with games using DirectInput or Raw Input.
2. **Window Message (PostMessage)**
   Sends Win32 `WM_KEYDOWN` and `WM_KEYUP` messages directly to the target window handle (`PostMessage(hWnd, ...)`). This bypasses the global Windows keyboard focus requirement and is useful for games that run in background/borderless windows or block global simulated hardware keystrokes.

Practical note:

* `Direct Input (SendInput)` should always be your first choice for games.
* `Window Message (PostMessage)` is useful if your target game does not respond to injected global keystrokes.

<a name='advanced-file-handling'/>

# Advanced File Handling Scenarios

This section documents the current advanced behavior for auto-scan, exclusions, duplicates, missing files, and realtime dialog refresh.

## Scenario Matrix

| Scenario | Trigger / Action | Result |
|---|---|---|
| New MIDI added in watched folder | Watcher gets a `Created` event (or user runs a manual scan) | App imports the file if it is not excluded and not already in the library by hash/path. |
| MIDI deleted from watched folder | Watcher gets a `Deleted` event, then debounced scan runs | Song moves to Missing, is removed from active lists/queue, and duplicate or bad-file entries for that path are removed. |
| MIDI renamed to non-MIDI extension | Watcher `Renamed` handler checks old and new path, then scans | Works like a delete for the old MIDI path; Missing/error lists are updated. |
| Non-MIDI renamed to MIDI | Watcher `Renamed` event triggers scan | File becomes a new MIDI import option, if it passes exclusion and duplicate/hash checks. |
| Configured MIDI folder renamed away (root folder name changed) | Parent-folder watcher sees rename/delete of the watched folder path, then debounced scan runs | Even if the configured path is temporarily missing, app still updates state, so songs from that folder move to Missing and are removed from active lists/queue. |
| Configured MIDI folder renamed back to original path | Parent-folder watcher sees folder create/rename-back and sets up child watcher again | Auto-scan restores songs from disk (including same-hash Missing restore) with no manual refresh needed. |
| Folder delete/rename under watched root | Watcher path filter allows directory events even if path no longer exists | Scan marks all songs in that folder subtree as Missing. |
| Burst of file changes | Many watcher events happen in a short time | Debounce cancels older scans and runs only the newest scan. |
| Manual song deletion from Song List (file still exists in MIDI folder) | User deletes song from library UI | File path is added to auto-import exclusion list (for files inside configured MIDI folder), song is removed from DB/lists, file stays on disk. |
| Excluded file appears in "Removed but still in MIDI folder" | File exists on disk and is excluded | Appears in File Issues under "Removed but still in MIDI folder". |
| Restore excluded file | User clicks Restore in File Issues | Exclusion is removed, file is imported back (if it still exists), and related Missing/duplicate entries are cleaned up. |
| Delete excluded file from disk | User clicks Delete in File Issues and confirms | File is deleted from disk (if possible), exclusion is removed, and related Missing/duplicate/bad entries are refreshed. |
| Missing song reappears at new path with same hash | Scan/import finds a hash match in Missing list | App restores the same song record with new path/hash, updates DB row, and removes it from Missing list. |
| Duplicate discovered by file hash | New file hash matches an already imported track | Duplicate is tracked in duplicate conflict list instead of importing a second active song row. |
| Duplicate dialog stays open while files change externally | File Issues dialog is open | Live timer refresh updates duplicate/Missing/removed sections while open, so stale data is reduced. |
| Duplicate alternative file deleted while dialog is open | External delete removes one duplicate file path | Deleted duplicate entry is removed on refresh, so invalid choices no longer show. |
| User selected duplicate entry but selected file no longer exists before apply | Dialog closes and duplicate apply runs | App falls back to the best available duplicate option in that group when possible. |
| Current/original duplicate file is removed, alternatives still exist | Scan/dialog refresh runs fallback | App picks the best remaining option using filename similarity and keeps other alternatives in duplicate list. |
| Current/original duplicate file removed and no alternatives remain | Scan/dialog refresh runs fallback | Duplicate group is removed; if original path was tracked in library, normal Missing flow applies. |
| Remove one Missing entry from dialog | User clicks remove on one Missing row | DB rows with that path are removed safely, and the Missing UI entry is cleared. |
| Remove one Bad MIDI entry from dialog | User clicks remove on one Bad MIDI row | Matching DB rows by path are removed and the Bad/Missing UI entries for that path are cleared. |
| Remove All file errors | User clicks "Remove All" in File Issues | Missing and Bad rows are removed from DB by path and both lists are cleared in UI. |

## Duplicate Fallback Rule

When fallback is needed, the app chooses the candidate with the best filename similarity to the original path:

1. Shared prefix length (higher is better)
2. Shared filename token count (higher is better)
3. Contains boost when one name contains the other
4. Shorter filename-length difference as tie-breaker
5. Alphabetical path order as final tie-breaker

This is why fallback usually feels like "choose the closest file name".


<a name='discovery-architecture'/>

# Online MIDI & Discovery Architecture

The Discovery subsystem allows the app to act as an integrated browser, preview engine, and downloader for remote MIDI repositories without requiring external web browsers or file managers.

```
┌────────────────────────────────────────────────────────┐
│                   Discover View UI                     │
│    (Search, Filter, Sort, Pagination, Account Drawer)  │
└───────────────────────────┬────────────────────────────┘
                            │
              ┌─────────────┴─────────────┐
              ▼                           ▼
    ┌──────────────────┐        ┌──────────────────┐
    │ NanoMidiProvider │        │ MidiShowProvider │
    └─────────┬────────┘        └─────────┬────────┘
              │                           │
              │                 ┌─────────┴─────────┐
              │                 ▼                   ▼
              │        ┌─────────────────┐ ┌─────────────────┐
              │        │ MidiShowAccount │ │ MidiShowAccount │
              │        │      Pool       │ │      Store      │
              │        └────────┬────────┘ └─────────────────┘
              │                 │ (Failover / Quotas)
              ▼                 ▼
    ┌──────────────────────────────────────────────┐
    │           Multi-Tier Caching Layer           │
    │ (NanoMidiCache, JSON disk cache, Thumbnails) │
    └──────────────────────┬───────────────────────┘
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
    ┌──────────────────┐        ┌──────────────────┐
    │ In-App Synth     │        │ Library Import   │
    │ Preview Player   │        │ & DB Sync        │
    └──────────────────┘        └──────────────────┘
```

## Provider Abstraction (`IOnlineMidiProvider`)
The core provider interface unifies disparate remote MIDI repositories under a shared contract:
* `FetchPageAsync(page, query, ct)`: Paginated queries with debounced search terms.
* `GetDetailsAsync(item, ct)`: Fetches per-track breakdowns, duration, BPM, and channel maps.
* `DownloadMidiAsync(item, ct)`: Retrieves the raw MIDI byte stream and track titles.
* Capability flags like `RequiresAccount` and `SupportsTags` let the UI dynamically adjust filter controls and account drawers per provider.

## Account Management & Rotation (`MidiShowAccountPool`)
For providers that enforce download quotas or anti-scraping risk controls (like MidiShow):
1. **State Machine**: Each account tracks a lifecycle state (`Idle`, `SigningIn`, `Active`, `Limited`, `RiskControlled`, `AuthFailed`, `NotActivated`).
2. **Graceful Failover**: If an active account receives a quota limit (HTTP 403 / points depleted) or a risk-control verification challenge, `MidiShowAccountPool` immediately marks it in a cooldown state and seamlessly rotates the pending download to the next eligible account.
3. **Encrypted Storage**: Credentials and session cookies are serialized and protected via `ProtectedData.Protect` (Windows DPAPI) bound to `DataProtectionScope.CurrentUser`. Plaintext passwords or session cookies are never written to disk unencrypted.

## Audio Synthesizer Preview Pipeline
Before adding a song to the local library:
* When the user clicks **Preview**, the app requests the preview stream and loads it into `MidiPreviewPlayerViewModel`.
* A lightweight software MIDI synthesizer plays the track through system audio output completely decoupled from the game input pipeline.
* Transport controls (Play/Pause, Seekbar, Duration) synchronize directly with the visual card state.

## Caching and Rate Limit Protection
* High-frequency browsing and search operations query the local `NanoMidiCache` and response caches to avoid hitting third-party rate limits.
* Image thumbnails are cached on disk and loaded asynchronously into virtualized cards.
* An automatic cache cleaner enforces the user's `Max Cache Size` setting in Settings.

## Track Preservation & DB Import
When a track is imported via "Add to Songs":
1. Downloaded bytes are parsed using `DryWetMidi`.
2. Extracted track chunk names (`SequenceTrackNameEvent`) are preserved.
3. The song is persisted into the SQLite database.
4. Auto-detect routines run if `Auto Detect Base Key` is enabled, calculating the initial pitch anchor.


<a name='safety'/>

# Playback Safety and Focus

Playback behavior is designed to avoid uncontrolled input:

* Playback is scoped to intended usage context.
* Switching away from target context can stop playback.
* Listen mode and testing workflows allow pre-checking songs before use.

See [[How To Use|How-To-Use]] and [[FAQ : General|FAQ-General]] for more guidance.

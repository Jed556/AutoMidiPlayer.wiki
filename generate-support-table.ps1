[CmdletBinding()]
param(
    [string]$DefaultsRoot = (Join-Path $PSScriptRoot '../AutoMidiPlayer/src-tauri/resources/defaults'),
    [string]$OutputPath = (Join-Path $PSScriptRoot 'Support.md')
)

$ErrorActionPreference = 'Stop'
$DefaultsRoot = (Resolve-Path -LiteralPath $DefaultsRoot).Path
$gamesRoot = Join-Path $DefaultsRoot 'Games'
$layoutsRoot = Join-Path $DefaultsRoot 'KeyboardLayouts'

function ConvertTo-Html([object]$Value) {
    [System.Net.WebUtility]::HtmlEncode([string]$Value)
}

function Convert-MidiToName([int]$Pitch) {
    $names = @('C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B')
    "$($names[$Pitch % 12])$([math]::Floor($Pitch / 12) - 1)"
}

function Get-Cells([object]$Values) {
    foreach ($value in $Values) {
        if ($null -eq $value) { continue }
        if ($value -is [array]) { Get-Cells -Values $value }
        else { $value }
    }
}

$layouts = @{}
$layoutFiles = @(Get-ChildItem -LiteralPath $layoutsRoot -File -Filter '*.json' | Sort-Object Name)
foreach ($file in $layoutFiles) {
    $layout = Get-Content -LiteralPath $file.FullName -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable
    if ($layouts.ContainsKey($layout.id)) { throw "Duplicate layout ID: $($layout.id)" }
    $layouts[$layout.id] = $layout
}

$games = @(foreach ($folder in Get-ChildItem -LiteralPath $gamesRoot -Directory) {
        $game = Get-Content -LiteralPath (Join-Path $folder.FullName 'game.json') -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable
        $instruments = @(Get-ChildItem -LiteralPath (Join-Path $folder.FullName 'Instruments') -File -Recurse -Filter '*.json' |
            ForEach-Object { Get-Content -LiteralPath $_.FullName -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable } |
            Sort-Object { $_.name })
        $anchor = 'game-' + ($game.id.ToLowerInvariant() -replace '[^\p{L}\p{N}]+', '-').Trim('-')
        [pscustomobject]@{ Name = $game.displayName; Anchor = $anchor; Instruments = $instruments }
    }) | Sort-Object Name

$gameLinks = foreach ($game in $games) { "[$($game.Name)](#$($game.Anchor))" }
$usedLayouts = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$chordPadRows = [System.Collections.Generic.List[string]]::new()
$wheelSections = [System.Collections.Generic.List[string]]::new()
$lines = [System.Collections.Generic.List[string]]::new()
$lines.AddRange([string[]]@(
        '# Supported Games, Instruments, and Keyboard Layouts',
        '',
        'Looking for the right instrument or bindings? These tables come from AMP''s bundled JSON files under `src-tauri/resources/defaults/`. Your own edited configurations can differ.',
        '',
        'See [[Getting Started|Getting-Started#platforms]] for platform requirements. Testing varies by game, operating system, and MIDI device.',
        '',
        ($gameLinks -join ' · '),
        '',
        '## Reading the Key Maps',
        '',
        '- Each key pairs with the note in the same position. Notes follow the configuration''s row order, which may run from high octaves to low ones.',
        '- Uppercase letters and shifted symbols use **Shift**. For example, `Q` means Shift+Q and `!` means Shift+1.',
        '- A prefix such as `^a` means **Ctrl+A**. A lone `^` is the caret key, **Shift+6**.',
        '- For a paged instrument, read the row for the active page. The playable key count covers all pages. A blank slot on the instrument has no key in the table.',
        '- See [[Instrument setup|How-to-Use#play-instrument]] for page switching. [Chord pads](#chord-pads), [guitar wheels](#guitar-wheels), and [pedal bindings](#pedal-bindings) have separate tables below.',
        '- Some Sky instrument names include **𝄐** (Fermata) to indicate extended hold-note support.',
        '',
        '## Bundled Instruments',
        '',
        '<table>',
        '<thead><tr><th>Game</th><th>Instrument</th><th>Playable Keys</th><th>Layout / Page</th><th>Key Map</th><th>Notes</th></tr></thead>',
        '<tbody>'
    ))

function Get-InstrumentKeyboardLayouts([hashtable]$Instrument) {
    if ($Instrument.ContainsKey('keyboardLayouts')) { return @($Instrument.keyboardLayouts) }
    if ($Instrument.ContainsKey('supportedLayouts')) { return @($Instrument.supportedLayouts) }
    return @()
}

function Get-InstrumentChords([hashtable]$Instrument) {
    if ($Instrument.ContainsKey('chords') -and $Instrument.chords) { return @($Instrument.chords) }
    if ($Instrument.ContainsKey('chordPads') -and $Instrument.chordPads) { return @($Instrument.chordPads) }
    return @()
}

function Get-InstrumentRowCount([hashtable]$Instrument) {
    $count = @(Get-InstrumentKeyboardLayouts $Instrument).Count
    return [math]::Max(1, $count) * [math]::Max(1, $Instrument.pages.Count)
}

function Get-PageBindings([object[]]$Rows, [hashtable]$Layout) {
    # Matrix layouts pair cells by coordinates. Flat layouts advance only on a note.
    if ($Layout.keys[0] -isnot [array] -or $Rows[0] -isnot [array]) {
        return Get-Cells $Layout.keys
    }
    for ($row = 0; $row -lt $Rows.Count; $row++) {
        for ($column = 0; $column -lt $Rows[$row].Count; $column++) {
            if ($null -eq $Rows[$row][$column]) { continue }
            $key = $Layout.keys[$row][$column]
            if ([string]::IsNullOrWhiteSpace($key)) {
                throw "Missing key at row $row, column $column in $($Layout.id)"
            }
            $key
        }
    }
}

foreach ($game in $games) {
    $gameRowCount = 0
    foreach ($instrument in $game.Instruments) { $gameRowCount += Get-InstrumentRowCount $instrument }
    $firstGameRow = $true
    foreach ($instrument in $game.Instruments) {
        $supported = @(Get-InstrumentKeyboardLayouts $instrument)
        $pages = @($instrument.pages)
        if (!$instrument.pages.Count) {
            $pages = @(@{ keys = $instrument['keys'] ?? $instrument.notes })
        }
        $rowCount = Get-InstrumentRowCount $instrument
        $pitchCount = @($pages | ForEach-Object { Get-Cells $_.keys }).Count
        if (!$pitchCount) { throw "No pitches for $($game.Name) / $($instrument.name)" }
        if (!$supported.Count -and !$instrument.chordLayouts.Count) { throw "No layouts for $($game.Name) / $($instrument.name)" }
        $firstInstrumentRow = $true
        foreach ($page in $pages) {
            $pitches = @(Get-Cells $page.keys)
            $firstPageRow = $true
            foreach ($layoutId in ($supported.Count ? $supported : @(''))) {
                $lines.Add('<tr>')
                if ($firstGameRow) {
                    $lines.Add("<td rowspan=`"$gameRowCount`" valign=`"top`"><a name=`"$($game.Anchor)`"></a><strong>$(ConvertTo-Html $game.Name)</strong></td>")
                    $firstGameRow = $false
                }
                if ($firstInstrumentRow) {
                    $lines.Add("<td rowspan=`"$rowCount`">$(ConvertTo-Html $instrument.name)</td>")
                    $count = $supported.Count ? $pitchCount : 'Chords only'
                    $lines.Add("<td rowspan=`"$rowCount`">$count</td>")
                    $firstInstrumentRow = $false
                }
                if (!$supported.Count) {
                    $lines.Add('<td colspan="3">See <a href="#chord-pads">Chord Pads</a> below.</td>')
                    $lines.Add('</tr>')
                    continue
                }
                if (!$layouts.ContainsKey($layoutId)) { throw "Missing layout '$layoutId' for $($instrument.name)" }
                $layout = $layouts[$layoutId]
                $bindings = @(Get-PageBindings $page.keys $layout)
                if ($bindings.Count -ne $pitches.Count) {
                    throw "Key/pitch count mismatch for $($instrument.name) / ${layoutId}: $($bindings.Count) keys, $($pitches.Count) notes"
                }
                [void]$usedLayouts.Add($layoutId)
                $name = $page.name ? "$($layout.name) · $($page.name)" : $layout.name
                $lines.Add("<td>$(ConvertTo-Html $name)</td>")
                $lines.Add("<td>$(ConvertTo-Html ($bindings -join ' '))</td>")
                if ($firstPageRow) {
                    $noteNames = @($pitches | ForEach-Object { Convert-MidiToName $_ })
                    $lines.Add("<td rowspan=`"$($supported.Count)`">$(ConvertTo-Html ($noteNames -join ' '))</td>")
                    $firstPageRow = $false
                }
                $lines.Add('</tr>')
            }
        }

        $chords = @(Get-InstrumentChords $instrument)
        $chordMode = if ($instrument.ContainsKey('chordMode') -and $instrument.chordMode) { [string]$instrument.chordMode } else { 'pads' }
        $chordLayouts = if ($instrument.ContainsKey('chordLayouts') -and $instrument.chordLayouts) { @($instrument.chordLayouts) } else { $supported }
        $fretLayouts = if ($instrument.ContainsKey('fretLayouts') -and $instrument.fretLayouts) { @($instrument.fretLayouts) } else { @() }

        foreach ($layoutId in $chordLayouts) {
            if (!$layouts.ContainsKey($layoutId)) { throw "Missing chord layout '$layoutId' for $($instrument.name)" }
            [void]$usedLayouts.Add($layoutId)
            $layout = $layouts[$layoutId]
            if ($chordMode -eq 'pads' -and $chords.Count -and $layout.chordKeys.Count) {
                $pairs = for ($index = 0; $index -lt [math]::Min($chords.Count, $layout.chordKeys.Count); $index++) {
                    "$($chords[$index].name) = ``$($layout.chordKeys[$index])``"
                }
                $chordPadRows.Add("| $($game.Name) | $($instrument.name) | $($layout.name) | $($pairs -join '; ') |")
            }
            elseif ($chordMode -eq 'wheel' -and $chords.Count -and $layout.chordWheel) {
                $wheel = $layout.chordWheel
                $slotsPerPage = [math]::Max(1, @($wheel.positions).Count)
                $pageKeys = if ($wheel.pageKeys.Count -ge 2) { "``$($wheel.pageKeys[0].ToUpper())`` / ``$($wheel.pageKeys[1].ToUpper())``" } else { '-' }
                $timbreKey = if ($wheel.timbreKey) { ", timbre key ``$($wheel.timbreKey.ToUpper())``" } else { '' }
                $strumBindings = if ($wheel.strumButtons) { ", strum up/down ``$($wheel.strumButtons.up)`` / ``$($wheel.strumButtons.down)``" } else { '' }
                $wheelSections.Add("### $($game.Name) - $($instrument.name)")
                $wheelSections.Add('')
                $wheelSections.Add("- **Chord layout:** $($layout.name) (``$layoutId``) - $($chords.Count) chords across $($wheel.pageCount) pages ($slotsPerPage per page), page keys $pageKeys$timbreKey$strumBindings.")
                if ($fretLayouts.Count) {
                    foreach ($fretId in $fretLayouts) {
                        if (!$layouts.ContainsKey($fretId)) { throw "Missing fret layout '$fretId' for $($instrument.name)" }
                        [void]$usedLayouts.Add($fretId)
                        $fretLayout = $layouts[$fretId]
                        $fb = $fretLayout.fretboard
                        $tuningNames = @($instrument.guitar.tuning | ForEach-Object { Convert-MidiToName $_ })
                        $stringPairs = for ($s = 0; $s -lt [math]::Min($tuningNames.Count, @($fb.stringKeys).Count); $s++) {
                            "String $($s + 1) ($($tuningNames[$s])) = ``$($fb.stringKeys[$s])``"
                        }
                        $modeKeyLabel = if ($fb.modeKey) { "``$($fb.modeKey.ToUpper())``" } elseif ($wheel.modeKey) { "``$($wheel.modeKey.ToUpper())``" } else { '-' }
                        $fretTimbreKey = if ($fb.timbreKey) { ", timbre key ``$($fb.timbreKey.ToUpper())``" } elseif ($wheel.timbreKey) { ", timbre key ``$($wheel.timbreKey.ToUpper())``" } else { '' }
                        $fretCount = if ($instrument.guitar.fretCount) { $instrument.guitar.fretCount } else { 24 }
                        $wheelSections.Add("- **Fret layout:** $($fretLayout.name) (``$fretId``) - frets 1–$fretCount (4 pages) + Open (page 5), mode key $modeKeyLabel$fretTimbreKey, string keys: $($stringPairs -join '; ').")
                    }
                }
                $wheelSections.Add('')
                $wheelSections.Add('| Page | Chords (clockwise from top) |')
                $wheelSections.Add('|---|---|')
                for ($p = 0; $p -lt $wheel.pageCount; $p++) {
                    $start = $p * $slotsPerPage
                    if ($start -ge $chords.Count) { break }
                    $slice = @($chords[$start..([math]::Min($chords.Count - 1, $start + $slotsPerPage - 1))] | ForEach-Object { $_.name })
                    $wheelSections.Add("| $($p + 1) | $($slice -join ', ') |")
                }
                $wheelSections.Add('')
            }
        }
    }
}
$lines.AddRange([string[]]@('</tbody>', '</table>', '', '<a name="chord-pads"></a>', '', '## Chord Pads (Pad-Only Chords Mode)', '',
        'In **Instrument**, choose **Chords** when a mode selector is available. The Melody Mini Guitar uses these pads automatically. See [[Chord pad setup|How-to-Use#play-chords]].', '',
        '| Game | Instrument | Layout | Chord = key |', '|---|---|---|---|'))
$lines.AddRange($chordPadRows)
if ($wheelSections.Count) {
    $lines.AddRange([string[]]@('', '<a name="guitar-wheels"></a>', '', '## Chord & Fret Wheels', '',
            'These instruments support radial chord and fret wheels (with **Keyboard**, **Chords**, **Frets**, and **Mixed** modes). See [[Guitar Modes|How-to-Use#play-guitar]] for setup, synchronization, and limitations.', ''))
    $lines.AddRange($wheelSections)
}
$lines.AddRange([string[]]@('## Pedal Bindings', '',
        'These are the bundled defaults. Pedal edits in AMP apply to every instrument using the same layout. A binding still needs support from the game instrument.', '',
        '| Layout ID | Layout | Sustain | Sostenuto | Soft / una corda |', '|---|---|---|---|---|'))
foreach ($layout in @($layouts.Values | Sort-Object { $_.id })) {
    if (!$layout.sustainKey -and !$layout.sostenutoKey -and !$layout.unaCordaKey) { continue }
    $sustain = if ($layout.sustainKey) { $layout.sustainKey } else { '-' }
    $sostenuto = if ($layout.sostenutoKey) { $layout.sostenutoKey } else { '-' }
    $soft = if ($layout.unaCordaKey) { $layout.unaCordaKey } else { '-' }
    $lines.Add("| ``$($layout.id)`` | $($layout.name) | $sustain | $sostenuto | $soft |")
}
$unused = @($layouts.Keys | Where-Object { !$usedLayouts.Contains($_) } | Sort-Object)
if ($unused.Count) {
    $labels = @($unused | ForEach-Object { "``$_``" })
    $lines.AddRange([string[]]@('', "Other bundled layouts not selected by a current instrument: $($labels -join ', ')."))
}
[System.IO.File]::WriteAllText([System.IO.Path]::GetFullPath($OutputPath), ($lines -join "`n") + "`n", [System.Text.UTF8Encoding]::new($false))
Write-Output "Generated $OutputPath from $($games.Count) games and $($layouts.Count) keyboard layouts."

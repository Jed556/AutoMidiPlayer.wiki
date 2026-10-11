$gamesRoot = 'c:\Users\Jed556\CodeProjects\GitHub\Games\Auto MIDI Player\AutoMidiPlayer\AutoMidiPlayer.WPF\Core\Games'
$supportPath = 'c:\Users\Jed556\CodeProjects\GitHub\Games\Auto MIDI Player\Wiki\Support.md'
$fermataSymbol = [char]::ConvertFromUtf32(0x1D110)

function Convert-MidiToName([int]$n) {
  $names = @('C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B')
  $octave = [math]::Floor($n / 12) - 1
  return "$($names[$n % 12])$octave"
}

function Get-LayoutLabel([string]$layoutRef, [string]$nameFallback) {
  switch -Regex ($layoutRef) {
    'HeartopiaKeyboardLayouts\.QWERTY_2Row' { return 'QWERTY (2 Row)' }
    'HeartopiaKeyboardLayouts\.QWERTY_3Row' { return 'QWERTY (3 Row)' }
    'HeartopiaKeyboardLayouts\.QWERTY_22Key' { return 'QWERTY (22 Key)' }
    'HeartopiaKeyboardLayouts\.QWERTY_37Key' { return 'QWERTY (37 Key)' }
    'SkyKeyboardLayouts\.QWERTY_15' { return 'QWERTY (15-note grid)' }
    'SkyKeyboardLayouts\.QWERTY_8' { return 'QWERTY (8-note grid)' }
    'SkyKeyboardLayouts\.QWERTY_4' { return 'QWERTY (4-note grid)' }
    'RobloxKeyboardLayouts\.QWERTY_61Key' { return 'QWERTY (61 Key)' }
    'RobloxKeyboardLayouts\.QWERTY_88Key' { return 'QWERTY (88 Key)' }
    'RobloxKeyboardLayouts\.MirpDefault' { return 'QWERTY (61 Key)' }
    'RobloxKeyboardLayouts\.MirpExtended' { return 'QWERTY (88 Key)' }
    'BPSRKeyboardLayouts\.QWERTY_61Key' { return 'QWERTY (61 Key)' }
    'BPSRKeyboardLayouts\.QWERTY_88Key' { return 'QWERTY (88 Key)' }
    'NTEKeyboardLayouts\.QWERTY_21Keys' { return 'QWERTY (21 Key)' }
    'NTEKeyboardLayouts\.QWERTY_36Keys' { return 'QWERTY (36 Key)' }
    default {
      if ([string]::IsNullOrWhiteSpace($nameFallback)) { return $layoutRef }
      return $nameFallback
    }
  }
}

$gameRegistryText = Get-Content -Raw -Path (Join-Path $gamesRoot 'GameRegistry.cs') -Encoding UTF8
$gameDefinitions = [regex]::Matches($gameRegistryText, 'new\s+GameDefinition\s*\((.*?)\)', 'Singleline')
$global:gameDisplayNameMap = @{}
$global:gameOrderMap = @{}
$orderIndex = 1

foreach ($m in $gameDefinitions) {
  $block = $m.Groups[1].Value
  $displayNameMatch = [regex]::Match($block, 'displayName:\s*"([^"]+)"')
  $instrumentGameNameMatch = [regex]::Match($block, 'instrumentGameName:\s*"([^"]+)"')
  if ($displayNameMatch.Success -and $instrumentGameNameMatch.Success) {
    $instGameName = $instrumentGameNameMatch.Groups[1].Value
    $dispName = $displayNameMatch.Groups[1].Value
    $global:gameDisplayNameMap[$instGameName] = $dispName
    $global:gameOrderMap[$instGameName] = $orderIndex
    $orderIndex++
  }
}

function Get-GameDisplayName([string]$game) {
  if ($global:gameDisplayNameMap.ContainsKey($game)) {
    return $global:gameDisplayNameMap[$game]
  }
  return $game
}

$layoutMap = @{}
Get-ChildItem -Path $gamesRoot -Recurse -Filter 'KeyboardLayout.cs' | Sort-Object FullName | ForEach-Object {
  $text = Get-Content -Raw -Path $_.FullName -Encoding UTF8
  $classMatch = [regex]::Match($text, '(?:internal|public)\s+static\s+class\s+(\w+)')
  if (-not $classMatch.Success) { return }
  $className = $classMatch.Groups[1].Value

  $layoutMatches = [regex]::Matches(
    $text,
    'public\s+static\s+readonly\s+KeyboardLayoutConfig\s+(\w+)\s*=\s*new\(\s*name:\s*"([^"]+)"\s*,\s*keys:\s*\[(.*?)\](?:\s*,\s*[^)]*)?\s*\);',
    'Singleline'
  )

  foreach ($m in $layoutMatches) {
    $varName = $m.Groups[1].Value
    $friendlyName = $m.Groups[2].Value
    $keysRaw = $m.Groups[3].Value
    $keys = [regex]::Matches($keysRaw, '"([^"]*)"') | ForEach-Object { $_.Groups[1].Value }
    $keyMap = ($keys -join ' ')
    $layoutMap["$className.$varName"] = [pscustomobject]@{
      Name   = $friendlyName
      KeyMap = $keyMap
    }
  }
}

$noteVarMap = @{}
Get-ChildItem -Path $gamesRoot -Recurse -Filter '*.cs' | Where-Object { $_.FullName -match '\\Instruments\\' } | Sort-Object FullName | ForEach-Object {
  $text = Get-Content -Raw -Path $_.FullName -Encoding UTF8
  $noteVarMatches = [regex]::Matches(
    $text,
    'private\s+static\s+readonly\s+List<int>\s+(\w+)\s*=\s*\[(.*?)\]\s*;',
    'Singleline'
  )

  foreach ($m in $noteVarMatches) {
    $varName = $m.Groups[1].Value
    $raw = [regex]::Replace($m.Groups[2].Value, '//.*', '')
    $nums = [regex]::Matches($raw, '(?<![A-Za-z])\d+(?![A-Za-z])') | ForEach-Object { [int]$_.Value }
    $noteVarMap[$varName] = $nums
  }
}

$rows = @()
$order = 0
Get-ChildItem -Path $gamesRoot -Recurse -Filter '*.cs' | Where-Object { $_.FullName -match '\\Instruments\\' } | Sort-Object FullName | ForEach-Object {
  $text = Get-Content -Raw -Path $_.FullName -Encoding UTF8
  $decls = [regex]::Matches($text, 'public\s+static\s+readonly\s+InstrumentConfig\s+\w+\s*=\s*new\((.*?)\)\s*;', 'Singleline')

  foreach ($d in $decls) {
    $order++
    $block = $d.Groups[1].Value
    $gameMatch = [regex]::Match($block, 'game:\s*"([^"]+)"')
    $nameMatch = [regex]::Match($block, 'name:\s*"([^"]+)"')
    if (-not $gameMatch.Success -or -not $nameMatch.Success) { continue }

    $game = $gameMatch.Groups[1].Value
    $instrument = $nameMatch.Groups[1].Value
    $instrument = ($instrument -replace '\s+', ' ').Trim()

    $notes = @()
    $inlineNotesMatch = [regex]::Match($block, 'notes:\s*\[(.*?)\]\s*,\s*keyboardLayouts', 'Singleline')
    if ($inlineNotesMatch.Success) {
      $raw = [regex]::Replace($inlineNotesMatch.Groups[1].Value, '//.*', '')
      $notes = [regex]::Matches($raw, '(?<![A-Za-z])\d+(?![A-Za-z])') | ForEach-Object { [int]$_.Value }
    }
    else {
      $noteRefMatch = [regex]::Match($block, 'notes:\s*([A-Za-z0-9_]+)')
      if ($noteRefMatch.Success -and $noteVarMap.ContainsKey($noteRefMatch.Groups[1].Value)) {
        $notes = $noteVarMap[$noteRefMatch.Groups[1].Value]
      }
    }

    $keyCount = $notes.Count
    $noteNames = $notes | ForEach-Object { Convert-MidiToName $_ }
    $noteString = ($noteNames -join ' ')

    $layoutRefs = @()
    $layoutSection = [regex]::Match($block, 'keyboardLayouts:\s*\[(.*?)\]', 'Singleline')
    if ($layoutSection.Success) {
      $layoutRefs = [regex]::Matches($layoutSection.Groups[1].Value, '[A-Za-z0-9_]+\.[A-Za-z0-9_]+') | ForEach-Object { $_.Value }
    }

    $layoutOrder = 0
    foreach ($layoutRef in $layoutRefs) {
      $layoutOrder++
      $layoutInfo = $null
      if ($layoutMap.ContainsKey($layoutRef)) { $layoutInfo = $layoutMap[$layoutRef] }
      $layoutLabel = Get-LayoutLabel $layoutRef ($layoutInfo.Name)
      $keyMap = if ($layoutInfo) { $layoutInfo.KeyMap } else { '' }

      $rows += [pscustomobject]@{
        Order        = $order
        LayoutOrder  = $layoutOrder
        Game         = $game
        Instrument   = $instrument
        PlayableKeys = $keyCount
        Layout       = $layoutLabel
        KeyMap       = $keyMap
        Notes        = $noteString
      }
    }
  }
}

$sorted = $rows | Sort-Object @{Expression = { if ($global:gameOrderMap.ContainsKey($_.Game)) { $global:gameOrderMap[$_.Game] } else { 99 } } }, @{Expression = 'Order' }, @{Expression = 'LayoutOrder' }
$profileMergedGames = @('Heartopia', 'Sky')

$lines = @()
$lines += '### Supported Games, Instruments, and Keyboard Layouts'
$lines += ''
$lines += '*This table is generated from the current instrument and layout definitions in the source code.*'
$lines += '<table>'
$lines += '<thead>'
$lines += '<tr>'
$lines += '<th>Game</th>'
$lines += '<th>Instrument</th>'
$lines += '<th>Playable Keys</th>'
$lines += '<th>Keyboard Layout</th>'
$lines += '<th>Key Map</th>'
$lines += '<th>Notes</th>'
$lines += '</tr>'
$lines += '</thead>'
$lines += '<tbody>'

foreach ($g in ($sorted | Group-Object Game)) {
  $gameRows = @($g.Group)
  $gameRowspan = $gameRows.Count
  $gameDisplayName = Get-GameDisplayName $g.Name
  $isFirstGameRow = $true

  if ($profileMergedGames -contains $g.Name) {
    $profileMap = @{}
    $profileOrder = @()

    foreach ($r in $gameRows) {
      $signature = "$($r.PlayableKeys)|$($r.Layout)|$($r.KeyMap)|$($r.Notes)"
      if (-not $profileMap.ContainsKey($signature)) {
        $profileMap[$signature] = @()
        $profileOrder += $signature
      }
      $profileMap[$signature] += $r
    }

    foreach ($signature in $profileOrder) {
      $profileRows = @($profileMap[$signature])
      $profileRowspan = $profileRows.Count

      for ($i = 0; $i -lt $profileRows.Count; $i++) {
        $r = $profileRows[$i]
        $lines += '<tr>'

        if ($isFirstGameRow) {
          $lines += "<td rowspan=`"$gameRowspan`"><strong>$gameDisplayName</strong></td>"
          $isFirstGameRow = $false
        }

        $lines += "<td>$($r.Instrument)</td>"

        if ($i -eq 0) {
          if ($profileRowspan -gt 1) {
            $lines += "<td rowspan=`"$profileRowspan`">$($r.PlayableKeys)</td>"
            $lines += "<td rowspan=`"$profileRowspan`">$($r.Layout)</td>"
            $lines += "<td rowspan=`"$profileRowspan`">$($r.KeyMap)</td>"
            $lines += "<td rowspan=`"$profileRowspan`">$($r.Notes)</td>"
          }
          else {
            $lines += "<td>$($r.PlayableKeys)</td>"
            $lines += "<td>$($r.Layout)</td>"
            $lines += "<td>$($r.KeyMap)</td>"
            $lines += "<td>$($r.Notes)</td>"
          }
        }

        $lines += '</tr>'
      }
    }
  }
  else {
    foreach ($instrumentGroup in ($gameRows | Group-Object Instrument)) {
      $instrumentRows = @($instrumentGroup.Group)
      $instrumentRowspan = $instrumentRows.Count

      for ($i = 0; $i -lt $instrumentRows.Count; $i++) {
        $r = $instrumentRows[$i]
        $lines += '<tr>'

        if ($isFirstGameRow) {
          $lines += "<td rowspan=`"$gameRowspan`"><strong>$gameDisplayName</strong></td>"
          $isFirstGameRow = $false
        }

        if ($i -eq 0) {
          if ($instrumentRowspan -gt 1) {
            $lines += "<td rowspan=`"$instrumentRowspan`">$($r.Instrument)</td>"
            $lines += "<td rowspan=`"$instrumentRowspan`">$($r.PlayableKeys)</td>"
          }
          else {
            $lines += "<td>$($r.Instrument)</td>"
            $lines += "<td>$($r.PlayableKeys)</td>"
          }

          $lines += "<td>$($r.Layout)</td>"
          $lines += "<td>$($r.KeyMap)</td>"

          if ($instrumentRowspan -gt 1) {
            $lines += "<td rowspan=`"$instrumentRowspan`">$($r.Notes)</td>"
          }
          else {
            $lines += "<td>$($r.Notes)</td>"
          }
        }
        else {
          $lines += "<td>$($r.Layout)</td>"
          $lines += "<td>$($r.KeyMap)</td>"
        }

        $lines += '</tr>'
      }
    }
  }
}

$lines += '</tbody>'
$lines += '</table>'
$lines += ''
$lines += '## Notes'
$lines += ''
$lines += '- Sky also defines a QWERTY 4-note grid (y u | i o) in code, but no current instrument uses it.'
$lines += "- Some Sky instruments support extended hold notes with the symbol $fermataSymbol (Fermata)"

Set-Content -Path $supportPath -Value ($lines -join [Environment]::NewLine) -Encoding UTF8
Write-Output "Updated: $supportPath"
Write-Output "Rows: $($sorted.Count)"

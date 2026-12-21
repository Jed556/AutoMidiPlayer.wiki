import { readFile, writeFile } from 'node:fs/promises';

// Keep the captured PNGs untouched. These self-contained SVGs add editable
// vector callouts and embed the matching screenshot for reliable image links.
const examples = [
  {
    name: 'instrument', title: 'Instrument - get ready to play', width: 1440, height: 900,
    notes: [
      { point: [440, 88], box: [182, 48, 195, 67], title: 'Choose your instrument and layout', text: 'Match these to the instrument and bindings in your game.' },
      { point: [333, 735], box: [210, 771, 96, 34], title: 'Pedals and bindings', text: 'Toggle pedals here; use the gear to edit layout bindings.' },
      { point: [1175, 729], box: [1162, 770, 80, 35], title: 'Schedule play or pause', text: 'Open the timer and choose a local time for its next action.' },
      { point: [1361, 729], box: [1250, 770, 175, 35], title: 'Connect a MIDI controller', text: 'Select a device to connect; choose None to disconnect.' },
    ],
  },
  {
    name: 'schedule', title: 'Schedule - set it, then keep AMP open', width: 1440, height: 900,
    notes: [
      { point: [1010, 733], box: [1070, 715, 120, 34], title: 'Choose the time', text: 'Use 24-hour local time; a past time means the next day.' },
      { point: [1219, 641], box: [1194, 715, 49, 34], title: 'Now fills in the current time', text: 'Adjust the hour and minute before starting the timer.' },
      { point: [1380, 699], box: [1247, 715, 84, 34], title: 'Start Timer captures the action', text: 'Playing arms a pause; paused playback arms a play action.' },
      { point: [1195, 842], box: [1162, 770, 80, 35], title: 'Come back to check or cancel', text: 'The countdown keeps running when you switch pages.' },
    ],
  },
  {
    name: 'studio', title: 'Studio - see the notes and shape the song', width: 1440, height: 900,
    notes: [
      { point: [628, 99], box: [550, 58, 49, 27], title: 'Mid-song key changes', text: 'Markers can change key offset and transposition by section.' },
      { point: [1300, 260], box: [1160, 43, 272, 55], title: 'Tracks, song settings, and markers', text: 'Use the side panel to choose parts and fine-tune playback.' },
      { point: [770, 655], box: [103, 724, 822, 40], title: 'Scrub and zoom', text: 'Use the overview to move through the song and inspect notes.' },
      { point: [774, 789], box: [281, 772, 421, 33], title: 'Edit or detect key markers', text: 'Add markers yourself or scan for key changes in the MIDI.' },
    ],
  },
  {
    name: 'sheet', title: 'Piano Sheet - turn notes into keyboard notation', width: 1440, height: 900,
    notes: [
      { point: [935, 83], box: [108, 52, 775, 65], title: 'Set the notation', text: 'Choose a layout and spacing. Open Legend to check a symbol.' },
      { point: [1224, 215], box: [1136, 130, 175, 36], title: 'Follow the active row', text: 'Lock the view to follow playback. Fit the sheet to the window or adjust zoom.' },
      { point: [1364, 215], box: [1312, 130, 103, 36], title: 'Copy the sheet', text: 'Copy the complete notation, including lines outside the visible area.' },
      { point: [714, 437], box: [749, 424, 110, 26], title: 'Read the highlighted keys', text: 'Green letters show the active keys. Play bracketed keys together.' },
    ],
  },
  {
    name: 'playlist', title: 'Playlists - organize and play your library', width: 1440, height: 900,
    notes: [
      { point: [224, 70], box: [297, 51, 42, 39], title: 'Resize the library', text: 'Collapse the sidebar with the arrow or drag its edge to show more playlists.' },
      { point: [318, 205], box: [301, 236, 39, 37], title: 'Create a playlist', text: 'Use the plus button next to search, then choose a name, icon, and color.' },
      { point: [503, 264], box: [368, 237, 52, 50], title: 'Play the playlist', text: 'Start or pause playback. The current song appears in green.' },
      { point: [1357, 191], box: [1302, 242, 121, 40], title: 'Choose the order', text: 'Select Custom order and clear the search field to drag songs into place.' },
    ],
  },
  {
    name: 'audio', title: 'Listen Mode - make the preview yours', width: 1032, height: 387,
    notes: [
      { point: [480, 80], box: [16, 111, 478, 94], title: 'Choose pitches and note lengths', text: 'Compare adapted or raw MIDI, then try in-game durations.' },
      { point: [992, 150], box: [521, 184, 494, 126], title: 'Arrange the SoundFont stack', text: 'Drag earlier fonts to give them priority over later ones.' },
      { point: [820, 163], box: [521, 145, 238, 36], title: 'Fill the gaps', text: 'Later fonts supply missing instruments and note ranges.' },
      { point: [495, 342], box: [15, 296, 463, 75], title: 'Balance the combined audio', text: 'Volume Normalization evens out quiet and loud passages.' },
    ],
  },
  {
    name: 'guitar-chords', title: 'Guitar Chords - radial wheel, page sync, and timbre', width: 1440, height: 900,
    notes: [
      { point: [1092, 134], box: [1143, 82, 281, 34], title: 'Switch input modes', text: 'Pick Keyboard, Chords, Frets, or Mixed; pause playback first.' },
      { point: [525, 325], box: [590, 203, 356, 356], title: 'Chord wheel and center strings', text: 'Click wedges/strings or press 6–1 and arrows to preview.' },
      { point: [545, 599], box: [601, 563, 333, 72], title: 'Sync page, timbre, and strums', text: 'Match the game page, set Clean/Distortion timbre, or test strums.' },
      { point: [376, 742], box: [120, 771, 211, 34], title: 'Adjust strum tolerance', text: 'Groups slightly staggered note starts into one chord strum.' },
    ],
  },
  {
    name: 'guitar-frets', title: 'Guitar Frets and Mixed - fret wheel, mode, and timbre', width: 1440, height: 900,
    notes: [
      { point: [1092, 134], box: [1143, 82, 281, 34], title: 'Choose Frets or Mixed mode', text: 'Frets uses one shared fret; Mixed switches Chords and Frets.' },
      { point: [525, 325], box: [590, 203, 356, 356], title: 'Fret wheel (frets I–XXIV and Open)', text: 'Four pages cover frets I–XXIV; page 5 selects Open strings.' },
      { point: [545, 577], box: [609, 563, 317, 36], title: 'Sync the current page', text: 'Select the fret page visible in-game before starting playback.' },
      { point: [1065, 619], box: [514, 603, 508, 32], title: 'Current Mode, timbre, and strums', text: 'Sync Current Mode (Z), set Timbre (V), or preview up/down strums.' },
    ],
  },
  {
    name: 'guitar-fretboard', title: 'Guitar view - fretboard and string/fret readout', width: 1440, height: 900,
    notes: [
      { point: [1215, 67], box: [1261, 50, 163, 34], title: 'Switch In-game and Guitar views', text: 'Toggle between the radial wheel and the live 24-fret board.' },
      { point: [768, 222], box: [112, 304, 1312, 250], title: 'Six-string fretboard (frets 0–24)', text: 'Displays active string and fret positions across E4 to E2.' },
      { point: [1330, 232], box: [1384, 276, 42, 26], title: 'Active chord or fret status', text: 'Shows the active chord (with strum arrow) or fret number.' },
      { point: [768, 662], box: [112, 568, 1312, 50], title: 'String / fret readout', text: 'Live per-string fret numbers from high E (1) to low E (6).' },
    ],
  },
  {
    name: 'chord-pads', title: 'Chord Pads - dedicated chord-only pad mode', width: 1440, height: 900,
    notes: [
      { point: [1215, 140], box: [1278, 82, 146, 34], title: 'Switch Keyboard and Chords', text: 'Chords opens the pad-only layout; Keyboard restores melody keys.' },
      { point: [768, 220], box: [211, 283, 1114, 160], title: 'Chord pads with key bindings', text: 'Click any pad to preview; AMP maps beats to the best matching pad.' },
      { point: [768, 660], box: [122, 456, 1292, 150], title: 'Chromatic piano strip preview', text: 'Highlights the notes of active chords across the instrument range.' },
      { point: [380, 742], box: [118, 770, 215, 36], title: 'Adjust strum tolerance', text: 'Sets the window for grouping simultaneous notes into a chord.' },
    ],
  },
  {
    name: 'discover', title: 'Discover - browse, preview, and add online MIDIs', width: 1440, height: 900,
    notes: [
      { point: [540, 134], box: [106, 182, 1028, 46], title: 'Browse all enabled catalogs', text: 'Search across sources, sort the results, or revisit previews in Recents.' },
      { point: [374, 263], box: [321, 300, 110, 43], title: 'Switch, download, or preview', text: 'Compare matching catalogs with the two arrows, save the file, or play a preview.' },
      { point: [1300, 506], box: [1169, 51, 262, 407], title: 'Inspect details and filter creators', text: 'Select a card to open Details. Choose a creator to see more of their songs.' },
      { point: [115, 767], box: [22, 742, 52, 50], title: 'Manage catalogs in Settings', text: 'Add official or custom HTTPS sources under Settings → MIDI Sources.' },
    ],
  },
  {
    name: 'midi-sources', title: 'MIDI Sources - choose and prioritize catalogs', width: 1032, height: 311,
    notes: [
      { point: [445, 160], box: [19, 76, 819, 42], title: 'Add a custom catalog', text: 'Paste a public HTTPS manifest URL and click +.' },
      { point: [907, 39], box: [842, 76, 130, 42], title: 'Restore a preset', text: 'Choose a missing catalog under Default sources.' },
      { point: [45, 292], box: [15, 151, 61, 121], title: 'Change priority', text: 'Drag a handle or focus it and press the up or down arrow.' },
      { point: [826, 177], box: [891, 150, 121, 48], title: 'Manage a source', text: 'Check health, connect or disconnect, or remove the entry.' },
    ],
  },
];

function xml(value) {
  return String(value).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');
}

function wrap(value, limit) {
  const lines = [''];
  for (const word of value.split(' ')) {
    if (lines.at(-1).length + word.length + 1 > limit) lines.push(word);
    else lines[lines.length - 1] += `${lines.at(-1) ? ' ' : ''}${word}`;
  }
  return lines;
}

for (const example of examples) {
  const png = await readFile(new URL(`rewrite-${example.name}.png`, import.meta.url));
  const header = 68;
  const legend = 146;
  const totalHeight = header + example.height + legend;
  const callouts = example.notes.map((note, index) => {
    const [x, y, width, height] = note.box;
    const [cx, cy] = note.point;
    const tx = Math.max(x, Math.min(cx, x + width));
    const ty = Math.max(y, Math.min(cy, y + height));
    return `<path d="M${cx},${cy} L${tx},${ty}" stroke="#1DB954" stroke-width="2.5" fill="none"/>
<rect x="${x}" y="${y}" width="${width}" height="${height}" rx="6" fill="none" stroke="#1DB954" stroke-width="2.5"/>
<circle cx="${cx}" cy="${cy}" r="17" fill="#1DB954" stroke="#171717" stroke-width="2"/>
<text x="${cx}" y="${cy + 6}" text-anchor="middle" font-size="18" font-weight="700" fill="#171717">${index + 1}</text>`;
  }).join('\n');
  const columns = 2;
  const columnWidth = example.width / columns;
  const legends = example.notes.map((note, index) => {
    const x = 20 + (index % columns) * columnWidth;
    const y = header + example.height + 30 + Math.floor(index / columns) * 68;
    const description = wrap(note.text, Math.floor((columnWidth - 85) / 7.5));
    return `<circle cx="${x + 13}" cy="${y + 5}" r="13" fill="#1DB954"/>
<text x="${x + 13}" y="${y + 10}" text-anchor="middle" font-size="15" font-weight="700" fill="#171717">${index + 1}</text>
<text x="${x + 39}" y="${y + 2}" font-size="17" font-weight="700" fill="#f5f5f5">${xml(note.title)}</text>
<text x="${x + 39}" y="${y + 25}" font-size="15" fill="#c3c3c3">${description.map((line, i) => `<tspan x="${x + 39}" dy="${i ? 20 : 0}">${xml(line)}</tspan>`).join('')}</text>`;
  }).join('\n');
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${example.width}" height="${totalHeight}" viewBox="0 0 ${example.width} ${totalHeight}" role="img" aria-labelledby="title description">
<title id="title">${xml(example.title)}</title>
<desc id="description">Current rewrite renderer with AMP Demo data. Numbered annotations explain the controls. No native or hardware verification is implied.</desc>
<defs>
<clipPath id="rounded-illustration" clipPathUnits="userSpaceOnUse">
<rect width="${example.width}" height="${totalHeight}" rx="20"/>
</clipPath>
${example.name === 'audio' ? `<clipPath id="square-audio-top"><rect y="8" width="${example.width}" height="${example.height - 8}"/></clipPath>` : ''}
</defs>
<g clip-path="url(#rounded-illustration)">
<rect width="100%" height="100%" fill="#171717"/>
<g font-family="Arial, sans-serif">
<text x="20" y="34" dominant-baseline="middle" fill="#f5f5f5" font-size="24" font-weight="700">${xml(example.title)}</text>
<g transform="translate(0 ${header})">
${example.name === 'audio' ? `<rect width="${example.width}" height="8" fill="#1f1f1f"/>` : ''}
<image width="${example.width}" height="${example.height}"${example.name === 'audio' ? ' clip-path="url(#square-audio-top)"' : ''} href="data:image/png;base64,${png.toString('base64')}"/>
${callouts}
</g>
${legends}
</g>
</g>
</svg>
`;
  await writeFile(new URL(`rewrite-${example.name}-annotated.svg`, import.meta.url), svg);
  console.log(`Generated rewrite-${example.name}-annotated.svg`);
}

# Supported Games, Instruments, and Keyboard Layouts

Looking for the right instrument or bindings? These tables come from AMP's bundled JSON files under `src-tauri/resources/defaults/`. Your own edited configurations can differ.

See [[Getting Started|Getting-Started#platforms]] for platform requirements. Testing varies by game, operating system, and MIDI device.

[Blue Protocol: Star Resonance](#game-bpsr) · [Core Keeper](#game-core-keeper) · [Genshin Impact](#game-genshin-impact) · [Harry Potter: Magic Awakened](#game-hpma) · [Heartopia](#game-heartopia) · [Neverness to Everness](#game-nte) · [Petit Planet](#game-petit-planet) · [Roblox](#game-roblox) · [Sky: Children of the Light](#game-sky) · [Where Winds Meet](#game-wwm) · [Wuthering Waves](#game-wuthering-waves)

## Reading the Key Maps

- Each key pairs with the note in the same position. Notes follow the configuration's row order, which may run from high octaves to low ones.
- Uppercase letters and shifted symbols use **Shift**. For example, `Q` means Shift+Q and `!` means Shift+1.
- A prefix such as `^a` means **Ctrl+A**. A lone `^` is the caret key, **Shift+6**.
- For a paged instrument, read the row for the active page. The playable key count covers all pages. A blank slot on the instrument has no key in the table.
- See [[Instrument setup|How-to-Use#play-instrument]] for page switching. [Chord pads](#chord-pads), [guitar wheels](#guitar-wheels), and [pedal bindings](#pedal-bindings) have separate tables below.
- Some Sky instrument names include **𝄐** (Fermata) to indicate extended hold-note support.

## Bundled Instruments

<table>
<thead><tr><th>Game</th><th>Instrument</th><th>Playable Keys</th><th>Layout / Page</th><th>Key Map</th><th>Notes</th></tr></thead>
<tbody>
<tr>
<td rowspan="9" valign="top"><a name="game-bpsr"></a><strong>Blue Protocol: Star Resonance</strong></td>
<td rowspan="1">Piano (Lv1)</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>a 6 s 7 d f 8 g 9 h 0 j z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td rowspan="2">Piano (Lv2)</td>
<td rowspan="2">48</td>
<td>QWERTY &#183; F2</td>
<td>q i w o e r p t [ y ] u a 6 s 7 d f 8 g 9 h 0 j z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td>QWERTY &#183; F3</td>
<td>z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6</td>
</tr>
<tr>
<td rowspan="3">Piano (Lv3)</td>
<td rowspan="3">75</td>
<td>QWERTY &#183; F1</td>
<td>q i w o e r p t [ y ] u a 6 s 7 d f 8 g 9 h 0 j n 5 m</td>
<td rowspan="1">C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2 C1 C#1 D1 D#1 E1 F1 F#1 G1 G#1 A1 A#1 B1 A0 A#0 B0</td>
</tr>
<tr>
<td>QWERTY &#183; F2</td>
<td>q i w o e r p t [ y ] u a 6 s 7 d f 8 g 9 h 0 j z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td>QWERTY &#183; F3</td>
<td>z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6</td>
</tr>
<tr>
<td rowspan="3">Piano (Lv4)</td>
<td rowspan="3">88</td>
<td>QWERTY &#183; F1</td>
<td>q i w o e r p t [ y ] u a 6 s 7 d f 8 g 9 h 0 j n 5 m</td>
<td rowspan="1">C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2 C1 C#1 D1 D#1 E1 F1 F#1 G1 G#1 A1 A#1 B1 A0 A#0 B0</td>
</tr>
<tr>
<td>QWERTY &#183; F2</td>
<td>q i w o e r p t [ y ] u a 6 s 7 d f 8 g 9 h 0 j z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td>QWERTY &#183; F3</td>
<td>q a 6 s 7 d f 8 g 9 h 0 j z 1 x 2 c v 3 b 4 n 5 m</td>
<td rowspan="1">C8 C7 C#7 D7 D#7 E7 F7 F#7 G7 G#7 A7 A#7 B7 C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6</td>
</tr>
<tr>
<td rowspan="6" valign="top"><a name="game-core-keeper"></a><strong>Core Keeper</strong></td>
<td rowspan="1">Cello</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3 C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2</td>
</tr>
<tr>
<td rowspan="1">Drumkit</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3 C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2</td>
</tr>
<tr>
<td rowspan="1">Flute</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4</td>
</tr>
<tr>
<td rowspan="1">Harp</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td rowspan="1">Ocarina</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6 C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5</td>
</tr>
<tr>
<td rowspan="1">Pocket Piano</td>
<td rowspan="1">24</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u z s x d c v g b h n j m</td>
<td rowspan="1">C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td rowspan="47" valign="top"><a name="game-genshin-impact"></a><strong>Genshin Impact</strong></td>
<td rowspan="1">Djem Djem Drum</td>
<td rowspan="1">8</td>
<td>QWERTY (Drums)</td>
<td>q w e r a s d f</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Dun Dun</td>
<td rowspan="1">8</td>
<td>QWERTY (Drums)</td>
<td>q w e r a s d f</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="7">Floral Zither</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="7">Harmonic Key</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="7">Leaping Spirit Piano</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="1">Lingering Euphonia</td>
<td rowspan="1">14</td>
<td>QWERTY (Melody)</td>
<td>a s d f g h j z x c v b n m</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td rowspan="1">Nightwind Horn</td>
<td rowspan="1">14</td>
<td>QWERTY (Two Octaves)</td>
<td>q w e r t y u a s d f g h j</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td rowspan="7">Old Zither</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="1">Ukulele</td>
<td rowspan="1">14</td>
<td>QWERTY (Melody)</td>
<td>a s d f g h j z x c v b n m</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td rowspan="7">Vintage Lyre</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 C#5 D#5 F5 G5 G#5 A#5 C4 D4 D#4 F4 G4 A4 A#4 C3 D3 D#3 F3 G3 A3 A#3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="7">Windsong Lyre</td>
<td rowspan="7">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="7">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td>QWERTZ</td>
<td>q w e r t z u a s d f g h j y x c v b n m</td>
</tr>
<tr>
<td>AZERTY</td>
<td>a z e r t y u q s d f g h j w x c v b n ,</td>
</tr>
<tr>
<td>DVORAK</td>
<td>x , d o k t f a ; h y u j c / b i . n l m</td>
</tr>
<tr>
<td>DVORAKLeft</td>
<td>w b j y g r t k u f 5 c h 8 l x d v e n 6</td>
</tr>
<tr>
<td>DVORAKRight</td>
<td>e m g y j o i f u k 8 . h 5 d c l , p n 7</td>
</tr>
<tr>
<td>Colemak</td>
<td>q w k s f o i a d g e t h y z x c v b j m</td>
</tr>
<tr>
<td rowspan="2" valign="top"><a name="game-hpma"></a><strong>Harry Potter: Magic Awakened</strong></td>
<td rowspan="1">Piano</td>
<td rowspan="1">14</td>
<td>QWERTY</td>
<td>, . / q w e r z x c v b n m</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td rowspan="1">Piano (Professional)</td>
<td rowspan="1">36</td>
<td>QWERTY</td>
<td>t 6 y 7 u i 9 o 0 p - [ , l . ; / q 2 w 3 e 4 r z s x d c v g b h n j m</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td rowspan="28" valign="top"><a name="game-heartopia"></a><strong>Heartopia</strong></td>
<td rowspan="1">Bagpipe (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Bagpipe (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Bamboo Xiao (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Bamboo Xiao (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Cajon (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Cajon (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Cello (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Cello (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Concertina (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Concertina (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Conga (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Conga (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Lute (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Lute (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Lyre (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Lyre (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Mbira (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Mbira (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Piano (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Piano (22 Key)</td>
<td rowspan="1">22</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j z x c v b n m</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
<tr>
<td rowspan="1">Piano (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Piano (37 Key)</td>
<td rowspan="1">37</td>
<td>QWERTY</td>
<td>q 2 w 3 e r 5 t 6 y 7 u i z s x d c v g b h n j m , l . ; / o 0 p - [ = ]</td>
<td rowspan="1">C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C6 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3</td>
</tr>
<tr>
<td rowspan="1">Recorder (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Recorder (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Violin (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Violin (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Wooden Bass (2 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>q w e r t y u i a s d f g h j</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="1">Wooden Bass (3 Row)</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="3" valign="top"><a name="game-nte"></a><strong>Neverness to Everness</strong></td>
<td rowspan="1">Guitar</td>
<td rowspan="1">36</td>
<td>QWERTY</td>
<td>1 2 3 4 5 6 7 8 9 0 - = q w e r t y u i o p [ ] a s d f g h j k l ; &#39; Enter</td>
<td rowspan="1">E5 F5 F#5 G5 G#5 A5 A#5 B5 C6 C#6 D6 D#6 E4 F4 F#4 G4 G#4 A4 A#4 B4 C5 C#5 D5 D#5 E3 F3 F#3 G3 G#3 A3 A#3 B3 C4 C#4 D4 D#4</td>
</tr>
<tr>
<td rowspan="1">Piano (21 Key)</td>
<td rowspan="1">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3 C2 D2 E2 F2 G2 A2 B2</td>
</tr>
<tr>
<td rowspan="1">Piano (36 Key)</td>
<td rowspan="1">36</td>
<td>QWERTY</td>
<td>q Q w ^e e r R t T y ^u u a A s ^d d f F g G h ^j j z Z x ^c c v V b B n ^m m</td>
<td rowspan="1">C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6 C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4</td>
</tr>
<tr>
<td rowspan="4" valign="top"><a name="game-petit-planet"></a><strong>Petit Planet</strong></td>
<td rowspan="1">Melody Maracas</td>
<td rowspan="1">2</td>
<td>QWERTY (Percussion)</td>
<td>f j</td>
<td rowspan="1">C4 G4</td>
</tr>
<tr>
<td rowspan="1">Melody Mini Guitar</td>
<td rowspan="1">Chords only</td>
<td colspan="3">See <a href="#chord-pads">Chord Pads</a> below.</td>
</tr>
<tr>
<td rowspan="1">Melody Mini Snare Drum</td>
<td rowspan="1">2</td>
<td>QWERTY (Percussion)</td>
<td>f j</td>
<td rowspan="1">C4 G4</td>
</tr>
<tr>
<td rowspan="1">Melody Recorder</td>
<td rowspan="1">7</td>
<td>QWERTY</td>
<td>a s d f j k l</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4</td>
</tr>
<tr>
<td rowspan="2" valign="top"><a name="game-roblox"></a><strong>Roblox</strong></td>
<td rowspan="1">Piano (61 Key)</td>
<td rowspan="1">61</td>
<td>QWERTY</td>
<td>1 ! 2 @ 3 4 $ 5 % 6 ^ 7 8 * 9 ( 0 q Q w W e E r t T y Y u i I o O p P a s S d D f g G h H j J k l L z Z x c C v V b B n m</td>
<td rowspan="1">C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6 C7</td>
</tr>
<tr>
<td rowspan="1">Piano (88 Key)</td>
<td rowspan="1">88</td>
<td>QWERTY</td>
<td>^1 ^2 ^3 ^4 ^5 ^6 ^7 ^8 ^9 ^0 ^q ^w ^e ^r ^t 1 ! 2 @ 3 4 $ 5 % 6 ^ 7 8 * 9 ( 0 q Q w W e E r t T y Y u i I o O p P a s S d D f g G h H j J k l L z Z x c C v V b B n m ^y ^u ^i ^o ^p ^a ^s ^d ^f ^g ^h ^j</td>
<td rowspan="1">A0 A#0 B0 C1 C#1 D1 D#1 E1 F1 F#1 G1 G#1 A1 A#1 B1 C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3 C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C5 C#5 D5 D#5 E5 F5 F#5 G5 G#5 A5 A#5 B5 C6 C#6 D6 D#6 E6 F6 F#6 G6 G#6 A6 A#6 B6 C7 C#7 D7 D#7 E7 F7 F#7 G7 G#7 A7 A#7 B7 C8</td>
</tr>
<tr>
<td rowspan="36" valign="top"><a name="game-sky"></a><strong>Sky: Children of the Light</strong></td>
<td rowspan="1">Blue Electric Guitar</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Bugle</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Cello &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C2 D2 E2 F2 G2 A2 B2 C3 D3 E3 F3 G3 A3 B3 C4</td>
</tr>
<tr>
<td rowspan="1">Contrabass</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C1 D1 E1 F1 G1 A1 B1 C2 D2 E2 F2 G2 A2 B2 C3</td>
</tr>
<tr>
<td rowspan="1">Cymbals</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Drum</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Duets Cello</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C2 D2 E2 F2 G2 A2 B2 C3 D3 E3 F3 G3 A3 B3 C4</td>
</tr>
<tr>
<td rowspan="1">Duets Grand Piano</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Electric Guitar &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Fledgling Harp</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Fledgling Upright Piano</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Flute</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Fortune Drum</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Grand Piano</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Guitar</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Harmonica &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Harp</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Horn</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C2 D2 E2 F2 G2 A2 B2 C3 D3 E3 F3 G3 A3 B3 C4</td>
</tr>
<tr>
<td rowspan="1">Kalimba</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Large Bell</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 G4 A4 C5 D5 G5 A5</td>
</tr>
<tr>
<td rowspan="1">Lute</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Manta Ocarina</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Panflute</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Piano</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Prophecy Drum</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Rhythm Guitar</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Sanctuary Handpan</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">D3 A3 C4 D4 F4 G4 A4 C5</td>
</tr>
<tr>
<td rowspan="1">Small Bell</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">C4 D4 G4 A4 C5 D5 G5 A5</td>
</tr>
<tr>
<td rowspan="1">Triumph Handpan</td>
<td rowspan="1">8</td>
<td>QWERTY</td>
<td>y u i o p h j k</td>
<td rowspan="1">D3 A3 C4 D4 F4 G4 A4 C5</td>
</tr>
<tr>
<td rowspan="1">Triumph Saxophone &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Triumph Violin &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Ukulele</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C3 D3 E3 F3 G3 A3 B3 C4 D4 E4 F4 G4 A4 B4 C5</td>
</tr>
<tr>
<td rowspan="1">Vessel Flute</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Voice of AURORA &#119056;</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C4 D4 E4 F4 G4 A4 B4 C5 D5 E5 F5 G5 A5 B5 C6</td>
</tr>
<tr>
<td rowspan="1">Winter Piano</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 D6 E6 F6 G6 A6 B6 C7</td>
</tr>
<tr>
<td rowspan="1">Xylophone</td>
<td rowspan="1">15</td>
<td>QWERTY</td>
<td>y u i o p h j k l ; n m , . /</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C6 D6 E6 F6 G6 A6 B6 C7</td>
</tr>
<tr>
<td rowspan="1" valign="top"><a name="game-wwm"></a><strong>Where Winds Meet</strong></td>
<td rowspan="1">Guqin</td>
<td rowspan="1">36</td>
<td>QWERTY</td>
<td>q Q w ^e e r R t T y ^u u a A s ^d d f F g G h ^j j z Z x ^c c v V b B n ^m m</td>
<td rowspan="1">C4 C#4 D4 D#4 E4 F4 F#4 G4 G#4 A4 A#4 B4 C3 C#3 D3 D#3 E3 F3 F#3 G3 G#3 A3 A#3 B3 C2 C#2 D2 D#2 E2 F2 F#2 G2 G#2 A2 A#2 B2</td>
</tr>
<tr>
<td rowspan="1" valign="top"><a name="game-wuthering-waves"></a><strong>Wuthering Waves</strong></td>
<td rowspan="1">21-Key Instrument</td>
<td rowspan="1">21</td>
<td>QWERTY</td>
<td>q w e r t y u a s d f g h j z x c v b n m</td>
<td rowspan="1">C5 D5 E5 F5 G5 A5 B5 C4 D4 E4 F4 G4 A4 B4 C3 D3 E3 F3 G3 A3 B3</td>
</tr>
</tbody>
</table>

<a name="chord-pads"></a>

## Chord Pads (Pad-Only Chords Mode)

In **Instrument**, choose **Chords** when a mode selector is available. The Melody Mini Guitar uses these pads automatically. See [[Chord pad setup|How-to-Use#play-chords]].

| Game | Instrument | Layout | Chord = key |
|---|---|---|---|
| Genshin Impact | Lingering Euphonia | QWERTY (Chords) | C = `q`; Dm = `w`; Em = `e`; F = `r`; G = `t`; Am = `y`; G7 = `u` |
| Genshin Impact | Ukulele | QWERTY (Chords) | C = `q`; Dm = `w`; Em = `e`; F = `r`; G = `t`; Am = `y`; G7 = `u` |
| Petit Planet | Melody Mini Guitar | QWERTY (Chords) | C = `a`; Dm = `s`; Em = `d`; F = `f`; G = `j`; Am = `k`; G7 = `l` |

<a name="guitar-wheels"></a>

## Chord & Fret Wheels

These instruments support radial chord and fret wheels (with **Keyboard**, **Chords**, **Frets**, and **Mixed** modes). See [[Guitar Modes|How-to-Use#play-guitar]] for setup, synchronization, and limitations.

### Neverness to Everness - Guitar

- **Chord layout:** Chord Wheel (`NTE_Chord_Wheel`) - 24 chords across 4 pages (6 per page), page keys `R` / `T`, timbre key `V`, strum up/down `mouseLeft` / `mouseRight`.
- **Fret layout:** Fret Wheel (`NTE_Fret_Wheel`) - frets 1–24 (4 pages) + Open (page 5), mode key `Z`, timbre key `V`, string keys: String 1 (E4) = `6`; String 2 (B3) = `5`; String 3 (G3) = `4`; String 4 (D3) = `3`; String 5 (A2) = `2`; String 6 (E2) = `1`.

| Page | Chords (clockwise from top) |
|---|---|
| 1 | G, Am, Bm, C, D, Em |
| 2 | Cmaj7, C7, Cm7, G7, C9, Cm9 |
| 3 | C5, D5, G5, A5, Cmaj9, Cadd9 |
| 4 | G/B, Am7/G, D/F#, F/A, A, Dm |

## Pedal Bindings

These are the bundled defaults. Pedal edits in AMP apply to every instrument using the same layout. A binding still needs support from the game instrument.

| Layout ID | Layout | Sustain | Sostenuto | Soft / una corda |
|---|---|---|---|---|
| `BPSR_QWERTY_Piano` | QWERTY | space | - | - |
| `QWERTY_61Keys` | QWERTY | space | - | - |
| `QWERTY_88Keys` | QWERTY | space | - | - |

Other bundled layouts not selected by a current instrument: `Sky_QWERTY_4`.

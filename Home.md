<div align="center">
  <br>
  <p>
    <a href="https://github.com/Jed556/AutoMidiPlayer"><img src="https://raw.githubusercontent.com/Jed556/AutoMidiPlayer/pages/docs/branding.png" width="500" alt="Auto MIDI Player【AMP】" /></a>
  </p>
<p>
    <a href="https://github.com/Jed556/AutoMidiPlayer/releases"><img alt="Beta" src="https://img.shields.io/github/v/release/Jed556/AutoMidiPlayer?include_prereleases&color=35566D&label=Beta&logo=data:image/svg+xml;base64,PCFET0NUWVBFIHN2ZyBQVUJMSUMgIi0vL1czQy8vRFREIFNWRyAxLjEvL0VOIiAiaHR0cDovL3d3dy53My5vcmcvR3JhcGhpY3MvU1ZHLzEuMS9EVEQvc3ZnMTEuZHRkIj4KDTwhLS0gVXBsb2FkZWQgdG86IFNWRyBSZXBvLCB3d3cuc3ZncmVwby5jb20sIFRyYW5zZm9ybWVkIGJ5OiBTVkcgUmVwbyBNaXhlciBUb29scyAtLT4KPHN2ZyB3aWR0aD0iODAwcHgiIGhlaWdodD0iODAwcHgiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIiBzdHJva2U9IiNmZmZmZmYiPgoNPGcgaWQ9IlNWR1JlcG9fYmdDYXJyaWVyIiBzdHJva2Utd2lkdGg9IjAiLz4KDTxnIGlkPSJTVkdSZXBvX3RyYWNlckNhcnJpZXIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgoNPGcgaWQ9IlNWR1JlcG9faWNvbkNhcnJpZXIiPiA8cGF0aCBkPSJNNyA4TDMgMTEuNjkyM0w3IDE2TTE3IDhMMjEgMTEuNjkyM0wxNyAxNk0xNCA0TDEwIDIwIiBzdHJva2U9IiNmZmZmZmYiIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+IDwvZz4KDTwvc3ZnPg=="></a>
    <a href="https://github.com/Jed556/AutoMidiPlayer/releases/latest"><img alt="Stable" src="https://img.shields.io/github/v/release/Jed556/AutoMidiPlayer?color=35566D&label=Stable&logo=data:image/svg+xml;base64,PCFET0NUWVBFIHN2ZyBQVUJMSUMgIi0vL1czQy8vRFREIFNWRyAxLjEvL0VOIiAiaHR0cDovL3d3dy53My5vcmcvR3JhcGhpY3MvU1ZHLzEuMS9EVEQvc3ZnMTEuZHRkIj4KDTwhLS0gVXBsb2FkZWQgdG86IFNWRyBSZXBvLCB3d3cuc3ZncmVwby5jb20sIFRyYW5zZm9ybWVkIGJ5OiBTVkcgUmVwbyBNaXhlciBUb29scyAtLT4KPHN2ZyB3aWR0aD0iODAwcHgiIGhlaWdodD0iODAwcHgiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIiBzdHJva2U9IiNmZmZmZmYiPgoNPGcgaWQ9IlNWR1JlcG9fYmdDYXJyaWVyIiBzdHJva2Utd2lkdGg9IjAiLz4KDTxnIGlkPSJTVkdSZXBvX3RyYWNlckNhcnJpZXIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgoNPGcgaWQ9IlNWR1JlcG9faWNvbkNhcnJpZXIiPiA8cGF0aCBkPSJNMjAuNSA3LjI3NzgzTDEyIDEyLjAwMDFNMTIgMTIuMDAwMUwzLjQ5OTk3IDcuMjc3ODNNMTIgMTIuMDAwMUwxMiAyMS41MDAxTTE0IDIwLjg4OUwxMi43NzcgMjEuNTY4NEMxMi40OTM0IDIxLjcyNiAxMi4zNTE2IDIxLjgwNDcgMTIuMjAxNSAyMS44MzU2QzEyLjA2ODUgMjEuODYzIDExLjkzMTUgMjEuODYzIDExLjc5ODYgMjEuODM1NkMxMS42NDg0IDIxLjgwNDcgMTEuNTA2NiAyMS43MjYgMTEuMjIzIDIxLjU2ODRMMy44MjI5NyAxNy40NTczQzMuNTIzNDYgMTcuMjkwOSAzLjM3MzY4IDE3LjIwNzcgMy4yNjQ2MyAxNy4wODkzQzMuMTY4MTYgMTYuOTg0NyAzLjA5NTE1IDE2Ljg2MDYgMy4wNTA0OCAxNi43MjU0QzMgMTYuNTcyNiAzIDE2LjQwMTMgMyAxNi4wNTg2VjcuOTQxNTNDMyA3LjU5ODg5IDMgNy40Mjc1NyAzLjA1MDQ4IDcuMjc0NzdDMy4wOTUxNSA3LjEzOTU5IDMuMTY4MTYgNy4wMTU1MSAzLjI2NDYzIDYuOTEwODJDMy4zNzM2OCA2Ljc5MjQ4IDMuNTIzNDUgNi43MDkyOCAzLjgyMjk3IDYuNTQyODhMMTEuMjIzIDIuNDMxNzdDMTEuNTA2NiAyLjI3NDIxIDExLjY0ODQgMi4xOTU0MyAxMS43OTg2IDIuMTY0NTRDMTEuOTMxNSAyLjEzNzIxIDEyLjA2ODUgMi4xMzcyMSAxMi4yMDE1IDIuMTY0NTRDMTIuMzUxNiAyLjE5NTQzIDEyLjQ5MzQgMi4yNzQyMSAxMi43NzcgMi40MzE3N0wyMC4xNzcgNi41NDI4OEMyMC40NzY2IDYuNzA5MjggMjAuNjI2MyA2Ljc5MjQ4IDIwLjczNTQgNi45MTA4MkMyMC44MzE4IDcuMDE1NTEgMjAuOTA0OSA3LjEzOTU5IDIwLjk0OTUgNy4yNzQ3N0MyMSA3LjQyNzU3IDIxIDcuNTk4ODkgMjEgNy45NDE1M0wyMSAxMi41MDAxTTcuNSA0LjUwMDA4TDE2LjUgOS41MDAwOE0xNiAxOC4wMDAxTDE4IDIwLjAwMDFMMjIgMTYuMDAwMSIgc3Ryb2tlPSIjZmZmZmZmIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPiA8L2c+Cg08L3N2Zz4="></a>
    <a href="https://github.com/Jed556/AutoMidiPlayer/releases/latest"><img alt="Downloads" src="https://img.shields.io/github/downloads/Jed556/AutoMidiPlayer/total?label=Downloads&logo=data:image/svg+xml;base64,PCFET0NUWVBFIHN2ZyBQVUJMSUMgIi0vL1czQy8vRFREIFNWRyAxLjEvL0VOIiAiaHR0cDovL3d3dy53My5vcmcvR3JhcGhpY3MvU1ZHLzEuMS9EVEQvc3ZnMTEuZHRkIj4KDTwhLS0gVXBsb2FkZWQgdG86IFNWRyBSZXBvLCB3d3cuc3ZncmVwby5jb20sIFRyYW5zZm9ybWVkIGJ5OiBTVkcgUmVwbyBNaXhlciBUb29scyAtLT4KPHN2ZyB3aWR0aD0iODAwcHgiIGhlaWdodD0iODAwcHgiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KDTxnIGlkPSJTVkdSZXBvX2JnQ2FycmllciIgc3Ryb2tlLXdpZHRoPSIwIi8+Cg08ZyBpZD0iU1ZHUmVwb190cmFjZXJDYXJyaWVyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KDTxnIGlkPSJTVkdSZXBvX2ljb25DYXJyaWVyIj4gPHBhdGggZD0iTTExIDMuMDEyNTRDMTAuOTk4MyAyLjQ2MDI2IDExLjQ0NDYgMi4wMTExNCAxMS45OTY5IDIuMDA5NDFDMTIuNTQ5MiAyLjAwNzY4IDEyLjk5ODMgMi40NTM5OSAxMyAzLjAwNjI3TDExIDMuMDEyNTRaIiBmaWxsPSIjZmZmZmZmIi8+IDxwYXRoIGQ9Ik0xNC4zMTU4IDEwLjI5NTFMMTMuMDI2OSAxMS41OTJMMTMgMy4wMDYyN0wxMSAzLjAxMjU0TDExLjAyNjkgMTEuNTk4M0w5LjczMDAzIDEwLjMwOTVDOS4zMzgyOCA5LjkyMDE4IDguNzA1MSA5LjkyMjE0IDguMzE1OCAxMC4zMTM5QzcuOTI2NSAxMC43MDU2IDcuOTI4NDkgMTEuMzM4OCA4LjMyMDI0IDExLjcyODFMOC4zMjI3NSAxMS43MzA2TDguMzIzNzQgMTEuNzMxNkwxMi4wMzkgMTUuNDIzNkwxNS43MjA2IDExLjcxODdMMTUuNzI2MiAxMS43MTMxTDE1LjcyNyAxMS43MTIzTDE1LjcyNzggMTEuNzExNUwxNS43MzM3IDExLjcwNTZMMTUuNzM0NCAxMS43MDQ5TDE0LjMxNTggMTAuMjk1MVoiIGZpbGw9IiNmZmZmZmYiLz4gPHBhdGggZD0iTTE1LjczNDQgMTEuNzA0OUMxNi4xMjM3IDExLjMxMzEgMTYuMTIxNyAxMC42Nzk5IDE1LjczIDEwLjI5MDZDMTUuMzM4MiA5LjkwMTM0IDE0LjcwNSA5LjkwMzM1IDE0LjMxNTggMTAuMjk1MUwxNS43MzQ0IDExLjcwNDlaIiBmaWxsPSIjZmZmZmZmIi8+IDxwYXRoIGQ9Ik00IDEyQzQgMTAuODk1NCA0Ljg5NTQzIDEwIDYgMTBDNi41NTIyOCAxMCA3IDkuNTUyMjggNyA5QzcgOC40NDc3MSA2LjU1MjI4IDggNiA4QzMuNzkwODYgOCAyIDkuNzkwODYgMiAxMlYxOEMyIDIwLjIwOTEgMy43OTA4NiAyMiA2IDIySDE3QzE5Ljc2MTQgMjIgMjIgMTkuNzYxNCAyMiAxN1YxMkMyMiA5Ljc5MDg2IDIwLjIwOTEgOCAxOCA4QzE3LjQ0NzcgOCAxNyA4LjQ0NzcxIDE3IDlDMTcgOS41NTIyOCAxNy40NDc3IDEwIDE4IDEwQzE5LjEwNDYgMTAgMjAgMTAuODk1NCAyMCAxMlYxN0MyMCAxOC42NTY5IDE4LjY1NjkgMjAgMTcgMjBINkM0Ljg5NTQzIDIwIDQgMTkuMTA0NiA0IDE4VjEyWiIgZmlsbD0iI2ZmZmZmZiIvPiA8L2c+Cg08L3N2Zz4="></a>
  </p>
  <p>
    <a href="https://github.com/zzstar101/awesome-nte"><img height="26" alt="Listed in Awesome NTE" src="https://raw.githubusercontent.com/zzstar101/awesome-nte/main/assets/badge-listed.svg"></a>
  </p>
</div>

A friendly MIDI and Guitar Pro player for in-game instruments, built with **Svelte 5, Tauri v2, and Rust**. Load a song, pick the tracks you want, and let AMP handle the keys, chord pads, or guitar wheel. You can also listen through your speakers or play along with a MIDI keyboard.

<div align="center">
  <i>If you liked this project, consider <a href="https://github.com/Jed556/AutoMidiPlayer/blob/main/CONTRIBUTING.md">contributing</a> or giving a 🌟 star. Thank you~</i>
</div>
<br/>

<a name='what'/>

## Again, What Is Auto MIDI Player?

Auto MIDI Player converts MIDI and Guitar Pro song files into keyboard and guitar-wheel input patterns that work with supported in-game instruments.

It is made for practical playback, song management, and configurable per-song behavior. The goal is to make in-game instrument playback easier to use, easier to control, and more flexible across different games.

### What Files Does It Play?

AMP plays both **MIDI** files (`.mid`, `.midi`) and **Guitar Pro** tabs (`.gp`, `.gpx`, `.gp5`, `.gp4`, `.gp3`). Both formats store musical notes, timing, and separate instrument tracks rather than recorded audio.

In Auto MIDI Player, you can enable specific tracks that you want it to play. It converts the notes on the track into keyboard inputs, chord-pad presses, or guitar chord/fret wheel actions for the game. For Guitar Pro tabs, AMP also reads written chord marks and strum/brush directions to drive guitar playback more accurately.

<a name='purpose'/>

## Why Did I Build It?

<a name='history'/>

### Story and Motivation

I've been playing games with instruments for a while, and I realized I wanted to play songs automatically. Let's be honest, there's something deep inside some of us players that doesn’t want to learn how to play songs manually... I’m definitely one of those 🤣. I wanted a tool that could automate this process while still giving me control over how songs are played.

As mentioned, I initially forked the original [GenshinLyreMidiPlayer][GenshinLyreMidiPlayer] [v4.0.5](https://github.com/sabihoshi/GenshinLyreMidiPlayer/releases/tag/v4.0.5) because I found it really great, and I’ve been playing Genshin Impact for quite some time. But I wanted to expand it to support more games and instruments without being tied to the original codebase. So I built on top of it with a focus on multi-game support, per-song settings, and a more user-friendly interface... kind of like Spotify 😉.

<a name='problem'/>

### What Problem Does It Solve?

Or simply put, what are other MIDI players missing that I wanted?
* Some tools are game-specific and don’t support multiple games or instruments.
* Many tools lack per-song settings, forcing users to reconfigure everything for each song.
* Some tools have limited track management or no queueing features at all.
* Usability can be poor due to clunky interfaces or unsafe playback behavior.
* Some tools don’t let you preview songs before playing them in-game.
* Many tools require manually hunting, downloading, and moving MIDI files around instead of letting you discover, preview, and import songs directly in-app.
* Some tools aren’t actively maintained or open to contributions.
* Some tools are closed source or paid, which limits accessibility and community involvement.
* Some tools have a steep learning curve or require technical setup, making them hard for casual users to use.

<a name='principles'/>

## What Design Principles Guide It?

When building Auto MIDI Player, I focused on:
* Practical defaults while still giving users clear and explicit control.
* Per-song settings instead of relying on one global setup for everything.
* Multi-game support through configurable instrument and key layout definitions.
* Real-time feedback with responsive UI and playback controls.
* Safe and predictable behavior when handling window focus and active target context.

<a name='how'/>

## How Does It Work?

Auto MIDI Player works by:
* Loading a local MIDI or Guitar Pro file and showing its tracks so you can choose what to play.
* Applying per-song settings such as key, speed, transpose, and BPM.
* Translating playable notes into instrument-specific keyboard mappings, chord pads, or guitar chord/fret wheel actions.
* Scheduling note playback and sending input events to the target game window.
* Stopping or adapting playback when context changes.

If you want a deeper breakdown of how everything works under the hood, check out **[[How it Works|How-it-Works]]**.

Alright, enough talk, let’s get you playing a song.  
Head over to **[[Getting Started|Getting-Started]]**.

Already have the app? Open **[[How to Use|How-to-Use]]** and expand a **Watch** section for a short demo.

* [[Set up AMP|Getting-Started#first-run]], [[import a file|How-to-Use#add]], or [[compare catalogs in Discover|How-to-Use#discover]].
* [[Organize playlists|How-to-Use#song-list]], [[manage the queue|How-to-Use#queue]], and [[use the bottom controls|How-to-Use#controls]].
* [[Pick tracks|How-to-Use#tracks]], [[tune a song in Studio|How-to-Use#studio]], or [[read a piano sheet|How-to-Use#sheet]].
* [[Choose an instrument|How-to-Use#play]], [[try chord pads|How-to-Use#play-chords]], or [[explore the guitar wheel|How-to-Use#play-guitar]].
* [[Explore Settings|How-to-Use#settings]], [[switch themes|How-to-Use#settings-theme]], or [[sample a screen color|How-to-Use#settings-eyedropper]].

And yeah... make sure to read the **[[Disclaimer|Disclaimer]]** before using the app 👀

<a name='special-thanks'/>

## Special Thanks

This project started as a fork of **[sabihoshi/GenshinLyreMidiPlayer][GenshinLyreMidiPlayer]** [v4.0.5](https://github.com/sabihoshi/GenshinLyreMidiPlayer/releases/tag/v4.0.5), then grew into its own multi-game app. Huge thanks to sabihoshi for the original work!

Special thanks to **[Lunaferlone](https://github.com/Lunaferlone)** for helping with QA and testing. Thank you for helping make AMP better! 💖

[GenshinLyreMidiPlayer]: https://github.com/sabihoshi/GenshinLyreMidiPlayer

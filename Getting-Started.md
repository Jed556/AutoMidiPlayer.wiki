# Getting Started

Well, technically, you *could* manually press the keys in-game, but that’s tricky. Let’s get you set up!

<a name='binary'/>

## Get the App

Download the latest release from the project [Releases](https://github.com/Jed556/AutoMidiPlayer/releases) page, then run the executable.

I recommend the package ending with `_portable.zip` to avoid issues on PCs that do not have .NET installed.

For advanced users, the package ending with `_net_install.zip` can be used if .NET is already installed on the device.

> [!NOTE]
> If you get a SmartScreen popup, click on "More info" and then "Run anyway"
> The reason this appears is because the application is not signed. Signing costs money which can get very expensive.

<a name='build'/>

## Build From Source

### Requirements
* [Git](https://git-scm.com) for cloning the project
* [.NET 8.0](https://dotnet.microsoft.com/download) SDK or later

#### Publish a single binary for Windows
```bat
git clone https://github.com/Jed556/AutoMidiPlayer.git
cd AutoMidiPlayer

dotnet publish AutoMidiPlayer.WPF -r win-x64-c Release --self-contained false -p:PublishSingleFile=true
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

<a name='first-song'/>

## Play Your First Song

You might be wondering… “so where’s the part where I actually play a song?” 😅  
Don’t worry, this is it.

1. Add a song from a MIDI file.
2. Enable only the tracks you want.
3. Select target game, instrument, and keyboard layout.
4. Adjust speed or transpose if needed.
5. Press Play!

> No Preview yet

But if your song doesn’t sound quite right or isn’t playing properly, don’t worry, that’s normal at first.
Head over to [[How To Use|How-to-Use]] to learn how to properly configure songs and get the best playback.

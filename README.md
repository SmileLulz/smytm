<div align="center">
  <h1>🎵 smytm 🎵</h1>
  <h3>A small CLI for searching and downloading music from YouTube Music.</h2>
</div>

<br>

> [!IMPORTANT]
> I built this project for my personal use case. I am not accepting pull requests for now.
> Please fork it if you want to change something.

<br>

## 🔸 Features

- Search YouTube Music from the terminal, with a thumbnail preview (squared, not stretched).
- Download a track by video ID, URL, or just the song name (it'll pick the first search result).
- Download an entire playlist the same way.
- Stream/play a track directly from YouTube Music without downloading it.
- Write tags and album art into the file natively.
- Grab synchronized lyrics as `.lrc` sidecars.
- Optionally tag ReplayGain 2.0
- Read cookies from your browser, so age-gated or rate-limited videos just work.

## 🔸 Installation

### Prebuilt binaries

Linux, macOS and Android examples:

```bash
# Linux example (amd64)
wget -qO- https://github.com/SmileLulz/smytm/releases/latest/download/smytm-linux-amd64 | sudo install -m755 - $HOME/.local/bin/smytm

# macOS example (amd64)
wget -qO- https://github.com/SmileLulz/smytm/releases/latest/download/smytm-darwin-amd64 | sudo install -m755 - $HOME/.local/bin/smytm

# Android example (Termux) (arm64)
wget -qO- https://github.com/SmileLulz/smytm/releases/latest/download/smytm-android-arm64 | install -m755 /dev/stdin "$HOME/.local/bin/smytm"
```

Windows example (powershell) (amd64):

```powershell
Invoke-WebRequest -Uri "https://github.com/SmileLulz/smytm/releases/latest/download/smytm-windows-amd64.exe" -OutFile "$env:TEMP\smytm.exe" -UseBasicParsing; Move-Item -Force "$env:TEMP\smytm.exe" "$env:LOCALAPPDATA\Programs\smytm.exe"
```

### Native packages

> Replace `X.X.X` with the latest version numbers.

Arch Linux (x86_64):

```bash
# Download
wget -P /tmp https://github.com/SmileLulz/smytm/releases/download/vX.X.X/smytm-X.X.X-1-x86_64.pkg.tar.zst
# Install
sudo pacman -U /tmp/smytm-X.X.X-1-x86_64.pkg.tar.zst
```

Debian (amd64):

```bash
# Download
wget -P /tmp https://github.com/SmileLulz/smytm/releases/download/vX.X.X/smytm_X.X.X-1_amd64.deb
# Install
sudo apt install /tmp/smytm_X.X.X-1_amd64.deb
```

Fedora (x86_64):

```bash
# Download
wget -P /tmp https://github.com/SmileLulz/smytm/releases/download/vX.X.X/smytm-X.X.X-1.x86_64.rpm
# Install
sudo dnf install /tmp/smytm-X.X.X-1.x86_64.rpm
```

Termux (arm64):

```bash
# Download
wget -P $TMPDIR https://github.com/SmileLulz/smytm/releases/download/vX.X.X/smytm-X.X.X-termux-aarch64.deb
# Install
pkg install $TMPDIR/smytm-X.X.X-termux-aarch64.deb
```

## 🔸 Main commands

| Option                      | Description                                                   |
| --------------------------- | ------------------------------------------------------------- |
| `-h`, `--help`              | Show help message                                             |
| `-v`, `--version`           | Show version information                                      |
| `s`, `search`               | Search YouTube Music and print squared thumbnails + video IDs |
| `d`, `download`             | Download a track                                              |
| `d pl`, `download playlist` | Download a whole playlist                                     |
| `p`, `play`                 | Stream audio directly without saving to disk                  |
| `completion`                | Generate the autocompletion script for the specified shell    |

## 🔸 How to use?

```bash
# search
smytm search "lofi hip hop" -c 5

# download one track
smytm download lYBUbBu4W08

# or by URL
smytm download https://youtu.be/lYBUbBu4W08

# or just type the song name
smytm download never gonna give you up rick astley

# download a playlist
smytm download playlist PLSSHGgSg1ajc

# with lyrics and ReplayGain
smytm download lYBUbBu4W08 --lyrics --replaygain

# mp3 instead of the default opus
smytm download lYBUbBu4W08 -f mp3

# pick an output directory
smytm download lYBUbBu4W08 -p ~/Music/Downloads

# stream without saving
smytm play lYBUbBu4W08 -v 50
```

## 🔸 Formats

| Format | Native? | Notes                                         |
| ------ | ------- | --------------------------------------------- |
| `opus` | yes     | Default. What YouTube serves most of the time |
| `m4a`  | yes     | Also served natively for some videos          |
| `mp3`  | no      | Needs `ffmpeg`                                |
| `flac` | no      | Needs `ffmpeg`                                |
| `ogg`  | no      | Needs `ffmpeg` (encodes Vorbis)               |
| `wav`  | no      | Needs `ffmpeg`                                |

"Native" means YouTube already has it, so `smytm` just writes bytes to disk. Non-native formats go through `ffmpeg`. If both the source and target are native and match, it does not re-encode - it just remuxes.

## 🔸 Configuration and storage

`config.LoadOrCreate` creates the configuration and data directories on its first call.

| Platform | Config file                   | Default download folder |
| -------- | ----------------------------- | ----------------------- |
| Linux    | `~/.config/smytm/config.yaml` | `~/Music/`              |
| macOS    | `~/.config/smytm/config.yaml` | `~/Music/`              |
| Windows  | `%APPDATA%\smytm\config.yaml` | `%USERPROFILE%\Music\`  |
| Android  | `~/.config/smytm/config.yaml` | `~/Music/`              |

## 🔸 Building from source

### Requirements

- Go 1.27 or newer
- Git (for build metadata)
- Bash for the development scripts

### Building

Clone the repository:

```bash
git clone https://github.com/SmileLulz/smytm.git
cd smytm
```

#### Linux:

```bash
# Build the static binary for your current system
./build.sh go

# Run smytm
./smytm --help

# Run the tests
./test.sh

# Build static binary for other systems
./build.sh windows # linux, windows, darwin, android, termux

# Build native Linux packages
./build.sh arch # arch, deb, rpm

# Build static binaries for all supported systems
./build.sh cross
```

### Windows

```cmd
build.bat go
smytm.exe --help
test.bat
```

#### Android and Termux:

```bash
# Build Android ARM64 binary
./build.sh android

# Build native Termux package
./build.sh termux

# Build all supported platforms, including Android ARM64
./build.sh cross
```

The minimum Android version is 7.0 (API 24).

### Development info

Useful development commands:

| Command              | Description                           |
| -------------------- | ------------------------------------- |
| `./build.sh go`      | Build for the current platform        |
| `./build.sh test`    | Run formatting checks, vet, and tests |
| `./build.sh cross`   | Cross-compile all configured targets  |
| `./build.sh linux`   | Build Linux targets                   |
| `./build.sh darwin`  | Build macOS targets                   |
| `./build.sh windows` | Build Windows targets                 |
| `./build.sh arch`    | Build an Arch Linux package           |
| `./build.sh deb`     | Build a Debian package                |
| `./build.sh rpm`     | Build an RPM package                  |
| `./build.sh android` | Build Android binaries                |
| `./build.sh termux`  | Build Termux packages                 |
| `./clean.sh`         | Remove generated build artifacts      |

The cross-compilation matrix includes:

| Platform         | Architectures                |
| ---------------- | ---------------------------- |
| Linux            | amd64, arm64, armv7, riscv64 |
| macOS            | amd64, arm64                 |
| Windows          | amd64, arm64                 |
| Android          | arm64, armv7, amd64, 386     |

## 🔸 AI Disclosure

This project is NOT vibecoded, but includes AI assisted codes that are properly reviewed, modified, and tested by me.

## 🔸 License

[GNU General Public License v3.0 only.](LICENSE)

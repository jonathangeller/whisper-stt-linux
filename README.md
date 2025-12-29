# Linux STT Whisper

Ultra-lightweight speech-to-text for Linux using a self-hosted Whisper API.

No Electron. No bloat. Just a simple bash script that records audio, sends it to your Whisper server, and types the result at your cursor.

Perfect for [Omarchy](https://omarchy.com) and other minimal Wayland setups using rofi.

Great for [Claude Code](https://claude.ai/claude-code) in the terminal or anywhere you need STT on Linux - text is typed at your cursor position when invoked.

## Features

- **Fast** - Pure bash, starts instantly
- **Lightweight** - Single script, ~40 lines, no runtime dependencies
- **Visual feedback** - Rofi popup while recording (won't forget to stop)
- **Configurable** - Works with WhisperX, OpenAI-compatible APIs, and other self-hosted backends
- **Wayland native** - Uses `wtype` for reliable text input

## Dependencies

```bash
# Arch Linux
sudo pacman -S pipewire curl rofi wtype libnotify

# Ubuntu/Debian
sudo apt install pipewire curl rofi wtype libnotify-bin
```

You'll also need a self-hosted Whisper API server such as:
- [WhisperX](https://github.com/m-bain/whisperX)
- [faster-whisper-server](https://github.com/fedirz/faster-whisper-server)
- Any OpenAI-compatible speech-to-text API

## Installation

```bash
# Clone the repo
git clone https://github.com/jonathangeller/whisper-stt-linux.git
cd whisper-stt-linux

# Copy script to your scripts directory
mkdir -p ~/.config/hypr/scripts
cp whisper-stt.sh ~/.config/hypr/scripts/
chmod +x ~/.config/hypr/scripts/whisper-stt.sh
```

## Configuration

Edit the config section at the top of `whisper-stt.sh`:

```bash
# ============ CONFIGURATION ============
WHISPER_URL="http://192.168.1.81:9001/transcribe"
FILE_PARAM="audio"          # Field name for file upload: "audio" or "file"
TEXT_FORMAT_PARAM="format"  # Parameter for text-only response: "format" or "response_format"
TEXT_FORMAT_VALUE="text"    # Value for text format: "text"
# =======================================
```

### Common API configurations

| API Type | FILE_PARAM | TEXT_FORMAT_PARAM | TEXT_FORMAT_VALUE |
|----------|------------|-------------------|-------------------|
| WhisperX | audio | format | text |
| OpenAI-compatible | file | response_format | text |

## Keybinding Setup

### Hyprland

Add to `~/.config/hypr/bindings.conf` or `~/.config/hypr/hyprland.conf`:

```conf
bindd = SUPER SHIFT, R, Speech to Text, exec, ~/.config/hypr/scripts/whisper-stt.sh
```

### Sway

Add to `~/.config/sway/config`:

```conf
bindsym $mod+Shift+r exec ~/.config/hypr/scripts/whisper-stt.sh
```

### i3

Add to `~/.config/i3/config`:

```conf
bindsym $mod+Shift+r exec ~/.config/hypr/scripts/whisper-stt.sh
```

## Usage

1. Press your keybind (e.g., `SUPER+SHIFT+R`) to start recording
2. A rofi popup appears showing "Recording..."
3. Press `Enter` or `Escape` to stop recording
4. Text is transcribed and typed at your cursor position

## Customization

### Rofi theme

Change the rofi theme by editing the script:

```bash
# Use your own theme
echo "Stop Recording" | rofi -dmenu -p "Recording..." -theme ~/.config/rofi/your-theme.rasi
```

### Different recorder

Replace `pw-record` with your preferred audio recorder:

```bash
# Using parecord (PulseAudio)
parecord "$AUDIO_FILE" &

# Using arecord (ALSA)
arecord -f cd "$AUDIO_FILE" &
```

## License

MIT

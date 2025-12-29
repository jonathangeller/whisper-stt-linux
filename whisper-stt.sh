#!/bin/bash
# STT using Whisper API with popup dialog

# ============ CONFIGURATION ============
WHISPER_URL="http://192.168.1.81:9001/transcribe"
FILE_PARAM="audio"          # Field name for file upload: "audio" or "file"
TEXT_FORMAT_PARAM="format"  # Parameter for text-only response: "format" or "response_format"
TEXT_FORMAT_VALUE="text"    # Value for text format: "text"
# =======================================

AUDIO_FILE="/tmp/whisper-stt-recording.wav"

# Start recording in background
pw-record --target=@DEFAULT_AUDIO_SOURCE@ "$AUDIO_FILE" &
PID=$!

# Show blocking popup - waits for Enter/click
echo "Stop Recording" | rofi -dmenu -p "Recording..." -theme ~/.config/rofi/oled-black.rasi > /dev/null 2>&1

# Stop recording
kill "$PID" 2>/dev/null
wait "$PID" 2>/dev/null

notify-send -t 1500 "STT" "Transcribing..."

# Send to Whisper API
TEXT=$(curl -s -X POST "$WHISPER_URL" -F "$FILE_PARAM=@$AUDIO_FILE" -F "$TEXT_FORMAT_PARAM=$TEXT_FORMAT_VALUE")

# Type the result
if [[ -n "$TEXT" ]]; then
    wtype "$TEXT"
    notify-send -t 1500 "STT" "Done"
else
    notify-send -t 2000 "STT" "No transcription received"
fi

rm -f "$AUDIO_FILE"

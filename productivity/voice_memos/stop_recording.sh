#!/bin/bash

# Check if a recording is in progress
if [ ! -f /tmp/recording.pid ]; then
  echo "No recording in progress."
  exit 1
fi

# Get the process ID of QuickTime Player
PID=$(cat /tmp/recording.pid)

# Set the filename for the new memo
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
OUTPUT_PATH="$HOME/Documents/voice_memos/memos/${TIMESTAMP}.m4a"

# Stop the recording and save the file using AppleScript
osascript <<EOF
tell application "QuickTime Player"
  set the_recording to document 1
  stop the_recording
  export the_recording in POSIX file "$OUTPUT_PATH"
  close the_recording
  quit
end tell
EOF

# Remove the PID file
rm /tmp/recording.pid

echo "Recording stopped and saved to ${OUTPUT_PATH}"

# Transcribe the new memo
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
echo "Starting transcription..."
python3 "${SCRIPT_DIR}/transcribe_memo.py" "${OUTPUT_PATH}"

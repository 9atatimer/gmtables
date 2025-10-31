#!/bin/bash

# Check if a recording is already in progress
if [ -f /tmp/recording.pid ]; then
  echo "A recording is already in progress."
  exit 1
fi

# Create memos directory if it doesn't exist
mkdir -p ~/Documents/voice_memos/memos

# Start a new audio recording with QuickTime Player using AppleScript
osascript <<'EOF'
tell application "QuickTime Player"
  set new_recording to new audio recording
  tell new_recording
    start
  end tell
end tell
EOF

# Save the process ID of QuickTime Player
pgrep "QuickTime Player" > /tmp/recording.pid

echo "Recording started..."

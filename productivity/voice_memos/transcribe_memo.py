import whisper
import sys
import os


def transcribe_memo(audio_path):
    """
    Transcribes an audio file using Whisper and saves the transcription
    to a text file.
    """
    print("Loading Whisper model...")
    model = whisper.load_model("base")

    print(f"Transcribing {audio_path}...")
    result = model.transcribe(audio_path)

    transcription_path = os.path.splitext(audio_path)[0] + ".txt"
    with open(transcription_path, "w") as f:
        f.write(result["text"])

    print(f"Transcription saved to {transcription_path}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python transcribe_memo.py <audio_file_path>")
        sys.exit(1)

    audio_file = sys.argv[1]
    if not os.path.exists(audio_file):
        print(f"Error: Audio file not found at {audio_file}")
        sys.exit(1)

    transcribe_memo(audio_file)

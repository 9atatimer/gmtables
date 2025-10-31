# Setup Guide for Voice Memos

This guide will walk you through setting up keyboard shortcuts to start and stop voice memo recordings using macOS's built-in Automator.

## Prerequisites

1.  **Python 3:** Ensure you have Python 3 installed on your Mac.
2.  **Whisper:** The required Python libraries for transcription should be installed. If you haven't already, run the following command in your terminal:
    ```bash
    pip install -r requirements.txt
    ```

## Step 1: Create an Automator Quick Action for Starting a Recording

1.  **Open Automator:** You can find it in your `/Applications` folder.
2.  **Create a New Document:** Click "New Document".
3.  **Choose "Quick Action":** Select this as the type for your new document.
4.  **Configure the Quick Action:**
    *   In the top-right of the window, set "Workflow receives current" to **no input**.
    *   In the "Actions" library on the left, find the **Run Shell Script** action and drag it to the right-hand panel.
5.  **Add the Script:**
    *   In the "Run Shell Script" action, paste the following line, making sure to replace `</path/to/your/repo>` with the actual, absolute path to this project's directory:
        ```bash
        /bin/bash </path/to/your/repo>/productivity/voice_memos/start_recording.sh
        ```
6.  **Save the Quick Action:**
    *   Go to `File > Save`.
    *   Name it `Start Voice Memo` and click "Save".

## Step 2: Create an Automator Quick Action for Stopping a Recording

1.  **Create another Quick Action:** Follow the same steps as above (1-4).
2.  **Add the Script:**
    *   In the "Run Shell Script" action, paste the following line, again replacing `</path/to/your/repo>` with the absolute path to this project:
        ```bash
        /bin/bash </path/to/your/repo>/productivity/voice_memos/stop_recording.sh
        ```
3.  **Save the Quick Action:**
    *   Go to `File > Save`.
    *   Name it `Stop Voice Memo` and click "Save".

## Step 3: Assign Keyboard Shortcuts

1.  **Open System Settings:** Go to the Apple menu > System Settings.
2.  **Go to Keyboard:** Click on "Keyboard" in the sidebar, then "Keyboard Shortcuts...".
3.  **Find Your Quick Actions:** In the left-hand panel, select "Services". In the right-hand panel, scroll down to the "General" section. You should see "Start Voice Memo" and "Stop Voice Memo".
4.  **Assign Shortcuts:**
    *   Click on "none" next to each Quick Action to assign a shortcut.
    *   Choose a key combination that you'll remember, for example:
        *   `Control + Option + Command + R` for starting.
        *   `Control + Option + Command + S` for stopping.

## Important Notes

*   **Permissions:** The first time you run your shortcuts, macOS may ask for permission for Automator, QuickTime Player, or other applications to control your computer. You will need to grant these permissions.
*   **File Locations:** Your recorded voice memos (as `.m4a` files) and their transcriptions (as `.txt` files) will be saved in `~/Documents/voice_memos/memos`.

You're all set! You can now use your new keyboard shortcuts to record and transcribe voice memos.

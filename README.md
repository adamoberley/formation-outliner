# Formation Outliner

This tool turns a YouTube formation session (a single video **or a whole playlist**, including unlisted ones) into a written transcript and a clean outline — automatically, on your own Mac. Nothing gets uploaded anywhere, and you don't need any accounts, logins, or subscriptions.

You set it up once (about 10–15 minutes, mostly waiting on downloads). After that, making an outline is one copy-paste.

## What you need

- A Mac with an Apple chip (any Mac from about 2021 or newer — check  → About This Mac; it should say "Apple M1/M2/M3/M4...")
- About 15GB of free disk space (for the AI models it downloads once)
- The YouTube link of the video or playlist

---

## Part 1 — One-time setup

### Step 1: Download this tool

1. On this page, click the green **<> Code** button (top right of the file list).
2. Click **Download ZIP**.
3. Open your **Downloads** folder and double-click **formation-outliner-main.zip**. That creates a folder called **formation-outliner-main**. Leave it there.

### Step 2: Open Terminal

Terminal is an app that's already on your Mac. It's just a window where you type commands instead of clicking buttons.

1. Press **Cmd + Space** (the ⌘ key and the space bar together).
2. Type `terminal` and press **Enter**.
3. A plain window opens with some text and a blinking cursor. That's it — you type here and press Enter to run things.

### Step 3: Point Terminal at the downloaded folder

1. In the Terminal window, type `cd ` — that's the letters **cd** followed by **one space**. Don't press Enter yet.
2. Now drag the **formation-outliner-main** folder from your Downloads folder and drop it onto the Terminal window. Terminal fills in the folder's location for you.
3. Press **Enter**.

### Step 4: Run the setup

1. Type this and press **Enter**:
   ```
   zsh setup.sh
   ```
2. Now be patient — it downloads and installs everything it needs. **Things to expect:**
   - It may ask for your **Mac login password**. Type it and press Enter. **The cursor won't move and nothing will appear as you type — that's normal.** It's still working.
   - It may ask you to press Enter to confirm installing something called Homebrew. Press Enter.
   - The big AI model download is several GB, so this step can take a while depending on your internet. Progress bars will crawl along. Just let it run.
3. You're done when you see **=== Done! ===**.
4. **Quit Terminal completely** (Cmd + Q). This matters — the next part needs a fresh window.

If it instead stops with a message about disk space, free up some room (empty the Trash, delete old videos/downloads) and run `zsh setup.sh` again.

---

## Part 2 — Making outlines (every time)

1. In YouTube, copy the link of the video **or the whole playlist** (in the address bar, or Share → Copy link).
2. Open **Terminal** (Cmd + Space, type `terminal`, Enter).
3. Type `outline `, then a quote mark `"`, then paste your link (Cmd + V), then a closing quote `"`. It should look like:
   ```
   outline "https://www.youtube.com/playlist?list=ABC123..."
   ```
   The quote marks matter — always include them.
4. Press **Enter** and let it work. Rough guide: **5–10 minutes per hour of video.** For a whole playlist you can start it and walk away. (The very first video ever also downloads one more model, ~1.5GB — one time only.)

### Where the results go

Open **Finder → Go menu → Home** and you'll see a folder called **FormationOutlines**. Inside, for each video:

| File | What it is |
|---|---|
| `Video_Title.outline.md` | **The outline** — double-click to open |
| `Video_Title.txt` | The full transcript |
| `Video_Title.srt` | The transcript with timestamps |
| `audio` folder | The downloaded audio files |

The `.outline.md` file is just text — it opens in TextEdit, or paste it into Word or Google Docs.

---

## If something goes wrong

- **It stopped or you closed the window by accident?** No problem. Run the exact same `outline "..."` command again — it skips everything already finished and picks up where it left off.
- **`command not found: outline`?** Quit Terminal completely (Cmd + Q) and open a new window. If it still happens, re-run Part 1 from Step 3.
- **An outline file says "OUTLINE FAILED"?** Take a screenshot of the Terminal window and send it to whoever gave you this link — it's fixable.
- Anything else: screenshot the Terminal window and send it over. The messages usually say exactly what's wrong.

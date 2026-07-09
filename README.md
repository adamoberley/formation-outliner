# Formation Outliner

Turn a YouTube formation session (a single video **or a whole playlist**, including unlisted ones) into a transcript and a clean Markdown outline — with one command, entirely on your Mac. Nothing is uploaded anywhere and no accounts or API keys are needed.

Under the hood: **yt-dlp** downloads the audio → **Whisper** (mlx-whisper) transcribes it locally with timestamps → **Gemma 3** (a local AI model, via Ollama) writes the outline.

## Requirements

- A Mac with Apple Silicon (M1 or newer)
- About 15GB of free disk space (for the AI models — one-time download)

## Setup (one time, ~10 minutes)

1. Click the green **Code** button on this page → **Download ZIP**, and unzip it (or `git clone` if you're comfortable with that).
2. Open the **Terminal** app (press Cmd+Space, type "Terminal", press Enter).
3. Drag the unzipped folder onto the Terminal window after typing `cd ` (note the space), then press Enter.
4. Run:
   ```sh
   zsh setup.sh
   ```
   It may ask for your Mac password (for installing Homebrew). The model downloads are a few GB, so give it a while.
5. When it says **Done!**, close Terminal and open a new window.

## Using it

Paste a YouTube link (video or playlist) into:

```sh
outline "https://www.youtube.com/playlist?list=YOUR_PLAYLIST_LINK"
```

Then let it run — roughly 5–10 minutes per hour of video. Everything lands in the **FormationOutlines** folder in your home folder:

| File | What it is |
|---|---|
| `<Title>.outline.md` | **The outline** (open with any text editor) |
| `<Title>.txt` | Full transcript |
| `<Title>.srt` | Transcript with timestamps |
| `audio/<Title>.m4a` | The downloaded audio |

It's safe to interrupt and re-run — it skips anything already finished, so you can point it at a big playlist and walk away.

## Tips

- To put results somewhere else: `outline "<url>" ~/Documents/Formation`
- The very first video also downloads the Whisper model (~1.5GB, one time).
- If a link has an `&` in it, keep the quotes around the URL — they matter.
- Something goes wrong? Just run the same command again; it picks up where it left off.

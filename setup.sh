#!/bin/zsh
# One-time setup for the "outline" tool (YouTube -> transcript -> outline, all local).
# Run with:  zsh setup.sh
set -euo pipefail

echo "=== Formation Outliner setup ==="

# Need ~15GB free: Gemma model (up to 8GB) + Whisper model (~1.5GB) + working room
FREE_GB=$(df -g / | awk 'NR==2 {print $4}')
if (( FREE_GB < 15 )); then
  echo "ERROR: Only ${FREE_GB}GB free disk space — need at least 15GB for the AI models."
  echo "Free up some space and run this again."
  exit 1
fi

# 1. Homebrew
if ! command -v brew >/dev/null; then
  echo "==> Installing Homebrew (you may be asked for your Mac password)..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"

# 2. Core tools
echo "==> Installing ffmpeg, yt-dlp, jq, uv, ollama..."
brew list ffmpeg >/dev/null 2>&1 || brew install ffmpeg
brew list yt-dlp >/dev/null 2>&1 || brew install yt-dlp
brew list jq     >/dev/null 2>&1 || brew install jq
brew list uv     >/dev/null 2>&1 || brew install uv
brew list ollama >/dev/null 2>&1 || brew install ollama

# 3. Local Whisper (transcription)
command -v mlx_whisper >/dev/null 2>&1 || { echo "==> Installing mlx-whisper..."; uv tool install mlx-whisper; }

# 4. Start Ollama and pull Gemma sized to this Mac's RAM
if ! curl -s --max-time 2 http://localhost:11434/api/tags >/dev/null; then
  echo "==> Starting Ollama..."
  brew services start ollama >/dev/null 2>&1 || (ollama serve >/dev/null 2>&1 &)
  for i in {1..30}; do curl -s --max-time 2 http://localhost:11434/api/tags >/dev/null && break; sleep 1; done
fi
RAM_GB=$(( $(sysctl -n hw.memsize) / 1073741824 ))
if (( RAM_GB >= 16 )); then GEMMA="gemma3:12b"; else GEMMA="gemma3:4b"; fi
echo "==> ${RAM_GB}GB RAM detected — downloading $GEMMA (this is a few GB, one time only)..."
ollama list 2>/dev/null | grep -q "^$GEMMA" || ollama pull "$GEMMA"

# 5. Install the outline command
SCRIPT_DIR="${0:a:h}"
mkdir -p "$HOME/.local/bin"
cp "$SCRIPT_DIR/outline" "$HOME/.local/bin/outline"
chmod +x "$HOME/.local/bin/outline"
if ! grep -q '.local/bin' "$HOME/.zshrc" 2>/dev/null; then
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
fi

echo ""
echo "=== Done! ==="
echo "Open a NEW Terminal window, then run:"
echo '  outline "https://www.youtube.com/playlist?list=YOUR_PLAYLIST"'
echo "Outlines will appear in ~/FormationOutlines/"
echo "(First transcription downloads the Whisper model, ~1.5GB, one time only.)"

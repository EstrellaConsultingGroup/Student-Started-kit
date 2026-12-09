#!/usr/bin/env bash
# Student Starter Kit installer: copies the video editing skills into ~/.claude/skills and sets up
# the editing engine (Python, MediaPipe, OpenCV, Whisper captions, yt-dlp). Safe to run again.
HERE="$(cd "$(dirname "$0")" && pwd)"
SK="$HOME/.claude/skills"; mkdir -p "$SK"

echo "== Student Starter Kit: installing video editing skills"

# 0. ffmpeg is the one thing we can't install for you everywhere
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "!! ffmpeg is missing. Install it, then run this again:"
  echo "   Mac:     brew install ffmpeg"
  echo "   Windows: winget install ffmpeg   (then run this script from WSL or Git Bash)"
  echo "   Linux:   sudo apt-get install -y ffmpeg"
  exit 1
fi

# 1. copy every skill (over any older version; the effects skill keeps its .venv)
n=0
for d in "$HERE"/skills/*/; do
  name="$(basename "$d")"; mkdir -p "$SK/$name"; cp -R "$d." "$SK/$name/" && n=$((n + 1))
done
echo "   copied $n skills into $SK"

# 2. Linux without a desktop: MediaPipe needs EGL/GLES
if [ "$(uname)" = "Linux" ] && ! ldconfig -p 2>/dev/null | grep -q libEGL.so.1; then
  if [ "$(id -u)" = "0" ] && command -v apt-get >/dev/null; then
    apt-get install -y -q libegl1 libgles2 >/dev/null 2>&1 || { apt-get update -q >/dev/null 2>&1 && apt-get install -y -q libegl1 libgles2 >/dev/null 2>&1; } || true
  else
    echo "   note: if face tracking fails, run: sudo apt-get install -y libegl1 libgles2"
  fi
fi

# 3. the engine's Python environment (MediaPipe, OpenCV, Pillow)
echo "== Setting up the editing engine (first run takes a few minutes)"
bash "$SK/effects/scripts/setup.sh" || { echo "!! engine setup failed: read the line above, fix it, and run this again"; exit 1; }

# 4. speech-to-text for captions (av<16 keeps faster-whisper 1.2 working)
PY="$SK/effects/.venv/bin/python"
"$PY" -c "import faster_whisper" 2>/dev/null || "$PY" -m pip install -q faster-whisper "av<16" || echo "!! caption setup failed; run: $PY -m pip install faster-whisper 'av<16'"

# 5. yt-dlp, so you can give Claude a link instead of a file (optional)
"$PY" -c "import yt_dlp" 2>/dev/null || "$PY" -m pip install -q yt-dlp >/dev/null 2>&1 || true

echo ""
echo "== Done. Open Claude Code and say: \"edit my video talk.mp4 in the creator punchy style\""

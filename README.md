# Student Starter Kit: edit your videos with Claude

Seven of my top editing styles, plus the animations and transitions in them, packaged so your Claude can edit your talking-head videos for you. Every style is a full edit, not one effect: a colour grade, captions synced to your words, zooms and slam words on your key words, smooth transitions on every cut, sound effects, and your voice levelled for TikTok and Reels.

You talk to Claude in plain English. You don't need to know any editing software.

> *"Edit talk.mp4 in the creator punchy style."*
> *"Which style fits this video?"*
> *"Make the slam word say 10X instead, and move the zoom to 0:04."*

## The 7 styles

| | Style | The look | Best for |
|---|---|---|---|
| <img src="docs/frames/creator-punchy.jpg" width="110"> | **Creator Punchy** | Tight jump cuts, alternating punch-ins with whooshes, bold captions with the spoken word in yellow, a giant word slamming in behind you | Tips, hot takes, high-retention videos |
| <img src="docs/frames/editing-details.jpg" width="110"> | **Editing Details** | The polish pass: jump cuts, gentle zooms with soft whooshes, clean captions, a progress bar | A subtle, professional finish on any video |
| <img src="docs/frames/ugc-storytelling.jpg" width="110"> | **UGC Storytelling** | Native look: jump cuts, a hook box for the first 3 seconds, white-box captions, nothing flashy | Ads, testimonials, authentic TikToks |
| <img src="docs/frames/motion-storytelling.jpg" width="110"> | **Motion Storytelling** | Cinematic warm grade, slow pushes, giant kinetic words behind you, flash transitions, serif captions | Stories, launches, big statements |
| <img src="docs/frames/sticker-transitions.jpg" width="110"> | **Sticker Transitions** | Colourful stripe, blob and torn-paper wipes between sentences, stickers on key words, bubbly captions | Fun, fast, list-style videos |
| <img src="docs/frames/tech-walkthrough.jpg" width="110"> | **Tech Walkthrough** | Cool crisp grade, viewfinder frame with REC and timecode, code chips typing out key words, mono captions | Tutorials, tools, AI, how-tos |
| <img src="docs/frames/glass-pro.jpg" width="110"> | **Glass Pro** | Clean bright grade, captions on frosted-glass pills, glass quote cards with your key line, a progress bar | Coaches, consultants, founders |

On top of the styles, Claude can add any of **51 single effects** (spotlights, checklists, arrows, follow buttons, speed ramps and more) and **19 style layers** to any video. Just ask: *"add a follow button at the end"*.

## Install (one time, about 5 minutes)

You need [Claude Code](https://claude.com/claude-code), [ffmpeg](https://ffmpeg.org/download.html) and Python 3.10 or newer.

**Easiest:** open Claude Code and paste this:

```
Clone https://github.com/EstrellaConsultingGroup/Student-Started-kit and run its install.sh for me.
```

**Or in a terminal:**

```bash
git clone --depth 1 https://github.com/EstrellaConsultingGroup/Student-Started-kit
bash Student-Started-kit/install.sh
```

Don't have ffmpeg? Mac: `brew install ffmpeg`. Windows: `winget install ffmpeg`, then use WSL or Git Bash for the install. Linux: `sudo apt-get install -y ffmpeg`.

The installer copies 10 skills into `~/.claude/skills`, then sets up the editing engine (MediaPipe face tracking, OpenCV and Whisper for captions). It's safe to run again any time, for example after you pull an update. The first time you edit, Claude downloads a small speech-to-text model.

## How to use it

1. Put your video somewhere Claude can reach it (for example your Desktop), filmed **vertical (9:16)**.
2. Open Claude Code in that folder and ask, for example: *"Edit talk.mp4 in the glass pro style. My handle is @yourname."*
3. Claude transcribes your video and shows you a **storyboard**: what happens on each line and why, plus a few check frames. Say *"looks good"* or ask for changes.
4. Claude renders the video, runs a **quality check** (loudness, format, captions matching your words, nothing on your face or under the app's buttons) and tells you where the file is.
5. Watch it once before you post. Add music in CapCut or the app itself, since no music is included.

### Prompts that work well

| You want | Say |
|---|---|
| A recommendation | *"Which of my styles fits this video best?"* |
| A specific style | *"Edit talk.mp4 in the sticker transitions style"* or type `/style-sticker-transitions` |
| Fewer pauses | *"Cut all the pauses"* (the jump-cut styles do this automatically) |
| Your colours | *"Use #FF2A7B as the highlight colour"* |
| A fix | *"The caption covers my chin at 0:07, move it up"* / *"Make the slam word say FREE"* |
| A call to action | *"End with 'Follow @yourname for part 2'"* |
| Skip the storyboard | *"Just do it, no storyboard"* |
| A check before posting | *"Is final.mp4 ready to post?"* or `/video-quality-check` |
| Captions for posting | *"Write a TikTok and Instagram caption for this video"* |

**Tips for the best result:** film in good light, keep your face in the middle third of the frame, talk in short sentences, and use clips under 3 minutes. Rendering takes about 7 times the video's length on a laptop (a 30-second video takes about 3–4 minutes).

## What's inside

```
install.sh                   one-command setup
skills/
  video-styles/              the hub: workflow, style picker, layer reference, the editing engine
    EDITING-RULES.md         the rules every edit follows (section 0: the ground rules)
    styles.json              the 7 style recipes
    scripts/style.py         the engine: prep -> plan -> render
  style-<name>/SKILL.md      one skill per style: the look, the recipe, tuning tips
  effects/                   51 single effects + face/body tracking (bundled, MIT)
  video-quality-check/       pre-post checks and a contact sheet with the app's safe zone
docs/frames/                 preview frames
```

How the engine works, if you're curious (Claude runs this for you):

```bash
PY=~/.claude/skills/effects/.venv/bin/python
ST=~/.claude/skills/video-styles/scripts/style.py
$PY $ST prep talk.mp4 --jumpcut                                    # transcribe + cut the pauses
$PY $ST plan creator-punchy talk_cut.mp4                           # an editable plan (JSON)
$PY $ST render talk_cut_creator-punchy.json talk_cut.mp4 check.png --still 3.2,9.5   # check frames
$PY $ST render talk_cut_creator-punchy.json talk_cut.mp4 final.mp4                   # full render + sound
$PY ~/.claude/skills/video-quality-check/scripts/qc.py final.mp4 --words talk_cut.words.json
```

The plan is a list of timed layers. Claude (or you) can change a word, move a moment, delete a layer or add an effect before rendering.

## Troubleshooting

- **"NEED_FFMPEG" or "NEED_PYTHON"**: install the missing piece (see Install) and run `install.sh` again.
- **Face tracking errors on Linux**: `sudo apt-get install -y libegl1 libgles2`.
- **Captions misheard a name or number**: tell Claude the right spelling; it fixes the transcript and re-renders.
- **Something looks off**: describe it in plain words ("the zoom is too strong", "too busy"). Claude edits the plan.

Only edit footage you own or have permission to use.

## Credits and licence

Built from the [Video Editing Blueprint](https://github.com/EstrellaConsultingGroup/Video-editing-blueprint) by Estrella Consulting Group, which has 23 styles, learning a style from a reference video, and writing skills.

- `skills/effects` is [claude-video-effects](https://github.com/Vibha-Ramprakash/claude-video-effects) by Vibha Ramprakash (MIT), bundled unchanged. Its fonts are under the SIL Open Font License and its models under MIT (YuNet) and Apache 2.0 (MediaPipe Selfie Segmenter).
- The editing rules, the quality check's thresholds and the Glass Pro look are adapted from [blotato/contentskills](https://github.com/blotato/contentskills) by Blotato (MIT). Fonts in `skills/video-styles/fonts` are under the SIL Open Font License, with their licence files.
- The styles are original implementations of common creator editing genres and don't copy any creator's templates.

MIT, Copyright (c) 2026 Estrella Consulting Group. Bundled parts keep their own licences: see [`LICENSE`](LICENSE).

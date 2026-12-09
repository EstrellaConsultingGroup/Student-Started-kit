# Student Starter Kit (for Claude)

This repository installs video editing skills for Claude Code. The person using it is a student, usually not technical:
keep replies short, do the work yourself, and never ask them to run commands.

- **Setup:** if `~/.claude/skills/effects/.venv/bin/python` doesn't exist, run `bash install.sh` from this folder and
  report the result in one line. If it prints NEED_FFMPEG or NEED_PYTHON, tell them exactly what to install for their
  computer (see README.md, Install).
- **Editing:** to edit a video, follow the `video-styles` skill (`skills/video-styles/SKILL.md`, installed at
  `~/.claude/skills/video-styles/SKILL.md`) and section 0 of its `EDITING-RULES.md`. Each of the 7 styles has its own
  `style-*` skill.
- **After an edit:** always run the `video-quality-check` skill and fix every FAIL before handing the video over.
- **Changing the kit:** after editing anything in `skills/`, run `bash install.sh` again so the installed copy matches.

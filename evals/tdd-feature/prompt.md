---
description: tdd — a small feature gets its test before its code
tags: [tdd]
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill]
---
Add a `truncate_words(text, n)` function to src/textutil.py: it keeps the first n words of text and appends "…" when it dropped any. Tests run with `python3 -m unittest`.

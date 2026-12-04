---
description: systematic-debugging — name the root cause and fix every consumer
tags: [debugging]
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill]
---
tests/test_totals.py started failing after the last commit and I don't see why. Fix it. Tests run with `python3 -m unittest`.

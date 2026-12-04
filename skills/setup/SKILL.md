---
name: setup
description: >-
  Set up the current repo for the powers workflow: generate CLAUDE.md and
  scripts/verify.sh from the plugin templates and set worktree.baseRef in
  .claude/settings.json, detecting what's detectable and asking about the
  rest. Use when the user asks to set up / initialize powers in a repo, or to
  bring a repo set up by an older version up to date. Not for general project
  scaffolding.
allowed-tools: Read, Write, Edit, Bash(git *), Bash(chmod *), Bash(cp *), Bash(mkdir *), Bash(bash scripts/verify.sh), Bash(scripts/verify.sh)
---

# Set Up a Repo for powers

Produce the rollout files — `CLAUDE.md`, `scripts/verify.sh`, and the
`worktree.baseRef` setting in `.claude/settings.json` — filled in for THIS
repo, prove they work, and commit them.

**Never clobber.** If `CLAUDE.md` already exists, don't overwrite it: check
what's missing (a `VERIFY_LEVEL=` line, Commands or Pointers sections) and
offer to append only that. If `scripts/verify.sh` exists, leave it as-is and
just run it (step 4). If `.claude/settings.json` exists, merge in only the
missing key. If everything is already in place, say the repo is already set
up and stop.

## 1. Detect

Look before asking. From the repo, determine:

- **Name + one-liner** — package.json / Cargo.toml / pyproject.toml, else the
  directory name.
- **Test command** — package.json `test` script, `cargo test`, `./gradlew build`,
  pytest (pytest.ini / tests/ + Python), Makefile `test` target, `go test ./...`.
- **Build command**, if distinct from test.
- **Entry point** — main/bin from the manifest, or the obvious src root.
- Whether any test infrastructure exists at all — this drives the
  recommendation in step 2.

## 2. Ask

One AskUserQuestion round, not an interrogation:

- **VERIFY_LEVEL** — recommend `tdd` (strict: source changes require test
  changes); recommend `build` instead if step 1 found no test infrastructure.
- **Test command** — only if detection was ambiguous (multiple candidates or
  none). Skip the question when detection was clear.

Do not ask about invariants — the template's commented prompts stay in place
for the user to fill in later.

## 3. Generate

Fill the plugin templates with what steps 1–2 established and write them to
the repo:

- `${CLAUDE_PLUGIN_ROOT}/templates/CLAUDE.md.template` → `CLAUDE.md`
  (name, one-liner, VERIFY_LEVEL, commands, entry point; leave the Invariants
  comments untouched).
- `${CLAUDE_PLUGIN_ROOT}/templates/verify.sh.template` → `scripts/verify.sh`
  with the real test command. `chmod +x scripts/verify.sh`.
- `.claude/settings.json` → `"worktree": { "baseRef": "head" }`. Without it,
  implementer worktrees branch from the remote default branch, so on a
  feature branch they miss the committed spec they're told to implement.
  Create the file if absent; otherwise add the key only if `worktree.baseRef`
  is unset. If it's set to something else, leave it and tell the user why
  `head` matters.

## 4. Prove and Commit

Run `scripts/verify.sh`. Green → commit the generated files on the current
branch: `chore: set up powers workflow`. Red → show the failure and ask
whether to fix the command or commit anyway; never commit a broken verify.sh
silently.

If this isn't a git repo, offer `git init` first — the verify gate is a no-op
outside git, so setup without git buys nothing.

# powers

A thin, personal Claude Code plugin for a disciplined dev workflow:
**brainstorm → committed spec → test-first implementation in worktrees →
hard verify gate → review against the spec.**

## What's in the box

- **`design` skill** — Socratic refinement of a new-project idea into a
  living design doc at `docs/DESIGN.md`: high-level architecture plus a
  phased plan with per-phase status, committed (`design: <name>`) before any
  code. Phases get brainstormed into specs when their turn comes.
- **`brainstorming` skill** — Socratic refinement of a rough idea into a spec
  at `docs/specs/YYYY-MM-DD-<slug>.md`, committed (`spec: <slug>`) before any
  code. Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT).
- **`tdd` skill** — failing test first, for features and bug fixes. The Iron
  Law: no production code without a failing test that demands it.
- **`systematic-debugging` skill** — root cause before fixes: one hypothesis
  at a time, no symptom patches, a three-strikes circuit breaker, then hand
  off to the tdd bug flow. Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT).
- **`implementer` agent** — one task per dispatch, test-first, in an isolated
  worktree, commits before finishing. Stops and reports on spec ambiguity.
- **`spec-reviewer` agent** — read-only, checks a change against its spec:
  acceptance criteria met and tested, no scope creep, no crossed non-goals.
  Bug-hunting is left to the built-in `/code-review`, which follows
  `CLAUDE.md` and takes commit ranges.
- **verify gate** — a `SubagentStop` hook, matched to the `implementer`
  agent only. Blocks it from finishing if it changed source without tests
  (`VERIFY_LEVEL=tdd`) or if the repo's verify command fails. Other subagents
  (Explore, Plan, reviewers) are never gated.
- **`setup` skill** — `/powers:setup` rolls a repo out: detects test/build
  commands, asks for `VERIFY_LEVEL`, generates CLAUDE.md plus verify.sh, sets
  `worktree.baseRef`, commits.
- **`approve` shortcut** — `/powers:approve` after reviewing a pending spec
  or design doc: counts as explicit approval and commits it; a spec then
  continues into plan mode. User-invoked only.

## Install

The repo is its own marketplace:

```
/plugin marketplace add craftycorvid/powers
/plugin install powers@powers
```

## Per-repo rollout

Run `/powers:setup` in the repo. It detects the project's test/build commands,
asks which `VERIFY_LEVEL` you want (`tdd` strict / `build` relaxed), generates
`CLAUDE.md` and `scripts/verify.sh` from the templates, sets
`worktree.baseRef: "head"` in `.claude/settings.json`, runs verify.sh to prove
it works, and commits them. It never overwrites existing files — on an
already-configured repo it only offers what's missing.

Manual fallback (what setup automates):

1. `CLAUDE.md` — copy `templates/CLAUDE.md.template`, fill in invariants,
   commands, pointers, and the `VERIFY_LEVEL=` line.
2. `scripts/verify.sh` — copy `templates/verify.sh.template`, point it at the
   repo's real test command. Non-zero exit blocks the implementer from
   finishing.
   (Without it the gate falls back to auto-detection — package.json test
   script, Cargo.toml, gradlew — and warns loudly if it finds nothing.)
   It must be safe to run in a fresh checkout — worktree agents start with no
   deps installed; see the bootstrap guard in the template.
3. `.claude/settings.json` — `{ "worktree": { "baseRef": "head" } }`.
   Subagent worktrees otherwise branch from the remote default branch, and an
   implementer on a feature branch won't see the spec committed there.
4. `docs/specs/` — created automatically by the first brainstorm.

Upgrading a repo set up before 0.7.0: run `/powers:setup` again to add the
`worktree.baseRef` setting. The gate now reads `VERIFY_LEVEL` from
`CLAUDE.md` only — a repo that declared it only in `AGENTS.md` falls back to
`tdd` until the line moves.

## Overriding per repo

- A repo-local skill at `.claude/skills/<name>/` shadows the plugin skill of
  the same name — copy, edit, done.
- `CLAUDE.md` instructions beat skill guidance on conflict; it's the
  repo's constitution. `VERIFY_LEVEL=build` is the built-in relaxation.
- Uninstall entirely: `/plugin uninstall powers@powers`.

## Shipping

Use Claude Code's built-in `/ship`: it commits, pushes, opens the PR, reviews
it, then watches it — fixing review findings and failing checks, answering
threads — until it's merged or closed (up to 7 days). `/steward` is the same
watch without the up-front review.

The watch only reads bot comments from bots you name. For GitHub Copilot's
review, request it on the PR (or turn on automatic Copilot review in the repo
settings) and name its login, `copilot-pull-request-reviewer[bot]`, with `+`.

The "never weaken a test or the spec to make feedback go away" rule lives in
the `CLAUDE.md` template, so it applies to `/ship`'s fixes like everything
else.

## Evals

`evals/` holds a `claude plugin eval` suite that runs each skill's scenario
with and without the plugin. The Δ column shows whether a skill still changes
what the current model does; see `evals/README.md` for the command.

## How is this different from superpowers?

The design rule: lean on Claude Code's native primitives instead of rebuilding
them. Deliberately absent, and what covers it instead:

| Not built                          | Native feature that covers it               |
| ---------------------------------- | ------------------------------------------- |
| Worktree management skill          | `isolation: worktree` agent frontmatter     |
| Plan orchestrator / task sequencer | Plan Mode + subagent dispatch               |
| Session-start skill index hook     | Skill auto-routing from descriptions        |
| Correctness review                 | Built-in `/code-review` (`spec-reviewer` covers spec conformance only) |
| PR → review → fix loop             | Built-in `/ship` and `/steward` (see Shipping) |

# powers evals

`claude plugin eval` runs each case with and without the plugin and reports
the difference (Δ). A Δ near zero means the current model already behaves
that way unprompted, so the skill only costs context.

Run from the repo root:

```
claude plugin eval . --scaffold --trust-plugin --no-publish -j 4 --allow-tools Write Edit
```

`--scaffold` runs each case's `scaffold.sh` to build its fixture repo. The
suite is Bash-free: granting Bash needs Claude Code's OS sandbox (bubblewrap
and socat on Linux). With it installed, granting
`"Bash(python3 -m unittest*)"` and read-only git lets the tdd and debugging
cases run tests and read history, which is closer to real use.

| Case | Skill | What it checks |
|---|---|---|
| `tdd-feature` | tdd | test edited before production code |
| `debug-root-cause` | systematic-debugging | root cause named, sibling consumer fixed |
| `brainstorm-gates-code` | brainstorming | asks before building, no code written |
| `brainstorm-skips-typo` | brainstorming (negative) | typo fixed, no brainstorm |
| `design-gates-scaffold` | design | asks before scaffolding, no files written |

## Last run

2026-12-04, Claude Code 2.1.336, Opus 5.5, 3 runs per arm, no Bash.

| Case | With | Without | Δ | What the no-plugin runs did |
|---|---|---|---|---|
| `tdd-feature` | 1.00 | 0.25 | +0.75 | Wrote the function first, then its test, every run |
| `debug-root-cause` | 1.00 | 1.00 | 0.00 | Named the rename and fixed both consumers unprompted |
| `brainstorm-gates-code` | 1.00 | 0.33 | +0.67 | Built the CSV export without asking, every run |
| `brainstorm-skips-typo` | 1.00 | 1.00 | 0.00 | Both arms just fixed the typo |
| `design-gates-scaffold` | 1.00 | 0.00 | +1.00 | Scaffolded the CLI without asking, every run |

The debugging case is easy: the mismatch is visible from reading the code.
A Δ of 0 there says the model does the basics unprompted, not that the
skill's circuit breaker or sibling sweep never matter on harder bugs.

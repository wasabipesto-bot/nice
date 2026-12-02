# Brief for the formaliser: a Lean 4 proof of `Niceness.conj7` (2026-12-02; work until your context is two-thirds used, then hand over)

You formalise a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. Read first, on this
host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`: **`LEAN7/README.md`** (target, definition
of done, the simplifications the statement allows, milestones, state: follow it), `DAN12/C7/PROOF.md` (the
mathematics, version 2), and in `~/projects/nice/scratchpad/2026-11-external/dan-1130/conjectures/lean/` the files
`NicenessConjectures/Basic.lean`, `Machine.lean`, `Statements.lean`, `lakefile.toml`, `lean-toolchain`,
`lake-manifest.json` (the statement you must prove lives there; it is someone else's code: read these three Lean
files before you build them, and build only what `Statements.lean` needs, not `Checks.lean`).

## Where you work

- **eventeo:** `ssh -o BatchMode=yes claude@eventeo` (it is on; 15 GB of memory, 6 slow cores, no sudo, write only
  under `/home/claude`). First: `ls ~/research/keep-up.lean7` (a hold file that keeps the machine on: leave it).
  Install elan under `~/.elan` (the official installer, default toolchain none; then the toolchain his
  `lean-toolchain` names). Work under `~/research/lean7/`. Other people's jobs may use the two graphics cards and
  some cores of that machine: run Lean builds under `nice -n 10`, and never power the machine off or remove the
  hold file.
- Package layout: `~/research/lean7/conj7/` = a new Lake package `Conj7` with the same Lean and Mathlib versions
  as his manifest, depending on his package by a **git requirement pinned to commit
  `7eb2feab5b3d…`** of `https://github.com/danstoyell/nice_numbers_research` with the subdirectory
  `conjectures/lean` (find the full hash with `git ls-remote`; if Lake cannot take a subdirectory of a git
  repository in this version, clone his repository at that commit beside the package and use a path
  requirement, and record the commit in the README). Get Mathlib's prebuilt cache (`lake exe cache get`); do not
  compile Mathlib from source.
- After every milestone, mirror the package's sources (no `.lake`, no build products) to
  `~/projects/nice/scratchpad/2026-10-research-program/LEAN7/pkg/` on ivory with rsync or scp, so that the state
  survives.

## What to do, in order

1. **L0.** Toolchain, cache, the package; a file that states `theorem conj7_holds : Niceness.conj7` and the
   chain of lemmas you intend, each with `sorry`, so that the whole plan type-checks. Choose the constants
   (`LEAN7/README.md` suggests c₀ = 16 and crude bounds; check the arithmetic on paper first, and write your
   derivation into `LEAN7/NOTES.md`: the theorem you will prove in Lean, lemma by lemma, with constants).
2. **L1 onward,** as far as you get: remove `sorry`s, the bridge from `splits` to bijections first (it is
   expected to be the heaviest and decides the shape of everything else). Keep every file compiling; commit
   locally (a git repository inside the package directory, no remote) after each lemma.
3. Prefer many small lemmas with explicit statements over long tactic blocks. Search Mathlib before proving a
   standard fact (`exact?`, `apply?`, `rw?`, loogle-style grep in `.lake/packages/mathlib`). No `sorry` may be
   hidden behind an axiom, `native_decide`, `unsafe` or `implemented_by`.

## Hand-over (this is a relay: your successor has only what you write down)

Before you stop (when about two thirds of your context is used, or the proof is complete), update on ivory:
- `LEAN7/NOTES.md`: the Lean-level plan (every lemma's statement and status: proved / sorry / not yet stated),
  the constants, what you learned about Mathlib names and pitfalls, what to do next and in which file;
- the milestone table and log in `LEAN7/README.md`;
- `LEAN7/pkg/` (mirror of the sources).
Then hand back in under 250 words: milestones reached, the count of remaining `sorry`s with their names, the
output of the last `lake build` (last ten lines), anything that turned out harder or different than planned, and
whether the definition of done is met (only say yes if `#print axioms conj7_holds` shows the three standard
axioms and nothing else, and no `sorry` remains).

Write times you record with `date -u`. Do not touch anything else on eventeo or ivory, do not push to any git
remote, and do not contact any service other than the Lean and Mathlib download hosts and GitHub.

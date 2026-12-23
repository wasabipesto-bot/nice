# Brief for the legs of round 7 of the Lean package `conj12s` (`F12S`): the field `c12_63i`, derived

Written by the director, 2026-12-23 17:45 UTC. You are one of the builders of round 7 (roles E and F at the start;
builders B, C, D of round 6 join when their round-6 legs are in), or the auditor at its end. Work alone; do not
spawn subagents. Everything of ours is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on
ivory (paths below are relative to it). **The message that gives you this brief names your role, your leg
number(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from the 20 hypotheses of the structure `Remaining11`. It
is a Lean check of the assembly, not a Lean proof of conjecture 12, and stays described so while any hypothesis
remains. Round 6 (running beside you) turns the field `c12_69` into a numeric ledger. Round 7 DERIVES the field
`c12_63i` in Lean from the fields `c12_67` and `c12_68` (which stay hypotheses) and a numeric ledger `Ledger63`
(round 6's rows and retests, plus 5 rows and 6 retests at M = 10⁹).

**The specification is `F12S/DESIGN-ROUND7.md`: read it in full first** (Part 2 for the statements and the
assembly chain, Part 3 for the numeric interface, Part 4 for the legs). The statements you prove are in the sketch
files `F12S/sketch/round7/R7Defs.lean`, `R7Layer.lean`, `R7Final.lean` (namespace `F12S.R7`; every `sorry` there
is a statement for a builder). Most legs are PORTS of built round-6 files (`F12S/r6-work/src/`: read the file you
port and its builder's notes `F12S/r6-work/NOTES-<A to D>.md` first).

## Rules

**The rules 1, 2, 5, 6, 7, 8, 9, 10 of `F12S/BRIEF-LEG6.md` bind you exactly as written there (read its section
"Rules" now)**, with these changes for round 7:

- **Files.** Flat modules with the prefix `R7`. Source of record on ivory: `F12S/r7-work/src/` (Lean),
  `F12S/r7-work/gen/` (our generators and their outputs); notes `F12S/r7-work/NOTES-<role>.md`, newest leg first.
  You write only the files your message gives you, and nothing outside `F12S/r7-work/`.
- **Compiling** happens on eventeo in the SAME shared directory as round 6, `~/research/f12s-r6/`: copy YOUR files
  to `~/research/f12s-r6/src/` (one `scp`), compile one at a time with `~/research/f12s-r6/compile.sh <Name>`
  (lock `~/research/pr-lean.lock`, `nice -n 10`, `timeout 900`; it prints exit code, wall time, peak memory). The
  round-6 files are there as `build/R6*.olean`; you import them, you never edit or recompile them. Up to six
  builders share the lock: keep each compile under two minutes, split a file that takes longer; a kernel
  evaluation longer than that runs only when `~/research/f12s-r6/logs/` shows no compile of another builder in
  the last minute, in pieces of at most five minutes. Never `lake update`, never `lake exe cache get`, never
  `lake build` of Mathlib; never touch `~/research/keep-up.*`; never `pkill` or `pgrep -f`. Do not use
  `~/research/f12s-design7/` (the designer's copy; it is stale).
- **Shared definitions:** `R7Defs.lean` only: the sketch `R7Defs.lean` copied verbatim (no theorem, no `sorry`),
  created and compiled by builder E as its very first action. NO leg file defines a declaration of a sketch file.
  A definition a leg adds of its own gets a name that is in no sketch and is listed under "exported" in the notes.
  A leg or a shared file is handed in when `build/<Name>.olean` exists AND its builder's notes say DONE; before
  importing another builder's file, look with a new call (never a waiting loop).
- **Frozen statements, rule 5:** as in round 6: a statement that is false or unprovable as frozen is proved under
  the same name with the suffix `'`, the change and its reason first in the notes and first in the hand-back.
  Round 6 needed seven such corrections (missing non-negativity or non-zero hypotheses, a ledger field that links
  two lists): test degenerate values (0, negative, empty list) of every hypothesis before you spend an hour on a
  proof. Round-6 statements you port exist under their primed names: `row_sound'`, `fixed_line'`, `split'`,
  `axis_le'`, `joint'`, `box_le'`, `det_dvd'`; the round-6 ledger is `Ledger69'` with a fifth field
  `lines_cover` (guarded by `1 ≤ cap`; text in `F12S/r6-work/src/R6Final.lean` and in the last updates of
  `F12S/BRIEF-LEG6.md`): where the design's `Cover63` copies that field, it must carry the same guard: three
  generated survivors with cap 0 are not of the form (1, −N). If the sketch's `Cover63` lacks the guard, that is
  a rule-5 change (`Cover63'`): say so first.
- **Measured costs (round 6):** a file that imports Mathlib through a round-6 module costs about 6.5 GB and 4 to 5
  seconds before its first line; a fixed-line retest costs 19.7 s of kernel time (about 1.2 ms per coefficient
  term), 7.9 GB peak for a file of four: at most four retests or one row per generated file.
- A lemma that concludes `_ < max _ _` stalls when matched against the last conjunct of `Line4.OK`: rewrite with
  `lt_max_iff` first (builder B's note).
- The package `F12S/conj12s/` is not touched before round 7's integration leg, and that leg waits for round 6's
  audit. Every sentence drafted for a README says "derived from `c12_67`, `c12_68` and a numeric ledger", never
  "proved".

## Legs (the design's table §4.1, with the builders as assigned by the director)

| # | builder | files | proves | can start |
|---:|---|---|---|---|
| 1 | E | `R7Defs` (first action), `R7Assembly` | C `c12_63i_of` | at once |
| 5 | E | `R7LineM` | B0b `line_okM_16`, B3 `fixed_lineM`, B4 `line_excludesM` | after leg 1 |
| 2 | F | `R7RowM` | B0a `okM_16`, B1 `S_monoM`, B2 `row_soundM` | after `build/R7Defs.olean` |
| 8 | F | `R7Field69big` | D1 `field69big_of_ledger` (B3, B4 as explicit hypotheses until leg 5 is DONE) | after leg 2 |
| 3, 6 | (assigned later) | `R7CheckLine9`, `R7CheckLine9Sound`; `gen/genlines9.py`, `R7Lines9`, `R7Cover` | the line checker at 10⁹, 6 retests, `cover63B` with soundness | after `R7Defs` |
| 4, 7 | (assigned later) | `gen/gen63.py`, `R7Check69M9`, `R7Check69M9Sound`; `R7Rows9_k`, `R7Resid9` | the row checker at 10⁹, 5 rows, `resid9` | after round-6 leg 10 is DONE |
| 9, 10 | (assigned later) | `R7Ledger`; integration | `Ledger63` on the generated lists; `Remaining13` | after 6 to 8, round 6's M3 and its audit |
| 11 | auditor | rebuild from empty | | after 10 |

**Hand back (under 250 words):** the leg(s); what compiles without `sorry` (files, lines, exit codes, wall time,
axioms: exactly `propext`, `Classical.choice`, `Quot.sound` or fewer); what is left, with the exact goal; every
deviation and every proposed change to a frozen statement (first, if any); whether you can continue with your
next leg in the same session; anything of yours still running on eventeo (there should be nothing).

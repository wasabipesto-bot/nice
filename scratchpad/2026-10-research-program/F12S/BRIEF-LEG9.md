# Brief for the legs of round 9 of the Lean package `conj12s` (`F12S`): the field `c12_62`, from its written proof

Written by the director, 2026-12-23 20:40 UTC. You are one of the builders of round 9, or the auditor at its end.
Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your role, your leg number(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from the 20 hypotheses of the structure `Remaining11`. It
is a Lean check of the assembly, not a Lean proof of conjecture 12, and stays described so while any hypothesis
remains. Rounds 6, 7 and 8 replace three hypotheses by kernel-checked ledgers (round 8: built at 20:18 UTC today;
rounds 6 and 7: waiting for round 6's last kernel files; none audited to the end, none integrated). Round 9 proves
the field **`c12_62`** (units, m ≥ 10⁹) from its written text ("two-lifts" with C12.60 "unit-arcs" and XII15 Lemma
T) and a numeric ledger (354 phase cases, 4 direction rounds, 8 progression tests).

**The specification is `F12S/DESIGN-ROUND9.md`: read it in full first** (Part 2 for the statements, §2.3 for the
tests already made and the side conditions of the text against the Lean hypotheses, §2.4 for the hand-over chain,
Part 3 for the numeric interface, Part 4 for the legs, Part 5 for the risks). The statements you prove are in the
sketch files `F12S/sketch/round9/R9Defs.lean`, `R9Layer.lean`, `R9Final.lean` (namespace `F12S.R9`; every `sorry`
is a statement for a builder).

## Rules

**The rules of `F12S/BRIEF-LEG8.md` bind you exactly as written there, with its addendum's rule "Test before
proving", and through it the rules 1, 2, 5, 6, 7, 8, 9, 10 of `F12S/BRIEF-LEG6.md` (read both "Rules" sections
before you start).** Changes for round 9:

- **Files.** Flat modules with the prefix `R9` and the names of the design's Part 4. Source of record on ivory:
  `F12S/r9-work/src/` (Lean), `F12S/r9-work/gen/` (our generators and their outputs); notes
  `F12S/r9-work/NOTES-<role>.md`, newest leg first. Helper names in a leg file carry the leg's prefix (`l1_`,
  `l2_`, …) so that leg files never clash. You write only the files your message gives you, and nothing outside
  `F12S/r9-work/`.
- **Compiling** happens on eventeo in the SAME shared directory as rounds 6 to 8, `~/research/f12s-r6/`: copy YOUR
  files to `~/research/f12s-r6/src/` (one `scp`), compile one at a time with `~/research/f12s-r6/compile.sh <Name>`
  (lock `~/research/pr-lean.lock`; it prints exit code, wall time, peak memory). You import the `.olean` files of
  the earlier rounds and of track N; you never edit or recompile them. **Priority on the lock: round 6's last
  files (about 21:40 UTC), the auditors' rebuilds, track N, then round 9.** Each compile under two minutes; split
  a file that takes longer. Never `lake update`, never `lake exe cache get`, never `lake build` of Mathlib; never
  touch a `keep-up.*` file; never `pkill` or `pgrep -f`. Do not use `~/research/f12s-design9/` (the designer's
  directory) except to read.
- **Shared definitions:** `R9Defs.lean` only: the sketch copied verbatim (no theorem, no `sorry`), created and
  compiled by the builder of leg L0 as its very first action, together with the layer-I files the design names
  (`LayerSin`, `Base`, `C62Check`, `Row62`, unchanged, from `F12S/sketch/layerI/`). **Before compiling a layer-I
  copy into the shared `build/`: check that no module of that name exists there already; if one does, stop, do
  not overwrite it, and report.** No leg file defines a declaration of a sketch file.
- **Never touch on eventeo:** the round-6 streams (PIDs 64086, 65008, 65009), the round-6 auditor's driver (PID
  65872) and `~/research/f12s-r6-audit/`, `~/research/p1t-gap/`, other builders' sources and `.olean` files.
- **Numeric files** (the 354 cases, the rounds, the tests) are Mathlib-free, `decide +kernel` only, each piece at
  most 90 seconds and 2.5 GB. The soundness of every piece compiles BEFORE any case runs. Case files run through
  the lock unless the director gives the word for a stream outside it: ask in a hand-back with the measured peak
  of one file.
- **Rule 5** (a frozen statement that is false or unprovable as frozen: the primed form, reason first in the notes
  and in the hand-back). Rounds 6 to 8 needed twelve such corrections; four statements of the round-8 sketch were
  false as frozen, each time a side condition that the written text states and the Lean header had lost. The
  design's §2.3 lists, for each statement, the text's side conditions next to the Lean hypotheses: check YOUR
  statements against the text yourself before proving, and test degenerate and vacuous instances.
- **Rule 3** (middle legs start against explicit hypotheses with the frozen or primed type, and say in the notes
  who discharges each).
- **If the director says stop** (the budget of this window may run out): bring the file in hand to a state that
  compiles, or mark it NOT COMPILED in the notes with the exact goal left, and hand back. Everything must be
  resumable from the notes by another builder.
- The package `F12S/conj12s/` is not touched. Every sentence drafted for a README says "`c12_62` is replaced by
  its numeric ledger" (after M2) or "built, not audited" (after M3), never "proved" before the audit; the package
  remains a Lean check of the assembly, not a Lean proof of conjecture 12.

## Legs (the design's Part 4; the design's builder letters are roles, the director's assignment is in your message)

| leg | file(s) | proves | can start |
|---|---|---|---|
| L0 | `R9Defs` (verbatim copy), layer-I copies | — | at once |
| L1 | `R9A1Master` | A1 `masterTL`, A2 `master_agg` | after L0 (track N's `master_alias` as hypothesis) |
| L2 | `R9B2Split` | B1 `series_U2`, B2 `split_TL` | after L0 |
| L3 | `R9C1Fej` | C1 `fej_alias` | after L0 |
| L4 | `R9C2Alg` | C2 `elim9`, C3 `zero9`, C4 `recover`, C7 `u0_coprime`, D1 `lemmaT` | after L0 |
| L5 | `R9D2Arcs` | D2 `unit_arcs` (C12.60) | after L0 |
| L6 | `R9F_C62`, `R9F_C62Link`, `gen/gen62.py`, `R9F_Case_*` | the 354 cases: `cases_ok`, `cover` | after L0 |
| L7 | `R9C5Tent` | C5 `tent_shift` | after L3 |
| L8 | `R9B4Line` | B3 `round_caps`, B4 `short_line` | after L2 |
| L9 | `R9F_Round`, `R9F_RoundSound`, rounds data | `rounds_ok` | after L6 |
| L10 | `R9D3Shift`, `R9D3Check`, tests | D3 `two_shift`, `progs_ok` | after L4 |
| L11 | `R9C6Phase` | C6 `phase_main` | after L1 |
| L12 | `R9D4Small`, `R9E1Final`, `R9E1Ledger` | D4 `small4_not_long`, E1 `c12_62_of_ledger`, the decide fields | after L5 |
| L13 | integration drafts in `F12S/r9-work/pkg/` only | the structure without `c12_62` | after L12 and rounds 6 to 8 integrated |
| L14 | auditor: rebuild from empty | | after L13 |

**Hand back (under 250 words):** the leg(s); what compiles without `sorry` (files, lines, exit codes, wall time,
peak, axioms); what is left, with the exact goal; every deviation and every proposed change to a frozen statement
(first, if any); whether you can continue with a next leg in the same session; anything of yours still running on
eventeo (there should be nothing).

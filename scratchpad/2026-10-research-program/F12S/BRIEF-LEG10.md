# Brief for the legs of round 10 of the Lean package `conj12s` (`F12S`): the field `c12_32` (base 4P + 1)

Written by the designer of round 10 on 2026-12-24 (about 01:10 UTC), for the director to issue. You are one of the
seven builders (A–G) of round 10, or its auditor. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your role, your leg(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and is described so while any hypothesis remains. Round 10 proves
the field **`c12_32`** (no nice two-run number in base 4P + 1, P prime ≥ 4,000,000) from its written text:
`contrib/lumen/four-bridge/PROOF.md` (FB) on `contrib/lumen/cofactor-four/PROOF.md` (F), with
`PUSH24/XII5/PROOF.md` §§1–4 (Lemmas 1–8), `PUSH24/XII7/PROOF.md` §6 (Lemma R), `PUSH24/XII14/PROOF.md`
Corollary 4 and `PUSH24/XII2/PROOF.md` §1 (Lemma 5). There is **no numeric ledger**: every constant is a closed
scalar inequality that the leg using it proves with `norm_num` and Mathlib's π bounds.

**The specification is `F12S/DESIGN-ROUND10.md`.** Read it in full first:
- §2.2 for owners;
- §2.3 for the side conditions already tested against every statement;
- §2.4 for the hand-over chain;
- Part 4 for the legs, the milestones and the kill criterion;
- Part 5 for the risks.

The statements are in `F12S/sketch/round10/R10Layer.lean` and `R10Four.lean` (namespace `F12S.R10`). Every
`sorry` there is a statement for a builder. The shared definitions are in `R10Defs.lean`. Read the text sections
your leg formalises in full before you write Lean.

## Rules

1. **`TOOLS/IVORY-RULES.md` binds.**
   - ivory is for reading and writing files only. Nothing goes under `/tmp` or `/dev/shm`, including drafts: your
     default scratch directory is under /tmp, so do not use it.
   - No `lean`, `lake`, cargo or npm on ivory. No computation longer than a few seconds on ivory.
   - Every tool call stays under ten minutes, with an explicit timeout.
   - No sleep, no wait loops, no status polling.
   - Kill only PIDs that you started and recorded. Never `pkill` or `pgrep -f`.
   - Clock times only from `date -u` in the same call.
2. **Files.**
   - Flat modules with the prefix `R10`, named as in the design's leg table (`R10X1Cert`, `R10E4Last`, …).
   - Source of record on ivory: `F12S/r10-work/src/`. Notes: `F12S/r10-work/NOTES-<role>.md`, newest leg first.
   - You write only the files your message gives you, and nothing outside `F12S/r10-work/`.
   - **Helpers you define carry your leg's prefix** (`x1_…`, `e4_…`, `o3_…`). Two legs must never define the same
     name.
3. **Shared definitions.**
   - `R10Defs.lean` is the sketch file copied verbatim (no theorem, no `sorry`). Builder A creates and compiles it
     as the very first action (leg L0). Everyone else checks that `build/R10Defs.olean` exists with a new call
     before their first compile, never with a waiting loop.
   - No leg defines a declaration of `R10Defs`.
   - The package's `Lumen.Address` (`digit`, `square`, `phase`, `Window`, `Window.high`, `Window.low`) is the
     window layer: import it, never redefine it.
4. **Compiling.**
   - On eventeo, in the shared directory and through the driver the director names in your message (default
     `~/research/f12s-r6/` with its `compile.sh`, lock `~/research/pr-lean.lock`; the director's batch driver if
     one is running).
   - Each compile under two minutes; split a file that takes longer.
   - Import the smallest modules that work (a file importing `F12S.Remaining11` costs 6.5 GB before its first
     line).
   - Never `lake update`, `lake exe cache get` or a Mathlib build. Never touch `~/research/keep-up.*`, another
     builder's files, the auditors' directories or another process.
5. **The statements are FROZEN; test before proving.**
   - Before you spend an hour on a proof, test your statement at degenerate values and vacuous instances: a
     position interval with `lo > hi`, `T = 0`, an empty set, a zero weight, a floor that becomes 0, a parameter
     at the end of its range, `x` divisible by `P`.
   - The design's table (§2.3) lists what was tested. If a statement is false as frozen, prove the corrected
     statement under the same name with the suffix `'`. Write the change and its reason first in your notes and
     first in your hand-back. A false statement found is a result.
   - Never weaken a statement silently.
6. **Middle legs start against explicit hypotheses.** If you need a statement of a leg that is not DONE, take its
   frozen (or primed) type as an explicit hypothesis of your theorem. Say in your notes who discharges it.
   - A leg is DONE when `build/<Name>.olean` exists AND its builder's notes say DONE.
   - Look with a new call; never wait in a loop.
7. **Forbidden in anything you hand in:** `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
   `extern`, `unsafe`, `csimp`. `decide` and `decide +kernel` are fine. A small check file per leg,
   `R10Check<Leg>.lean`, prints the axioms of the leg's main results: exactly `propext`, `Classical.choice`,
   `Quot.sound` (fewer is fine).
8. **Long lists and recursion** (round 9's lesson): `simp`/`decide` over long lists hit the recursion depth. Use
   explicit terms, `maxRecDepth`, and generic lemmas with the cast inside.
9. **Scalar inequalities** (FB's constants; the tightest is O1's median cost, .3556 against .357 at P = 4,000,037):
   - Prove them in exact rationals with Mathlib's π bounds, following the text's chain (for example
     `2b√m/T² ≤ 2·26.7²/4000`). Do not re-derive a looser one.
   - If one fails in exact arithmetic, stop and report it with the numbers; never change a constant silently.
10. **Wording.** No model name in any file. Nothing is pushed, posted or sent. The package `F12S/conj12s/` is not
    touched before the integration leg (L16), and that leg follows `F12S/BRIEF-INT11.md`'s procedure. The README may
    say only what the design's milestones allow:
    - M3 integrated: "built, not audited";
    - after the audit: "proved in Lean from its written proof (four-bridge on cofactor-four, with XII5 Lemmas 1–8,
      XII7 Lemma R, XII2 Lemma 5)".
11. **Kill criterion** (design Part 4). Stop and hand back if any of these happens:
    - your X1 or E4 is not compiled after 3 hours of work;
    - a frozen statement needs a change to the text's mathematics, not merely a missing side condition.

    Bring your file to a state that compiles, or mark it NOT COMPILED in the notes with the exact remaining goal,
    so that another builder can resume.

## Hand back (under 250 words)

- the leg(s); what compiles without `sorry` (files, lines, exit codes, axioms);
- every primed statement, first, with its reason;
- what is left, with the exact goal;
- what you need from another leg;
- anything of yours still running on eventeo (there should be nothing).

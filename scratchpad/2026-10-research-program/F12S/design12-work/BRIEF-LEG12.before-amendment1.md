# Brief for the legs of round 12 of the Lean package `conj12s` (`F12S`): the field `c12_39` (base 9·2^i + 1, i ≥ 58)

Written by the designer of round 12 on 2026-12-24 (about 05:45 UTC), for the director to issue. You are one of the
seven builders (A–G) of round 12, or its auditor. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it). **The
message that gives you this brief names your role, your leg(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and is described so while any hypothesis remains. Round 12 proves
the field **`c12_39`** (no nice two-run number in base 9·2^i + 1, i ≥ 58) from its written text:
`contrib/lumen/nine-dyadic/PROOF.md` (ND) §§1–6, with `PUSH24/XII5/PROOF.md` §§0–4 (Lemmas 1–8),
`PUSH24/XII8/PROOF.md` §§0–2 (Lemmas 1, 3, 4), `PUSH24/XII14/PROOF.md` §2 (the model of ND §2),
`contrib/lumen/smooth-ends/PROOF.md` §5 (the model of ND §4) and the two contributed Lean files `Half.lean`,
`Local.lean` of `contrib/lumen/nine-dyadic/`.

**The specification is `F12S/DESIGN-ROUND12.md`.** Read it in full first:
- Part 2 for the text step by step and the Lean that exists;
- Part 3 for the statements, their owners and the decisions taken while freezing;
- Part 4 for what each leg consumes and from whom (4.2), and the constants (4.4);
- Part 5 for what was tested and what was not;
- Part 6 for the legs, the hand-over chain, the milestones, the kill criterion and the risks.

The statements are in `F12S/sketch/round12/R12Layer.lean`, `R12Ends.lean` and `R12Final.lean` (namespace
`F12S.R12`). Every `sorry` there is a statement for a builder: 32 in all. The shared definitions are in
`R12Defs.lean`. `R12Skel.lean` assembles five legs (F1b, C7, K5, F3, F4) from the statements they consume: if one
of them is yours, start from that proof and close its `sorry` sub-goals. Read the text sections your leg
formalises in full before you write Lean.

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
   - Flat modules with the prefix `R12`, named as in the design's leg table (`R12G3Quad`, `R12K5aSetup`, …).
   - Source of record on ivory: `F12S/r12-work/src/`. Notes: `F12S/r12-work/NOTES-<role>.md`, newest leg first.
   - You write only the files your message gives you, and nothing outside `F12S/r12-work/`.
   - **Helpers you define carry your leg's prefix** (`g3_…`, `k5a_…`, `v3_…`). Two legs must never define the same
     name.
3. **Shared definitions and copies.**
   - `R12Defs.lean` is the sketch file copied verbatim (no theorem, no `sorry`). `R12Half.lean` and
     `R12Local.lean` are the sketch's files copied verbatim (byte-identical to the contributed `Half.lean`,
     `Local.lean`). Builder A creates and compiles the three as the very first action (leg L0). On eventeo the
     designer's copies already exist in `~/research/f12s-r6/src/` with the same bytes: compare sha256 with
     `F12S/design12-work/sha-ivory.txt` and reuse them if equal.
   - Everyone else checks that `build/R12Defs.olean` exists with a new call before their first compile, never with
     a waiting loop.
   - No leg defines a declaration of `R12Defs`. No leg imports `R12Layer`, `R12Ends`, `R12Final`, `R12Probe` or
     `R12Skel`: those are sketch files with `sorry`.
   - The package's `Lumen.Address` and `Lumen.Windows` (`digit`, `square`, `phase`, `Window`, `Window.high`,
     `Window.low`, `Window.period`, `Window.g_bound`, `lemmaA`) are the window layer: import, never redefine.
   - Round 11 may be built before or beside this round. If `build/R11*.olean` of a statement named in the design
     (Part 3, decision 1) exists and its builder's notes say DONE, you may import it; otherwise prove your
     statement from round 10 and the package. Say in your notes which you did.
4. **Compiling.**
   - On eventeo, in the shared directory and through the driver the director names in your message (default
     `~/research/f12s-r6/` with its `compile.sh`, lock `~/research/pr-lean.lock`).
   - **Never wrap `compile.sh` in a timeout shorter than its own (900 s)**: the wrapper dies, `lean` keeps the
     shared lock, and every other builder waits. This happened in the design of this round.
   - Each compile under two minutes; split a file that takes longer.
   - **Tables** (V2: 1,296 evaluations of `ArcOK`; N1a: 143 sine enclosures; N1b: about 430 rational sums): at
     most 108 cases of V2 per module. Compile ONE small module first (12 cases), read its wall time, and only then
     write the others. If a module runs longer than 120 s, split it once; if it still does, stop and report
     (kill criterion). Never put a long literal behind `#eval` or `set_option maxHeartbeats 0`.
   - Import the smallest modules that work (a file importing `F12S.Remaining11` costs 6.5 GB before its first
     line).
   - Never `lake update`, `lake exe cache get` or a Mathlib build. Never touch `~/research/keep-up.*`, another
     builder's files, the auditors' directories, `~/research/f12s-int11/`, `~/research/f12s-r10-audit/` or another
     process.
5. **The statements are FROZEN; test before proving.**
   - Before you spend an hour on a proof, test your statement at degenerate values and vacuous instances: a
     position interval with `lo > hi`, `T = 0`, `r = 1`, an empty list, `t = 0`, `H = 0`, a parameter at the end
     of its range, `i = 58`.
   - The design's Part 5 lists what was tested and what was not. **V3 `arc_hit` and K5a `count_setup` are the two
     statements the designer trusts least** (Part 6.6). Their builders write the proof outline against the frozen
     statement, hypothesis by hypothesis, in their notes before any Lean; the builder of K5a may run
     `F12S/design12-work/k5a.py` on eventeo (`~/research/design12/`, one process, `nice -n 19`, under 1.5 GB) with
     the text's own choice of k₀.
   - If a statement is false as frozen, prove the corrected statement under the same name with the suffix `'`.
     Write the change and its reason first in your notes and first in your hand-back. A false statement found is
     a result. If V3 changes, `ArcOK` changes with it: tell the builder of V2 at once through the director.
   - Never weaken a statement silently.
6. **Middle legs start against explicit hypotheses.** If you need a statement of a leg that is not DONE, take its
   frozen (or primed) type as an explicit hypothesis of your theorem. Say in your notes who discharges it.
   - A leg is DONE when `build/<Name>.olean` exists AND its builder's notes say DONE.
   - Look with a new call; never wait in a loop.
7. **Forbidden in anything you hand in:** `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
   `extern`, `unsafe`, `csimp`. `decide` and `decide +kernel` are fine. A small check file per leg,
   `R12Check<Leg>.lean`, prints the axioms of the leg's main results: exactly `propext`, `Classical.choice`,
   `Quot.sound` (fewer is fine).
8. **Long lists and recursion** (round 9's lesson): `simp`/`decide` over long lists hit the recursion depth. Use
   explicit terms, `maxRecDepth`, and generic lemmas with the cast inside.
9. **Scalar inequalities.** The tightest of this round:
   - the list of pairs: .44 − `S5q` ≥ .000343 outside the list (exact rationals; N1b is rational arithmetic and
     must not use real numbers); N1a needs every value of `w72` to 10⁻⁶;
   - the interval certificates: length .0104167 against .01 (exact rationals);
   - ND §4.1: |δ(0)| < .69 with margin .006 at d = 9, q = 5, t = 3; d·|t|·λ·H₀/m ≤ .0071 is an equality at d = 1
     up to the floor in H₀;
   - ND §3: (1 + 1/400)/√600000 < .0013 with margin .44 %.

   Prove them in exact rationals with Mathlib's π bounds, following the text's chain
   (`F12S/design12-work/chain.out` lists all 60 with their margins). Do not re-derive a looser one. If one fails
   in exact arithmetic, stop and report it with the numbers; never change a constant silently.
10. **Wording.** No model name in any file you write (the two verbatim copies of rule 3 carry the contributor's
    own first line; do not add to it, do not copy it elsewhere). Nothing is pushed, posted or sent. The package
    `F12S/conj12s/` is not touched before the integration leg, and that leg follows `F12S/BRIEF-INT11.md`'s
    procedure. The README may say only what the design's milestones allow:
    - M3 integrated: "built, not audited";
    - after the audit: "proved in Lean from its written proof (nine-dyadic, with XII5 Lemmas 1–8, XII8 §0 and
      Lemma 3, and the contributed `Half.lean`, `Local.lean`)".

    Neither wording says that conjecture 12 is proved in Lean; the other fields of `Remaining11` remain
    hypotheses.
11. **Kill criterion** (design Part 6.5). Stop and hand back if any of these happens:
    - your K5a or V3 is not compiled after 3 hours of work;
    - a frozen statement needs a change to the text's mathematics, not merely a missing side condition;
    - a table module of V2, N1a or N1b runs longer than 120 s after it was split once.

    Bring your file to a state that compiles, or mark it NOT COMPILED in the notes with the exact remaining goal,
    so that another builder can resume.

## What DONE means

For each of your statements: the frozen text verbatim (or a primed statement, reported first); `compile.sh` exit 0;
`#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, no `native_decide`, no new
axiom; the source on ivory in `F12S/r12-work/src/` has the same sha256 as the file compiled on eventeo; your
notes file says DONE with the file, its line count, the compile time and the axioms.

## Hand back (under 250 words)

- the leg(s); what compiles without `sorry` (files, lines, exit codes, axioms);
- every primed statement, first, with its reason;
- what is left, with the exact goal;
- what you need from another leg;
- anything of yours still running on eventeo (there should be nothing).

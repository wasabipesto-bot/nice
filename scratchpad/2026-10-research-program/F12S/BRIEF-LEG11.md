# Brief for the legs of round 11 of the Lean package `conj12s` (`F12S`): the field `c12_34` (base 8P + 1)

Written by the designer of round 11 on 2026-12-24 05:49 UTC, for the director to issue. You are one of the seven builders
(A–G) of round 11, or its auditor. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it); the
texts (`contrib/…`, `PUSH24/…`) are in the working copy `~/projects/niceness-conjectures`, which is read only. **The
message that gives you this brief names your role, your leg(s), your files and the statements you prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and is described so while any hypothesis remains. Round 11 proves
the field **`c12_34`** (no nice two-run number in base 8P + 1, P prime ≥ 2,000,000) from its written text:
`contrib/lumen/eight-bridge/PROOF.md` (EB), with `contrib/lumen/cofactor-eight/PROOF.md` (E8) §§1, 3.3, 3.4, 4.3,
`contrib/lumen/eight-24/PROOF.md` (T24) §§1–2, `PUSH24/XII5/PROOF.md` §§1–4 (Lemmas 1–8), `PUSH24/XII8/PROOF.md`
§§0–3 (Lemmas 1–4, Theorem 2), `PUSH24/XII14/PROOF.md` (Lemma W) and `PUSH24/XII2/PROOF.md` §1 (Lemma 5). There is
**no numeric ledger**: every constant is a closed scalar inequality that the leg using it proves with `norm_num`
and Mathlib's π bounds.

**The specification is `F12S/DESIGN-ROUND11.md`.** Read it in full first:
- Part 1 for the step of the text that your leg formalises and for what exists in Lean already;
- Part 2.2 for owners, Part 2.3 for the four places where the round leaves the text's ROUTE;
- Part 3.1 for the tests already made of every statement, Part 3.2 for what each consumer takes from which
  statement, Part 3.3 for every chain of constants with its margin;
- Part 4 for the legs, the hand-over chain, the milestones and the kill criterion;
- Part 5 for the risks.

The statements are in `F12S/sketch/round11/R11Layer.lean` (12) and `R11Eight.lean` (14), namespace `F12S.R11`.
Every `sorry` there is a statement for a builder. The shared definitions are in `R11Defs.lean`. `R11Skel.lean` is
the assembly of F2 from the other statements, compiled, with nine arithmetic `sorry`s: it is the starting point of
leg L26 and of no other leg. Read the text sections your leg formalises in full before you write Lean.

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
   - Flat modules with the prefix `R11`, named as in the design's leg table (`R11Y1Cert`, `R11C4Hit`, …). A leg
     that needs several files adds a letter (`R11O2a`, `R11O2b`, …).
   - Source of record on ivory: `F12S/r11-work/src/`. Notes: `F12S/r11-work/NOTES-<role>.md`, newest leg first.
   - You write only the files your message gives you, and nothing outside `F12S/r11-work/`.
   - **Helpers you define carry your leg's number** (`l3_…` in leg L3, `l23_…` in leg L23). Do not use the
     prefixes of round 10 (`o2_…`, `e4_…`, `x6_…`): the names of `F12S.R10` are open in most files, and a second
     `o2_…` would be ambiguous. Two legs must never define the same name.
3. **Shared definitions and what may be imported.**
   - `R11Defs.lean` is the sketch file, verbatim (no theorem, no `sorry`; sha256
     `4063bf937b59cc9792c187bcd0c9589061da25ff19e944008f0e45350dd8792d`, all six hashes in
     `F12S/design11-work/sha-ivory.txt`). The same bytes are already in the shared directory on eventeo
     (`src/R11Defs.lean`, with `build/R11Defs.olean` of 05:33 UTC). Builder A's first action (leg L0): check the
     hash on both machines, copy the file to `F12S/r11-work/src/`, and compile it once more. No one else waits
     for L0; look once, with a new call, that `build/R11Defs.olean` exists before your first compile.
   - No leg defines a declaration of `R11Defs`. No leg creates or imports a module named `R11Layer`, `R11Eight`,
     `R11Skel`, `R11Probe` or `R11Reuse`: those are the sketch files with `sorry`, and they are not on eventeo.
   - The package's `Lumen.Address` (`digit`, `square`, `phase`, `Window`, `high`, `low`, `Window.disjoint`,
     `Window.inj`) is the window layer; `F12S.R10` (round 10, in the shared build directory) is the analytic
     layer; `F12S.R8.S` has `CrossWin`, `cubeCoef` and the first middle segment. Import them; never copy or
     redefine them. Design Part 1 names every lemma of theirs that the round uses, with its module.
   - Internal lemmas of round 10 are used as they are. Check their hypotheses first: `o2_hL` needs
     `16000000 ≤ m` (true for `m = 8P`, with nothing to spare at `P = 2,000,000`), `o3_hL` needs `10^7 ≤ m` and
     gives `1.29` where the text has `1.282` (the chain still closes, design Part 3.3), `o3_ends` needs `8 ≤ m`
     and `9 ≤ E`.
   - The contributor's `contrib/lumen/eight-bridge/Pair.lean` (Mathlib only; `lift_pair`, `envelope`, `phase`,
     `hit`) is not in the build directory. You may port a proof from it into your own file under your leg's
     prefix; say so in your notes.
   - Round 12 is built beside this round and may import the DONE modules of Y1, Y2, M1 and M2. Keep the module
     and theorem names of the leg table.
4. **Compiling.**
   - On eventeo, in the shared directory and through the driver the director names in your message (default
     `~/research/f12s-r6/` with its `compile.sh`, lock `~/research/pr-lean.lock`; the director's batch driver if
     one is running). One compile at a time per builder.
   - The lock is shared with the other rounds and their audits: a compile may wait several minutes. Give the call
     a timeout of at least 400 seconds. Never wrap `compile.sh` in a `timeout` shorter than its own (900 s). If a
     call times out, look with a new call (`ps -o pid,etimes,cmd -u $USER` on eventeo) whether your `lean` still runs
     before you compile again. Never end your turn on a queued compile.
   - Each compile under two minutes; split a file that takes longer.
   - Import the smallest modules that work. Every file that imports `R11Defs` peaks near 6.5 GB before its first
     line (measured in the sketch: 6,518 to 6,825 MB, about 5 seconds).
   - Never `lake update`, `lake exe cache get` or a Mathlib build. Never touch `~/research/keep-up.*`, another
     builder's files, the auditors' and the integration's directories (`~/research/f12s-int11/`,
     `~/research/f12s-r10-audit/`) or another process. The machine lost power once on 2026-12-24 (02:15 UTC):
     after a reboot compare the hashes of your sources with ivory's before you go on.
5. **The statements are FROZEN; test before proving.**
   - Before you spend an hour on a proof, test your statement at degenerate values and vacuous instances: a
     position interval with `lo > hi`, `T = 0`, an empty set, a zero weight, a floor that becomes 0, a parameter
     at the end of its range, a digit divisible by `P`, `P = 2,000,000` exactly (not a prime, but the left end
     of every scalar chain).
   - The design's table (Part 3.1) lists what was tested, with the scripts in `F12S/design11-work/`. If a
     statement is false as frozen, prove the corrected statement under the same name with the suffix `'`. Write
     the change and its reason first in your notes and first in your hand-back. A false statement found is a
     result.
   - Never weaken a statement silently.
6. **Middle legs start against explicit hypotheses.** If you need a statement of a leg that is not DONE, take its
   frozen (or primed) type as an explicit hypothesis of your theorem. Say in your notes who discharges it.
   - A leg is DONE when `build/<Name>.olean` exists AND its builder's notes say DONE.
   - Look with a new call; never wait in a loop.
7. **Forbidden in anything you hand in:** `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
   `extern`, `unsafe`, `csimp`. `decide` and `decide +kernel` are fine. A small check file per leg,
   `R11Check<Leg>.lean` (`R11CheckL3`, …), prints the axioms of the leg's main results: exactly `propext`,
   `Classical.choice`, `Quot.sound` (fewer is fine).
8. **Long lists and recursion** (round 9's lesson): `simp`/`decide` over long lists hit the recursion depth. Use
   explicit terms, `maxRecDepth`, and generic lemmas with the cast inside.
9. **Scalar inequalities.** The round has almost no room in several places (design Part 3.3):
   - O1: `.357 + 7.508·.019 = .499652 < .5`; W1: the weights exceed `2F(jP/b)` by as little as `.000155`;
   - O2: the six sizes `q²V₁³ + J³t²` are below `2,000,000` by as little as 696;
   - E2: `Q = 8, |t| = 8` gives `.49822 < .5`; M3: the middle error is `.094376 < .095`;
   - C1m: `3/2 + C(16, 8)/4⁸ = 1.696381 < 1.698`; C4, row (2, 2): main term over error bound `1.022`.

   Prove each in exact rationals with Mathlib's π bounds, following the text's chain and the numbers of the
   design. Do not replace a bound by a rounder one. If one fails in exact arithmetic, stop and report it with
   the numbers; never change a constant silently.
10. **The four deviations (design Part 2.3) bind.** A1 excludes "both `Q = 2`" by parity, not by XII14 Corollary
    8 (b); E6 comes from `odd_ends8`, E4 and E5, not from XII14 Corollary 8 (a); C4 has the rows (2, 6) and
    (2, 2) only; M3 uses the half-width `T8 P`. Prove the frozen statements. If you find that one of these routes
    fails, that is a finding: stop the leg and report the exact place.
11. **Wording.** No model name in any file. Nothing is pushed, posted or sent. The package `F12S/conj12s/` is not
    touched before the integration leg (L27), which starts only after round 10 is integrated and follows the
    procedure of that integration (`F12S/BRIEF-INT11.md`). The README may say only what the design's milestones
    allow:
    - M3 integrated: "`c12_34` built, not audited";
    - after the audit: "proved in Lean from its written proof (eight-bridge, with cofactor-eight §§1, 3.4, 4.3,
      eight-24 §§1–2, XII5 Lemmas 1–8, XII8 Lemmas 1–4, XII14 Lemma W, XII2 Lemma 5)";
    - at every stage the package is a Lean check of the assembly from its remaining hypotheses, not a Lean proof
      of conjecture 12.
12. **Kill criterion** (design Part 4). Stop and hand back if any of these happens:
    - your C1 (`count2P`) or C4 (`count_hit`) is not compiled after 4 hours of work;
    - C1m or C1 can be proved only with a constant worse than `.849` or `7/8`, or C4's row (2, 2) does not close
      in exact arithmetic (report the numbers, change nothing);
    - a frozen statement needs a change to the text's mathematics, not merely a missing side condition.

    Bring your file to a state that compiles, or mark it NOT COMPILED in the notes with the exact remaining goal,
    so that another builder can resume.

## Notes for particular legs

- **L26 (F2, F3).** Start from `F12S/sketch/round11/R11Skel.lean`: it compiles and leaves nine goals, all
  arithmetic modulo `P`, 4 and 8 (design Part 3.2, last paragraph). `odd_ends8` and `c12_34_R11` are proved in
  `R11Eight.lean`; copy those two proofs.
- **L8, L9, L23 (C1m, C1, C4).** This is the weakest chain of the round (design Part 5). C1 is finite Fourier
  analysis modulo `2P` with one parity class of frequencies; round 10's `lemmaR` and its tools `x6_*` are for an
  odd prime modulus and one triangle. Keep `κ = 7/8`, `κ′ = .849` and the factor `√P` exactly as frozen.
- **L22 (A1).** `lift_pair` of `Pair.lean` is the first step. Organise the rest by the cube identity (design
  Part 5, risk 6), not by enumeration of all fractions; the exact sizes are in `design11-work/t_alg.py`.
- **L14 (O2), L15 (O3), L13 (O1).** Ports of round 10's modules from `m = 4P` to `m = 8P`: the tables and the
  constants change (EB §§1 to 1.3), the structure does not.
- **L11 (C3).** The coordinates are the definitions `arcB`, `arcC`, `arcRho`, `arcSig` of `R11Defs`; the consumer
  C5 uses their values. `design11-work/t_exact.py` (test A) is the statement in executable form.
- **L21 (M3).** Both segments, both orientations, the longer end: the four `CrossWin` facts come from M2, the
  certificate from Y1 with `F` the segment phase, the quadratic form from M1b with `X = 8Z`.

## Hand back (under 250 words)

- the leg(s); what compiles without `sorry` (files, lines, exit codes, axioms);
- every primed statement, first, with its reason;
- what is left, with the exact goal;
- what you need from another leg;
- anything of yours still running on eventeo (there should be nothing).

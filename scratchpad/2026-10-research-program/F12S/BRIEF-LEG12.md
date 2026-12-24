# Brief for the legs of round 12 of the Lean package `conj12s` (`F12S`): the field `c12_39` (base 9·2^i + 1, i ≥ 58)

Written by the designer of round 12 on 2026-12-24 for the director to issue; amended at 07:07 UTC after the
reading audit `F12S/r12-work/AUDIT-R12.md` (design, Amendment 1). You are one of the seven builders (A to G) or
of the four builders (1 to 4) of round 12, or its auditor. Work alone; do not spawn subagents. Everything of ours
is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to
it). **The message that gives you this brief names your role, your leg(s), your files and the statements you
prove.**

## What it is

`F12S/conj12s/` derives Dan Stoyell's `Niceness.conj12` from its remaining hypotheses. It is a Lean check of the
assembly, **not a Lean proof of conjecture 12**, and is described so while any hypothesis remains. Round 12 proves
the field **`c12_39`** (no nice two-run number in base 9·2^i + 1, i ≥ 58) from its written text:
`contrib/lumen/nine-dyadic/PROOF.md` (ND) §§1–6, with `PUSH24/XII5/PROOF.md` §§0–4 (Lemmas 1–8),
`PUSH24/XII8/PROOF.md` §§0–2 (Lemmas 1, 3, 4), `PUSH24/XII14/PROOF.md` §2 (the model of ND §2),
`contrib/lumen/smooth-ends/PROOF.md` §5 (the model of ND §4) and the two contributed Lean files `Half.lean`,
`Local.lean` of `contrib/lumen/nine-dyadic/`.

**The specification is `F12S/DESIGN-ROUND12.md`.** Read it in full first:
- Amendment 1 (at its top) for what the audit changed, the two first actions (A.2), which legs depend on which
  (A.3) and the assignment of the legs to seven or to four builders, each with its order (A.4);
- Part 2 for the text step by step and the Lean that exists;
- Part 3 for the statements and their legs (3.2), the eight places where the round leaves the text's ROUTE
  (3.3) and what may be imported from round 11 (3.5);
- Part 4 for what each leg consumes and from whom (4.2), and the constants (4.4);
- Part 5 for what was tested and what was not;
- Part 6 for the legs with their imports, the hand-over chain, the milestones, the kill criterion and the risks.

The statements are in `F12S/sketch/round12/R12Layer.lean` (17), `R12Ends.lean` (9) and `R12Final.lean` (6),
namespace `F12S.R12`. Every `sorry` there is a statement for a builder: 32 in all. The shared definitions are in
`R12Defs.lean`. Four declarations are PROVED in the sketch and are frozen with their statements all the same:
`cube_end`, `tab_split` and `no_end_12` are leg L26's, in the module `R12F2NoEnd`, and `c12_39_R12` is leg
L31's, in the module `R12F7Field`. `R12Skel.lean` assembles five legs (F1b, C7, K5, F3, F4) from the statements
they consume: if one of them is yours, start from that proof and close its `sorry` sub-goals. Read the text
sections your leg formalises in full before you write Lean.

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
   - Flat modules with the prefix `R12`, named as in the design's leg table (Part 6.2: `R12G3Quad`,
     `R12K5aSetup`, …).
   - Source of record on ivory: `F12S/r12-work/src/`. Notes: `F12S/r12-work/NOTES-<role>.md`, newest leg first.
   - You write only the files your message gives you, and nothing outside `F12S/r12-work/`.
   - **Helpers you define carry your leg's prefix** (`g3_…`, `k5a_…`, `v3_…`). Two legs must never define the same
     name.
3. **Shared definitions and what may be imported.**
   - `R12Defs.lean` is the sketch file, verbatim (no theorem, no `sorry`). `R12Half.lean` and `R12Local.lean`
     are the sketch's files, verbatim. All eight hashes are in `F12S/design12-work/sha-ivory.txt`. The same
     bytes are in the shared directory on eventeo already (`~/research/f12s-r6/src/`, with their oleans in
     `build/`).
   - **Leg L0** (builder A of seven, builder 1 of four), the very first action: check the three hashes on both
     machines, copy the three files to `F12S/r12-work/src/`, and compile them once more. Then move the five
     sketch modules with `sorry` (`R12Layer`, `R12Ends`, `R12Final`, `R12Probe`, `R12Skel`: the `.lean` in
     `src/` and the `.olean` in `build/`) from the shared directory to
     `~/research/design12/sketch-with-sorry/` on eventeo. They are the designer's files, and the designer asks
     for this move. No one else waits for L0; look once, with a new call, that `build/R12Defs.olean` exists
     before your first compile.
   - **`R12Half.lean` and `R12Local.lean` stay byte-identical** to the contributed `Half.lean` and
     `Local.lean`, their first line included. That line is the contributor's own attribution on contributed
     files that are public already (the director's decision). No builder edits the two files. Do not copy that
     line into another file.
   - No leg defines a declaration of `R12Defs`. No leg creates or imports a module named `R12Layer`,
     `R12Ends`, `R12Final`, `R12Probe` or `R12Skel`: those are the sketch files with `sorry`.
   - `cube_end`, `tab_split` and `no_end_12` are defined in `R12F2NoEnd` (leg L26) and nowhere else. L29 (F5)
     imports that module. `c12_39_R12` is defined in `R12F7Field` (leg L31) and nowhere else.
   - The package's `Lumen.Address` and `Lumen.Windows` (`digit`, `square`, `phase`, `Window`, `Window.high`,
     `Window.low`, `Window.period`, `Window.g_bound`, `lemmaA`) are the window layer: import, never redefine.
     Design Part 2 names every lemma of rounds 8 and 10 and of the package that the round uses, with its module.
   - **Round 11 is built beside this round** (four builders; their notes are `F12S/r11-work/NOTES-1.md` to
     `NOTES-4.md`). Round 12 does not depend on it. Two legs may import three of its modules:
     - L8 (C1): `R11Y1Cert` (`cert_cross`);
     - L5 (S2): `R11M1Seg7` (`mid7_digit`) and `R11M2Cross` (`cross_windows`, fourth part).

     `R11Y2Gauss` (`gauss_gen`) is not imported: it would give only the second part of C0, and C0 comes from
     G3 with all four parts. At the start of the leg look once, with a new call: `build/<module>.olean` exists
     on eventeo AND the round-11 builder's notes say DONE for that leg. If both hold, import; if not, prove the
     fact yourself by the route of design Part 3.5 (last column of its table). Never wait for round 11, and do
     not change route in the middle of a leg. Say in your notes which you did, with the sha256 of the round-11
     source you compiled against.
4. **Compiling.**
   - On eventeo, in the shared directory and through the driver the director names in your message (default
     `~/research/f12s-r6/` with its `compile.sh`, lock `~/research/pr-lean.lock`). One compile at a time per
     builder.
   - The lock is shared with the other rounds and their audits (on 2026-12-24 a build of record and round 11's
     four builders use it): a compile may wait several minutes. Give the call a timeout of at least 400
     seconds. **Never wrap `compile.sh` in a `timeout` shorter than its own (900 s)**: the wrapper dies, `lean`
     keeps the shared lock, and every other builder waits. This happened in the design of this round. If a
     call times out, look with a new call (`ps -o pid,etimes,cmd -u $USER` on eventeo) whether your `lean`
     still runs before you compile again. Never end your turn on a queued compile.
   - Each compile under two minutes; split a file that takes longer.
   - **Tables** (V2: 1,296 evaluations of `ArcOK`; N1a: 143 sine enclosures; N1b: 429 rational sums): at most
     108 cases of V2 per module. Compile ONE small module first (12 cases), read its wall time, and only then
     write the others. If a module runs longer than 120 s, split it once; if it still does, stop and report
     (rule 12). Never put a long literal behind `#eval` or `set_option maxHeartbeats 0`.
   - Import the smallest modules that work (a file importing `F12S.Remaining11` costs 6.5 GB before its first
     line).
   - Never `lake update`, `lake exe cache get` or a Mathlib build. Never touch `~/research/keep-up.*`, another
     builder's files, the auditors' and the integration's directories (`~/research/f12s-int11/`,
     `~/research/f12s-r10-audit/`) or another process. The machine lost power once on 2026-12-24 (02:15 UTC):
     after a reboot compare the hashes of your sources with ivory's before you go on.
5. **The statements are FROZEN; test before proving.**
   - Before you spend an hour on a proof, test your statement at degenerate values and vacuous instances: a
     position interval with `lo > hi`, `T = 0`, `r = 1`, an empty list, `t = 0`, `H = 0`, a parameter at the end
     of its range, `i = 58`.
   - The design's Part 5 lists what was tested and what was not, by the designer and by the auditor. **V3
     `arc_hit` and K5a `count_setup` are the two weakest statements** (design Part 6.6); each has a first action
     (rule 12).
   - If a statement is false as frozen, write the corrected statement under the same name with the suffix `'`.
     Write the change and its reason first in your notes and first in your hand-back. A false statement found
     is a result. The leg is then NOT DONE (rule 6): you hand back, and the director decides.
   - Never weaken a statement silently.
6. **Middle legs start against explicit hypotheses; DONE is the frozen statement verbatim.** If you need a
   statement of a leg that is not DONE, take its frozen type as an explicit hypothesis of your theorem. Say in
   your notes who discharges it. Give the version with hypotheses a helper name (`f5_…`); the frozen name is
   for the final theorem only. Your own leg is not DONE while such a hypothesis remains.
   - A leg is DONE when its theorem has the frozen name and the frozen statement token for token, checked by an
     `example` in its `R12Check<Leg>` file that restates the frozen type and closes it with the leg's theorem.
     The file compiles with exit 0; `#print axioms` shows a subset of `propext`, `Classical.choice` and
     `Quot.sound`; there is no `sorry` and no forbidden word of rule 7; `build/<Name>.olean` exists and the notes
     say DONE. A leg that proves only a primed statement is NOT DONE: it hands back.
   - Copy the statement from the sketch file (`R12Layer.lean`, `R12Ends.lean`, `R12Final.lean`), binders and
     all; do not retype it. A leg with several statements has one `example` for each. For L26 the frozen
     statements are those of `cube_end`, `tab_split` and `no_end_12`; for L31 it is `c12_39_R12 : Field39`.
   - Look with a new call whether another leg is DONE; never wait in a loop.
7. **Forbidden in anything you hand in:** `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`,
   `extern`, `unsafe`, `csimp`. `decide` and `decide +kernel` are fine. A small check file per leg,
   `R12Check<Leg>.lean` (`R12CheckL8`, …; for L31 it is `R12CheckM3`), holds the `example` of rule 6 and prints
   the axioms of the leg's main results: `propext`, `Classical.choice`, `Quot.sound` or fewer.
8. **Long lists and recursion** (round 9's lesson): `simp`/`decide` over long lists hit the recursion depth. Use
   explicit terms, `maxRecDepth`, and generic lemmas with the cast inside.
9. **Scalar inequalities.** The tightest of this round:
   - N1a must separate `w72 j` from 2f(j/72) + 2/m₀ to 3·10⁻⁹ (j = 66: 2.9·10⁻⁹; j = 27 and j = 45:
     5.6·10⁻⁹; 16 entries below 10⁻⁷; lists in `F12S/audit17-work/a_tab.out` and
     `F12S/design12-work/n1b.out`). Use `LayerSin`'s precision (π to 10⁻²⁰, Taylor polynomial of degree 17),
     which suffices; a cruder enclosure fails on these entries;
   - the list of pairs: .44 − `S5q` ≥ .000343 outside the list (exact rationals; N1b is rational arithmetic and
     must not use real numbers);
   - the interval certificates: length .0104167 against .01 (exact rationals);
   - ND §4.1: |δ(0)| < .69 with margin .006 at d = 9, q = 5, t = 3; d·|t|·λ·H₀/m ≤ .0071 is an equality at d = 1
     up to the floor in H₀;
   - ND §3: (1 + 1/400)/√600000 < .0013 with margin .44 %.

   Prove them in exact rationals with Mathlib's π bounds, following the text's chain
   (`F12S/design12-work/chain.out` lists all 60 with their margins). Do not replace a bound by a rounder one.
   If one fails in exact arithmetic, stop and report it with the numbers; never change a constant silently.
10. **The eight departures from the text's route (design Part 3.3) bind.** `NonCube 9` holds q = 5 only; (5) is
    stated with the rational table `w72` and `Cq`; `count2` is for any modulus with (8) as a hypothesis; `quad2`
    has `1600·H₀ ≤ 2^k`; `refl_half` is for the end phase, and `pairs` carries the hypothesis for d = 8; `Seg`
    carries the window `win`; C1 is folded to h ≥ 1; F5 is derived from F1 and F2 in the order of R-8. Prove
    the frozen statements. If you find that one of these routes fails, that is a finding: stop the leg and
    report the exact place.
11. **Wording.** No model name in any file you write. The two files of rule 3 carry the contributor's own first
    line; leave it as it is and do not copy it elsewhere. Nothing is pushed, posted or sent. The package
    `F12S/conj12s/` is not touched before the integration leg (L32), and that leg follows the procedure of
    `F12S/BRIEF-INT11.md`. The README may say only what the design's milestones allow:
    - M3 integrated: "`c12_39` built, not audited";
    - after the audit: "proved in Lean from its written proof (nine-dyadic, with XII5 Lemmas 1–8, XII8 §0 and
      Lemma 3, and the contributed `Half.lean`, `Local.lean`)";
    - at every stage the package is a Lean check of the assembly from its remaining hypotheses, not a Lean
      proof of conjecture 12.
12. **First actions and kill criterion** (design Amendment 1, A.2, and Part 6.5).
    - **Builder G (4 of four), before any Lean:** the outline of V3 `arc_hit` against `ArcOK`, field by field,
      in your notes under the heading "V3 outline against ArcOK" (the items are in design A.2). It ends with
      "ArcOK: sufficient" (every step of the proof has what it needs; a field that no step uses is only noted)
      or with "ArcOK: MISMATCH" and the step and what it lacks. On a mismatch stop and hand back at once.
      **Write no table module of V2 before the director confirms `ArcOK`** (by a message to you, or by the
      file `F12S/r12-work/ARCOK-CONFIRMED.md`). If your assignment is the outline alone, hand it back.
      Otherwise go on with V3's Lean and look once, with a new call, when you reach V2; if there is no
      confirmation, take your next leg that does not need V2, and if none is left, hand back and say so.
    - **Builder C (3 of four), before anything else:** the stand-alone lemma `k5a_scalars` in the module
      `R12K5aScal` (imports `R12Defs` only): the five inequalities (a) to (e) of design A.2, for every i ≥ 58,
      every d ∈ {1, 8, 9} and every pair of `NonCube d`, in exact rationals. Reference values:
      `F12S/design12-work/chain.out`, the lines "K5a".

    Stop and hand back if any of these happens:
    - the outline is not written, or `k5a_scalars` is not compiled, within 45 minutes of your start;
    - an inequality of `k5a_scalars` fails in exact arithmetic (report the numbers, change nothing);
    - your K5a is not compiled after 260 minutes of work on it, or your V3 after 240 minutes (twice the
      estimates);
    - a frozen statement needs a change to the text's mathematics, not merely a missing side condition;
    - a table module of V2, N1a or N1b runs longer than 120 s after it was split once.

    Any other leg that is not compiled after twice its estimate (design Part 6.2): say so in your hand-back.
    Bring your file to a state that compiles, or mark it NOT COMPILED in the notes with the exact remaining
    goal, so that another builder can resume.

## Notes for particular legs

- **L24 (V3) and L23 (V2).** The auditor wrote V3 out against `arcLen` as a proof
  (`F12S/r12-work/AUDIT-R12.md`, "V3, the design's weakest point, written out against `arcLen`"); it is not
  compiled, and it is your reference. Two things are left to you: the offset between ND's position p and the
  package's address (high A = 1, low A = 3), and the lift of the interval into the window. V2 is one proof of
  the period six of `ArcOK` in i and 1,296 evaluations for 58 ≤ i ≤ 63. Certificates:
  `F12S/design12-work/arc.json` (the first one found for each case, least length .0104167). `arc_all` is
  existential, so any certificate serves; the auditor's search finds one of length at least .0496 for every
  case.
- **L20 (K5a).** After `k5a_scalars`, write the outline of ND §4.1 against the frozen statement in your notes
  before the Lean: the rounding rule (6), the choice of k₀ and C, and the lift of the arc (7) into the address
  window. The audit did not cover these three, and the designer's T10 is their only test. You may run
  `F12S/design12-work/k5a.py` on eventeo (`~/research/design12/`, one process, `nice -n 19`, under 1.5 GB) with
  the text's own choice of k₀.
- **L26 (`R12F2NoEnd`: V4, `tab_split`, F2).** Imports `R12F1Rows`, `R12C7Pairs`, `R12K5End`, `R12V1Shape`,
  `R12V2Arc`, `R12V3Hit`. The statements and the proofs are `F12S/sketch/round12/R12Ends.lean`, lines 125 to
  137, and `R12Final.lean`, lines 38 to 57, verbatim. It is about 30 lines; write it when its six inputs are
  DONE. If they are not when you reach it, say so in your hand-back.
- **L29 (F5).** Import `R12F2NoEnd` for `no_end_12`; do not define it. Until L25 and L26 are DONE, take the
  frozen types of `end_rows` and `no_end_12` as explicit hypotheses (rule 6) and discharge them at the end. The
  derivation is design Part 3.3, R-8. Its only computation is that the period of 3y is m/9 for odd y.
- **L31 (`R12F7Field`, `R12CheckM3`).** `R12F7Field` holds `c12_39_R12` with the proof of
  `F12S/sketch/round12/R12Final.lean`, lines 101 to 120, verbatim; it imports `R12F5Two`, `R12F3End`,
  `R12F4Int`, `R12F6Sum` and `R12Local`. `R12CheckM3` imports `F12S.Remaining11` and `R12F7Field` and holds the
  `example` of rule 6, the three examples and the Expr probe of `F12S/sketch/round12/R12Probe.lean` (lines 27
  to 44) and `#print axioms F12S.R12.c12_39_R12`. The probe must log "Field39: body is Expr-equal to the type
  of the field Remaining11.c12_39".
- **L12 (N1a).** 2f(z) = (2 − z + sin(πz)/π)/2. For j ≤ 72 the sine is ≥ 0: you need an upper bound of sin
  and π from below. For j > 72 the sine is ≤ 0: you need a lower bound of |sin| and π from above. `LayerSin`
  has upper bounds of |sin| only (`LayerI.abs_sin_le_sinU`); the lower bound is the one new ingredient. The
  precision is in rule 9. Time one entry (j = 66) before you write the other 142.
- **L13 (N1b).** Over q ≤ 143 and t ≤ 700 there are about 300,000 cases. Prove first that `S5q d q t` is
  nonincreasing in t for t ≥ 1 (each term is w·C·min(1, (c/t)²); at t = 0 Lean's division gives 0, so start at
  1). Then N1b is, for each (d, q), one evaluation `S5q d q t₀ < 44/100` at the least failing t₀ and a decidable
  check of `Adm` for t < t₀. `F12S/design12-work/n1b_first_fail.txt` has t₀ and the value for all 429 pairs
  (t₀ ≤ 76); a q that `Adm` excludes for every t (q ≡ 2 modulo 4; q odd at d = 8) needs no evaluation.
- **L8 (C1), L5 (S2).** The round-11 imports of rule 3 and design Part 3.5. In every case the folding to h ≥ 1
  (C1) and the rewriting into `Fq` with η = −1 and 27 ∣ c₁, and the distinctness `cinj` (S2), are yours. Round
  11's `mid_quad` is for even digits and does not apply.
- **L7 (R2).** The contributed `half` (`R12Half`) applies with ζ = 8H, τ = 8t, D = 9 and L = h; the positions
  z − 3s − 1 … z + 3s + 2 fit because m/72 + 3·143·9 ≤ E − 6 (the audit, route 5).
- **L15, L21, L25, L27, L28 (C7, K5, F1b, F3, F4).** Start from `F12S/sketch/round12/R12Skel.lean`
  (`pairs_skel`, `count_end_skel`, `end_tested_skel`, `end_row3_skel`, `interior_skel`): each has the frozen
  type and leaves sub-goals, 33 in all, written out with a comment (32 are integer arithmetic, one is the real
  inequality of the count).
- **L2 (G3).** It generalises round 10's `lemma8` from the end phase to any quadratic phase; C0 and K2 both use
  it. The audit has the derivation of each part (its table, row G3).

## What DONE means

For each of your statements: the frozen name and the frozen statement token for token, restated by the `example`
of rule 6 in your check file; `compile.sh` exit 0; `#print axioms` shows only `propext`, `Classical.choice`,
`Quot.sound` or fewer; no `sorry`, no `native_decide`, no new axiom; the source on ivory in `F12S/r12-work/src/`
has the same sha256 as the file compiled on eventeo; your notes file says DONE with the file, its line count,
the compile time and the axioms. A primed statement is never DONE.

## Hand back (under 250 words)

- the leg(s); what compiles without `sorry` (files, lines, exit codes, axioms);
- every primed statement, first, with its reason;
- what is left, with the exact goal;
- what you need from another leg;
- anything of yours still running on eventeo (there should be nothing).

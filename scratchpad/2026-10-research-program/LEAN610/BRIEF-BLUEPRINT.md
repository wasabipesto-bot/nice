# Brief: the blueprint for a Lean proof of `Niceness.conj10` or of `Niceness.conj6`

You are a mathematician who formalises in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. **The message
that gives you this brief says which conjecture is yours** (10 or 6); below, N is that number.

Read first, on this host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`:

1. `LEAN610/README.md` (authority, the two target statements, what may be reused, the definition of done).
2. The written proof of your conjecture, all of it: `DAN12/C10/PROOF.md` (5,650 words) for N = 10,
   `DAN12/C6/PROOF.md` (6,600 words) for N = 6; with its `NOTES.md`, `SKETCH.md` and `check.py` beside it.
3. His definitions: the clone at `../2026-11-external/dan-1130/conjectures/lean/NicenessConjectures/`
   (`Basic.lean`, `Statements.lean`; commit `7eb2feab`): every definition your statement unfolds to (`I b`,
   `A b`, `word`, `lowHalfCount`, `distinctLetters`, `powTwoFamily`, `Admissible`, `rootBound`, …). Read them
   literally: the target is HIS statement, and the first risk of the whole job is a mismatch between what the
   written theorem proves and what his definitions say (ranges of n, which digits are counted, padding,
   leading zeros, natural division `b / 2`, the meaning of `A b` when b − 1 divides or not).
4. What exists in Lean and how it was made: `LEANC/BLUEPRINT.md` (the model for the document you are to write:
   its sections, its level of detail, its appendix of Mathlib names that do not exist), `LEANC/README.md`,
   `LEANC/digitsum-crude/NOTES.md` (pitfalls, helper lemmas), the sources under `LEANC/weyl-top/`,
   `LEANC/digitsum-crude/` (`DigitSumCore`, `DigitSumCrude`), `LEANC/digitsum-exact/`, and `LEAN7/pkg/` with
   `LEAN7/NOTES.md` (how `conj7` was proved against his statement; the bridge from his definitions).

## What is wanted: `LEAN610/BLUEPRINT-N.md`

A design from which a relay of formalisers can prove `theorem conjN_holds : Niceness.conjN` without redesigning
anything. The statement asks only for SOME constants (see the README), so **choose every constant for the
shortest Lean proof**, as the crude package of `LEANC` did; the written proof's constants need not survive,
except where the statement leaves no room (for N = 6: θ must exceed 1 − 1/e = 0.63212…, and the written proof
reaches 0.6378: say exactly how much room each step has and which steps may be crudened). It must contain:

1. **The bridge first.** The precise mathematical theorem T_N that will be proved in convenient terms (digits
   as functions, counts as finite sums, your own definitions), and the proof on paper, step by step, that T_N
   implies his `conjN` through his definitions: every unfolding, every cast, every edge case (small b, b not in
   the family, empty sets). State the bridge lemmas in Lean. Type-check his statement and your T_N and the
   bridge lemmas' statements (with `sorry`) in a scratch package (below) before you design the rest: **if the
   written theorem does not imply his statement as his definitions read, stop and report that first.**
2. **Architecture:** the Lake package (`conjN`; it requires mathlib `v4.36.0`, his package pinned at the commit
   above with `subDir = "conjectures/lean"` as in `LEAN7/pkg/lakefile.toml`, `WeylTop` and the crude package by
   path), its modules with contents and size estimates, the dependency graph, what can be proved in parallel.
3. **Reuse, decided lemma by lemma.** For each ingredient of the written proof: the existing Lean lemma that
   gives it (exact name, in which module, checked by reading its statement), or the new lemma that is needed
   and why the existing one does not fit. Known gaps to look at:
   - N = 10: the written proof needs an inverse theorem for cubic Weyl sums in BOTH coefficients (α₂ and α₃),
     while `WeylTop.invTop` controls only the top one: design the step from the top coefficient to the second
     (on progressions modulo Q and short intervals, or however is shortest), with explicit crude exponents; the
     test function is the indicator of the low half of the alphabet, not e(θ·digit): which lemmas of
     `DigitSumCore` on φ, the envelope and the arc mass are stated for the digit-sum character only and must be
     redone, which are generic (`digitProd_transform`, `digitProd_inversion`, `arc_mass`, `Smooth`); the set is
     `A b` (a congruence modulo b − 1) and two powers at once.
   - N = 6: nothing of the core is used by the written proof; decide what of `WeylTop` (van der Corput, the
     Vinogradov-type lemma) and of `DigitSumCore` (the product formula, `distInt`, geometric sums) shortens it,
     and whether the equidistribution of at most four digit positions is better done by the written route
     (Weyl differencing with exact rational coefficients, a divisor bound, Fejér) or through the inverse
     theorem that now exists.
4. **Every lemma in near-Lean form,** module by module, with all hypotheses, a pointer to the paragraph of the
   written proof, the Mathlib facts with names verified in the Mathlib on eventeo, and a difficulty mark. The
   final theorem and the main intermediate theorems verbatim as they compile in the scratch package.
5. **Every departure from the written proof proved in full on paper in the blueprint** (statement, proof,
   constants, each inequality checked at its extreme parameters), because the formalisers will rely on it; a
   Python script `LEAN610/blueprintN_check.py` (standard library; `nice -n 19 timeout 300 python3 -I`) that checks
   the constants and every such inequality numerically, with its output kept.
6. **Milestones** (the skeleton first: every module compiling with every statement and `sorry`; then the
   riskiest group first), which can run in parallel (two builders at a time), and an estimate in relay legs
   (one leg ≈ 500–900 proved lines; the legs of `LEANC` took 10–40 minutes each).
7. **Risks and open choices** for the director, most serious first; what would change the architecture.

## Tools

- eventeo: `ssh -o BatchMode=yes claude@eventeo` (15 GB, 6 slow cores, no sudo, write only under the home
  directory of that account; hold file `~/research/keep-up.lean610`: leave it; never power the machine off).
  `export PATH=$HOME/.elan/bin:$PATH`. Finished packages (read-only for you): `~/research/leanc/weyl-top`,
  `~/research/leanc/digitsum-crude`, `~/research/leanc/digitsum-exact`, `~/research/lean7/conj7`.
- Your scratch package: `~/research/leanc/scratch-N/` (create it): `lean-toolchain` v4.36.0; `lakefile.toml`
  requiring mathlib, his package (pinned, as in `~/research/lean7/conj7/lakefile.toml`), `WeylTop`
  (`path = "../weyl-top"`) and the crude package (`path = "../digitsum-crude"`). **Do not download Mathlib:**
  make `scratch-N/.lake/packages` a real directory whose entries are symbolic links to the entries of
  `~/research/leanc/digitsum-crude/.lake/packages/` (one link per package there), then let Lake add his package
  beside them (a small clone); the manifest must pin the same revisions as `../digitsum-crude/lake-manifest.json`
  for every shared package. Never run `lake update` in a way that changes the shared packages; never
  `lake exe cache get`. If this does not work within a few attempts, say so and use `~/research/lean7/conj7`'s
  manifest as the model. Builds: `nice -n 10 lake build …`, one at a time (another designer works on the same
  machine in `scratch-M`). Logs under your scratch directory, never in `/tmp`. Never kill a process you did
  not start; never `pkill` or `pgrep -f`.
- Record what you tried in `LEAN610/BLUEPRINT-N-NOTES.md`.

## Opportunities

Note in `LEAN610/IDEAS.md` (append, with the date and "blueprint N"), without pursuing them: any strengthening
the redesign makes visible (a smaller threshold, other bases, a better θ or c), lemmas of general use absent
from Mathlib, and any place where the written proof needed an argument it does not give.

## Rules

Edit files on ivory with the file-editing tool. Write only `LEAN610/BLUEPRINT-N.md`, `LEAN610/BLUEPRINT-N-NOTES.md`,
`LEAN610/blueprintN_check.py` (and its output), append to `LEAN610/IDEAS.md`, and your scratch package on eventeo.
Do not touch anything else on eventeo or ivory, do not push to any git remote, and do not contact any service
other than GitHub (for his repository's clone through Lake) and the Lean download hosts. If the harness
declines a tool call, stop that step and say so in your hand-back; do not do the same thing by another tool.
Times from `date -u`, read immediately before you write them. If you run out of room, stop at a section
boundary, leave the file consistent, and say what is missing.

## Hand back (under 350 words)

Whether the written theorem implies his statement through his definitions (the bridge: yes, or exactly what
fails); T_N in one formula with its constants; what is reused and what is new (the new lemmas in one line each);
the departures from the written proof (one line each); the module list with size estimates and the milestones;
the three most serious risks; what you could not settle.

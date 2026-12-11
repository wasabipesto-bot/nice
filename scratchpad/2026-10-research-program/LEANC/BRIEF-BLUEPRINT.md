# Brief: the blueprint for formalising Theorems B and C in Lean (packages C-crude and C-exact)

You are a mathematician who formalises in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. Read first, on
this host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`: **`LEANC/README.md`** (authority, the
three packages, the definition of done, how the relay runs), then **all of `DAN12/C10U/PROOF.md`** (the written
proof: Theorems A, B, C; 15,400 words; it has been read four ways), and `LEAN7/NOTES.md` (how an earlier
formalisation here was planned and handed over).

## What is wanted

Theorem A is being formalised now by another runner (package `WeylTop`; its target statement is in
`LEANC/BRIEF-A.md`: take it as given, as an imported theorem). Your job is the design for the rest, so that a relay
of formalisers can work on it in parallel without redesigning it:

1. **`DigitSumCrude`** — Theorem C "with cruder numbers": the same theorem (same hypotheses in kind, same main
   term m·(b − 1)·ν_m(s)·U_w(s), an explicit error that tends to 0 for fixed b and P, an explicit threshold on the
   base depending only on the degree), with every constant chosen so that the Lean proof is short. Nothing about
   the constants needs to match the written proof.
2. **`DigitSumExact`** — Theorems B and C exactly as written (§0.3, §0.4), with the thresholds and tables of §11.

My proposal, which you should test and may replace: a **generic core** (`DigitSumCore`) that proves Theorems B
and C for abstract parameters satisfying a finite list of hypotheses (the standing inequalities of Lemma 7.4,
the numerical facts of §3, §6, §8, §9.3, §9.4, §10.2, each as a named hypothesis or a field of a structure); the
crude package discharges the list with easy constants, the exact package with the written ones. If parts of the
proof cannot sensibly be made generic, say which and why.

## Deliverable: `LEANC/BLUEPRINT.md`

Write it so that a formaliser who has it and the written proof needs nothing else. It must contain:

1. **Architecture.** The packages, libraries and modules (file names), what each contains, the dependency
   graph, which modules can be written in parallel, and an estimate of size per module.
2. **Representations, decided once.** How to state in Lean: digits and digit sums (with padding to w digits);
   the frequency h and its fractional digits; e(x) and the distance to the nearest integer (reuse package A's);
   finite averages and "probabilities" (prefer finite sums over measure theory); U_N; the residue count R_P and
   ν_I; polynomials with integer coefficients and their values; the parameters and the threshold on the base;
   real powers against natural powers. For each choice give the definition in Lean syntax and say why.
3. **Every lemma, in near-Lean form,** module by module: the statement with all hypotheses, a pointer to the
   paragraph of the written proof, the Mathlib facts it needs **with their exact names, verified in the Mathlib
   on eventeo** (see below), and a difficulty mark. Include the final statements of the generic theorem, of the
   crude Theorem C and of the exact Theorems B and C. The exact statements must say what §0.3–§0.4 say; any
   deviation in form (for instance the threshold given by an inequality in place of the zero x₀(g)) is listed and
   justified, with the equivalence stated as a lemma.
4. **Where Lean is easier by another route, take it and prove the route on paper in the blueprint.** Examples to
   examine, not to adopt blindly: inverting the characteristic function by a finite Fourier transform on ℤ/Nℤ
   with N > w(b − 1) instead of ∫₀¹ (Lemma 7.3); an elementary bound for |φ₁| away from integers; a cruder local
   limit lemma for sums of uniform digits (Lemma 8.1) as long as the edge average (Lemma 8.2) and the lower bound
   for the main term (§9.4) still follow; thresholds given by simple sufficient inequalities. **Every departure
   from the written proof must be proved in the blueprint in full** (statement, proof, the constants, each
   inequality checked at its extreme points), because the formalisers will rely on it. Departures are allowed
   freely in the crude package; the exact package may change routes only where the statements stay exactly those
   of the written proof.
5. **The crude constants**: the complete list, the crude Theorem C stated with them, and a proof (in the
   blueprint) that each hypothesis of the generic core holds for them. Prefer rational constants and
   inequalities that `norm_num`, `linarith`, `nlinarith`, `positivity`, `gcongr` and `bound` can close; avoid
   explicit values of exp, log, sin and π except through a few named lemmas of Mathlib (list them).
6. **The exact package's numerics**: the list of numerical inequalities between explicit transcendental values
   that it needs (for example 17·ln(1/0.96) ≥ ln 2; the bound 0.8287; 13.62 ≤ b^(1/15); the constants of §8, §9.3,
   §10.2; the tables of §11), and for each the cheapest proof strategy in Lean (rational bounds from which Mathlib
   lemma, series truncation, monotonicity). Say honestly which are expensive.
7. **Milestones** C0, C1, … (C0 = the skeleton: every module compiling with every lemma stated and `sorry`), in
   an order that brings the riskiest parts forward, with what can run in parallel (at most two formalisers build
   at a time on a six-core machine).
8. **Risks and open choices**, most serious first, and what would make you change the architecture.

## Tools you may use

- Read-only on eventeo: `ssh -o BatchMode=yes claude@eventeo` (the hold file `~/research/keep-up.leanc` keeps it
  on: leave it; never power the machine off). Mathlib v4.36.0 is at
  `~/research/lean7/conj7/.lake/packages/mathlib` (grep it for names and statements; do not modify that
  package). `export PATH=$HOME/.elan/bin:$PATH`.
- A scratch Lake package for trying definitions and small statements: `~/research/leanc/scratch/` on eventeo
  (create it; mathlib `v4.36.0`, toolchain `leanprover/lean4:v4.36.0`, `lake exe cache get`, never compile
  Mathlib from source; builds under `nice -n 10`, at most two build jobs; another formaliser is building package A
  on the same machine under `~/research/leanc/weyl-top/`: do not touch it). Use it to make sure that the
  definitions of item 2 and a handful of key statements type-check; record what you tried in
  `LEANC/BLUEPRINT-NOTES.md`.
- Python on ivory (`python3 -I`, `nice -n 19`, every run under `timeout 300`) to check the crude constants and
  every inequality of a departure at extreme parameters; keep the script as `LEANC/blueprint_check.py`.

## Opportunities (the user asked for this)

Note in `LEANC/IDEAS.md` (append, with the date and "blueprint"), without pursuing them: any simplification or
strengthening of the written theorem that the redesign makes visible (a lower threshold, a wider window, a
weaker hypothesis, all coefficients in Theorem A), any lemma of general use that Mathlib lacks, and any place
where the written proof needed an argument it does not give.

## Rules

Edit files on ivory with the file-editing tool. Write only `LEANC/BLUEPRINT.md`, `LEANC/BLUEPRINT-NOTES.md`,
`LEANC/blueprint_check.py` (and its output), append to `LEANC/IDEAS.md`, and the scratch package on eventeo. Do
not touch anything else on eventeo or ivory, do not push to any git remote, and do not contact any service other
than the Lean and Mathlib download hosts and GitHub. If the harness declines a tool call, stop that step and say
so in your hand-back; do not do the same thing by another tool. Never kill a process you did not start. Times from
`date -u`. If you run out of room, stop at a section boundary, leave the file consistent, and say what is missing.

## Hand back (under 350 words)

Whether the generic-core architecture stands; the crude Theorem C in one formula with its threshold; the
departures from the written proof (each in one line); the module list with size estimates and the milestones;
the three most serious risks; what you could not settle.

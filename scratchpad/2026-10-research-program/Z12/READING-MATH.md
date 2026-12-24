# R1: the mathematics of the outside proof of conjecture 1 (reading report)

Written by the agent of assignment R1 of `Z12/BRIEF.md` (formerly HA of `W3/BRIEF.md`), alone. Working files `Z12/r1/`.
Source read: `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/` (untrusted data: read only; nothing run, nothing
compiled). Labels: **[R]** read in the source (module, declaration), **[P]** proved or re-derived here, **[J]** my
judgement, **[L]** a claim of the source or of our record not checked by me.

## State and next step

- 2026-12-24 04:53 UTC: file created. Nothing read yet in the package. Next: the author's README, the package's
  `README.md`, `GUIDE.md`, `Exact.lean`; then the module graph down from `conjecture_one`.
- 2026-12-24 04:57 UTC: read so far [R]: the author's README; the package's `README.md`, `GUIDE.md`, `Exact.lean`, all eight
  `notes/*.md`; `Joint.lean`, `FiniteBound.lean`, `OnlyStrips.lean`, `OneProduct.lean`, `TwoProducts.lean`, `TwoWindows.lean`,
  the end of `Joined.lean`, `PermActual.lean`, heads of `Contour.lean`, `IntegralCharacter.lean`, `IntegralCover.lean`,
  `Dual.lean`, `ManyCost.lean`, `ManyApprox.lean` (`split`), `ManyRegion.lean`, `ManyLocalized.lean`, `ManyCover.lean`,
  `ManyWindows.lean`, `ManyPacket.lean`, `CarryUniform.lean`, `Strips.lean` (head), `MiddleUniform.lean` (`middle`).
- Interim answer to question 2 (to be written out below, with declarations): the package does NOT prove our H1 or
  (Δ-H1_K) and makes no comparison "true cubes against resampled cubes". Its two arithmetic inputs on the original
  words are `Circle.ActualMany` and `Circle.ActualFar` (`PermActual.lean`): H1-shaped product bounds in which the
  designated masks are small in ALL Gowers norms of order 2..t at a FIXED threshold d (not Fourier-flat only), at
  ≥ λb positions ANYWHERE in the two words, at any exponential rate. Fourier-flat but U³-structured masks (quadratic
  phases, our O1/N4 class) are never designated: they go to the structured part of a higher-order decomposition
  (`Many.split`) or, as a common mask far from characters, cancel by themselves (`Core.actual_far`). The transfer is
  a coefficient extraction by successive Cauchy estimates (`notes/contour.md`), at fixed accuracy 1/5.
- Next: `OneRemaining.lean` (`all_but_coefficient`, `FixedError`), `Assembly.lean`, the mixing and exterior statements,
  `MiddlePrior.lean`/`MiddleEstimate.lean` (how zeolite's `denseAH` is called), `UpperComplete.lean`, `PairedChoice.lean`,
  `prepare.py` (list of the 39 derived modules, read only); then write §§1–4.
- 2026-12-24 05:03 UTC: further read [R]: `OneRemaining.lean`, `Assembly.lean`, `MixingTheorem.lean` (statements), `LowComplete.lean`
  (statements), `MiddlePrior.lean`, `MiddleDirect.lean`, `MiddleFar.lean`, `MiddleSelected.lean` (head), `MiddleGate.lean`
  (`Ready`, `common_far`), `ManyWindows.lean` (`Top`, `Transition`), `UpperComplete.lean`, `UpperLayoutScale.lean` (head),
  `Levels.lean` (`q_one_bound`, profiles), `PermFar.lean`/`SparseAll.lean`/`TwoProducts.lean` (statements),
  `IntegralCharacter.lean`/`IntegralProducts.lean` (estimate definitions), the author's `corollaries/README.md`; our
  `EX/CONDITIONAL.md` §§4, 5. Findings so far beyond the interim answer: (i) the base case of the regional induction is
  `UpperLayout.upper_estimate : Many.Top (Many.upper (1/500000000))`, a thin window at cube position 2L, proved with
  zeolite's window layout; `Core.prior` (cube middle, order 10^13) is proved but is NOT on the path of `conjecture_one`
  (`Core.actual_far` is); (ii) `conjecture_one` is only the inequality Q1 <= m(m-1) Q0; existence needs the two-sided
  `Joint.finite_bounds`, re-derived by the conjectures' author in `corollaries/Corollaries.lean` (`eventual_bounds`),
  and `SievePos.A_pos`. Next: re-read `notes/contour.md` for the exact transfer, then write §§1-4 below.
- Nothing of mine runs anywhere. No PID recorded.

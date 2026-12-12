# PUSH24 line T: notes of the blueprint runner (Fable), started 2026-12-12 02:15 UTC

Files: `BLUEPRINT-T.md` (the deliverable), `blueprintT_check.py` + `blueprintT_check_out.txt`,
scratch Lake package `claude@eventeo:~/research/leanc/scratch-t/` (requires WeylTop, digitsumCrude,
digitsumExact by path; `.lake/packages` is a symlink to `../../digitsum-crude/.lake/packages`; manifest =
`digitsum-exact`'s plus one path entry for `digitsumExact`; nothing was downloaded, Lake replayed 18,310 jobs).

## Log (UTC)

- 02:15 read PLAN, BRIEF-BLUEPRINT, PROOF.md (all), LEANC/BLUEPRINT.md (all), IDEAS.md, WeylTop/Main+Expo,
  Core/Compare (CoreHyp, shells, compare, G_pow_le), Core/Generic, Exact/Edge+TheoremB (statements).
- 02:24 scratch-t created; `ScratchT/Probe.lean` (`#check` of 31 names) builds except five names that live
  in modules it did not import (`polyData_C`, `count_eq` in Core/PolySize; `M_ge_sq`, `w_ge_sq`, `S_le` in
  Exact/TheoremB). Log `logs/probe1.log`.
- 02:30–03:10 mathematics (in my head, then in the blueprint): see "Decisions".

## Decisions and why

1. The kill criterion is not met: lever (a) alone gives a factor 2.6–4 in ln B0. Blueprint continues.
2. Three stages. S1: new parameter family (integer k >= 2, kappa = 1 - 1/k) on the unchanged core, generic in
   the exponents of Theorem A. S2: package module `WeylLow`: a sharper Theorem A in the same shape `InvTop`
   (d = 2 by the classical route with a square-root trick, d >= 3 by an improved Vinogradov lemma V').
   S3: dyadic arcs (radius V/Q), needs the small-frequency half of `Compare` re-proved AND the big half
   copied, because `big_sum` takes a `CoreHyp` whose field `hsmall` cannot be met when (2e+f) ln G > ln b.
3. Rejected: restricted-range Theorem A (M >= X(delta)) plus the trivial bound G^w: it gives the same g as
   the unrestricted (2,4) at d = 2 and needs a new `level_mass`; bilinear Vinogradov (no gain without a
   weighted induction hypothesis); f_2 = 3 (needs 2/3-powers; recorded as an idea).

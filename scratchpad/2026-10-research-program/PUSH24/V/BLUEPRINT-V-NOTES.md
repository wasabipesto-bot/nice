# BLUEPRINT-V notes (designer of line V, 2026-12-12)

Times `date -u`. Scratch package `eventeo:~/research/leanc/scratch-v/` (snapshot `PUSH24/V/scratch-v-snapshot/`).

## Log

- 05:39 read the brief (`LEAN610/BRIEF-BLUEPRINT.md` with this line's substitutions), PROOF, CHECK, `VCheck.lean`,
  ladder's NOTES, BL §0–§4, the statements of his §5 (`KNice`, `KFeasible`, `conj5`) and `Basic.lean`.
- 05:47 scratch package made: `lakefile.toml` = ladder's + `ladder` by path; manifest = ladder's with a `ladder` path
  entry at the head; `.lake/packages` = real directory of `readlink -f` links of `ladder/.lake/packages/*`. The
  checker's `VCheck.lean` copied as `KNice5/CompareV.lean` (namespace `KNice5`, `#print axioms` lines removed).
  First build: 18,308 jobs replayed, `CompareV` compiled (8.8 s), exit 0, 30 s. Nothing fetched, no `lake update`.
- 05:55 Mathlib names checked (`Names.lean`, removed afterwards): see BLUEPRINT-V Appendix A.5.
- 06:01–06:07 all twelve modules with statements; one failure mode found: `maximum recursion depth` at a bare `sorry`
  of any statement containing `P0 b k (DJ b m 446)` / `Mult b (DV b k) y` (bisected with `T1`–`T7.lean`, removed).
  Fixed with `irreducible_def DV`. Decidability of `Major0`/`Minor`/`KNice` by instances.
- 06:08 `compare_fixed` and `reductionR` composed from their lemmas: compiled at the first build (so the interfaces
  of `chi_compareR`/`fixed_base_comparison`, `loc_F`, `hypV`, `eaddV`, `inversionR`, `grid_decomp`,
  `major0_lower` and the right side of `MinorArcBound` fit together).
- 06:10 the `TrigRep` algebra proved (`add`, `smul`, `mul`, `prod`; one fix: `dsimp only` before `rw`).
- 06:22 `not_feasible_parity`, `classData_unique`, `G_le_sqrt`, and the residue step of `feasible_iff` proved;
  full build `logs/build-08.log` exit 0.
- `blueprintV_check.py`: first run crashed at a float overflow (log2 of an int of 2^5364 bits); rewritten with exact
  integer exponents. A `pgrep -f` was used once (read-only, to see whether my own check script was still running):
  against the rules; not repeated.

## Design decisions and why

1. **Torus → finite groups.** Both integrals of PROOF are Fourier inversions of trigonometric polynomials in the
   count vector, whose entries are integers in [−kb, kb]. A modulus m > 2kb makes inversion over (ℤ/m)^d exact. The
   only property of the frequency set used by the comparison is "S(f_θ) small", so the kernel can be any finite
   trigonometric sum (`TrigRep`). This removes measure theory completely.
2. **The kernel.** PROOF's κ₁ = g² with g the transform of a cosine bump has a finite second moment because g decays
   like x^{−2}. On ℤ/m the analogue that keeps all identities exact and combinatorial is |P|² with P the triangle
   polynomial (|D|⁴ with D the Dirichlet kernel = Jackson). The Fejér kernel (|D|²) would not do: its second moment
   grows with m. "x" is not periodic; τ(x)² = (m/π)²sin²(πx/m) is, and equals x²(1 + O(x²/m²)) near 0, while the
   coupling term (Σv)² becomes τ(Σ_I v)², a single character in all coordinates. The two-step lower bound for τ
   (Jordan on a period, Taylor near 0) recovers Σu² < Δ² with the written Δ.
3. **Constants.** The design keeps PROOF's hypotheses and conclusions exactly. Room: the local constant 5 (vs 7.28)
   gives the frequency radius R₀/(36s) instead of R₀/(46√(b−1)); the cruder second moment (factor 1.22 against the
   bump) and Δ_K² = (9/8)·bound (vs 2·exact) still leave 16 % in Δ². The kernel's coefficient mass is (4H⁴)^q against
   a main term (mH³/3)^q: the ratio (12H/m)^q ≤ 1 by the choice m/H = 72s/R₀, and the remaining factor H² ~ (kb)² is
   paid by Y (b^Y ≥ b⁸(kb)^{b+1}); D grows by about 2/(b−1) relative, irrelevant.
4. **Taylor instead of Plancherel–Pólya.** The written Lemma 3.1 (b) is a Sobolev-type bound by integrals. The
   finite route samples ε at the b cell centres, where Parseval is exact, and controls the sup over a cell by the
   Taylor series of e(−(c−c₀)δ) with |2π(c−c₀)δ| ≤ π/2: constant e^{π/2}. Centring the frequencies at c₀ = (b−1)/2 is
   what makes the constant small (uncentred: e^π = 23).
5. **Fixed-base parameters through ladder's.** ladder's TJ with m := Y − 4, r := 446 is exactly PROOF's
   T_j = (b^{Y}2^j)^{447}; `tauJ`, `K1J`, `K2J`, `DJ` likewise. Only the lemmas that use GJ or w ≤ b are re-proved.
6. **Theorem F at b ≥ 64**, not 6: below 64 the class can be shorter than b − 1 for L = 2 (the ratio of thresholds
   is b^{1/6}); covering 6 ≤ b < 64 needs explicit witnesses. b ≥ 64 is where every step is a power inequality.
7. **R's hypothesis on a grid, ∃ m.** The weakest form the proof uses; the written (MIN) integral is its limit.
8. **What is not formalised:** Proposition G (why the method cannot give (MIN)); the numerical threshold
   b ≥ 2^5562 of Theorem V (stated through the hypothesis instead, as PROOF does); R's exact 2^5564 (replaced by
   2^18900 through `crude_threshold` in `conj5_of_minor`, where only some b₀ is needed).

## Things tried and dropped

- Indexing the I-coordinates by a subtype `↥I` (Fintype.piFinset over `{c // c ∈ I}`): replaced by full `Fin b`
  vectors with the non-I coordinates fixed at 0 (`gridI`), so `Finset.prod_univ_sum` applies directly.
- A grid over `Fin (b − 1)` for R: replaced by `Fin b` with last coordinate 0 (no `b − 1 + 1 = b` casts).
- Ladder's code-based inversion (`CountJ`, one cyclic group of order (b+1)^m): exact but not geometric; the kernel's
  box and the ℓ² balls of R need product coordinates.

## Open points for the director

- None blocks a leg. The riskiest lemmas: `model_lower` (V), `norm_eps_le_cell` (L), `grid_decomp` (R),
  `sum_QI_kapI_le` (K), `class_exists` (F).
- The check script is evidence for the inequalities at their extremes; the Lean proofs are the premise.

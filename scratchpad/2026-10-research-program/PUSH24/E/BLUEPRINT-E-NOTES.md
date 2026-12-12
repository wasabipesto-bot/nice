# BLUEPRINT-E: working notes (designer of line E, PUSH24)

Started 2026-12-12 03:00 UTC. The blueprint is `PUSH24/E/BLUEPRINT-E.md`; this file records what was tried and
what a successor needs if the run is cut off. Newest state at the end ("State").

## 1. What was read

`PUSH24/PLAN.md`, `LEAN610/BRIEF-BLUEPRINT.md`, `PUSH24/E/PROOF.md`, `PUSH24/E/CHECK.md` (all); the Lean sources
of `conj6` on ivory (`LEAN610/conj6/Conj6/*.lean`): `Phase`, `Resonance`, `Equi`, `Main`, `Bridge`, `Params` in
full; the statements of `Fourier`, `ExpSum`, `LinCong`, `Digits`, `Lead`, `Greedy`, `Bonferroni`;
`LEAN610/conj6/NOTES.md`; his `Basic.lean` definitions (`len`, `word`, `distinctLetters`, `lengthRoots`).

Facts about the compiled `conj6` that decide the reuse (read from the Lean text, not from the design):

- `phase_poly`, `numE_spec`, `EE_denom`, `lvl_ge`, `le_lvl`, `res_of_g2`, `g1_int` carry **no** coprimality and
  no goodness hypothesis; `numE_not_dvd` needs only injectivity, powers in {2, 3}, `fq ∈ Freq`, `fq ≠ 0`,
  `Wt ≠ 0`. So the check's G1 is already met by the Lean statements: these are used as they stand.
- `Res`, `es_res`, `card_res_le`, `resW`, `sum_resW_le`, `Res_congr`, `exists_prefix`, `joint_count`, `big_lt`,
  `big_le` are tied to `kap = 365` and `δ = b⁻¹⁴` (and `es_res`, `joint_count` to `Nat.Coprime n₀ b`, `joint_count`
  to `J.card ≤ 4` and one value `v`). They must be restated with parameters and re-proved (the old proofs go
  through with `b ^ kap` replaced by a bound `K` and `14` by `d`).
- `joint_expand` already takes a digit function `v : ι → ℕ`; `dcoef_zero`, `norm_dcoef_le` need `c < b`.
- `exists_completion`, `lead_ok`, `root_spec`, `len_eq`, `mem_I`, `card_le_distinctLetters`, `digit_pow_congr`,
  `root_mod`, `card_prefix` are generic in `lam`, `s` and are used as they stand for θ.

## 2. Design decisions (with the reason)

1. **The factor n₀ is removed by a prime-power condition, not by a gcd bound.** PROOF's Res⁺ keeps the factor
   a in the second branch and counts with Lemma C(ii) (split by gcd) and Lemma R (Rankin, a product over the
   primes of b with real exponents 1/2, 3/2). In Lean that is a divisor sum with real powers. Instead: the buffer
   above the low block is 2λ (not λ), and the low part is required to be divisible by p^λ for **no** prime p | b.
   Then b^(2λ+1) | Q·n₀·F implies b^λ | Q·F (blueprint §4, E-D1), so the resonance is the *old* `Res` shape with
   c ∈ {1, 2} and the count is the old `card_res_le`. The exceptional set is
   {a < b^λ : ∃ p | b prime, p^λ | a} ∪ {a : Σ_J resW_J(a) > b^(−j−ρ)}; the first part has at most
   ω(b)·(b/2)^λ ≤ b·(b/2)^λ elements. Lemma C(ii) and Lemma R disappear. Cost: the middle starts at s + 2λ.
2. **λ = (161j + 53ρ + σ + 3)(⌊log₂ b⌋ + 1)** (PROOF: 4(W(ℓ+1) + j + 4), W = 160j + 53ρ + σ + 5): a quarter of
   PROOF's, because no 2^(3λ/4) is lost to the divisor sum; the buffer 2λ is half of PROOF's λ.
3. **The family of position sets includes the empty set and is bounded by b^(2j)** ((j+1)(2b)^j ≤ b^(2j)).
4. **E1 is stated for any n₀, s, T** (PROOF: n₀ = H·b^m + a, m = L − 1 − h): more general, no (S); the two
   consequences of (S) appear as hypotheses (`hT`, `hpb`), as the check asks.
5. **Moments: only "avoid" events, by one-variable Bonferroni over position sets.** For a set U of q values,
   1[no middle digit in U] = Π_p (1 − 1[d_p ∈ U]); truncating the expansion of the product at order K gives the
   count within X·(2b^−ρ(1 + q/b)^g + 3·C(g, K)(q/b)^K) of X(1 − q/b)^g, using E1 for the q^k patterns on each
   set of k ≤ K positions. This replaces Lemma B (multivariate), Lemma F, M1, M2 and Proposition M for A = {0}
   and every q, and needs j ≥ K only (PROOF: j ≥ 2K − 1). One lemma (`prod_one_sub_bonf`) serves the fibre and
   the model.
6. **Variance by the direct computation** (μ₂ ≤ μ²), not Efron–Stein: for the missing-value count the direct
   bound is two lines; Efron–Stein would need the model as a product space. The fibre bound is (3/2)·b·X, so
   the root-level constant 3/t² holds for every t > 0 over all of I_b (the uncovered roots are absorbed).
7. **θ = 6405/10000** from `count_avoid` with K = j = 10 (not a separate Bonferroni of order 6): the same lemma
   as the LLN, a one-sided use; numerics by `Real.sum_le_exp_of_nonneg`.

## 3. Scratch package (eventeo `~/research/leanc/scratch-e/`)

Set up 2026-12-12 03:04 UTC exactly as instructed: `lean-toolchain`, `lakefile.toml` (names `scratchE` /
`ScratchE`, `[[require]] conj6 path ../conj6` added), `lake-manifest.json` (conj6's, name changed, one `path`
entry for `conj6` prepended, as `scratch-l` did for `conj10`); `.lake/packages/` a real directory of ten
symbolic links with absolute targets to `~/research/leanc/conj6/.lake/packages/*`. No `lake update`, no cache
download.

## State

(see the end of the file; updated at every step)

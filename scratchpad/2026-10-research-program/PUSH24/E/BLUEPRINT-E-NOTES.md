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

## 4. What compiled in the scratch package (logs under `scratch-e/logs/`)

| file | content | state | log |
|---|---|---|---|
| `ScratchE/Defs.lean` (167 lines) | `kapE lamE posE famE ResK resWK excE midE`; the statements of the E1 group (`ResK_congr`, `resWK_congr`, `card_resK_le`, `sum_resWK_le`, `gcd_dvd_of_primepow_free`, `dvd_of_mul_primepow_free`, `big_ltK`, `big_leK`, `res_of_g1K`, `es_resK`, `joint_countK`, `card_famE_le`, `card_div_le`, `card_excE_le`, `E1`, `E1_block`) | all type-check with `sorry`; `Res_iff_ResK` proved (`Iff.rfl`) | `b01-defs.log` |
| `ScratchE/Moments.lean` (109) | `dg missing GoodFibre KL`; `prod_one_sub_bonf`, `count_in_set`, `count_avoid`, `binom_moment`, `tail_small`, `one_add_pow_le`, `avoid_small`, `moment1`, `moment2`, `fibre_var`, `fibre_lln`, `mu_near` | statements, `sorry` | `b04-all.log` |
| `ScratchE/Roots.lean` (138) | `root_len`, `I_convex`, `card_I_ge`, `card_partial_le`, `card_block_fibres`, `distinctLetters_eq`, `distinct_vs_missing`, `lamL kapL midL`, `paramsL`, `LLN`, `LLN_cov`, `almost_all_lower`, `Theta`, `numericsT`, `theta_holds`, `T6_of_theta`, `theta_I`, `conj6_theta`, `E3` | statements, `sorry`; `T6_iff : Conj6.T6 ↔ Theta 633 1000` proved (`Iff.rfl`) | `b04-all.log` |
| `ScratchE/Try1.lean` (165) | **proved:** `gcd_dvd_of_primepow_free'`, `dvd_of_mul_primepow_free'` (E-D1's arithmetic), `bonf_sign`, `prod_one_sub_bonf'` (E-D2's inequality), `numericsT'` (θ = 0.6405) | no `sorry`, first attempt | `t01-try1.log` |
| `ScratchE/Try2.lean` (179) | **proved:** `big_ell2`, `card_midE`, `paramsL'` (the first five conjuncts; needs `set_option maxRecDepth 20000`), `mu_near'`, `count_in_set'` (from `E1` as stated) | no `sorry` of their own | `t03-try2.log` |
| `ScratchE/Try3.lean` (140) | **proved:** `count_avoid'` (the moment lemma, from `E1` as stated, with `hρ : 1 ≤ ρ`) | no `sorry` of its own, first attempt | `t04-try3.log` |
| `ScratchE/Try4.lean` (241) | **proved:** `block_mod`, `card_famE_le'`, `card_div_le'`, `one_add_pow_le'`, `tail_small'`; θ's definitions `lamT kapT ssT TTT midT P2T P3T`; `paramsT` (all 13 conjuncts, `omega`), `exists_prefixE` (from `card_excE_le`), `T6_of_theta'`; statement of `count_geT` (`sorry`) | one fix (`2 ≤ lamT b` by `omega` after `generalize`) | `t06-try4.log` |
| `ScratchE/Try5.lean` (149) | **proved:** `big_ltK'`, `big_leK'`, `res_of_g1K'`, **`es_resK'` (Lemma P′)** | first attempt | `t07-try5.log` |
| `ScratchE/Try6.lean` (300) | **proved:** `ResK_congr'`, `resWK_congr'`, `resWK_nonneg'`, `card_resK_le'` (Lemma C′), `sum_resWK_le'`, `joint_countK'` | first attempt | `t08-try6.log` |
| `ScratchE/Try7.lean` (204) | **proved:** **`card_excE_le'` (Proposition X′), `E1'` (Theorem E1)** | first attempt (after one false start with `generalize`) | `t09-try7.log` |
| `ScratchE/Final.lean` (222) | `count_in_set''`, `count_avoid''`, `exists_prefixE''`: the texts of `Try2`/`Try3`/`Try4` on top of the proved `E1'`, `card_excE_le'` | no `sorryAx` | `t10-final.log` |
| `ScratchE/Try8.lean` (271) | **proved:** `avoid_small'`, `missing_eq_sum`, `moment1'`, `moment2'`, **`fibre_var'`, `fibre_lln'`** | three fixes (below) | `t13-try8.log` |
| `ScratchE/Axioms.lean`, `Names.lean` | `#print axioms` of 25 proved theorems: all `[propext, Classical.choice, Quot.sound]`; `#check` of the Mathlib names of Appendix A | | `a02-axioms.log`, `n01-names.log` |

Full build of everything: `nice -n 10 lake build ScratchE`, exit 0, 28 s from the warm cache (`logs/b11-all.log`):
the only `sorry` warnings are the statements of `Defs.lean`, `Moments.lean`, `Roots.lean` and `count_geT`.
Nothing was fetched or built outside `scratch-e` (0 lines matching clone/fetch/download; `git status` of
`conj6` clean). A copy of the sources is in this session's scratch directory on ivory
(`/tmp/claude-1000/-home-claude/324735b8-5439-5545-8cc9-5971228cc742/scratchpad/se/`), which is temporary.

Pitfalls met in the scratch package:

- `∀ n' ∈ Finset.Ico …, n' ∈ Niceness.I b` did not synthesise `DecidablePred` inside a `filter`; `open Classical in`
  before the statement (`card_partial_le`).
- `omega` hit "maximum recursion depth" in `paramsL'` (hypotheses with `10 ^ 9 * q ≤ b` and the 31-digit literal):
  `set_option maxRecDepth 20000 in` before the theorem cures it.
- `Finset.card_eq_sum_card_fiberwise` wants `Set.MapsTo f ↑s ↑t`: give it `fun x hx => Finset.mem_coe.2 (…
  (Finset.mem_coe.1 hx) …)`.
- When two equations rewrite nested patterns (`e1 : A = …`, `e2 : A * c = …`), `rw [e2, e1]`, not `rw [e1, e2]`.
- `if_pos`, `if_neg`, `if_true`, `if_false`, `dif_pos` are deprecated (they still work): `ite_cond_eq_true`,
  `ite_true`, `dite_eq_left`, or `simp [h]`.
- `count_avoid` needs `1 ≤ ρ` for the constant 3 (2/b^ρ ≤ 1); added to the statements in `Moments.lean`.
- `Try8`: (1) after `Finset.sum_mul_sum` the product of two indicators is closed case by case with
  `rw [if_pos h1, if_pos h2, if_pos ⟨h1, h2⟩]` (and `if_neg (show ¬(… ∧ …) from …)` with the type given, or
  `rw` picks the wrong `ite`); `simp [h1, h2]` fails because simp rewrites `∀ p ∈ G` over pairs into
  `∀ a b, (a, b) ∈ G → …`. (2) `le_trans (by norm_num) hbR` with `hbR : (2:ℝ)^100 ≤ b` and `nlinarith` with
  that hypothesis in context hit "maximum recursion depth": prove `116 ≤ b` in ℕ and cast; use
  `mul_le_of_le_one_right`. (3) rewrite `μ = b * π₁` in *every* hypothesis before `linarith`.
- `Try7`: do not `generalize kapE j ρ = κ at *` before stating a lemma that mentions `kapE j ρ` again; introduce
  `κ`, `lam` with `obtain ⟨κ, hκ⟩ : ∃ κ, κ = kapE j ρ := ⟨_, rfl⟩` and rewrite where needed.

## 5. What the check script covers (`blueprintE_check.py`, 10 s, exit 0)

§1 exponents of `card_excE_le` (identity, #famE, exact integers); §2 the cancellation lemma exhaustively at toy
sizes, sharpness of the buffer, the count of prime-power-divisible residues; §3 Lemma P′'s algebra in both
cases, with failures when the hypothesis on n₀ is dropped; §4 Bonferroni for products, the model truncation, the
uniform toy fibre, the second-moment identity; §5 tail, error and variance budget; §6 `paramsL` (and the
polynomial inequality for every ℓ in [100, 30000)); §7 `mu_near`; §8 the constant 3/t²; §9 θ's parameters and
numerics; §10 the design's λ against PROOF's and the range of j. First version of §3 exercised only case 1
(positions t ≥ s + 2λ force s ≥ λ + 2 for case 2): fixed, both cases now have thousands of hits.

## State

- 2026-12-12 03:31 UTC: scratch package builds (three statement files, three files of test proofs); check script
  written and passing; blueprint: §0 only.
- 2026-12-12 03:50 UTC: blueprint §0–§7 and Appendix A written.
- 2026-12-12 04:04 UTC: **finished.** Scratch package: E1 group and fibre law proved without `sorry`
  (`Try5`–`Try8`, `Final`); blueprint and these notes brought up to date; `LEAN610/IDEAS.md` appended.
  A successor would start at the blueprint's §6 (M0: assemble the package `edge` from the scratch files).

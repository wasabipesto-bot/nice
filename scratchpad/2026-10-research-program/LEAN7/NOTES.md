# LEAN7 notes: the Lean-level plan for `conj7_holds` (relay hand-over file)

Started 2026-12-02 by runner L0. Package on eventeo: `~/research/lean7/conj7/` (git, local only);
mirror of the sources on ivory: `LEAN7/pkg/`. Dan's repository is cloned at
`~/research/lean7/dan-repo` (only for reading; the package uses Lake's own checkout).

## Build

```
ssh claude@eventeo
export PATH=$HOME/.elan/bin:$PATH        # elan 4.5.0, toolchain leanprover/lean4:v4.36.0
cd ~/research/lean7/conj7
nice -n 10 lake build                    # whole package, ~30 s when only Conj7 changes
nice -n 10 lake build Conj7.Basic        # one module
```
`lakefile.toml` requires mathlib `v4.36.0` (manifest rev fc4f59e5…, same as Dan's) and
`niceness-conjectures` by git at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` with
`subDir = "conjectures/lean"` (Lake accepts the subdirectory; no path requirement needed).
Mathlib cache came from `lake update` (it ran `cache get` itself). Only
`NicenessConjectures.Statements` (and Basic, Machine) are built, not `Checks`/`Lemmas`.
The local files on ivory (`2026-11-external/dan-1130/conjectures/lean`) are byte-identical
to the pinned commit (sha256 checked for Basic, Machine, Statements, lakefile).

## The statement, and what is proved

`Niceness.conj7 := ∃ c₀ C > 0, ∀ b s c, 2 ≤ b → s+c=b → 1 ≤ s → 1 ≤ c → ∀ δ θ₁ θ₂,
exp(-δ b) ≤ ‖splitFourier b s c θ₁ θ₂‖ → ∃ α, phasesOutside b s c θ₁ θ₂ α (c₀/b) ≤ C δ b`.

Note: δ is any real (negative allowed); `splits` may be empty (then F = 0, e.g. b = 2).
Proved form (`main_all`): for every b ≥ 2 and split, ∃ α with
`‖F‖ ≤ exp(-out(α)/1024)`, out(α) := phasesOutside … α (100/b). Then
exp(-δb) ≤ ‖F‖ ≤ exp(-out/1024) gives out ≤ 1024 δ b (done in `conj7_holds`, no sorry there).

**Constants:** c₀ = 100, C = 1024; far scale 4/b; φ = 7/8; cap = (b-2)/32 (ℕ division).

## Paper derivation (crude route; differs from PROOF.md as noted)

Notation: n = b-1, positions Fin b (k < s: X-digit, weight b^k; k ≥ s: Y-digit, weight
b^(k-s)), phases w k := wph b s θ₁ θ₂ k. 𝒫 = embeddings σ : Fin b ↪ Fin b with σ(s-1) ≠ 0,
σ(b-1) ≠ 0 (`Pset`). θ₁X+θ₂Y = Σ_k σ(k) w_k (`phaseSum`). e(t) = `ee t`.

1. **Small bases (b ≤ 100):** c₀/b ≥ 1 > fract, so out = 0; and ‖F‖ ≤ 1. Done.
2. **Matching (b > 100), crude Lemma 6.** Far(x,y) :⇔ 4/b ≤ fract(x-y) ≤ 1-4/b. By strong
   induction on a finset S of positions: if S has a far pair {u,v}, recurse on S∖{u,v} and
   prepend (u,v); otherwise all pairs of S are non-far and α := w u₀ − 4/b puts every u ∈ S
   at fract(w u − α) < 8/b ≤ 100/b. So a valid list L (disjoint far pairs) and α with
   out(α) ≤ 2|L|. (No diameter argument: the arc is 2× the far scale.)
3. **Slices (PROOF Lemma 1).** 𝒫 = ⊔_{i ∈ NL} slice i, slice i = {σ | σ i = 0},
   NL = positions ≠ s-1, b-1 (|NL| = b-2 = n-1). |slice i| = n!, |𝒫| = |NL|·n!.
   For an ordering ρ : Fin n ↪ Fin b of the positions ≠ i:
   Σ_{σ ∈ slice i} e(Σ σ(k)w_k) = Σ_{t : Fin n ↪ Fin n} e(Σ_c (t c + 1) w(ρ c)).
4. **m' := min(|L|, cap), cap = (b-2)/32.** Slice pairs P_i = (L.take m') minus the pair
   containing i (at most one, by disjointness): m_i := |P_i| ≥ m'−1, and = m' if i is not
   covered by L.take m' (≤ 2m' covered positions). ρ_i lists flat(P_i) first, then the rest.
5. **Slice bound** ‖Σ_{slice i}‖ ≤ n!·(7/8)^{m_i}, in three stages on t : Fin n ↪ Fin n with
   pair j at coordinates (2j, 2j+1), Δ_j = w(ρ 2j) − w(ρ(2j+1)) far:
   - A (swap, all pairs, PROOF Lemma 2): ‖Σ_t e(Σ_c val(t c) w'_c)‖ ≤ Σ_t ∏_j gpair(Δ_j, t(2j), t(2j+1)),
     gpair Δ x y := 3/4 + Re e((x−y)Δ)/4. Uses |(e(A)+e(B))/2| = |1+e(A−B)|/2 ≤ 3/4 + Re e(A−B)/4
     (|1+z|/2 = √((1+Re z)/2) ≤ (1 + (1+Re z)/2)/2). No cosines, no square roots.
     Proof: induction on the number J of swapped pairs, swapping coordinates (2J, 2J+1) via
     `Equiv.sum_comp` on embeddings.
   - B: coordinates ≥ 2m are summed out: Σ_{t:Fin N ↪ D} G(t|2m) = (|D|−2m)^{↓(N−2m)} Σ_{e:Fin 2m ↪ D} G e.
   - C (PROOF Lemma 3): peel pairs from the end; the last pair sees the 2(m−1) values of the
     other pairs: Σ_{e : Fin 2m ↪ D} ∏ g_j ≤ |D|^{↓2m} φ^m if every R ⊆ D missing ≤ 2m−2
     values has Σ_{x≠y∈R} g_j ≤ φ r(r−1).
   - Dense-set bound (Lemma 4 crude), D = Fin n, r = |R|, n − r ≤ n/16 (from 32 m ≤ n):
     Σ_{x≠y∈R} gpair = (3/4) r(r−1) + (|S_R|² − r)/4, S_R = Σ_{x∈R} e(xΔ).
     |S_R| ≤ |S_D| + (n − r), |S_D| = |Σ_{x<n} e(Δ)^x| ≤ 2/|e(Δ)−1| ≤ 2/(4‖Δ‖) ≤ b/8.
     (n+1)/8 + 3n/32 ≤ n/2 for n ≥ 1, so |S_R| ≤ r/2, so 2|S_R|² ≤ r² + r, so the sum is
     ≤ (7/8) r(r−1).
   Product: (n−2m)!·n^{↓2m}·(7/8)^m = n!(7/8)^m.
6. **Average over slices** (`avg_bound`): Σ_{i∈NL} (7/8)^{m_i} ≤ 2m'(7/8)^{m'−1} + |NL|(7/8)^{m'}
   ≤ |NL|(7/8)^{m'−1}(7/8 + 1/16) ≤ |NL|(15/16)^{m'} using 32 m' ≤ |NL| = b−2. Hence
   **‖F‖ ≤ (15/16)^{m'}** (`F_bound`).
7. **Final:** 64 m' ≥ out: if |L| ≤ cap, m' = |L| and out ≤ 2|L|; else m' = cap and
   64·⌊(b−2)/32⌋ ≥ 2b − 66 ≥ b ≥ out (b > 100). And 15/16 ≤ exp(−1/16)
   (`Real.add_one_le_exp`), so ‖F‖ ≤ exp(−m'/16) ≤ exp(−out/1024).

## Lemma table (file: name — status)

**All proved, no `sorry` anywhere (2026-12-02 04:38 UTC, commit `5368ebe`, README at `eae50bc`).**
`Conj7/Check.lean` prints at build time:
`Conj7.conj7_holds : Niceness.conj7` and
`'Conj7.conj7_holds' depends on axioms: [propext, Classical.choice, Quot.sound]`.
`grep -rn "sorry\|admit\|native_decide\|implemented_by\|extern\|unsafe\|axiom" Conj7` finds nothing
(apart from the word "axioms" in Check.lean's comment/command).
A fresh `git clone` of the package + `lake exe cache get` + `lake build` succeeded on eventeo (04:41 UTC).

| file | lemmas (all proved) |
|---|---|
| Basic (225 lines) | ee_eq, ee_re, ee_im, norm_ee, ee_add, ee_zero, ee_nat_mul, gpair_nonneg, norm_one_add_le, pair_factor_le, ee_int, ee_fract, normSq_ee_sub_one, sin_pi_ge, geom_bound, ee_mul_conj, offdiag_re_sum, sum_sub_le, dense_bound |
| Bridge (286) | dig, dX, dY, toPair; ofDigits_map_range, dX_append_dY, dig_inj, perm_map_dig, mem_Pset, digits_fst/snd, toPair_mem, toPair_injOn, toPair_surjOn, phaseSum_eq, sum_Pset_eq, card_splits, **splitFourier_eq**, **phasesOutside_eq**, norm_splitFourier_le_one |
| Peel (337) | lastEquiv (+ simp lemmas), range_lastEquiv_symm, sum_lastEquiv, sum_compl_range, card_compl_map, sum_emb_restrict, sum_emb_two; Ap/Bp/cp/Phi/swapE + swap lemmas, swap_identity, **stageA**, **stageB**, **stageC** |
| Slice (199) | NL, slice, **sum_Pset_split**, rho_surj, toS, toT, sum_slice_eq, slice_sum, card_slice, card_Pset, **slice_bound** |
| Matching (268) | flat (+ mem/length/getElem lemmas), Valid, Valid.sublist, fract_near, **matching_exists**, slicePairs (+3 lemmas), **ordering_exists** |
| Main (195) | avg_bound, card_NL, cap, **F_bound**, main_large, outside_small, main_all, **conj7_holds** |

## Mathlib names and pitfalls (v4.36.0)

- `Fintype (α ↪ β)` is `Function.Embedding.fintype`, **noncomputable**: defs that sum/filter
  over embeddings must be `noncomputable def`.
- `Fin b` has no `0` without `NeZero b`: compare `(σ k : ℕ) = 0` instead.
- `Equiv.embeddingFinSucc n ι : (Fin (n+1) ↪ ι) ≃ Σ e : Fin n ↪ ι, {i // i ∉ range e}` peels
  coordinate **0** (fst = e ∘ Fin.succ). For the last coordinate use
  `(finSuccEquivLast).embeddingCongr (Equiv.refl _)` then
  `Function.Embedding.optionEmbeddingEquiv` (Mathlib/Logic/Embedding/Set.lean).
- `Finset.prod_le_prod` is now the ordered-monoid version; for real products of nonnegatives
  use `Finset.prod_le_prod₀`.
- `dif_pos`/`if_pos` etc. are deprecated in this Lean: use `dite_eq_left_of_eq_true (eq_true h)`,
  `ite_eq_left_of_eq_true _ _ (eq_true h)` (and the `_right_of_eq_false` forms); `push_neg` is
  deprecated in favour of `push Not`; `Fin.coe_pred` → `Fin.val_pred`.
- In a `def` whose proof terms use section variables, the variables are not auto-included:
  give such defs explicit binders (done for `toS`, `toT`).
- Rewriting `phasesOutside` (classical decidability) needed `Finset.sum_fin_eq_sum_range`
  rather than `Fin.sum_univ_eq_sum_range` to avoid instance-mismatch motives.
- `Fin.castLEEmb`, `Fin.castSuccEmb`, `Fin.prod_univ_castSucc`, `Nat.descFactorial_succ`,
  `Nat.factorial_mul_descFactorial`, `Nat.descFactorial_self`, `Fintype.card_embedding_eq`,
  `Real.mul_le_sin` (2/π·x ≤ sin x on [0, π/2]), `Real.add_one_le_exp`, `geom_sum_eq`.

## Next (for the successor)

The definition of done items 1, 2 and 4 are met by the package as it stands (item 4: the
package `README.md`, mirrored in `pkg/README.md`). Remaining:
- **Item 3, the independent check:** a fresh agent that did not write the proof clones the
  package (from `LEAN7/pkg/` or eventeo `~/research/lean7/conj7`, git commit `eae50bc`), runs
  `lake exe cache get && lake build`, reads `Conj7/Check.lean`'s output, greps the sources, and
  compares `Niceness.conj7` at the pinned commit with the statement (the `#check` in
  Check.lean type-ascribes `conj7_holds` to Dan's `Niceness.conj7` directly, so no restatement
  exists to compare).
- **Item 5, publication:** put the package on the fork's public branch beside the written
  proof; update `DAN12/FOR-DAN.md` and the Claude doc. Not done by runner L0 (outside its brief).
- Optional polish: the proof is 1,518 lines; warnings are only Mathlib's "module system" notices
  on Dan's files.

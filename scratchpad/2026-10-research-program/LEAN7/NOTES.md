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

| file | lemma | status |
|---|---|---|
| Basic | norm_ee, ee_add, ee_zero, ee_nat_mul | sorry |
| Basic | gpair_nonneg, norm_one_add_le, pair_factor_le | sorry |
| Basic | geom_bound, offdiag_re_sum, sum_sub_le, dense_bound | sorry |
| Peel | sum_emb_restrict, sum_emb_two | sorry |
| Peel | stageA, stageB, stageC | sorry |
| Bridge | splitFourier_eq, phasesOutside_eq, norm_splitFourier_le_one | sorry |
| Slice | sum_Pset_split, slice_sum, card_slice, card_Pset, slice_bound | sorry |
| Matching | length_flat, flat_getElem_left/right, Valid.sublist | sorry |
| Matching | matching_exists, not_mem_flat_slicePairs, length_slicePairs_of_not_mem, length_slicePairs_ge, ordering_exists | sorry |
| Main | avg_bound, F_bound, main_large, outside_small, main_all | sorry |
| Main | conj7_holds | proved from main_all |

## Mathlib names and pitfalls (v4.36.0)

- `Fintype (α ↪ β)` is `Function.Embedding.fintype`, **noncomputable**: defs that sum/filter
  over embeddings must be `noncomputable def`.
- `Fin b` has no `0` without `NeZero b`: compare `(σ k : ℕ) = 0` instead.
- `Equiv.embeddingFinSucc n ι : (Fin (n+1) ↪ ι) ≃ Σ e : Fin n ↪ ι, {i // i ∉ range e}` peels
  coordinate **0** (fst = e ∘ Fin.succ). For the last coordinate use
  `(finSuccEquivLast).embeddingCongr (Equiv.refl _)` then
  `Function.Embedding.optionEmbeddingEquiv` (Mathlib/Logic/Embedding/Set.lean).
- `Fin.castLEEmb`, `Fin.castSuccEmb`, `Fin.prod_univ_castSucc`, `Nat.descFactorial_succ`,
  `Nat.factorial_mul_descFactorial`, `Nat.descFactorial_self`, `Fintype.card_embedding_eq`,
  `Real.mul_le_sin` (2/π·x ≤ sin x on [0, π/2]), `Real.add_one_le_exp`, `geom_sum_eq`.

## Next

(filled in at hand-over)

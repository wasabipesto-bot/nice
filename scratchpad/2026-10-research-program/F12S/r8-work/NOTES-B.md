# NOTES-B (round 8, builder B), newest leg first

## Leg S4 `R8SFcut` (Lemma F): (ii) DONE 19:42 UTC; (i) in progress

**Exported (namespace `F12S.R8.S`, file `src/R8SFcut.lean`, imports `R8SDefs`, `R6Trap`, `Tent`; no sketch states
Lemma F, so all names are ours):**

    noncomputable def cutL (a₀ y : ℝ) : ℝ := max 0 (1 - distInt y / a₀)          -- Λ(y) = (1 − ‖y‖/a₀)₊
    noncomputable def fejAvg (T : ℕ) (kc : ℤ) (g : ℤ → ℝ) : ℝ :=
      ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) * g (kc + k)
    noncomputable def fejK (T : ℕ) (z : ℝ) : ℝ := ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 / (T : ℝ) ^ 2

    theorem lemmaF_ii {a₀ δ β₀ f₀ : ℝ} {Q₁ T : ℕ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (hQ : 1 ≤ Q₁) (hδ : 0 < δ)
        (hsp : ∀ q : ℕ, 1 ≤ q → q ≤ Q₁ → δ < distInt ((q : ℝ) * β₀)) (hT : 1 ≤ T) (kc : ℤ) :
        a₀ - π ^ 2 / 6 * a₀ * (1 / (T * δ)) ^ 2 - 1 / (3 * a₀ * (Q₁ : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) ≤
          fejAvg T kc (fun k => cutL a₀ (β₀ * k + f₀))

Also: `cutL_eq_trap : cutL a₀ y = trap a₀ a₀ y` (so round 6's `trap_hasSum`, `coef a₀ a₀` give (i) at λ = 0),
`fejK_le_one`, `fejK_le_dist` (`fejK T z ≤ 1/(4T²‖z‖²)`), `fej_char` (the Fejér average of `e(zk)` is `fejK T z`),
`pack_far`, `pack_near` (packing on the circle), `distInt_neg`, `distInt_sub_le`, `odd_hasSum`.
Deviation: `a₀ < 1/2` (the text allows `a₀ ≤ 1/2`; T2 uses .026).

Compile: `R8SFcut` 615 lines, sha256 `f7be3e9496d44628`, exit 0, 29.4 s (19:42:09 UTC), 6.7 GB. No `sorry`.

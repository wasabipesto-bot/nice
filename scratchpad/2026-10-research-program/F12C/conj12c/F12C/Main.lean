import F12C.Short
import F12C.Long

/-!
# F12C.Main: conjecture 12 for `b ≥ 10^8000000 + 1` (BLUEPRINT-F12C §1)

Everything in this file is proved from the statements of the other modules and from the bridge of
`F12B.Main` (`twoRun_of_digits`, `niceDig_of_nice`, `two_le_of_pow`), which is reused unchanged.
-/

namespace F12C

open F12B

/-- **Theorem T′**: no number with the value and the length of a two-run number has `b` pairwise
different digits in its square and cube together, for a base that is `Large`. -/
theorem core_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False := by
  rcases Nat.lt_or_ge (b - 1) (min u v * (16 * LL (b - 1) ^ 36)) with hw | hw
  · exact long_case_c hB hu hv ha hc hT hN hw
  · exact short_case_c hB hu hv ha hc hT hN hw

/-- conjecture 12 for every base `b ≥ 10^e + 1`, for **every exponent `e ≥ 5592406`** -/
theorem conj12_ge (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  intro b n u v a c hb hu hv _ _ ha hc hd hnice
  have h2 : 2 ≤ b := two_le_of_pow e hb
  exact core_c (large_of_pow e he hb) hu hv ha hc (twoRun_of_digits h2 hu hd)
    (niceDig_of_nice h2 hnice)

/-- **Conjecture 12 for every base `b ≥ 10^8000000 + 1`** (the target T1). -/
theorem conj12_large' : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n :=
  conj12_ge 8000000 (by norm_num)

/-- the same in the literal shape of `Niceness.conj12`, with the extra hypothesis on `b` -/
theorem conj12_above' : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 := by
  intro b n u v a c _ hb hu hv hac ha0 ha hc hd hnice
  exact absurd hnice (conj12_large' b n u v a c hb hu hv hac ha0 ha hc hd)

end F12C

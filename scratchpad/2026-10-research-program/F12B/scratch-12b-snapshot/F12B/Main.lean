import F12B.Short
import F12B.Long

/-!
# F12B.Main: conjecture 12 for `b ≥ 10^(10^9) + 1` (BLUEPRINT-F12B §1, §4)

Everything in this file is proved from the statements of the other modules and from the finished
package `conj12p` (library `F12`): the bridge from `Nat.digits` and `Niceness.Nice`.
-/

namespace F12B

/-- the bridge, first half: a number with the two-run digit list has the two-run value and length -/
theorem twoRun_of_digits {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : TwoRun b n u v a c :=
  ⟨F12.tworun_val hb hd, F12.tworun_bounds hb hu hd⟩

/-- the bridge, second half: niceness as it is used -/
theorem niceDig_of_nice {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) : NiceDig b n :=
  ⟨F12.nice_len h, fun _ hi _ hj => F12.nice_cross hb h hi hj,
    fun _ hi _ hj hij => F12.nice_sq_inj hb h hi hj hij,
    fun _ hi _ hj hij => F12.nice_cu_inj hb h hi hj hij⟩

/-- **Theorem T**: no number with the value and the length of a two-run number has `b` pairwise
different digits in its square and cube together, for a base that is `Big` (in particular for
`b ≥ 10^(10^9) + 1`). -/
theorem core {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False := by
  rcases Nat.lt_or_ge (b - 1) (min u v * Tsc (b - 1) ^ 37) with hw | hw
  · exact long_case hB hu hv ha hc hT hN hw
  · exact short_case hB hu hv ha hc hT hN hw

/-- the base is at least 2; stated for a variable exponent so that the numeral is never touched -/
theorem two_le_of_pow (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 2 ≤ b := by
  have h : 1 ≤ 10 ^ e := Nat.one_le_pow _ _ (by norm_num)
  omega

/-- **Conjecture 12 for every base `b ≥ 10^(10^9) + 1`.** -/
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  intro b n u v a c hb hu hv _ _ ha hc hd hnice
  have h2 : 2 ≤ b := two_le_of_pow (10 ^ 9) hb
  exact core (big_of_numeral hb) hu hv ha hc (twoRun_of_digits h2 hu hd) (niceDig_of_nice h2 hnice)

/-- the same in the literal shape of `Niceness.conj12`, with the extra hypothesis on `b` -/
theorem conj12_above : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 := by
  intro b n u v a c _ hb hu hv hac ha0 ha hc hd hnice
  exact absurd hnice (conj12_large b n u v a c hb hu hv hac ha0 ha hc hd)

end F12B

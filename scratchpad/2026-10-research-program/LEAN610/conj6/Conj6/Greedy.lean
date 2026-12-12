import Conj6.Digits
import Conj6.LinCong

/-!
# `Conj6.Greedy`: the greedy completion of a prefix (BLUEPRINT-6 §4 D4.10, §5.4; PROOF Lemmas 2.2, 2.4)

Milestone S4. Existence only, from any prefix `a' ≡ -1 (mod b)` (the prefix condition is essential:
BLUEPRINT-6-CHECK, D4.10).
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- `a ≡ -1 (mod b)` makes `a` and `b` coprime (in `ℤ`) -/
theorem isCoprime_of_mod_eq_pred {b a : ℕ} (hb : 1 ≤ b) (h1 : a % b = b - 1) :
    IsCoprime (a : ℤ) (b : ℤ) := by
  have hn : a + 1 = b * (a / b + 1) := by
    have := Nat.div_add_mod a b
    rw [mul_add, mul_one]; omega
  have hz : (a : ℤ) + 1 = (b : ℤ) * ((a / b : ℕ) + 1) := by exact_mod_cast hn
  exact ⟨-1, (a / b : ℕ) + 1, by linear_combination (-1 : ℤ) * hz⟩

/-- a residue in a set forces a linear congruence on `d` -/
theorem dvd_of_mod_eq {b x y : ℕ} (h : x % b = y % b) : (b : ℤ) ∣ (y : ℤ) - x :=
  Nat.modEq_iff_dvd.mp h

/-- the number of `d < b` solving `b ∣ u + d v` is at most `B` once `gcd(v, b) ≤ B` -/
theorem card_sol_le {b : ℕ} (hb : 0 < b) (u v : ℤ) {B : ℕ} (hB : Int.gcd v b ≤ B) :
    ((range b).filter (fun d : ℕ => (b : ℤ) ∣ u + d * v)).card ≤ B :=
  (card_lin_cong_le b hb u v).1.trans hB

theorem nat_dvd_five_of_int {G : ℕ} (h : (G : ℤ) ∣ 5) : G ∣ 5 := by exact_mod_cast h

/-- the greedy step with the carries `c₂`, `c₃` as free variables -/
theorem greedy_core {b : ℕ} (hb : 2 ≤ b) {a : ℕ} (h1 : a % b = b - 1) (c₂ c₃ : ℕ)
    (U : Finset ℕ) (hc : 5 * U.card + 5 < b) :
    ∃ d < b, (c₂ + 2 * a * d) % b ∉ U ∧ (c₃ + 3 * a ^ 2 * d) % b ∉ U ∧
      (c₂ + 2 * a * d) % b ≠ (c₃ + 3 * a ^ 2 * d) % b := by
  have hb0 : 0 < b := by omega
  have hcop : IsCoprime (a : ℤ) (b : ℤ) := isCoprime_of_mod_eq_pred (by omega) h1
  have hg1 : Int.gcd (a : ℤ) b = 1 := Int.isCoprime_iff_gcd_eq_one.mp hcop
  have hg2 : Int.gcd ((a : ℤ) ^ 2) b = 1 := Int.isCoprime_iff_gcd_eq_one.mp hcop.pow_left
  -- the three gcd bounds of D4.10
  have hv2 : Int.gcd (2 * (a : ℤ)) b ≤ 2 := by
    have := int_gcd_mul_le (x := 2) (by norm_num) (a : ℤ) b
    rw [hg1] at this; exact_mod_cast this
  have hv3 : Int.gcd (3 * (a : ℤ) ^ 2) b ≤ 3 := by
    have := int_gcd_mul_le (x := 3) (by norm_num) ((a : ℤ) ^ 2) b
    rw [hg2] at this; exact_mod_cast this
  have hv5 : Int.gcd (2 * (a : ℤ) - 3 * (a : ℤ) ^ 2) b ≤ 5 := by
    set g : ℤ := (Int.gcd (2 * (a : ℤ) - 3 * (a : ℤ) ^ 2) b : ℤ) with hg
    have hgv : g ∣ (2 - 3 * (a : ℤ)) * a := by
      have := Int.gcd_dvd_left (2 * (a : ℤ) - 3 * (a : ℤ) ^ 2) (b : ℤ)
      rw [← hg] at this
      have e : 2 * (a : ℤ) - 3 * (a : ℤ) ^ 2 = (2 - 3 * (a : ℤ)) * a := by ring
      rwa [e] at this
    have hgb : g ∣ (b : ℤ) := Int.gcd_dvd_right _ _
    have hgcop : IsCoprime g (a : ℤ) := hcop.symm.of_isCoprime_of_dvd_left hgb
    have h23 : g ∣ 2 - 3 * (a : ℤ) := hgcop.dvd_of_dvd_mul_right hgv
    have hb3 : (b : ℤ) ∣ 3 * ((a : ℤ) + 1) := by
      have hn : a + 1 = b * (a / b + 1) := by
        have := Nat.div_add_mod a b
        rw [mul_add, mul_one]; omega
      have hb' : (b : ℤ) ∣ (a : ℤ) + 1 := ⟨((a / b : ℕ) : ℤ) + 1, by exact_mod_cast hn⟩
      exact hb'.mul_left 3
    have h5 : g ∣ 5 := by
      have := dvd_add (hgb.trans hb3) h23
      have e : 3 * ((a : ℤ) + 1) + (2 - 3 * (a : ℤ)) = 5 := by ring
      rwa [e] at this
    exact Nat.le_of_dvd (by norm_num) (nat_dvd_five_of_int h5)
  -- the excluded set
  set B1 := U.biUnion (fun u => (range b).filter
    (fun d : ℕ => (b : ℤ) ∣ ((c₂ : ℤ) - u) + d * (2 * (a : ℤ))))
  set B2 := U.biUnion (fun u => (range b).filter
    (fun d : ℕ => (b : ℤ) ∣ ((c₃ : ℤ) - u) + d * (3 * (a : ℤ) ^ 2)))
  set B3 := (range b).filter
    (fun d : ℕ => (b : ℤ) ∣ ((c₂ : ℤ) - c₃) + d * (2 * (a : ℤ) - 3 * (a : ℤ) ^ 2))
  have hB1 : B1.card ≤ 2 * U.card := by
    refine card_biUnion_le.trans ?_
    refine (Finset.sum_le_card_nsmul _ _ 2 (fun u _ => card_sol_le hb0 _ _ hv2)).trans ?_
    rw [smul_eq_mul, mul_comm]
  have hB2 : B2.card ≤ 3 * U.card := by
    refine card_biUnion_le.trans ?_
    refine (Finset.sum_le_card_nsmul _ _ 3 (fun u _ => card_sol_le hb0 _ _ hv3)).trans ?_
    rw [smul_eq_mul, mul_comm]
  have hB3 : B3.card ≤ 5 := card_sol_le hb0 _ _ hv5
  have hB : (B1 ∪ B2 ∪ B3).card < (range b).card := by
    rw [card_range]
    calc (B1 ∪ B2 ∪ B3).card ≤ (B1 ∪ B2).card + B3.card := card_union_le _ _
      _ ≤ B1.card + B2.card + B3.card := by gcongr; exact card_union_le _ _
      _ < b := by omega
  obtain ⟨d, hd, hdB⟩ := exists_mem_notMem_of_card_lt_card hB
  rw [mem_range] at hd
  refine ⟨d, hd, ?_, ?_, ?_⟩
  · intro hu
    apply hdB
    refine mem_union_left _ (mem_union_left _ (mem_biUnion.mpr ⟨_, hu, ?_⟩))
    rw [mem_filter, mem_range]
    refine ⟨hd, ?_⟩
    have := dvd_of_mod_eq (b := b) (x := (c₂ + 2 * a * d) % b) (y := c₂ + 2 * a * d)
      (Nat.mod_mod _ _)
    push_cast at this ⊢
    convert this using 1; ring
  · intro hu
    apply hdB
    refine mem_union_left _ (mem_union_right _ (mem_biUnion.mpr ⟨_, hu, ?_⟩))
    rw [mem_filter, mem_range]
    refine ⟨hd, ?_⟩
    have := dvd_of_mod_eq (b := b) (x := (c₃ + 3 * a ^ 2 * d) % b) (y := c₃ + 3 * a ^ 2 * d)
      (Nat.mod_mod _ _)
    push_cast at this ⊢
    convert this using 1; ring
  · intro heq
    apply hdB
    refine mem_union_right _ ?_
    rw [mem_filter, mem_range]
    refine ⟨hd, ?_⟩
    have := dvd_of_mod_eq heq.symm
    push_cast at this ⊢
    convert this using 1; ring

/-- one step of the greedy construction (PROOF Lemma 2.2) -/
theorem greedy_step {b k : ℕ} (hb : 16 ≤ b) (hk : 1 ≤ k) {a : ℕ} (ha : a < b ^ k) (h1 : a % b = b - 1)
    (U : Finset ℕ) (hU : ∀ u ∈ U, u < b) (hc : 5 * U.card + 5 < b) :
    ∃ d < b, (a ^ 2 / b ^ k + 2 * a * d) % b ∉ U ∧ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b ∉ U ∧
      (a ^ 2 / b ^ k + 2 * a * d) % b ≠ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b :=
  greedy_core (by omega) h1 _ _ U hc

/-- every prefix has a greedy completion (PROOF Lemmas 2.2, 2.4; existence only) -/
theorem exists_completion {b lam s : ℕ} (hb : 16 ≤ b) (hl : 1 ≤ lam) (hls : lam ≤ s)
    (hs : 10 * (s - lam) ≤ b) {a' : ℕ} (ha' : a' < b ^ lam) (h1 : a' % b = b - 1) :
    ∃ a : ℕ, a < b ^ s ∧ a % b ^ lam = a' ∧
      ((Ico lam s).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico lam s).image (fun i => DigitSum.digit b i (a ^ 3))).card = 2 * (s - lam) := by
  have hb0 : 0 < b := by omega
  have hbl : b ∣ b ^ lam := dvd_pow_self b (by omega)
  suffices H : ∀ k, lam ≤ k → k ≤ s → ∃ a : ℕ, a < b ^ k ∧ a % b ^ lam = a' ∧
      ((Ico lam k).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico lam k).image (fun i => DigitSum.digit b i (a ^ 3))).card = 2 * (k - lam) from
    H s hls le_rfl
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    intro _
    refine ⟨a', ha', Nat.mod_eq_of_lt ha', ?_⟩
    simp
  | succ k hlk ih =>
    intro hks
    obtain ⟨a, ha, ham, hcard⟩ := ih (by omega)
    have ha1 : a % b = b - 1 := by
      rw [← Nat.mod_mod_of_dvd a hbl, ham, h1]
    set U := (Ico lam k).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
      (Ico lam k).image (fun i => DigitSum.digit b i (a ^ 3)) with hUdef
    have hU : ∀ u ∈ U, u < b := by
      intro u hu
      rw [hUdef, mem_union, mem_image, mem_image] at hu
      rcases hu with ⟨i, _, rfl⟩ | ⟨i, _, rfl⟩ <;> exact DigitSum.digit_lt _ _ hb0
    have hc : 5 * U.card + 5 < b := by rw [hcard]; omega
    obtain ⟨d, hd, hn2, hn3, hne⟩ := greedy_step hb (by omega) ha ha1 U hU hc
    have hstep := digit_step (b := b) (k := k) (by omega) (by omega) (d := d) ha
    refine ⟨a + d * b ^ k, ?_, ?_, ?_⟩
    · have : (d + 1) * b ^ k ≤ b * b ^ k := Nat.mul_le_mul_right _ hd
      rw [pow_succ']; nlinarith
    · obtain ⟨q, hq⟩ : b ^ lam ∣ b ^ k := pow_dvd_pow b hlk
      rw [hq, show d * (b ^ lam * q) = b ^ lam * (d * q) by ring, Nat.add_mul_mod_self_left, ham]
    · have hmod : (a + d * b ^ k) % b ^ k = a % b ^ k := Nat.add_mul_mod_self_right _ _ _
      have himg : ∀ e : ℕ, (Ico lam k).image (fun i => DigitSum.digit b i ((a + d * b ^ k) ^ e)) =
          (Ico lam k).image (fun i => DigitSum.digit b i (a ^ e)) := by
        intro e
        apply Finset.image_congr
        intro i hi
        rw [Finset.mem_coe, mem_Ico] at hi
        exact digit_pow_congr hi.2 hmod e
      rw [Nat.Ico_succ_right_eq_insert_Ico hlk, image_insert, image_insert, himg 2, himg 3,
        hstep.1, hstep.2, insert_union, union_insert, ← hUdef]
      have hx3 : (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b ∉ U := hn3
      have hx2 : (a ^ 2 / b ^ k + 2 * a * d) % b ∉ insert ((a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b) U := by
        rw [mem_insert]; push Not; exact ⟨hne, hn2⟩
      rw [card_insert_of_notMem hx2, card_insert_of_notMem hx3, hcard]
      omega

end Conj6

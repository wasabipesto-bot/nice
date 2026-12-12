import Conj6.Bridge
import Conj6.Lead
import Conj6.Greedy
import Conj6.Equi
import Conj6.Bonferroni
import Conj6.Params

/-!
# `Conj6.Main`: T6 and `Niceness.conj6` (BLUEPRINT-6 §5.12; PROOF §7.6)

Milestone S7. `conj6_holds` is stated against his imported `Niceness.conj6` (never restated) and derived
from `T6_holds` by the proved bridge `conj6_of_T6` (`Conj6.Bridge`).

`root_spec` (§5.12 step 4) and `count_ge` (§5.12 step 6) are named in the blueprint's §3.2 without a
statement; the statements below are the S0 runner's (NOTES.md, "Deviations"), kept unchanged at S7.
Proved at S7: `root_spec`, `count_ge`, `T6_holds` (§5.12 steps 1–8), with the helpers `choose3_ge`,
`bracket_ge` (the real-number inequality of step 7, through `numerics`), `resW_congr` (from `Res_congr`) and
`card_J_le` (#𝒥 ≤ b⁵ for `exists_prefix`). No `sorry`.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- `6 · C(g, 3) ≥ (g - 2)³` in `ℝ` for `g ≥ 2` -/
theorem choose3_ge {g : ℕ} (hg : 2 ≤ g) : ((g : ℝ) - 2) ^ 3 ≤ 6 * (g.choose 3 : ℝ) := by
  obtain ⟨m, rfl⟩ : ∃ m, g = m + 2 := ⟨g - 2, by omega⟩
  have h := Nat.descFactorial_eq_factorial_mul_choose (m + 2) 3
  have hd : (m + 2).descFactorial 3 = m * ((m + 1) * (m + 2)) := by
    rw [Nat.descFactorial_succ, Nat.descFactorial_succ, Nat.descFactorial_succ, Nat.descFactorial_zero,
      show m + 2 - 2 = m by omega, show m + 2 - 1 = m + 1 by omega, show m + 2 - 0 = m + 2 by omega]
    ring
  rw [hd, show Nat.factorial 3 = 6 from rfl] at h
  have h' : ((m : ℝ)) * ((m : ℝ) + 1) * ((m : ℝ) + 2) = 6 * ((m + 2).choose 3 : ℝ) := by
    have h2 : ((m * ((m + 1) * (m + 2)) : ℕ) : ℝ) = ((6 * (m + 2).choose 3 : ℕ) : ℝ) := by rw [h]
    push_cast at h2
    linarith
  push_cast
  rw [← h']
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  nlinarith [sq_nonneg (m : ℝ), mul_nonneg hm (sq_nonneg (m:ℝ))]

/-- the real-number inequality of step 7 (BLUEPRINT-6 §5.12): the Bonferroni bracket against `numerics` -/
theorem bracket_ge {B gR sR c2 c3 c4 : ℝ} (hB : 10 ^ 6 ≤ B)
    (hc2 : c2 ≤ gR ^ 2 / 2) (hc3 : (gR - 2) ^ 3 ≤ 6 * c3) (hc4 : c4 ≤ gR ^ 4 / 24)
    (hc2b : c2 ≤ B ^ 4) (hc3b : c3 ≤ B ^ 4) (hc4b : c4 ≤ B ^ 4) (hgB : gR ≤ B ^ 4)
    (hy : 1996 * B ≤ 10000 * sR) (hy1 : sR ≤ B)
    (hG : 7999 * B + 30000 ≤ 10000 * gR) (hG1 : 10 * gR ≤ 8 * B) :
    637 / 1000 * B ≤ sR + (B - sR) * (gR / B - c2 / B ^ 2 + c3 / B ^ 3 - c4 / B ^ 4
      - 2 * (B ^ 6)⁻¹ * (gR + c2 + c3 + c4)) := by
  have hB0 : 0 < B := by linarith
  set G := gR / B with hGdef
  set y := sR / B with hydef
  set β := 2 / B + 8 / B ^ 2 with hβdef
  have hgR : gR = G * B := by rw [hGdef]; field_simp
  have hsR : sR = y * B := by rw [hydef]; field_simp
  -- the hypotheses of `numerics`
  have hy' : (1996 : ℝ) / 10000 ≤ y := by rw [hydef, le_div_iff₀ hB0]; linarith
  have hy1' : y ≤ 1 := by rw [hydef, div_le_one hB0]; exact hy1
  have hG1' : G ≤ 8 / 10 := by rw [hGdef, div_le_iff₀ hB0]; linarith
  have hβ0 : 0 ≤ β := by positivity
  have hBinv : 1 / B ≤ 1 / 10 ^ 6 := one_div_le_one_div_of_le (by norm_num) hB
  have hB2inv : 8 / B ^ 2 ≤ 1 / B := by
    rw [div_le_div_iff₀ (by positivity) hB0]; nlinarith
  have hβ1 : β ≤ 1 / 10000 := by
    rw [hβdef]
    have : 2 / B = 2 * (1 / B) := by ring
    linarith
  have hGβ : (7999 : ℝ) / 10000 ≤ G - β := by
    have h1 : 7999 / 10000 + 3 / B ≤ G := by
      rw [hGdef, le_div_iff₀ hB0, add_mul, div_mul_cancel₀ _ hB0.ne']; linarith
    rw [hβdef]
    have : 3 / B = 3 * (1 / B) := by ring
    have : 2 / B = 2 * (1 / B) := by ring
    linarith
  have hnum := numerics hy' hy1' hGβ hG1' hβ0 hβ1
  -- the bracket is at least the polynomial of `numerics`
  have hG0 : 0 ≤ G - β := by linarith
  have k2 : c2 / B ^ 2 ≤ G ^ 2 / 2 := by
    have e : G ^ 2 / 2 = gR ^ 2 / 2 / B ^ 2 := by rw [hGdef]; ring
    rw [e]; exact div_le_div_of_nonneg_right hc2 (by positivity)
  have k4 : c4 / B ^ 4 ≤ G ^ 4 / 24 := by
    have e : G ^ 4 / 24 = gR ^ 4 / 24 / B ^ 4 := by rw [hGdef]; ring
    rw [e]; exact div_le_div_of_nonneg_right hc4 (by positivity)
  have k3 : (G - β) ^ 3 / 6 ≤ c3 / B ^ 3 := by
    have hle : G - β ≤ G - 2 / B := by
      rw [hβdef]; linarith [show (0 : ℝ) ≤ 8 / B ^ 2 by positivity]
    have h1 : (G - β) ^ 3 ≤ (G - 2 / B) ^ 3 := pow_le_pow_left₀ hG0 hle 3
    have h2 : (G - 2 / B) ^ 3 = (gR - 2) ^ 3 / B ^ 3 := by rw [hGdef]; field_simp
    rw [le_div_iff₀ (by positivity)]
    rw [h2] at h1
    have h3 : (gR - 2) ^ 3 / B ^ 3 * B ^ 3 = (gR - 2) ^ 3 := by field_simp
    have : (G - β) ^ 3 * B ^ 3 ≤ (gR - 2) ^ 3 := by
      calc (G - β) ^ 3 * B ^ 3 ≤ (gR - 2) ^ 3 / B ^ 3 * B ^ 3 :=
            mul_le_mul_of_nonneg_right h1 (by positivity)
        _ = _ := h3
    linarith
  have kε : 2 * (B ^ 6)⁻¹ * (gR + c2 + c3 + c4) ≤ β := by
    have hs : gR + c2 + c3 + c4 ≤ 4 * B ^ 4 := by linarith
    have : 2 * (B ^ 6)⁻¹ * (4 * B ^ 4) = 8 / B ^ 2 := by field_simp; ring
    have h0 : 0 ≤ 2 * (B ^ 6)⁻¹ := by positivity
    have h1 := mul_le_mul_of_nonneg_left hs h0
    rw [hβdef]
    have : 0 ≤ 2 / B := by positivity
    linarith
  have hbr : G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β ≤
      G - c2 / B ^ 2 + c3 / B ^ 3 - c4 / B ^ 4 - 2 * (B ^ 6)⁻¹ * (gR + c2 + c3 + c4) := by
    linarith
  have hBy : 0 ≤ B - sR := by linarith
  have key : sR + (B - sR) * (G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β) =
      B * (y + (1 - y) * (G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β)) := by
    rw [hsR]; ring
  have := mul_le_mul_of_nonneg_left hbr hBy
  have h637 := mul_le_mul_of_nonneg_left hnum hB0.le
  linarith

open Classical in
/-- helper: `resW` depends on the root only through its residue modulo `b ^ lam` (from `Res_congr`) -/
theorem resW_congr {b lam : ℕ} {J : Finset (ℕ × ℕ)} {a a' : ℕ} (h : a % b ^ lam = a' % b ^ lam) :
    resW b lam (fun p : J => (p : ℕ × ℕ)) a = resW b lam (fun p : J => (p : ℕ × ℕ)) a' := by
  unfold resW
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext fq
  simp only [mem_filter, Res_congr _ fq h]

/-- helper: the number of sets of one to four good positions is at most `b ^ 5` -/
theorem card_J_le {b : ℕ} (G : Finset (ℕ × ℕ)) (hG : G.card ≤ b) (hb : 5 ≤ b) :
    (((G.powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4)).card : ℕ) : ℝ) ≤ (b : ℝ) ^ 5 := by
  have hsub : G.powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4) ⊆
      (range 5).biUnion (fun j => G.powersetCard j) := by
    intro J hJ
    rw [mem_filter, mem_powerset] at hJ
    rw [mem_biUnion]
    exact ⟨J.card, mem_range.2 (by omega), mem_powersetCard.2 ⟨hJ.1, rfl⟩⟩
  have h1 := (card_le_card hsub).trans card_biUnion_le
  have h2 : ∑ j ∈ range 5, (G.powersetCard j).card ≤ ∑ j ∈ range 5, b ^ 4 := by
    apply sum_le_sum
    intro j hj
    rw [card_powersetCard]
    calc G.card.choose j ≤ G.card ^ j := Nat.choose_le_pow _ _
      _ ≤ b ^ j := Nat.pow_le_pow_left hG j
      _ ≤ b ^ 4 := Nat.pow_le_pow_right (by omega) (by have := mem_range.1 hj; omega)
  rw [sum_const, card_range, smul_eq_mul] at h2
  have h3 : 5 * b ^ 4 ≤ b ^ 5 := by rw [pow_succ, mul_comm]; exact Nat.mul_le_mul_left _ hb
  exact_mod_cast h1.trans (h2.trans h3)

/-- §5.12 step 4: the root `n₀ + x · b^s` with `n₀ = c₀ · b^(L-1) + a` is coprime to `b` at `x = 0`, has the
prefix of `a` modulo `b ^ lam` (`lam ≤ L - 1`: BLUEPRINT-6-CHECK J4), and lies in the leading-digit interval
of `lead_ok` for every `x < b ^ T` -/
theorem root_spec {b L s T lam c₀ a : ℕ} (hb : 2 ≤ b) (hL : 2 ≤ L) (hsT : s + T = L - 1)
    (hlL : lam ≤ L - 1) (ha : a < b ^ s) (ha1 : a % b = b - 1) :
    Nat.Coprime (c₀ * b ^ (L - 1) + a) b ∧
      (c₀ * b ^ (L - 1) + a) % b ^ lam = a % b ^ lam ∧
      ∀ x < b ^ T, c₀ * b ^ (L - 1) ≤ c₀ * b ^ (L - 1) + a + x * b ^ s ∧
        c₀ * b ^ (L - 1) + a + x * b ^ s < (c₀ + 1) * b ^ (L - 1) := by
  have hb1 : b ∣ b ^ (L - 1) := dvd_pow_self b (by omega)
  refine ⟨?_, ?_, ?_⟩
  · have hmod : (c₀ * b ^ (L - 1) + a) % b = b - 1 := by
      obtain ⟨q, hq⟩ := hb1
      rw [hq, show c₀ * (b * q) + a = a + b * (c₀ * q) by ring, Nat.add_mul_mod_self_left, ha1]
    have h1 : b ∣ c₀ * b ^ (L - 1) + a + 1 := by
      have := Nat.div_add_mod (c₀ * b ^ (L - 1) + a) b
      rw [hmod] at this
      exact ⟨(c₀ * b ^ (L - 1) + a) / b + 1, by rw [mul_add, mul_one]; omega⟩
    have g1 := (Nat.gcd_dvd_right (c₀ * b ^ (L - 1) + a) b).trans h1
    have g2 := Nat.gcd_dvd_left (c₀ * b ^ (L - 1) + a) b
    exact Nat.dvd_one.mp ((Nat.dvd_add_right g2).mp g1)
  · obtain ⟨q, hq⟩ : b ^ lam ∣ b ^ (L - 1) := pow_dvd_pow b hlL
    rw [hq, show c₀ * (b ^ lam * q) + a = a + b ^ lam * (c₀ * q) by ring, Nat.add_mul_mod_self_left]
  · intro x hx
    refine ⟨by omega, ?_⟩
    have hL1 : b ^ (L - 1) = b ^ T * b ^ s := by rw [← pow_add]; congr 1; omega
    have : x * b ^ s + a < b ^ (L - 1) := by
      rw [hL1]
      calc x * b ^ s + a < x * b ^ s + b ^ s := by omega
        _ = (x + 1) * b ^ s := by ring
        _ ≤ b ^ T * b ^ s := Nat.mul_le_mul_right _ hx
    rw [add_mul, one_mul]; omega

/-- §5.12 step 6: for every `x`, the controlled values `S` (digits of `a²`, `a³` at `lam ≤ i < s`) and the
values of `range b \ S` hit at a good position are among the digits of the T6 count at the root
`n(x) = c₀ · b^(L-1) + a + x · b^s` -/
theorem count_ge {b c₀ a x : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) (ha : a < b ^ ss b) :
    ((Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 3))).card +
      ((range b \ ((Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
          (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 3)))).filter
        (fun v => ∃ p ∈ good b,
          DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1) = v)).card
      ≤ ((P2 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 2 / b ^ i % b) ∪
          (P3 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 3 / b ^ i % b)).card := by
  classical
  obtain ⟨hlL, hgood, hP2, hP3⟩ := good_spec hb h5
  obtain ⟨hl1, hls, hT, hsT, -⟩ := params_ok hb h5
  have hmod : (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) % b ^ ss b = a % b ^ ss b := by
    rw [Nat.mod_eq_of_lt ha, add_right_comm]; exact root_mod (by omega) ha
  rw [← card_union_of_disjoint]
  · apply card_le_card
    apply union_subset
    · intro v hv
      rcases mem_union.1 hv with hv | hv <;> obtain ⟨i, hi, rfl⟩ := mem_image.1 hv
      · refine mem_union_left _ (mem_image.2 ⟨i, mem_union_left _ hi, ?_⟩)
        have := digit_pow_congr (mem_Ico.1 hi).2 hmod 2
        unfold DigitSum.digit at this; exact this
      · refine mem_union_right _ (mem_image.2 ⟨i, mem_union_left _ hi, ?_⟩)
        have := digit_pow_congr (mem_Ico.1 hi).2 hmod 3
        unfold DigitSum.digit at this; exact this
    · intro v hv
      obtain ⟨-, p, hp, rfl⟩ := mem_filter.1 hv
      obtain ⟨h23, -, -, -, -, h2P, h3P⟩ := hgood p hp
      rcases h23 with h | h
      · exact mem_union_left _ (mem_image.2 ⟨p.2, h2P h, by rw [h]; rfl⟩)
      · exact mem_union_right _ (mem_image.2 ⟨p.2, h3P h, by rw [h]; rfl⟩)
  · rw [disjoint_left]
    intro v hv hv'
    exact (mem_sdiff.1 (mem_filter.1 hv').1).2 hv

/-- the main theorem: T6 with `B = 2 ^ 100` (§5.12 steps 1–8) -/
theorem T6_holds : T6 := by
  refine ⟨2 ^ 100, fun b hb h5 => ?_⟩
  -- step 1: parameters and the leading digit
  obtain ⟨hl1, hls, hT, hsT, hgr, h5L, h3L, hcard, hy, hy1, hG, hG1⟩ := params_ok hb h5
  obtain ⟨hlL, hgood, hP2, hP3⟩ := good_spec hb h5
  obtain ⟨c₀, ℓ₂, ℓ₃, hsum, hc1, hcb, hℓ₂, hℓ₃, hlen⟩ := lead_ok hb h5
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hb2 : 2 ≤ b := by omega
  -- step 2: the prefix, by averaging over the sets of one to four good positions
  have hJmem : ∀ J ∈ (good b).powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4),
      J ⊆ good b ∧ 1 ≤ J.card ∧ J.card ≤ 4 := by
    intro J hJ; rw [mem_filter, mem_powerset] at hJ; exact hJ
  obtain ⟨a', ha', ha'1, hres⟩ := exists_prefix (lam := lam b) hb (by unfold lam ell; exact le_rfl)
    ((good b).powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4))
    (card_J_le (good b) (by omega) (by omega))
    (fun J hJ => ⟨(hJmem J hJ).2.2, fun p hp =>
      ⟨(hgood p ((hJmem J hJ).1 hp)).1, (hgood p ((hJmem J hJ).1 hp)).2.2.2.2.1⟩⟩)
  -- step 3: the greedy completion
  obtain ⟨a, ha, haa', hctl⟩ := exists_completion (by omega) hl1 hls hgr ha' ha'1
  have ha1 : a % b = b - 1 := by
    rw [← Nat.mod_mod_of_dvd a (dvd_pow_self b (by omega : lam b ≠ 0)), haa', ha'1]
  -- step 4: the root
  obtain ⟨hcop, hpre, hint⟩ := root_spec (c₀ := c₀) hb2 (by omega) hsT hlL ha ha1
  have hres' : ∀ J ∈ (good b).powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4),
      resW b (lam b) (fun p : J => (p : ℕ × ℕ)) (c₀ * b ^ (LL b - 1) + a) ≤ ((b : ℝ) ^ 14)⁻¹ := by
    intro J hJ
    rw [resW_congr (a' := a') (by rw [hpre, haa', Nat.mod_eq_of_lt ha'])]
    exact hres J hJ
  -- the controlled values and the free values
  obtain ⟨S, hS⟩ : ∃ S : Finset ℕ, S = (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
      (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 3)) := ⟨_, rfl⟩
  have hScard : S.card = 2 * (ss b - lam b) := by rw [hS]; exact hctl
  have hSsub : S ⊆ range b := by
    rw [hS]
    intro v hv
    rcases mem_union.1 hv with hv | hv <;> obtain ⟨i, -, rfl⟩ := mem_image.1 hv <;>
      exact mem_range.2 (Nat.mod_lt _ (by omega))
  have hVcard : (range b \ S).card = b - 2 * (ss b - lam b) := by
    rw [card_sdiff_of_subset hSsub, card_range, hScard]
  -- step 5: joint equidistribution and Bonferroni
  have hbon := bonferroni_count (good b) (b ^ TT b) b (by omega)
    (fun p x => DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1))
    (range b \ S) (2 * ((b : ℝ) ^ 6)⁻¹) (by positivity) (fun J hJ h1 h4 v hv => by
      have hJG := mem_powerset.1 hJ
      exact joint_count hb J h4 (fun p hp => (hgood p (hJG hp)).1) (fun p hp => (hgood p (hJG hp)).2.1)
        (fun p hp => (hgood p (hJG hp)).2.2.1) (fun p hp => (hgood p (hJG hp)).2.2.2.1)
        (fun p hp => (hgood p (hJG hp)).2.2.2.2.1) hT hl1 hcop
        (hres' J (mem_filter.2 ⟨hJ, h1, h4⟩)) (mem_range.1 (mem_sdiff.1 hv).1))
  -- step 6: the count at each `x`
  have hD : ∀ x ∈ range (b ^ TT b), (((2 * (ss b - lam b) : ℕ) : ℝ)
        + (((range b \ S).filter (fun v => ∃ p ∈ good b,
          DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1) = v)).card : ℝ))
      ≤ (((P2 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 2 / b ^ i % b) ∪
          (P3 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 3 / b ^ i % b)).card : ℝ) := by
    intro x _
    have := count_ge (c₀ := c₀) (x := x) hb h5 ha
    rw [← hS, hScard] at this
    exact_mod_cast this
  -- step 7: the real-number inequality
  have hcb : ∀ j ≤ 4, (((good b).card.choose j : ℕ) : ℝ) ≤ (b : ℝ) ^ 4 := by
    intro j hj
    have : (good b).card.choose j ≤ b ^ 4 :=
      calc (good b).card.choose j ≤ (good b).card ^ j := Nat.choose_le_pow _ _
        _ ≤ b ^ j := Nat.pow_le_pow_left (by omega) j
        _ ≤ b ^ 4 := Nat.pow_le_pow_right (by omega) hj
    exact_mod_cast this
  have hgb : ((good b).card : ℝ) ≤ (b : ℝ) ^ 4 := by
    have : (good b).card ≤ b ^ 4 :=
      calc (good b).card ≤ b := by omega
        _ = b ^ 1 := (pow_one b).symm
        _ ≤ b ^ 4 := Nat.pow_le_pow_right (by omega) (by norm_num)
    exact_mod_cast this
  have hc2 : (((good b).card.choose 2 : ℕ) : ℝ) ≤ ((good b).card : ℝ) ^ 2 / 2 := by
    have := Nat.choose_le_pow_div (α := ℝ) 2 (good b).card
    have h2 : ((Nat.factorial 2 : ℕ) : ℝ) = 2 := by norm_num [Nat.factorial]
    rw [h2] at this
    exact this
  have hc4 : (((good b).card.choose 4 : ℕ) : ℝ) ≤ ((good b).card : ℝ) ^ 4 / 24 := by
    have := Nat.choose_le_pow_div (α := ℝ) 4 (good b).card
    have h24 : ((Nat.factorial 4 : ℕ) : ℝ) = 24 := by norm_num [Nat.factorial]
    rw [h24] at this
    exact this
  have hbR : (10 : ℝ) ^ 6 ≤ b := by
    have : 1000000 ≤ b := by omega
    norm_num; exact_mod_cast this
  have hbr := bracket_ge (B := (b : ℝ)) (gR := ((good b).card : ℝ))
    (sR := ((2 * (ss b - lam b) : ℕ) : ℝ)) hbR hc2 (choose3_ge (by omega)) hc4
    (hcb 2 (by norm_num)) (hcb 3 (by norm_num)) (hcb 4 (by norm_num)) hgb
    (by exact_mod_cast hy) (by exact_mod_cast hy1) (by exact_mod_cast hG) (by exact_mod_cast hG1)
  have hVR : (((range b \ S).card : ℕ) : ℝ) = (b : ℝ) - ((2 * (ss b - lam b) : ℕ) : ℝ) := by
    rw [hVcard, Nat.cast_sub hy1]
  have hX0 : (0 : ℝ) ≤ ((b ^ TT b : ℕ) : ℝ) := Nat.cast_nonneg _
  have htot : ∑ x ∈ range (b ^ TT b), (637 / 1000 * (b : ℝ)) ≤
      ∑ x ∈ range (b ^ TT b), (((P2 b).image
          (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 2 / b ^ i % b) ∪
        (P3 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 3 / b ^ i % b)).card : ℝ) := by
    rw [sum_const, card_range, nsmul_eq_mul]
    calc ((b ^ TT b : ℕ) : ℝ) * (637 / 1000 * (b : ℝ))
        ≤ ((b ^ TT b : ℕ) : ℝ) * (((2 * (ss b - lam b) : ℕ) : ℝ)
            + ((b : ℝ) - ((2 * (ss b - lam b) : ℕ) : ℝ)) *
              (((good b).card : ℝ) / b - (((good b).card.choose 2 : ℕ) : ℝ) / (b : ℝ) ^ 2
                + (((good b).card.choose 3 : ℕ) : ℝ) / (b : ℝ) ^ 3
                - (((good b).card.choose 4 : ℕ) : ℝ) / (b : ℝ) ^ 4
                - 2 * ((b : ℝ) ^ 6)⁻¹ * (((good b).card : ℝ) + (((good b).card.choose 2 : ℕ) : ℝ)
                  + (((good b).card.choose 3 : ℕ) : ℝ) + (((good b).card.choose 4 : ℕ) : ℝ)))) :=
          mul_le_mul_of_nonneg_left hbr hX0
      _ = ((b ^ TT b : ℕ) : ℝ) * ((2 * (ss b - lam b) : ℕ) : ℝ)
            + ((b ^ TT b : ℕ) : ℝ) * (((range b \ S).card : ℕ) : ℝ) *
              (((good b).card : ℝ) / b - (((good b).card.choose 2 : ℕ) : ℝ) / (b : ℝ) ^ 2
                + (((good b).card.choose 3 : ℕ) : ℝ) / (b : ℝ) ^ 3
                - (((good b).card.choose 4 : ℕ) : ℝ) / (b : ℝ) ^ 4
                - 2 * ((b : ℝ) ^ 6)⁻¹ * (((good b).card : ℝ) + (((good b).card.choose 2 : ℕ) : ℝ)
                  + (((good b).card.choose 3 : ℕ) : ℝ) + (((good b).card.choose 4 : ℕ) : ℝ))) := by
          rw [hVR]; ring
      _ ≤ ((b ^ TT b : ℕ) : ℝ) * ((2 * (ss b - lam b) : ℕ) : ℝ)
            + ∑ x ∈ range (b ^ TT b), (((range b \ S).filter (fun v => ∃ p ∈ good b,
                DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1) = v)).card : ℝ) :=
          add_le_add le_rfl hbon
      _ = ∑ x ∈ range (b ^ TT b), (((2 * (ss b - lam b) : ℕ) : ℝ)
            + (((range b \ S).filter (fun v => ∃ p ∈ good b,
                DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1) = v)).card : ℝ)) := by
          rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul]
      _ ≤ _ := sum_le_sum hD
  -- step 8: some `x` does at least as well as the average
  obtain ⟨x, hx, hxD⟩ := exists_le_of_sum_le (nonempty_range_iff.2 (by positivity)) htot
  obtain ⟨hn1, hn2⟩ := hint x (mem_range.1 hx)
  obtain ⟨q1, q2, q3, q4⟩ := hlen _ hn1 hn2
  refine ⟨c₀ * b ^ (LL b - 1) + a + x * b ^ ss b, ℓ₂, ℓ₃, hsum, q1, q2, q3, q4, P2 b, P3 b,
    fun i hi => by have := hP2 i hi; omega, fun i hi => by have := hP3 i hi; omega, ?_⟩
  have hbR0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
  have : ((633 * b : ℕ) : ℝ) ≤ ((1000 * ((P2 b).image
          (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 2 / b ^ i % b) ∪
        (P3 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 3 / b ^ i % b)).card : ℕ) : ℝ) := by
    push_cast
    linarith
  exact_mod_cast this

/-- his conjecture 6, as stated in `NicenessConjectures.Statements` at `7eb2feab` -/
theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds

end Conj6

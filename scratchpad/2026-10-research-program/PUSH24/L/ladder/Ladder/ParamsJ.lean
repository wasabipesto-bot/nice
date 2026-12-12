import Ladder.CompareL
import Ladder.Transfer3
import Ladder.Blocks

/-!
# Ladder.ParamsJ: the L¹ condition, the levels and the parameters (J5)

Skeleton S0 (BLUEPRINT-L §2.2, §6); the seven parameter lemmas proved at M6 (runner M6), each
numerical step in its own lemma with `hG` cleared first (Appendix A, 1).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

def tauJ (m r : ℕ) : ℕ := (m + 4) * (r + 1)

def K1J (m r : ℕ) : ℕ := 84 * tauJ m r + 2

def K2J (m r : ℕ) : ℕ := 232 * tauJ m r + 3

def DJ (b m r : ℕ) : ℕ := K1J m r * (Nat.log 2 b + 1)

/-- the levels `T(j) = (b^(m+4)·2^j)^(r+1)` -/
def TJ (b m r j : ℕ) : ℕ := (b ^ (m + 4) * 2 ^ j) ^ (r + 1)

/-- the core's `G_pow_le` before the roots are taken (its proof, first half) -/
theorem bpow_ps_le {b a e c f a' κ₀ T' : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hT' : 1 ≤ T') :
    b ^ (pT b a e a' T' + sT b c f κ₀ T' - (2 * a' + κ₀ + 3)) ≤ T' ^ (2 * e + f) := by
  set p := pT b a e a' T' with hpdef
  set s := sT b c f κ₀ T' with hsdef
  set n := p + s - (2 * a' + κ₀ + 3) with hn
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · rw [h0, pow_zero]; exact Nat.one_le_pow _ _ hT'
  have hb1 : 1 < b := by omega
  have hQ : 1 ≤ QT b a e a' T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hV : 1 ≤ VT b c f κ₀ T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hp' : b ^ (p - 1) < 2 * QT b a e a' T' ^ 2 := by
    have h2 : 1 < 2 * QT b a e a' T' ^ 2 := by
      have := Nat.one_le_pow 2 _ hQ; omega
    have := Nat.pow_pred_clog_lt_self b h2
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hs' : b ^ (s - 1) < 2 * VT b c f κ₀ T' + 1 := by
    have := Nat.pow_pred_clog_lt_self b (by omega : 1 < 2 * VT b c f κ₀ T' + 1)
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hmul : b ^ (p - 1) * b ^ (s - 1)
      < (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1) := Nat.mul_lt_mul'' hp' hs'
  have h8 : (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1)
      ≤ 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by
    have := Nat.mul_le_mul_left (2 * QT b a e a' T' ^ 2)
      (show 2 * VT b c f κ₀ T' + 1 ≤ 4 * VT b c f κ₀ T' by omega)
    refine this.trans (le_of_eq ?_)
    unfold QT VT; ring
  have h9 : 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
      ≤ b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
    calc 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
        ≤ b * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by gcongr
      _ = _ := by ring
  have hexp : b ^ (n + (2 * a' + κ₀ + 1)) ≤ b ^ (p - 1) * b ^ (s - 1) := by
    rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have hbn : b ^ n < T' ^ (2 * e + f) := by
    have h := lt_of_le_of_lt hexp (lt_of_lt_of_le hmul (h8.trans h9))
    have h' : b ^ (2 * a' + κ₀ + 1) * b ^ n < b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
      rw [← pow_add, Nat.add_comm (2 * a' + κ₀ + 1) n]; exact h
    exact Nat.lt_of_mul_lt_mul_left h'
  exact hbn.le

/-- the L¹ condition in natural numbers, for the two arcs together -/
theorem G_pow_arcs {b Gn r X : ℕ} (hb : 2 ≤ b) (h2 : 2 ^ 1227 ≤ b)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) :
    Gn ^ ((pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
        + (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)) ≤ X ^ r := by
  have hT : 1 ≤ X ^ (r + 1) := Nat.one_le_pow _ _ hX
  have h139 : 2 ^ (2 * 31 + 73 + 4) ≤ b :=
    (Nat.pow_le_pow_right (by norm_num) (by norm_num)).trans h2
  have e2 : b ^ (pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 400 :=
    bpow_ps_le (a := 257) (e := 84) (c := 707 + 2) (f := 232) (a' := 1) (κ₀ := 2) hb h2 hT
  have e3 : b ^ (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 46 :=
    bpow_ps_le (a := 31) (e := 10) (c := 73) (f := 26) (a' := 1) (κ₀ := 2) hb h139 hT
  generalize pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7 = n₂ at e2 ⊢
  generalize pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7 = n₃ at e3 ⊢
  have hmul : b ^ (n₂ + n₃) ≤ (X ^ (r + 1)) ^ 446 := by
    calc b ^ (n₂ + n₃) = b ^ n₂ * b ^ n₃ := pow_add _ _ _
      _ ≤ (X ^ (r + 1)) ^ 400 * (X ^ (r + 1)) ^ 46 := Nat.mul_le_mul e2 e3
      _ = (X ^ (r + 1)) ^ 446 := by rw [← pow_add]
  have key : (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) ≤ (X ^ r) ^ (446 * (r + 1)) := by
    calc (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) = (Gn ^ (446 * (r + 1))) ^ (n₂ + n₃) := by
          rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ (b ^ r) ^ (n₂ + n₃) := Nat.pow_le_pow_left hG _
      _ = (b ^ (n₂ + n₃)) ^ r := by rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ ((X ^ (r + 1)) ^ 446) ^ r := Nat.pow_le_pow_left hmul _
      _ = (X ^ r) ^ (446 * (r + 1)) := by
          rw [← pow_mul, ← pow_mul, ← pow_mul]; congr 1; ring
  exact (Nat.pow_le_pow_iff_left (by positivity)).1 key

theorem GJ_facts {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    2 ^ 13 ≤ GJ b m ∧ 4900 ≤ Nat.log 2 b ∧ GJ b m ^ 446 ≤ b := by
  have hG0 : 2 ^ 3 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 3 ≤ 2 * 5 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hGpos : 0 < GJ b m := lt_of_lt_of_le (by norm_num) hG0
  have hb0 : b ≠ 0 := by
    rintro rfl
    rw [zero_pow (by omega)] at hG
    have : 0 < GJ 0 m ^ (446 * (r + 1)) := pow_pos hGpos _
    omega
  have hb1 : 1 ≤ b := by omega
  have ha : GJ b m ^ 446 ≤ b := by
    have h1 : (GJ b m ^ 446) ^ (r + 1) ≤ b ^ (r + 1) := by
      rw [← pow_mul]
      exact hG.trans (Nat.pow_le_pow_right hb1 (by omega))
    exact (Nat.pow_le_pow_iff_left (by omega)).1 h1
  have hlt := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
  have step : ∀ x : ℕ, 2 ^ x ≤ GJ b m → 446 * x ≤ Nat.log 2 b := by
    intro x hx
    have h1 : 2 ^ (x * 446) ≤ b := by
      rw [pow_mul]; exact (Nat.pow_le_pow_left hx 446).trans ha
    have h2 : 2 ^ (x * 446) < 2 ^ (Nat.log 2 b).succ := lt_of_le_of_lt h1 hlt
    have h3 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).1 h2
    omega
  have hL1 := step 3 hG0
  have hG1 : 2 ^ 11 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 11 ≤ 2 * 1343 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hL2 := step 11 hG1
  refine ⟨?_, by omega, ha⟩
  unfold GJ
  calc 2 ^ 13 ≤ 2 * 4911 := by norm_num
    _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)

/-- `2 ^ n ≤ b` from `n ≤ log₂ b` -/
theorem two_pow_le_of_logJ {b n : ℕ} (hb : b ≠ 0) (hn : n ≤ Nat.log 2 b) : 2 ^ n ≤ b :=
  (Nat.pow_le_pow_right (by norm_num) hn).trans (Nat.pow_log_le_self 2 hb)

/-- what `hG` gives, in a form free of the big exponent -/
theorem sizeJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    2 ^ 13 ≤ GJ b m ∧ 4900 ≤ Nat.log 2 b ∧ GJ b m ^ 446 ≤ b ∧ b ≠ 0 := by
  obtain ⟨h1, h2, h3⟩ := GJ_facts hm hr1 hG
  refine ⟨h1, h2, h3, ?_⟩
  have : 0 < GJ b m ^ 446 := pow_pos (lt_of_lt_of_le (by norm_num) h1) _
  omega

/-- `G ^ k ≤ b` for `k ≤ 446` -/
theorem Gpow_le_bJ {G b k : ℕ} (hG1 : 1 ≤ G) (h : G ^ 446 ≤ b) (hk : k ≤ 446) : G ^ k ≤ b :=
  (Nat.pow_le_pow_right hG1 hk).trans h

theorem arith_K1 {m r L : ℕ} (hm : 2 ≤ m) (hr : r ≤ 446) (hL : 4900 ≤ L) :
    K1J m r ≤ (m * (L + 5)) ^ 2 := by
  unfold K1J tauJ
  have h1 : (m + 4) * (r + 1) ≤ (3 * m) * 447 := Nat.mul_le_mul (by omega) (by omega)
  have hx : 4905 ≤ L + 5 := by omega
  calc 84 * ((m + 4) * (r + 1)) + 2 ≤ m * (4905 * 4905) := by omega
    _ ≤ m * ((L + 5) * (L + 5)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hx hx)
    _ ≤ m * m * ((L + 5) * (L + 5)) :=
        Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_left m (by omega))
    _ = (m * (L + 5)) ^ 2 := by ring

theorem arith_D {m r L : ℕ} (hm : 2 ≤ m) (hr : r ≤ 446) (hL : 4900 ≤ L) :
    K1J m r * (L + 1) ≤ (m * (L + 5)) ^ 3 := by
  calc K1J m r * (L + 1) ≤ (m * (L + 5)) ^ 2 * (m * (L + 5)) :=
        Nat.mul_le_mul (arith_K1 hm hr hL) (by nlinarith)
    _ = (m * (L + 5)) ^ 3 := by ring

theorem arith_Y {m r L : ℕ} (hm : 2 ≤ m) (hr : r ≤ 446) (hL : 4900 ≤ L) :
    (m + 4) * r + m + 5 ≤ m * (L + 5) := by
  have h1 : (m + 4) * r ≤ (3 * m) * 446 := Nat.mul_le_mul (by omega) hr
  have h2 : m * 4905 ≤ m * (L + 5) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem arith_m2L {m L : ℕ} : m ^ 2 * (L + 1) ≤ (m * (L + 5)) ^ 2 := by
  have : L + 1 ≤ (L + 5) ^ 2 := by nlinarith
  calc m ^ 2 * (L + 1) ≤ m ^ 2 * (L + 5) ^ 2 := Nat.mul_le_mul_left _ this
    _ = (m * (L + 5)) ^ 2 := by ring

/-- the last inequality of `paramJ_le`, for an abstract `G` -/
theorem arith_big {G K D X Z : ℕ} (hG : 54 ≤ G) (hK : K ≤ G ^ 2) (hD : D ≤ G ^ 3)
    (hX : X ≤ G ^ 2) (hZ : Z ≤ G) :
    3 * ((K + 2) * (7 * X * Z + 1) + 2 * D) ≤ G ^ 6 := by
  have hG1 : 1 ≤ G := by omega
  have hG2 : 2 ≤ G ^ 2 := by nlinarith
  have hG3 : 1 ≤ G ^ 3 := Nat.one_le_pow _ _ hG1
  have a1 : K + 2 ≤ 2 * G ^ 2 := by omega
  have a2 : 7 * X * Z + 1 ≤ 8 * G ^ 3 := by
    have : X * Z ≤ G ^ 2 * G := Nat.mul_le_mul hX hZ
    have e : G ^ 2 * G = G ^ 3 := by ring
    have e2 : 7 * X * Z = 7 * (X * Z) := by ring
    omega
  have a3 : (K + 2) * (7 * X * Z + 1) ≤ 2 * G ^ 2 * (8 * G ^ 3) := Nat.mul_le_mul a1 a2
  have e3 : 2 * G ^ 2 * (8 * G ^ 3) = 16 * G ^ 5 := by ring
  have a4 : G ^ 3 ≤ G ^ 5 := Nat.pow_le_pow_right hG1 (by norm_num)
  have a5 : 54 * G ^ 5 ≤ G * G ^ 5 := Nat.mul_le_mul_right _ hG
  have e4 : G * G ^ 5 = G ^ 6 := by ring
  omega

/-- every parameter is below a small power of `G` -/
theorem paramJ_le {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    K1J m r ≤ GJ b m ^ 2 ∧ DJ b m r ≤ GJ b m ^ 3 ∧ GJ b m ^ 9 ≤ b ∧
      3 * ((K1J m r + 2) * (7 * m ^ 2 * ((m + 4) * r + m + 5) * (Nat.log 2 b + 1) + 1)
        + 2 * DJ b m r) ≤ b := by
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  clear hG
  have hG1 : 1 ≤ GJ b m := le_trans (by norm_num) h13
  have hK := arith_K1 hm hr hL
  have hD := arith_D hm hr hL
  have hY := arith_Y hm hr hL
  have hX := arith_m2L (m := m) (L := Nat.log 2 b)
  unfold DJ
  unfold GJ at h13 h446 hG1 ⊢
  generalize Nat.log 2 b = L at hK hD hY hX hL h13 h446 hG1 ⊢
  generalize hGd : m * (L + 5) = G at hK hD hY hX h13 h446 hG1 ⊢
  have e : 7 * m ^ 2 * ((m + 4) * r + m + 5) * (L + 1)
      = 7 * (m ^ 2 * (L + 1)) * ((m + 4) * r + m + 5) := by ring
  rw [e]
  refine ⟨hK, hD, Gpow_le_bJ hG1 h446 (by norm_num), ?_⟩
  have h54 : 54 ≤ G := le_trans (by norm_num) h13
  exact (arith_big h54 hK hD hX hY).trans (Gpow_le_bJ hG1 h446 (by norm_num))

/-- the polynomial side conditions, all from the L¹ condition -/
theorem sideJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    64 ≤ b ∧ 8 * m ≤ b ∧ m ^ 2 ≤ b ∧ 4 * m * (4 * DJ b m r) ^ 2 ≤ b := by
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  clear hG
  have hG1 : 1 ≤ GJ b m := le_trans (by norm_num) h13
  have hD := arith_D hm hr hL
  have hGb : GJ b m ≤ b := by simpa using Gpow_le_bJ hG1 h446 (k := 1) (by norm_num)
  have hG8 := Gpow_le_bJ hG1 h446 (k := 8) (by norm_num)
  have hG2 := Gpow_le_bJ hG1 h446 (k := 2) (by norm_num)
  unfold DJ
  unfold GJ at h13 hG1 hGb hG8 hG2
  generalize Nat.log 2 b = L at hD hL h13 hG1 hGb hG8 hG2 ⊢
  have hm8 : 8 * m ≤ m * (L + 5) := by nlinarith
  have hm2 : m ^ 2 ≤ (m * (L + 5)) ^ 2 := Nat.pow_le_pow_left (by nlinarith) 2
  generalize hGd : m * (L + 5) = G at hD h13 hG1 hGb hG8 hG2 hm8 hm2
  refine ⟨by omega, by omega, hm2.trans hG2, ?_⟩
  have hmG : m ≤ G := by omega
  have h64 : 64 ≤ G := le_trans (by norm_num) h13
  calc 4 * m * (4 * (K1J m r * (L + 1))) ^ 2 = 64 * m * (K1J m r * (L + 1)) ^ 2 := by ring
    _ ≤ G * G * (G ^ 3) ^ 2 := Nat.mul_le_mul (Nat.mul_le_mul h64 hmG) (Nat.pow_le_pow_left hD 2)
    _ = G ^ 8 := by ring
    _ ≤ b := hG8

theorem TJ_strictMono {b : ℕ} (hb : 1 ≤ b) (m r : ℕ) : StrictMono (TJ b m r) := by
  refine strictMono_nat_of_lt_succ fun j => ?_
  unfold TJ
  have h0 : 0 < b ^ (m + 4) * 2 ^ j := Nat.mul_pos (pow_pos (by omega) _) (pow_pos (by norm_num) j)
  have e : b ^ (m + 4) * 2 ^ (j + 1) = 2 * (b ^ (m + 4) * 2 ^ j) := by ring
  have : b ^ (m + 4) * 2 ^ j < b ^ (m + 4) * 2 ^ (j + 1) := by omega
  exact Nat.pow_lt_pow_left this (by omega)


/-- `σ(X^(r+1)) ≤ 14 + n₂ + n₃`, so `G^σ ≤ G^14 · X^r` (J5.2, J5.3) -/
theorem sigma_le_arcs {b Gn r X : ℕ} (hb : 2 ≤ b) (h2 : 2 ^ 1227 ≤ b)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) (hGn : 1 ≤ Gn) :
    Gn ^ (psA b (QT b 257 84 1 (X ^ (r + 1))) (VT b (707 + 2) 232 2 (X ^ (r + 1)))
        + psA b (QT b 31 10 1 (X ^ (r + 1))) (VT b 73 26 2 (X ^ (r + 1))))
      ≤ Gn ^ 14 * X ^ r := by
  have h := G_pow_arcs hb h2 hG hX
  clear hG
  show Gn ^ ((pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)))
    + (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)))) ≤ _
  generalize pT b 257 84 1 (X ^ (r + 1)) = p₂ at h ⊢
  generalize sT b (707 + 2) 232 2 (X ^ (r + 1)) = s₂ at h ⊢
  generalize pT b 31 10 1 (X ^ (r + 1)) = p₃ at h ⊢
  generalize sT b 73 26 2 (X ^ (r + 1)) = s₃ at h ⊢
  calc Gn ^ (p₂ + s₂ + (p₃ + s₃)) ≤ Gn ^ (14 + ((p₂ + s₂ - 7) + (p₃ + s₃ - 7))) :=
        Nat.pow_le_pow_right hGn (by omega)
    _ = Gn ^ 14 * Gn ^ ((p₂ + s₂ - 7) + (p₃ + s₃ - 7)) := pow_add _ _ _
    _ ≤ Gn ^ 14 * X ^ r := Nat.mul_le_mul_left _ h

/-- the algebra of `hsmall_termJ` in real numbers -/
theorem hsmall_real {Gr B : ℝ} {σ r j : ℕ} (hB : 0 < B) (hG0 : 0 ≤ Gr)
    (hs : Gr ^ σ ≤ Gr ^ 14 * (B * 2 ^ (j + 1)) ^ r) :
    8 * Gr ^ σ / (B * 2 ^ j) ^ (r + 1) ≤ 2 ^ (r + 3) * Gr ^ 14 / B * (1 / 2 : ℝ) ^ j := by
  rw [div_le_iff₀ (by positivity)]
  have h2 : (1 / 2 : ℝ) ^ j * 2 ^ j = 1 := by rw [← mul_pow]; norm_num
  calc 8 * Gr ^ σ ≤ 8 * (Gr ^ 14 * (B * 2 ^ (j + 1)) ^ r) := by gcongr
    _ = 2 ^ (r + 3) * Gr ^ 14 / B * (1 / 2 : ℝ) ^ j * (B * 2 ^ j) ^ (r + 1) := by
        rw [show B * 2 ^ (j + 1) = 2 * (B * 2 ^ j) by ring, mul_pow, pow_succ (B * 2 ^ j) r]
        have e : 2 ^ (r + 3) * Gr ^ 14 / B * (1 / 2 : ℝ) ^ j * ((B * 2 ^ j) ^ r * (B * 2 ^ j))
            = 2 ^ (r + 3) * Gr ^ 14 * (B * 2 ^ j) ^ r * ((1 / 2 : ℝ) ^ j * 2 ^ j) * (B / B) := by
          ring
        rw [e, h2, div_self hB.ne']
        ring

theorem hsmall_termJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (j : ℕ) :
    8 * ((GJ b m : ℕ) : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * (1 / 2 : ℝ) ^ j := by
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  have hG1 : 1 ≤ GJ b m := le_trans (by norm_num) h13
  have h1227 : 2 ^ 1227 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hb2 : 2 ≤ b := by simpa using two_pow_le_of_logJ hb0 (n := 1) (by omega)
  have hX1 : 1 ≤ b ^ (m + 4) * 2 ^ (j + 1) :=
    Nat.mul_pos (pow_pos (by omega) _) (pow_pos (by norm_num) _)
  have hs : GJ b m ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        ≤ GJ b m ^ 14 * (b ^ (m + 4) * 2 ^ (j + 1)) ^ r :=
    sigma_le_arcs hb2 h1227 hG hX1 hG1
  clear hG
  have hcast : ((TJ b m r j : ℕ) : ℝ) = ((b : ℝ) ^ (m + 4) * 2 ^ j) ^ (r + 1) := by
    unfold TJ; push_cast; ring
  rw [hcast]
  have hbR : (0 : ℝ) < (b : ℝ) ^ (m + 4) := pow_pos (by exact_mod_cast (by omega : 0 < b)) _
  exact hsmall_real hbR (Nat.cast_nonneg _) (by exact_mod_cast hs)


theorem hQJ {b a e τ K : ℕ} (hb : 1 ≤ b) (ha : 2 ^ a ≤ b) (hK : e * τ + 2 ≤ K) :
    QT b a e 1 (b ^ τ) ≤ b ^ K := by
  unfold QT
  calc 2 ^ a * b ^ 1 * (b ^ τ) ^ e ≤ b * b ^ 1 * (b ^ τ) ^ e := by gcongr
    _ = b ^ (e * τ + 2) := by rw [← pow_mul]; ring
    _ ≤ b ^ K := Nat.pow_le_pow_right hb hK

theorem hVJ {b c f τ K : ℕ} (hb : 1 ≤ b) (hc : 2 ^ (c + 1) ≤ b) (hK : f * τ + 3 ≤ K) :
    VT b c f 2 (b ^ τ) ≤ b ^ K := by
  unfold VT
  calc 2 ^ (c + 1) * b ^ 2 * (b ^ τ) ^ f ≤ b * b ^ 2 * (b ^ τ) ^ f := by gcongr
    _ = b ^ (f * τ + 3) := by rw [← pow_mul]; ring
    _ ≤ b ^ K := Nat.pow_le_pow_right hb hK

theorem hpJ {b Q K D : ℕ} (hb : 2 ≤ b) (hQ : Q ≤ b ^ K) (hD : 2 * K + 1 ≤ D) :
    Nat.clog b (2 * Q ^ 2) ≤ D := by
  rw [Nat.clog_le_iff_le_pow (by omega)]
  calc 2 * Q ^ 2 ≤ b * (b ^ K) ^ 2 := Nat.mul_le_mul hb (Nat.pow_le_pow_left hQ 2)
    _ = b ^ (2 * K + 1) := by ring
    _ ≤ b ^ D := Nat.pow_le_pow_right (by omega) hD

theorem hsJ {b V K D : ℕ} (hb : 3 ≤ b) (hV : V ≤ b ^ K) (hD : K + 1 ≤ D) :
    Nat.clog b (2 * V + 1) ≤ D := by
  rw [Nat.clog_le_iff_le_pow (by omega)]
  have h1 : 1 ≤ b ^ K := Nat.one_le_pow _ _ (by omega)
  have h3 : 3 * b ^ K ≤ b * b ^ K := Nat.mul_le_mul_right _ hb
  calc 2 * V + 1 ≤ b * b ^ K := by omega
    _ = b ^ (K + 1) := by ring
    _ ≤ b ^ D := Nat.pow_le_pow_right (by omega) hD

/-- `hsmall` of `hypJ` (J5.3 summed) -/
theorem hsmallJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (J : ℕ) :
    ∑ j ∈ range J,
      8 * ((GJ b m : ℕ) : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) := by
  calc _ ≤ ∑ j ∈ range J, 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)
          * (1 / 2 : ℝ) ^ j :=
        Finset.sum_le_sum fun j _ => hsmall_termJ hm hr1 hG j
    _ = 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)
          * ∑ j ∈ range J, (1 / 2 : ℝ) ^ j := by rw [Finset.mul_sum]
    _ ≤ 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * 2 := by
        gcongr; exact sum_geometric_two_le J
    _ = 2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) := by ring

theorem hypJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    HypL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      ((GJ b m : ℕ) : ℝ) (TJ b m r)
      (2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)) := by
  have hsm := hsmallJ hm hr1 hG
  have hDG := (paramJ_le hm hr1 hr hG).2.1
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  clear hG
  have hG1 : 1 ≤ GJ b m := le_trans (by norm_num) h13
  have hG4 := Gpow_le_bJ hG1 h446 (k := 4) (by norm_num)
  have h6D : 6 * DJ b m r ≤ b := by
    have h6 : 6 ≤ GJ b m := le_trans (by norm_num) h13
    calc 6 * DJ b m r ≤ GJ b m * GJ b m ^ 3 := Nat.mul_le_mul h6 hDG
      _ = GJ b m ^ 4 := by ring
      _ ≤ b := hG4
  have hb20 : 20 ≤ b := by
    have := two_pow_le_of_logJ hb0 (n := 5) (by omega); norm_num at this; omega
  have hb1 : 1 ≤ b := by omega
  have hD5 : K1J m r * 5 ≤ DJ b m r := Nat.mul_le_mul_left _ (by omega)
  have hK1 := hD5; have hK2 := hD5
  unfold K1J at hK1 hK2
  have p257 : 2 ^ 257 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p31 : 2 ^ 31 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p710 : 2 ^ (707 + 2 + 1) ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have p74 : 2 ^ (73 + 1) ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hQ2 : QT b 257 84 1 (b ^ tauJ m r) ≤ b ^ K1J m r := hQJ hb1 p257 (by unfold K1J; omega)
  have hQ3 : QT b 31 10 1 (b ^ tauJ m r) ≤ b ^ K1J m r := hQJ hb1 p31 (by unfold K1J; omega)
  have hV2 : VT b (707 + 2) 232 2 (b ^ tauJ m r) ≤ b ^ K2J m r :=
    hVJ hb1 p710 (by unfold K2J; omega)
  have hV3 : VT b 73 26 2 (b ^ tauJ m r) ≤ b ^ K2J m r := hVJ hb1 p74 (by unfold K2J; omega)
  exact
    { hb := hb20
      hw2 := by omega
      hw3 := by omega
      hT0 := Nat.one_le_pow _ _ hb1
      hQ2 := hQ2
      hQ3 := hQ3
      hV2 := hV2
      hV3 := hV3
      hD := by unfold K2J; omega
      hLam := stabIndex_log (by omega) (K1J m r)
      hp2 := hpJ (by omega) hQ2 (by unfold K1J; omega)
      hs2 := hsJ (by omega) hV2 (by unfold K2J; omega)
      hp3 := hpJ (by omega) hQ3 (by unfold K1J; omega)
      hs3 := hsJ (by omega) hV3 (by unfold K2J; omega)
      hTmono := TJ_strictMono hb1 m r
      hT := by simp [TJ, tauJ, pow_mul]
      hsmall := hsm }

theorem rhoJ_nonneg {m : ℕ} (hm : 1 ≤ m) : 0 ≤ rhoJ m := by
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  unfold rhoJ
  have : 1 / (7 * (m : ℝ) ^ 2) ≤ 1 := by
    rw [div_le_one (by positivity)]; nlinarith
  linarith

theorem rhoJ_le_one (m : ℕ) : rhoJ m ≤ 1 := by
  unfold rhoJ
  have : 0 ≤ 1 / (7 * (m : ℝ) ^ 2) := by positivity
  linarith

/-- the first term of `etaL`: `3π·N·B^K/B^D ≤ 1/B^Y` for `0 ≤ N ≤ B`, `B ≥ 12`, `K + 2 + Y ≤ D` -/
theorem eta_term1J {B N : ℝ} {K D Y : ℕ} (hB : 12 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B)
    (hD : K + 2 + Y ≤ D) :
    3 * Real.pi * N * B ^ K / B ^ D ≤ 1 / B ^ Y := by
  have hB0 : 0 < B := by linarith
  have hB1 : 1 ≤ B := by linarith
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have h1 : 3 * Real.pi * N ≤ B * B := by
    have := Real.pi_le_four
    nlinarith [Real.pi_pos]
  calc 3 * Real.pi * N * B ^ K * B ^ Y ≤ B * B * B ^ K * B ^ Y := by gcongr
    _ = B ^ (K + 2 + Y) := by ring
    _ ≤ B ^ D := pow_le_pow_right₀ hB1 hD

/-- the second term of `etaL`: `ρ_m^n ≤ 1/b^Y` once `n ≥ 7m²·Y·(L+1)` and `b < 2^(L+1)` -/
theorem eta_term2J {b m L Y n : ℕ} (hm : 1 ≤ m) (hb : 1 ≤ b) (hbL : b < 2 ^ (L + 1))
    (hn : 7 * m ^ 2 * Y * (L + 1) ≤ n) :
    rhoJ m ^ n ≤ 1 / (b : ℝ) ^ Y := by
  have h0 := rhoJ_nonneg hm
  have hn' : 7 * m ^ 2 * (Y * (L + 1)) ≤ n := by
    have e : 7 * m ^ 2 * (Y * (L + 1)) = 7 * m ^ 2 * Y * (L + 1) := by ring
    omega
  have hbR : (b : ℝ) ≤ (2 : ℝ) ^ (L + 1) := by exact_mod_cast hbL.le
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  calc rhoJ m ^ n ≤ rhoJ m ^ (7 * m ^ 2 * (Y * (L + 1))) :=
        pow_le_pow_of_le_one h0 (rhoJ_le_one m) hn'
    _ = (rhoJ m ^ (7 * m ^ 2)) ^ (Y * (L + 1)) := pow_mul _ _ _
    _ ≤ (1 / 2 : ℝ) ^ (Y * (L + 1)) := pow_le_pow_left₀ (pow_nonneg h0 _) (rhoJ_pow hm) _
    _ = 1 / ((2 : ℝ) ^ (L + 1)) ^ Y := by rw [one_div_pow, ← pow_mul, mul_comm Y]
    _ ≤ 1 / (b : ℝ) ^ Y := one_div_le_one_div_of_le (pow_pos hb0 _) (pow_le_pow_left₀ hb0.le hbR _)

theorem etaL_leJ {b m r w : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    etaL b w (DJ b m r) (K1J m r) (K2J m r) (rhoJ m)
      ≤ 3 / (b : ℝ) ^ ((m + 4) * r + m + 5) := by
  have hP := (paramJ_le hm hr1 hr hG).2.2.2
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  have h64 := (sideJ hm hr1 hr hG).1
  clear hG
  have hD5 : K1J m r * 5 ≤ DJ b m r := Nat.mul_le_mul_left _ (by omega)
  have hY : (m + 4) * r + m + 5 = tauJ m r + 1 := by unfold tauJ; ring
  have hDY : K2J m r + 2 + ((m + 4) * r + m + 5) ≤ DJ b m r := by
    rw [hY]; unfold K1J at hD5; unfold K2J; omega
  have hnb : 7 * m ^ 2 * ((m + 4) * r + m + 5) * (Nat.log 2 b + 1)
      ≤ (w - 2 * DJ b m r) / (K1J m r + 2) := by
    rw [Nat.le_div_iff_mul_le (by omega)]
    generalize 7 * m ^ 2 * ((m + 4) * r + m + 5) * (Nat.log 2 b + 1) = X at hP ⊢
    have : (K1J m r + 2) * (X + 1) = X * (K1J m r + 2) + (K1J m r + 2) := by ring
    omega
  have hbR : (12 : ℝ) ≤ b := by exact_mod_cast (by omega : 12 ≤ b)
  have hN : ((w - 2 * DJ b m r : ℕ) : ℝ) ≤ b := by
    exact_mod_cast (by omega : w - 2 * DJ b m r ≤ b)
  have t1 := eta_term1J hbR (Nat.cast_nonneg _) hN hDY
  have t2 := eta_term2J (by omega : 1 ≤ m) (by omega : 1 ≤ b)
    (Nat.lt_pow_succ_log_self (by norm_num) b) hnb
  unfold etaL
  have e3 : (3 : ℝ) / (b : ℝ) ^ ((m + 4) * r + m + 5)
      = 1 / (b : ℝ) ^ ((m + 4) * r + m + 5) + 2 * (1 / (b : ℝ) ^ ((m + 4) * r + m + 5)) := by
    ring
  rw [e3]
  exact add_le_add t1 (mul_le_mul_of_nonneg_left t2 (by norm_num))

/-- the last step of `eaddJ` in real numbers -/
theorem eadd_finalJ {B E P W e₂ e₃ : ℝ} {m n : ℕ} (hB : 1 ≤ B) (hE : 0 ≤ E) (hP : 0 ≤ P)
    (h1 : 2 * (P * E) ≤ B) (h2 : 48 * E ≤ B) (hW0 : 0 ≤ W) (hW : W ≤ E * B ^ n)
    (he2 : e₂ ≤ 3 / B ^ (n + m + 5)) (he3 : e₃ ≤ 3 / B ^ (n + m + 5)) (he0 : 0 ≤ e₂ + e₃) :
    P * E / B ^ (m + 4) + 4 * W * (e₂ + e₃) ≤ 1 / B ^ (m + 2) := by
  have hB0 : 0 < B := by linarith
  have hEb : 4 * W * (e₂ + e₃) ≤ 4 * (E * B ^ n) * (6 / B ^ (n + m + 5)) := by
    have h6 : e₂ + e₃ ≤ 6 / B ^ (n + m + 5) := by
      have : (6 : ℝ) / B ^ (n + m + 5) = 3 / B ^ (n + m + 5) + 3 / B ^ (n + m + 5) := by ring
      rw [this]; exact add_le_add he2 he3
    exact mul_le_mul (by gcongr) h6 he0 (by positivity)
  have hx : 0 < B ^ (m + 2) := by positivity
  have e1 : 4 * (E * B ^ n) * (6 / B ^ (n + m + 5)) = 24 * E / B ^ 3 / B ^ (m + 2) := by
    rw [show n + m + 5 = n + (m + 2) + 3 by ring, pow_add, pow_add]
    field_simp
    ring
  have e2 : P * E / B ^ (m + 4) = P * E / B ^ 2 / B ^ (m + 2) := by
    rw [show m + 4 = (m + 2) + 2 by ring, pow_add]
    field_simp
  have hB2 : B ≤ B ^ 2 := by nlinarith
  have hB3 : B ^ 2 ≤ B ^ 3 := by nlinarith
  have k1 : P * E / B ^ 2 ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]; linarith
  have k2 : 24 * E / B ^ 3 ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]; linarith
  calc P * E / B ^ (m + 4) + 4 * W * (e₂ + e₃)
      ≤ P * E / B ^ 2 / B ^ (m + 2) + 24 * E / B ^ 3 / B ^ (m + 2) := by
        rw [← e2, ← e1]; linarith
    _ = (P * E / B ^ 2 + 24 * E / B ^ 3) / B ^ (m + 2) := by ring
    _ ≤ 1 / B ^ (m + 2) := by gcongr; linarith

theorem eaddJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)
        + EbigL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
            ((GJ b m : ℕ) : ℝ) (rhoJ m)
      ≤ 1 / (b : ℝ) ^ (m + 2) := by
  obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG
  have hG1 : 1 ≤ GJ b m := le_trans (by norm_num) h13
  have h1227 : 2 ^ 1227 ≤ b := two_pow_le_of_logJ hb0 (by omega)
  have hb2 : 2 ≤ b := by simpa using two_pow_le_of_logJ hb0 (n := 1) (by omega)
  have hX1 : 1 ≤ b ^ (m + 4) := Nat.one_le_pow _ _ (by omega)
  have hs := sigma_le_arcs hb2 h1227 hG hX1 hG1
  have he2 := etaL_leJ hm hr1 hr hG (by omega : w₂ ≤ b) hw2
  have he3 := etaL_leJ hm hr1 hr hG (by omega : w₃ ≤ b) hw3
  clear hG
  rw [← pow_mul b (m + 4) r] at hs
  have hTau : b ^ tauJ m r = (b ^ (m + 4)) ^ (r + 1) := by unfold tauJ; rw [pow_mul]
  have hPE : 2 * (2 ^ (r + 4) * GJ b m ^ 14) ≤ b := by
    calc 2 * (2 ^ (r + 4) * GJ b m ^ 14) = 2 ^ (r + 5) * GJ b m ^ 14 := by ring
      _ ≤ 2 ^ (13 * 35) * GJ b m ^ 14 :=
          Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) (by omega))
      _ = (2 ^ 13) ^ 35 * GJ b m ^ 14 := by rw [pow_mul]
      _ ≤ GJ b m ^ 35 * GJ b m ^ 14 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left h13 35)
      _ = GJ b m ^ 49 := by ring
      _ ≤ b := Gpow_le_bJ hG1 h446 (by norm_num)
  have h48 : 48 * GJ b m ^ 14 ≤ b := by
    calc 48 * GJ b m ^ 14 ≤ GJ b m * GJ b m ^ 14 :=
          Nat.mul_le_mul_right _ (le_trans (by norm_num) h13)
      _ = GJ b m ^ 15 := by ring
      _ ≤ b := Gpow_le_bJ hG1 h446 (by norm_num)
  have he0 : 0 ≤ etaL b w₂ (DJ b m r) (K1J m r) (K2J m r) (rhoJ m)
      + etaL b w₃ (DJ b m r) (K1J m r) (K2J m r) (rhoJ m) := by
    have hρ := rhoJ_nonneg (by omega : 1 ≤ m)
    unfold etaL
    have := Real.pi_pos
    refine add_nonneg (add_nonneg ?_ ?_) (add_nonneg ?_ ?_)
    · positivity
    · exact mul_nonneg (by norm_num) (pow_nonneg hρ _)
    · positivity
    · exact mul_nonneg (by norm_num) (pow_nonneg hρ _)
  unfold EbigL
  rw [hTau]
  refine eadd_finalJ (n := (m + 4) * r) ?_ (by positivity) (by positivity) ?_ ?_
    (by positivity) ?_ he2 he3 he0
  · exact_mod_cast (by omega : 1 ≤ b)
  · exact_mod_cast hPE
  · exact_mod_cast h48
  · exact_mod_cast hs


end Ladder

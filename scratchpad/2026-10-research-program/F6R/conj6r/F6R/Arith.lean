import F6R.Spec

/-!
# F6R.Arith: the definitions of `F6A.Defs` in the operations of the machine (BLUEPRINT-F6R §7)
Truncated subtraction, division and remainder of natural numbers only: every conditional becomes arithmetic,
every integer a pair (positive part, negative part). Each statement holds for every `k ≥ 1` (no fact about the
parameters is used, except `1 ≤ ss k` where the three cases of `TT` are told apart) and is tested on exact data
(`TestsA.lean`).
-/

namespace F6R

open Niceness

/-- `(P - N) mod p` for the integer `P - N` -/
def emodN (p P N : ℕ) : ℕ := (P % p + p - N % p) % p

/-- the branch-free `third p (P - N)`, for `p % 3 ≤ 1` -/
def thirdN (p P N : ℕ) : ℕ :=
  (emodN p P N + (emodN p P N + emodN p P N) % 3 * (p % 3) * p) / 3

theorem emodN_eq {p : ℕ} (hp : 1 ≤ p) (P N : ℕ) : emodN p P N = (((P : ℤ) - N) % p).toNat := by
  have hN : N % p < p := Nat.mod_lt _ (by omega)
  have hc : ((emodN p P N : ℕ) : ℤ) = ((P : ℤ) - N) % p := by
    unfold emodN
    rw [Int.natCast_mod, Nat.cast_sub (by omega)]
    push_cast
    rw [show (P : ℤ) % p + p - (N : ℤ) % p = ((P : ℤ) % p - (N : ℤ) % p) + p by ring, Int.add_emod_right,
      ← Int.sub_emod]
  rw [← hc, Int.toNat_natCast]

theorem thirdN_eq {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 ≤ 1) (P N : ℕ) :
    thirdN p P N = F6A.third p ((P : ℤ) - N) := by
  unfold thirdN F6A.third
  rw [← emodN_eq hp]
  generalize emodN p P N = r
  split_ifs with h
  · simp [h]
  · have h1 : p % 3 = 1 := by omega
    rw [h1, two_mul, Nat.mul_one]

theorem pp_mod3_le (k : ℕ) : F6A.pp k % 3 ≤ 1 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp [F6A.pp]
  · have h := (F6A.pp_mod hk).1
    split_ifs at h <;> omega

theorem pp_pos {k : ℕ} (hk : 1 ≤ k) : 1 ≤ F6A.pp k := by
  have h := Nat.one_lt_two_pow (n := k) (by omega)
  unfold F6A.pp
  omega

/-! ### the parameters of `bBasic` -/

theorem mu_eq (k : ℕ) : F6A.mu k = 15 - k % 2 * 10 := by
  unfold F6A.mu
  split_ifs with h <;> omega

theorem gam_eq (k : ℕ) : F6A.gam k = 3 + k % 2 * 6 := by
  unfold F6A.gam
  split_ifs with h <;> omega

theorem jj_eq (k : ℕ) :
    F6A.jj k = 4 * (k / 12) - (2 - k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)) := by
  unfold F6A.jj
  rcases (by omega : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3) with h | h | h | h <;> simp [h]

theorem tnum_eq (k : ℕ) :
    F6A.tnum k = 2 - (k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)) + (k % 4 / 2 - k % 4 % 2 * (k % 4 / 2)) := by
  unfold F6A.tnum
  rcases (by omega : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3) with h | h | h | h <;> simp [h]

/-! ### the parameters of `bParams` -/

theorem FF_eq (k : ℕ) : F6A.FF k = (F6A.pp k - F6A.gam k * (2 ^ k / 2 ^ F6A.jj k)) / 5 := by
  have hj : F6A.jj k ≤ k := F6A.z_jj_le.trans (by omega)
  unfold F6A.FF
  rw [Nat.pow_div hj (by norm_num)]

theorem JJ_eq (k : ℕ) : F6A.JJ k = ((F6A.pp k + 2 * F6A.mm k) % 3 + 1) / 2 + 1 := by
  unfold F6A.JJ
  have h := Nat.mod_lt (F6A.pp k + 2 * F6A.mm k) (by norm_num : 3 > 0)
  split_ifs with h0 <;> omega

/-- `w` of `v0` -/
def v0w (k : ℕ) : ℕ :=
  (F6A.pp k + F6A.ss k + 6 * F6A.VV k + (6 * F6A.VV k - 36) - 30 + 11) / 12

theorem v0_eq (k : ℕ) : F6A.v0 k = v0w k + (3 - v0w k % 3) % 3 * (1 - k % 2) := by
  have e : (if 6 ≤ F6A.VV k then 6 * F6A.VV k - 36 else 0) = 6 * F6A.VV k - 36 := by
    split_ifs <;> omega
  unfold F6A.v0
  dsimp only
  rw [e, ← v0w]
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · rw [if_pos h, h]; simp
  · rw [if_neg (by omega), h]; simp

theorem hh_eq {k : ℕ} (hk : 1 ≤ k) : F6A.hh k = thirdN (F6A.pp k) (F6A.v0 k) 0 := by
  rw [thirdN_eq (pp_pos hk) (pp_mod3_le k)]
  simp [F6A.hh]

theorem zz_eq {k : ℕ} (hk : 1 ≤ k) : F6A.zz k = thirdN (F6A.pp k) 0 (F6A.v2 k + F6A.mm k) := by
  rw [thirdN_eq (pp_pos hk) (pp_mod3_le k)]
  unfold F6A.zz
  congr 1
  push_cast
  ring

/-- floor division of the integer `P - N` by `p ≥ 1`, as a pair -/
theorem ediv_pair {p : ℕ} (hp : 1 ≤ p) (P N : ℕ) :
    ((P : ℤ) - N) / p = ((P - N) / p : ℕ) - ((N - P + p - 1) / p : ℕ) := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  rcases le_total N P with h | h
  · have h1 : (N - P + p - 1) / p = 0 := Nat.div_eq_of_lt (by omega)
    rw [h1, Nat.cast_zero, sub_zero, Int.natCast_div, Nat.cast_sub h]
  · have h1 : P - N = 0 := by omega
    rw [h1, Nat.zero_div, Nat.cast_zero, zero_sub]
    have hPN : (P : ℤ) - N = -((N - P : ℕ) : ℤ) := by rw [Nat.cast_sub h]; ring
    rw [hPN]
    generalize N - P = d
    have hdm := Nat.div_add_mod (d + p - 1) p
    have hmlt := Nat.mod_lt (d + p - 1) (by omega : p > 0)
    generalize (d + p - 1) / p = q at hdm ⊢
    generalize (d + p - 1) % p = rr at hdm hmlt
    generalize hpq : p * q = t at hdm
    have hpq' : (p : ℤ) * q = t := by exact_mod_cast hpq
    have key := (Int.ediv_emod_unique hp0 (a := -(d : ℤ)) (q := -(q : ℤ)) (r := (t : ℤ) - d)).2
      ⟨by rw [mul_neg, hpq']; ring, by omega, by omega⟩
    exact key.1

theorem kap0_pair {k : ℕ} (hk : 1 ≤ k) : F6A.kap0 k = (kap0P k : ℤ) - kap0N k := by
  have h := ediv_pair (pp_pos hk) (3 * F6A.hh k) (F6A.v0 k)
  unfold F6A.kap0 kap0P kap0N
  push_cast at h
  exact h

theorem kap2_nat (k : ℕ) : F6A.kap2 k = (kap2N k : ℤ) := by
  unfold F6A.kap2 kap2N
  rw [Int.natCast_div]
  push_cast
  rfl

theorem bet_eq (k : ℕ) : F6A.bet k = F6A.mm k * (F6A.mm k - 1) / 2 := by
  unfold F6A.bet
  exact Nat.choose_two_right _

theorem aa_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.aa k = (4 * F6A.pp k + 45) / 90
      + (kap0P k % 3 + 3 - (kap0N k + (4 * F6A.pp k + 45) / 90) % 3) % 3 * (1 - k % 2) := by
  unfold F6A.aa
  dsimp only
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · rw [if_pos h, h, Nat.sub_zero, Nat.mul_one]
    congr 1
    have e := emodN_eq (p := 3) (by norm_num) (kap0P k) (kap0N k + (4 * F6A.pp k + 45) / 90)
    unfold emodN at e
    rw [e, kap0_pair hk]
    congr 2
    push_cast
    ring
  · rw [if_neg (by omega), h]
    simp

theorem cc_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.cc k = (7 * F6A.pp k + 45) / 90
      + (1 + 3 - (F6A.ss k + kap2N k + (7 * F6A.pp k + 45) / 90) % 3) % 3 * (1 - k % 2) := by
  unfold F6A.cc
  dsimp only
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · rw [if_pos h, h, Nat.sub_zero, Nat.mul_one]
    congr 1
    have e := emodN_eq (p := 3) (by norm_num) 1 (F6A.ss k + kap2N k + (7 * F6A.pp k + 45) / 90)
    unfold emodN at e
    rw [show 1 % 3 = 1 from rfl] at e
    rw [e, kap2_nat k]
    congr 2
    push_cast
    ring
  · rw [if_neg (by omega), h]
    simp

/-! ### CSTAR -/

/-- the upward scan stops exactly at `cstar k` -/
theorem cstar_scan (k : ℕ) : (∀ c < F6A.cstar k, flagV k c ≠ 0) ∧ flagV k (F6A.cstar k) = 0 := by
  have hX := F6A.z_cstar_pow k
  have hb : F6A.cstar k ≤ 2 ^ k := Nat.findGreatest_le _
  refine ⟨fun c hc => ?_, ?_⟩
  · unfold flagV
    have h5 : (c + 1) ^ 5 ≤ F6A.cstar k ^ 5 := Nat.pow_le_pow_left (by omega) 5
    apply Nat.mul_ne_zero <;> omega
  · unfold flagV
    by_cases h : F6A.cstar k + 1 ≤ 2 ^ k
    · have hn : ¬ (F6A.cstar k + 1) ^ 5 ≤ 2 ^ (k * F6A.tnum k) :=
        Nat.findGreatest_is_greatest (P := fun c => c ^ 5 ≤ 2 ^ (k * F6A.tnum k)) (n := 2 ^ k)
          (Nat.lt_succ_self _) h
      rw [Nat.mul_eq_zero]
      left
      omega
    · rw [Nat.mul_eq_zero]
      right
      omega

/-! ### the Horner terms -/

theorem TT0_eq {k : ℕ} (hk : 1 ≤ k) :
    F6A.TT k 0 = thirdN (F6A.pp k) (F6A.aa k + kap0N k) (kap0P k + 3 * (F6A.hh k * F6A.hh k)) := by
  rw [thirdN_eq (pp_pos hk) (pp_mod3_le k)]
  unfold F6A.TT
  rw [if_pos rfl, kap0_pair hk]
  congr 1
  push_cast
  ring

theorem TTmid_eq {k ι : ℕ} (hk : 1 ≤ k) (h1 : 1 ≤ ι) (h2 : ι < F6A.ss k) :
    F6A.TT k ι = thirdN (F6A.pp k) 0 (N1 k + (ι - 1) * (3 * F6A.DD k ^ 2)) := by
  rw [thirdN_eq (pp_pos hk) (pp_mod3_le k)]
  unfold F6A.TT N1
  rw [if_neg (by omega), if_pos h2]
  congr 1
  push_cast [Nat.cast_sub h1]
  ring

theorem TTlast_eq {k : ℕ} (hk : 1 ≤ k) (hs : 1 ≤ F6A.ss k) :
    F6A.TT k (F6A.ss k) = thirdN (F6A.pp k) (1 + 3 * (F6A.zz k * F6A.zz k))
      (F6A.ss k + kap2N k + F6A.mm k * F6A.v2 k + F6A.bet k + F6A.cc k) := by
  rw [thirdN_eq (pp_pos hk) (pp_mod3_le k)]
  unfold F6A.TT
  rw [if_neg (by omega), if_neg (lt_irrefl _), kap2_nat k]
  congr 1
  push_cast
  ring

theorem hsum_zero (k : ℕ) : hsum k 0 = F6A.hh k + F6A.pp k * F6A.TT k 0 := by
  simp [hsum, F6A.HH]

theorem hsum_succ (k j : ℕ) :
    hsum k (j + 1) = hsum k j * 2 ^ (k * F6A.mm k) + (F6A.HH k (j + 1) + F6A.pp k * F6A.TT k (j + 1)) := by
  unfold hsum
  rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, Nat.mul_one, Finset.sum_mul]
  congr 1
  apply Finset.sum_congr rfl
  intro ι hι
  rw [Finset.mem_range] at hι
  rw [show j + 1 - ι = (j - ι) + 1 by omega, pow_succ, Nat.mul_assoc]

/-- the root in the form the program computes -/
theorem root_eq_hsum {k : ℕ} (hs : 1 ≤ F6A.ss k) :
    F6A.root k = F6A.cstar k * F6A.pp k ^ 2 * 2 ^ (k * (F6A.LL k - 3)) + (2 ^ (k * F6A.EE k) - 1) / F6A.pp k
      + hsum k (F6A.ss k) := by
  unfold F6A.root hsum
  congr 1
  apply Finset.sum_congr rfl
  intro ι _
  congr 1
  rw [← pow_mul]
  congr 1
  unfold F6A.EE
  rw [← Nat.sub_mul]
  ring

/-! ### sizes (for the accumulators) -/

/-- a Horner coefficient is below `b²` -/
theorem coef_lt {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (ι : ℕ) :
    F6A.HH k ι + F6A.pp k * F6A.TT k ι < 2 ^ (2 * k) := by
  have hS := F6A.side_of_ge hk h4
  obtain ⟨h1, -, h3, h4', h5⟩ := F6A.coef_range hS
  have hH : F6A.HH k ι < F6A.pp k := by
    unfold F6A.HH
    split_ifs <;> assumption
  have hT := h5 ι
  have hb : 2 ^ (2 * k) = (F6A.pp k + 1) ^ 2 := by rw [F6A.pp_succ, ← pow_mul, mul_comm]
  rw [hb]
  generalize F6A.pp k = p at hH hT ⊢
  generalize F6A.HH k ι = H at hH ⊢
  generalize F6A.TT k ι = T at hT ⊢
  have : p * (T + 1) ≤ p * p := Nat.mul_le_mul_left _ hT
  nlinarith

theorem hsum_lt {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (j : ℕ) :
    hsum k j < 2 ^ (k * (F6A.mm k * j + 2)) := by
  have hS := F6A.side_of_ge hk h4
  have hm := (F6A.m_dvd hS).2
  have hB : 2 ^ (2 * k) ≤ 2 ^ (k * F6A.mm k) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
  induction j with
  | zero =>
    have h0 := coef_lt hk h4 0
    simp only [F6A.HH] at h0
    rw [hsum_zero, show k * (F6A.mm k * 0 + 2) = 2 * k by ring]
    exact h0
  | succ j ih =>
    rw [hsum_succ]
    have hc := coef_lt hk h4 (j + 1)
    have he : 2 ^ (k * (F6A.mm k * (j + 1) + 2))
        = 2 ^ (k * (F6A.mm k * j + 2)) * 2 ^ (k * F6A.mm k) := by
      rw [← pow_add]; ring_nf
    rw [he]
    generalize hsum k j = h at ih ⊢
    generalize 2 ^ (k * (F6A.mm k * j + 2)) = X at ih ⊢
    generalize 2 ^ (k * F6A.mm k) = B at hB ⊢
    generalize 2 ^ (2 * k) = A at hB hc
    generalize F6A.HH k (j + 1) + F6A.pp k * F6A.TT k (j + 1) = c at hc ⊢
    have : (h + 1) * B ≤ X * B := Nat.mul_le_mul_right _ ih
    nlinarith

/-- everything the accumulators hold fits in the unit: `m (s - 1) + 2 ≤ E + 2 < 2^k`, `m < 2^k`, `L < 2^k` -/
theorem size_facts {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    F6A.mm k < 2 ^ k ∧ F6A.LL k < 2 ^ k ∧ F6A.EE k + 3 ≤ F6A.LL k ∧ 2 ≤ F6A.ss k ∧ 2 ≤ F6A.mm k
      ∧ N1 k + F6A.ss k * (3 * F6A.DD k ^ 2) < 2 ^ (4 * k) := by
  have hS := F6A.side_of_ge hk h4
  have hp := F6A.pp_succ k
  obtain ⟨hh1, -, -, hD, -⟩ := F6A.coef_range hS
  have hm40 := (F6A.m_dvd hS).2
  have hvm := hS.vm
  have hoE := hS.oE
  have hs2 := hS.s2
  have h2k : 2 ≤ 2 ^ k := Nat.one_lt_two_pow (n := k) (by omega)
  have hL : F6A.LL k < 2 ^ k := by unfold F6A.LL; omega
  have hE : F6A.ss k ≤ F6A.EE k := by
    unfold F6A.EE
    exact Nat.le_mul_of_pos_right _ (by omega)
  refine ⟨by omega, hL, hoE, hs2, by omega, ?_⟩
  have hb4 : 2 ^ (4 * k) = (F6A.pp k + 1) ^ 4 := by rw [hp, ← pow_mul, mul_comm]
  rw [hb4]
  have hbet : F6A.bet k ≤ F6A.mm k * F6A.mm k := by
    rw [bet_eq]
    exact (Nat.div_le_self _ _).trans (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  have hJ : F6A.JJ k ≤ 2 := by
    unfold F6A.JJ
    split_ifs <;> omega
  have hsp : F6A.ss k ≤ F6A.pp k := by omega
  have hmp : F6A.mm k ≤ F6A.pp k := by omega
  have hvp : F6A.v0 k ≤ F6A.pp k := by omega
  have hp1 : 1 ≤ F6A.pp k := by omega
  unfold N1
  generalize F6A.pp k = p at *
  generalize F6A.ss k = s at *
  generalize F6A.mm k = m at *
  generalize F6A.v0 k = v at *
  generalize F6A.bet k = β at *
  generalize F6A.JJ k = J at *
  generalize F6A.hh k = h at *
  generalize F6A.DD k = D at *
  have e1 : m * v ≤ p * p := Nat.mul_le_mul hmp hvp
  have e2 : β ≤ p * p := hbet.trans (Nat.mul_le_mul hmp hmp)
  have e3 : 6 * h * D ≤ 6 * p * p := by
    rw [Nat.mul_assoc, Nat.mul_assoc]; exact Nat.mul_le_mul_left _ (Nat.mul_le_mul hh1.le hD.le)
  have e4 : s * (3 * D ^ 2) ≤ p * (3 * p ^ 2) :=
    Nat.mul_le_mul hsp (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hD.le 2))
  nlinarith

end F6R

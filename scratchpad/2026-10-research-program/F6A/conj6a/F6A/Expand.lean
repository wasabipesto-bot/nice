import F6A.Arith
import F6A.Params

/-!
# F6A.Expand: the digits of `n²`, `n³` on the used positions
(BLUEPRINT-F6A §4; PROOF-v1 §3, Lemmas 3.1, 3.2, 4.1, with windows 12 and 8 and no margin analysis).
-/

namespace F6A

open Finset Polynomial

/-- the coefficients `A_ι` as natural numbers -/
def AN (k ι : ℕ) : ℕ :=
  (if ι = 0 then 1 else 0) + pp k * HH k ι + pp k ^ 2 * TT k ι - (if ι = ss k then 1 else 0)

/-- the grid part of `p · n`: `G = Σ_{ι ≤ s} A_ι b^((s - ι) m)` -/
def GG (k : ℕ) : ℕ := ∑ ι ∈ range (ss k + 1), AN k ι * 2 ^ (k * ((ss k - ι) * mm k))

/-- the grid polynomial `A(X) = Σ A_ι X^ι` over `ℤ` -/
noncomputable def Apoly (k : ℕ) : ℤ[X] :=
  polyOf (ss k) (Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)))

/-! ### Leg X: auxiliary facts on the coefficients -/

theorem ex_pp_ge {k : ℕ} (h : Side k) : 4095 ≤ pp k := by
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  omega

theorem ex_HH_lt {k : ℕ} (h : Side k) (ι : ℕ) : HH k ι < pp k := by
  have hc := coef_range h
  unfold HH
  split_ifs <;> omega

theorem ex_AN_int {k : ℕ} (h : Side k) {ι : ℕ} (_hι : ι ≤ ss k) :
    (AN k ι : ℤ) = (if ι = 0 then 1 else 0) - (if ι = ss k then 1 else 0)
      + (pp k : ℤ) * (HH k ι : ℤ) + (pp k : ℤ) ^ 2 * (TT k ι : ℤ) := by
  have hp := ex_pp_ge h
  have hs := h.s2
  have hz := (coef_range h).2.1
  unfold AN
  by_cases hs' : ι = ss k
  · have h0 : ¬ ι = 0 := by omega
    have hH : HH k ι = zz k := by
      unfold HH
      rw [if_neg h0, if_neg (by omega)]
    have hpos : 1 ≤ pp k * HH k ι := by rw [hH]; nlinarith
    rw [if_neg h0, if_pos hs', if_neg h0, if_pos hs', Nat.cast_sub (by omega)]
    push_cast
    ring
  · rw [if_neg hs', if_neg hs', Nat.sub_zero]
    push_cast
    ring

theorem AN_cast {k : ℕ} (h : Side k) {ι : ℕ} (hι : ι ≤ ss k) :
    (AN k ι : ℤ) = Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)) ι
      ∧ AN k ι < pp k ^ 3 := by
  have hp := ex_pp_ge h
  have hc := coef_range h
  have hs := h.s2
  refine ⟨?_, ?_⟩
  · rw [ex_AN_int h hι]
    unfold Ac Hc HH
    dsimp only
    split_ifs <;> omega
  · have hH := ex_HH_lt h ι
    have hT := hc.2.2.2.2 ι
    have h1 : pp k * (HH k ι + 1) ≤ pp k * pp k := Nat.mul_le_mul_left _ hH
    have h2 : pp k ^ 2 * (TT k ι + 1) ≤ pp k ^ 2 * pp k := Nat.mul_le_mul_left _ hT
    have e1 : pp k ^ 2 = pp k * pp k := sq _
    have e2 : pp k ^ 3 = pp k ^ 2 * pp k := pow_succ _ _
    have hle : AN k ι ≤ (if ι = 0 then 1 else 0) + pp k * HH k ι + pp k ^ 2 * TT k ι := Nat.sub_le _ _
    have hi : (if ι = 0 then 1 else 0 : ℕ) ≤ 1 := by split_ifs <;> omega
    rw [mul_add, mul_one] at h1 h2
    generalize (if ι = 0 then 1 else 0 : ℕ) = u at hle hi
    omega

/-- `G = b^E - 1 + p Σ (H_ι + p T_ι) b^(E - ι m)` over `ℤ` -/
theorem ex_GG_int {k : ℕ} (h : Side k) :
    (GG k : ℤ) = (2 : ℤ) ^ (k * EE k) - 1
      + (pp k : ℤ) * ∑ ι ∈ range (ss k + 1),
          ((HH k ι : ℤ) + (pp k : ℤ) * (TT k ι : ℤ)) * (2 : ℤ) ^ (k * (EE k - ι * mm k)) := by
  have hs := h.s2
  have hs0 : ss k ≠ 0 := by omega
  unfold GG
  push_cast
  have e : ∀ ι ∈ range (ss k + 1), (AN k ι : ℤ) * (2 : ℤ) ^ (k * ((ss k - ι) * mm k))
      = ((if ι = 0 then (2 : ℤ) ^ (k * EE k) else 0) - (if ι = ss k then 1 else 0))
        + (pp k : ℤ) * (((HH k ι : ℤ) + (pp k : ℤ) * (TT k ι : ℤ))
            * (2 : ℤ) ^ (k * (EE k - ι * mm k))) := by
    intro ι hι
    rw [Finset.mem_range] at hι
    have hexp : (ss k - ι) * mm k = EE k - ι * mm k := by unfold EE; exact Nat.sub_mul _ _ _
    rw [ex_AN_int h (by omega), hexp]
    by_cases h0 : ι = 0
    · subst h0
      simp [hs0.symm]
      ring
    · by_cases hs' : ι = ss k
      · have hE : EE k - ι * mm k = 0 := by unfold EE; rw [hs']; simp
        rw [hE, if_neg h0, if_neg h0, if_pos hs']
        ring
      · rw [if_neg h0, if_neg h0, if_neg hs']
        ring
  rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.sum_ite_eq', ← Finset.mul_sum]
  simp

/-- `p n = c* p³ b^(L-3) + G` (PROOF §2, first display) -/
theorem p_root {k : ℕ} (h : Side k) :
    pp k * root k = cstar k * pp k ^ 3 * 2 ^ (k * (LL k - 3)) + GG k := by
  have hp := ex_pp_ge h
  have hdvd : pp k ∣ 2 ^ (k * EE k) - 1 := by
    have h1 := Nat.sub_one_dvd_pow_sub_one (2 ^ k) (EE k)
    rw [← pow_mul] at h1
    exact h1
  obtain ⟨q, hq⟩ := hdvd
  have hdiv : (2 ^ (k * EE k) - 1) / pp k = q := by
    rw [hq]
    exact Nat.mul_div_cancel_left q (by omega)
  have hE1 : 1 ≤ 2 ^ (k * EE k) := Nat.one_le_two_pow
  have hqZ : (pp k : ℤ) * q = (2 : ℤ) ^ (k * EE k) - 1 := by
    have h1 := congrArg (fun x : ℕ => (x : ℤ)) hq
    simp only [Nat.cast_sub hE1, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one] at h1
    linarith
  unfold root
  rw [hdiv]
  apply Nat.cast_injective (R := ℤ)
  push_cast
  rw [ex_GG_int h, ← hqZ]
  ring

/-- reversed evaluation of a power -/
theorem ex_rev_pow (f : ℤ[X]) {s : ℕ} (hf : f.natDegree ≤ s) (B : ℤ) (e : ℕ) :
    ∑ ν ∈ range (e * s + 1), (f ^ e).coeff ν * B ^ (e * s - ν)
      = (∑ ν ∈ range (s + 1), f.coeff ν * B ^ (s - ν)) ^ e := by
  induction e with
  | zero => simp
  | succ e ih =>
    have hd : (f ^ e).natDegree ≤ e * s :=
      le_trans Polynomial.natDegree_pow_le (Nat.mul_le_mul_left _ hf)
    rw [pow_succ f e, pow_succ (∑ ν ∈ range (s + 1), f.coeff ν * B ^ (s - ν)) e, ← ih, add_one_mul]
    exact rev_mul (f ^ e) f hd hf B

theorem ex_coeff_nonneg {k : ℕ} (h : Side k) (ν : ℕ) : 0 ≤ (Apoly k).coeff ν := by
  unfold Apoly
  rw [coeff_polyOf]
  split_ifs with hν
  · rw [← (AN_cast h hν).1]
    positivity
  · exact le_refl _

theorem ex_pow_coeff_nonneg (f : ℤ[X]) (hf : ∀ ν, 0 ≤ f.coeff ν) (e ν : ℕ) : 0 ≤ (f ^ e).coeff ν := by
  induction e generalizing ν with
  | zero =>
    rw [pow_zero, Polynomial.coeff_one]
    split_ifs <;> norm_num
  | succ e ih =>
    rw [pow_succ, Polynomial.coeff_mul]
    exact Finset.sum_nonneg (fun x _ => mul_nonneg (ih _) (hf _))

theorem ex_Apoly_eval {k : ℕ} (h : Side k) (B : ℤ) :
    ∑ ν ∈ range (ss k + 1), (Apoly k).coeff ν * B ^ (ss k - ν)
      = ∑ ι ∈ range (ss k + 1), (AN k ι : ℤ) * B ^ (ss k - ι) := by
  apply Finset.sum_congr rfl
  intro ι hι
  rw [Finset.mem_range] at hι
  unfold Apoly
  rw [coeff_polyOf, if_pos (by omega), (AN_cast h (by omega)).1]

/-- `G^e = Σ_ν [A^e]_ν B^(e s - ν)`, with nonnegative coefficients summing to `(Σ A_ι)^e ≤ ((s+1) p³)^e` -/
theorem GG_pow {k : ℕ} (h : Side k) (e : ℕ) :
    ((GG k : ℤ) ^ e = ∑ ν ∈ range (e * ss k + 1),
        (Apoly k ^ e).coeff ν * ((2 : ℤ) ^ (k * mm k)) ^ (e * ss k - ν))
      ∧ (∀ ν, 0 ≤ (Apoly k ^ e).coeff ν)
      ∧ ∑ ν ∈ range (e * ss k + 1), (Apoly k ^ e).coeff ν ≤ (((ss k + 1) * pp k ^ 3 : ℕ) : ℤ) ^ e := by
  have hdeg : (Apoly k).natDegree ≤ ss k := natDegree_polyOf _ _
  have hGG : (GG k : ℤ)
      = ∑ ν ∈ range (ss k + 1), (Apoly k).coeff ν * ((2 : ℤ) ^ (k * mm k)) ^ (ss k - ν) := by
    rw [ex_Apoly_eval h]
    unfold GG
    push_cast
    apply Finset.sum_congr rfl
    intro ι _
    rw [← pow_mul, show k * mm k * (ss k - ι) = k * ((ss k - ι) * mm k) by ring]
  refine ⟨?_, ex_pow_coeff_nonneg _ (ex_coeff_nonneg h) e, ?_⟩
  · rw [hGG, ex_rev_pow _ hdeg]
  · have h1 := ex_rev_pow (Apoly k) hdeg 1 e
    simp only [one_pow, mul_one] at h1
    have h2 := ex_Apoly_eval h 1
    simp only [one_pow, mul_one] at h2
    rw [h1, h2]
    have h3 : ∑ ι ∈ range (ss k + 1), AN k ι ≤ (ss k + 1) * pp k ^ 3 := by
      calc ∑ ι ∈ range (ss k + 1), AN k ι ≤ ∑ ι ∈ range (ss k + 1), pp k ^ 3 :=
            Finset.sum_le_sum (fun ι hι => (AN_cast h (by rw [Finset.mem_range] at hι; omega)).2.le)
        _ = (ss k + 1) * pp k ^ 3 := by simp
    have h4 : (∑ ι ∈ range (ss k + 1), (AN k ι : ℤ)) ≤ (((ss k + 1) * pp k ^ 3 : ℕ) : ℤ) := by
      exact_mod_cast h3
    have h5 : 0 ≤ ∑ ι ∈ range (ss k + 1), (AN k ι : ℤ) := by positivity
    exact pow_le_pow_left₀ h5 h4 e

/-! ### Leg X: the splits -/

/-- the coefficients of `A^e` as natural numbers -/
noncomputable def ex_cN (k e ν : ℕ) : ℕ := ((Apoly k ^ e).coeff ν).toNat

theorem ex_cN_cast {k : ℕ} (h : Side k) (e ν : ℕ) : (ex_cN k e ν : ℤ) = (Apoly k ^ e).coeff ν :=
  Int.toNat_of_nonneg ((GG_pow h e).2.1 ν)

theorem ex_GG_pow_nat {k : ℕ} (h : Side k) (e : ℕ) :
    GG k ^ e = ∑ ν ∈ range (e * ss k + 1), ex_cN k e ν * (2 ^ k) ^ ((e * ss k - ν) * mm k)
      ∧ ∑ ν ∈ range (e * ss k + 1), ex_cN k e ν ≤ ((ss k + 1) * pp k ^ 3) ^ e := by
  obtain ⟨h1, -, h3⟩ := GG_pow h e
  constructor
  · apply Nat.cast_injective (R := ℤ)
    push_cast
    rw [h1]
    apply Finset.sum_congr rfl
    intro ν _
    rw [ex_cN_cast h, ← pow_mul, ← pow_mul,
      show k * mm k * (e * ss k - ν) = k * ((e * ss k - ν) * mm k) by ring]
  · have h3' := h3
    push_cast at h3'
    have : ((∑ ν ∈ range (e * ss k + 1), ex_cN k e ν : ℕ) : ℤ) ≤ (((ss k + 1) * pp k ^ 3) ^ e : ℕ) := by
      push_cast
      simp only [ex_cN_cast h]
      exact h3'
    exact_mod_cast this

/-- the part of a sum on the block grid: above the position it is `b^Y` times the prefix sum -/
theorem ex_split_grid {b m r w N t : ℕ} (hb : 2 ≤ b) (c : ℕ → ℕ) (ht : t < N) (hrm : r + w < m) :
    ∃ R : ℕ, ∑ ν ∈ range (N + 1), c ν * b ^ ((N - ν) * m)
        = b ^ ((N - t) * m - r) * ∑ ν ∈ range (t + 1), c ν * b ^ (r + (t - ν) * m) + R
      ∧ R * b ^ (w + 1) ≤ b ^ ((N - t) * m - r) * ∑ ν ∈ range (N + 1), c ν := by
  have hmN : m ≤ (N - t) * m := Nat.le_mul_of_pos_left _ (by omega)
  have hM : r ≤ (N - t) * m := by omega
  have hg : (r + 0) % m + w < m := by rw [Nat.add_zero, Nat.mod_eq_of_lt (by omega)]; exact hrm
  obtain ⟨R, hR1, hR2⟩ := split_sum hb (N + 1) c (fun ν => (N - ν) * m) ((N - t) * m - r) w
    (fun ν _ => by simpa using window (N - t) 0 hg hM (N - ν))
  refine ⟨R, ?_, hR2⟩
  have hfilt : (range (N + 1)).filter (fun ν => (N - t) * m - r ≤ (N - ν) * m) = range (t + 1) := by
    ext ν
    simp only [Finset.mem_filter, Finset.mem_range]
    constructor
    · rintro ⟨h1, h2⟩
      by_contra hc
      have h3 : (N - ν + 1) * m ≤ (N - t) * m := Nat.mul_le_mul_right _ (by omega)
      rw [add_mul, one_mul] at h3
      omega
    · intro h1
      have h3 : (N - t) * m ≤ (N - ν) * m := Nat.mul_le_mul_right _ (by omega)
      omega
  have hsum : ∑ ν ∈ (range (N + 1)).filter (fun ν => (N - t) * m - r ≤ (N - ν) * m),
      c ν * b ^ ((N - ν) * m - ((N - t) * m - r)) = ∑ ν ∈ range (t + 1), c ν * b ^ (r + (t - ν) * m) := by
    rw [hfilt]
    apply Finset.sum_congr rfl
    intro ν hν
    rw [Finset.mem_range] at hν
    have e : N - ν = (N - t) + (t - ν) := by omega
    have e2 : (N - ν) * m - ((N - t) * m - r) = r + (t - ν) * m := by rw [e, add_mul]; omega
    rw [e2]
  rw [hR1, hsum]

/-- a part whose coefficients are all divisible by `d`: its part above the position is divisible by `d` -/
theorem ex_split_high {b m r w M π0 n d : ℕ} (hb : 2 ≤ b) (c π j : ℕ → ℕ)
    (hπ : ∀ ν < n, π ν = π0 + j ν * m) (hg : (r + π0) % m + w < m) (hM : r ≤ M * m)
    (hd : ∀ ν, d ∣ c ν) :
    ∃ Zp R : ℕ, ∑ ν ∈ range n, c ν * b ^ π ν = b ^ (M * m - r) * Zp + R
      ∧ R * b ^ (w + 1) ≤ b ^ (M * m - r) * ∑ ν ∈ range n, c ν ∧ d ∣ Zp := by
  obtain ⟨R, hR1, hR2⟩ := split_sum hb n c π (M * m - r) w
    (fun ν hν => by rw [hπ ν hν]; exact window M π0 hg hM (j ν))
  exact ⟨_, R, hR1, hR2, Finset.dvd_sum (fun ν _ => Dvd.dvd.mul_right (hd ν) _)⟩

/-- **the split of `(p n)³` at a used position** (PROOF Lemma 3.2, first half): `Y = (3s - t) m - r` is the
position above the digit; the part above is `≡ b^r W_t (mod p³)`, the part below is `< b^(Y-1)` -/
theorem cube_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 3 = Z * 2 ^ (k * ((3 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((3 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 3] := by
  have hp := ex_pp_ge h
  have hsucc := pp_succ k
  have hb : 2 ≤ 2 ^ k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  obtain ⟨hw0, hw1, hw2⟩ : r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k
      ∧ (r + rho2 k) % mm k + 12 < mm k := by
    unfold rowsC at hr
    rw [Finset.mem_filter] at hr
    exact hr.2
  have hg1 : (r + oo k) % mm k + 12 < mm k := by
    have e : (r + oo k) % mm k = (r + rho1 k) % mm k := by unfold rho1; rw [Nat.add_mod_mod]
    rw [e]; exact hw1
  have hg2 : (r + 2 * oo k) % mm k + 12 < mm k := by
    have e : (r + 2 * oo k) % mm k = (r + rho2 k) % mm k := by unfold rho2; rw [Nat.add_mod_mod]
    rw [e]; exact hw2
  have hMm : mm k ≤ (3 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
  have hM : r ≤ (3 * ss k - t) * mm k := by omega
  obtain ⟨P0, hP0⟩ : ∃ P0, P0 = ss k * mm k + oo k := ⟨_, rfl⟩
  have hLP : LL k - 3 = P0 := by
    have := h.oE
    rw [hP0]
    unfold oo EE at *
    omega
  have hYP : (3 * ss k - t) * mm k - r ≤ 3 * P0 := by
    have : (3 * ss k - t) * mm k ≤ 3 * (ss k * mm k) := by
      rw [← mul_assoc]; exact Nat.mul_le_mul_right _ (by omega)
    omega
  obtain ⟨K, hK⟩ : ∃ K, K = cstar k * pp k ^ 3 := ⟨_, rfl⟩
  have hroot : pp k * root k = K * (2 ^ k) ^ P0 + GG k := by
    rw [p_root h, pow_mul, hLP, hK]
  obtain ⟨hG3, hS3⟩ := ex_GG_pow_nat h 3
  obtain ⟨hG2, hS2⟩ := ex_GG_pow_nat h 2
  obtain ⟨hG1, hS1⟩ := ex_GG_pow_nat h 1
  rw [pow_one] at hG1 hS1
  -- the four parts of `(K b^P0 + G)³`
  have hT2 : 3 * K * (2 ^ k) ^ P0 * GG k ^ 2 = ∑ ν ∈ range (2 * ss k + 1),
      3 * K * ex_cN k 2 ν * (2 ^ k) ^ (P0 + (2 * ss k - ν) * mm k) := by
    rw [hG2, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν _
    rw [pow_add]
    ring
  have hT3 : 3 * K ^ 2 * (2 ^ k) ^ (2 * P0) * GG k = ∑ ν ∈ range (1 * ss k + 1),
      3 * K ^ 2 * ex_cN k 1 ν * (2 ^ k) ^ (2 * P0 + (1 * ss k - ν) * mm k) := by
    rw [hG1, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν _
    rw [pow_add]
    ring
  obtain ⟨R1, hR1e, hR1b⟩ := ex_split_grid (w := 12) hb (ex_cN k 3) ht hw0
  obtain ⟨Z2, R2, hR2e, hR2b, hZ2⟩ := ex_split_high (m := mm k) (r := r) (w := 12)
    (M := 3 * ss k - t) (π0 := oo k) (n := 2 * ss k + 1) (d := pp k ^ 3) hb
    (fun ν => 3 * K * ex_cN k 2 ν) (fun ν => P0 + (2 * ss k - ν) * mm k)
    (fun ν => ss k + (2 * ss k - ν)) (fun ν _ => by rw [hP0]; ring) hg1 hM
    (fun ν => ⟨3 * cstar k * ex_cN k 2 ν, by rw [hK]; ring⟩)
  obtain ⟨Z3, R3, hR3e, hR3b, hZ3⟩ := ex_split_high (m := mm k) (r := r) (w := 12)
    (M := 3 * ss k - t) (π0 := 2 * oo k) (n := 1 * ss k + 1) (d := pp k ^ 3) hb
    (fun ν => 3 * K ^ 2 * ex_cN k 1 ν) (fun ν => 2 * P0 + (1 * ss k - ν) * mm k)
    (fun ν => 2 * ss k + (1 * ss k - ν)) (fun ν _ => by rw [hP0]; ring) hg2 hM
    (fun ν => ⟨3 * cstar k * K * ex_cN k 1 ν, by rw [hK]; ring⟩)
  beta_reduce at hR2e hR2b hR3e hR3b
  -- the grid part is `b^r W_t` exactly
  have hZg : ((∑ ν ∈ range (t + 1), ex_cN k 3 ν * (2 ^ k) ^ (r + (t - ν) * mm k) : ℕ) : ℤ)
      = 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t := by
    unfold pre
    push_cast
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν _
    rw [ex_cN_cast h, ← pow_mul, ← pow_mul,
      show k * (r + (t - ν) * mm k) = k * r + k * mm k * (t - ν) by ring, pow_add]
    ring
  generalize (∑ ν ∈ range (t + 1), ex_cN k 3 ν * (2 ^ k) ^ (r + (t - ν) * mm k)) = Zg at hR1e hZg
  have hpow3 : (2 ^ k) ^ (3 * P0) = (2 ^ k) ^ ((3 * ss k - t) * mm k - r)
      * (2 ^ k) ^ (3 * P0 - ((3 * ss k - t) * mm k - r)) := by
    rw [← pow_add, Nat.add_sub_cancel' hYP]
  refine ⟨Zg + Z2 + Z3 + K ^ 3 * (2 ^ k) ^ (3 * P0 - ((3 * ss k - t) * mm k - r)), R1 + R2 + R3,
    ?_, ?_, ?_⟩
  · rw [hroot, pow_mul]
    have e : (K * (2 ^ k) ^ P0 + GG k) ^ 3 = GG k ^ 3 + 3 * K * (2 ^ k) ^ P0 * GG k ^ 2
        + 3 * K ^ 2 * (2 ^ k) ^ (2 * P0) * GG k + K ^ 3 * (2 ^ k) ^ (3 * P0) := by ring
    rw [e, hT2, hT3, hG3, hR1e, hR2e, hR3e, hpow3]
    ring
  · rw [pow_mul]
    have e2 : ∑ ν ∈ range (2 * ss k + 1), 3 * K * ex_cN k 2 ν
        = 3 * K * ∑ ν ∈ range (2 * ss k + 1), ex_cN k 2 ν := by rw [Finset.mul_sum]
    have e3 : ∑ ν ∈ range (1 * ss k + 1), 3 * K ^ 2 * ex_cN k 1 ν
        = 3 * K ^ 2 * ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν := by rw [Finset.mul_sum]
    rw [e2] at hR2b
    rw [e3] at hR3b
    have hbY : 0 < (2 ^ k) ^ ((3 * ss k - t) * mm k - r) := by positivity
    generalize (2 ^ k) ^ ((3 * ss k - t) * mm k - r) = bY at hR1b hR2b hR3b hbY ⊢
    generalize hS : (ss k + 1) * pp k ^ 3 = S at hS1 hS2 hS3
    have hKS : K + S ≤ 2 ^ k * pp k ^ 3 := by
      rw [hK, ← hS, ← add_mul]
      exact Nat.mul_le_mul_right _ (by have := h.cs; omega)
    have hpb : pp k ^ 3 < (2 ^ k) ^ 3 := Nat.pow_lt_pow_left (by omega) (by norm_num)
    have hX : ∑ ν ∈ range (3 * ss k + 1), ex_cN k 3 ν + 3 * K * ∑ ν ∈ range (2 * ss k + 1), ex_cN k 2 ν
        + 3 * K ^ 2 * ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν < (2 ^ k) ^ 12 := by
      calc _ ≤ S ^ 3 + 3 * K * S ^ 2 + 3 * K ^ 2 * S :=
            add_le_add (add_le_add hS3 (Nat.mul_le_mul_left _ hS2)) (Nat.mul_le_mul_left _ hS1)
        _ ≤ (K + S) ^ 3 := by
            have : (K + S) ^ 3 = S ^ 3 + 3 * K * S ^ 2 + 3 * K ^ 2 * S + K ^ 3 := by ring
            omega
        _ ≤ (2 ^ k * pp k ^ 3) ^ 3 := Nat.pow_le_pow_left hKS 3
        _ = (2 ^ k) ^ 3 * (pp k ^ 3) ^ 3 := by ring
        _ < (2 ^ k) ^ 3 * ((2 ^ k) ^ 3) ^ 3 :=
            Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left hpb (by norm_num)) (by positivity)
        _ = (2 ^ k) ^ 12 := by ring
    generalize ∑ ν ∈ range (3 * ss k + 1), ex_cN k 3 ν = A3 at hR1b hX
    generalize ∑ ν ∈ range (2 * ss k + 1), ex_cN k 2 ν = A2 at hR2b hX
    generalize ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν = A1 at hR3b hX
    have hsum : (R1 + R2 + R3) * 2 ^ k * (2 ^ k) ^ 12 ≤ bY * (A3 + 3 * K * A2 + 3 * K ^ 2 * A1) := by
      calc (R1 + R2 + R3) * 2 ^ k * (2 ^ k) ^ 12
          = R1 * (2 ^ k) ^ (12 + 1) + R2 * (2 ^ k) ^ (12 + 1) + R3 * (2 ^ k) ^ (12 + 1) := by ring
        _ ≤ bY * A3 + bY * (3 * K * A2) + bY * (3 * K ^ 2 * A1) :=
            add_le_add (add_le_add hR1b hR2b) hR3b
        _ = bY * (A3 + 3 * K * A2 + 3 * K ^ 2 * A1) := by ring
    have h1 : bY * (A3 + 3 * K * A2 + 3 * K ^ 2 * A1) < bY * (2 ^ k) ^ 12 :=
      Nat.mul_lt_mul_of_pos_left hX hbY
    exact Nat.lt_of_mul_lt_mul_right (lt_of_le_of_lt hsum h1)
  · have hrest : pp k ^ 3 ∣ Z2 + Z3 + K ^ 3 * (2 ^ k) ^ (3 * P0 - ((3 * ss k - t) * mm k - r)) := by
      refine Nat.dvd_add (Nat.dvd_add hZ2 hZ3) (Dvd.dvd.mul_right ?_ _)
      rw [hK]
      exact ⟨cstar k ^ 3 * pp k ^ 6, by ring⟩
    obtain ⟨q, hq⟩ := hrest
    generalize (2 ^ k) ^ (3 * P0 - ((3 * ss k - t) * mm k - r)) = T at hq ⊢
    rw [Int.modEq_iff_dvd]
    refine ⟨-(q : ℤ), ?_⟩
    have hq' : ((Z2 + Z3 + K ^ 3 * T : ℕ) : ℤ)
        = ((pp k ^ 3 * q : ℕ) : ℤ) := by rw [hq]
    push_cast at hq' ⊢
    linear_combination -hq' - hZg

theorem sq_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 2 = Z * 2 ^ (k * ((2 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((2 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 2] := by
  have hp := ex_pp_ge h
  have hsucc := pp_succ k
  have hb : 2 ≤ 2 ^ k := by omega
  obtain ⟨hrm, hw0, hw1⟩ : r < mm k ∧ r + 8 < mm k ∧ (r + rho1 k) % mm k + 8 < mm k := by
    unfold rowsS at hr
    rw [Finset.mem_filter, Finset.mem_range] at hr
    exact ⟨hr.1, hr.2⟩
  have hg1 : (r + oo k) % mm k + 8 < mm k := by
    have e : (r + oo k) % mm k = (r + rho1 k) % mm k := by unfold rho1; rw [Nat.add_mod_mod]
    rw [e]; exact hw1
  have hMm : mm k ≤ (2 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
  have hM : r ≤ (2 * ss k - t) * mm k := by omega
  obtain ⟨P0, hP0⟩ : ∃ P0, P0 = ss k * mm k + oo k := ⟨_, rfl⟩
  have hLP : LL k - 3 = P0 := by
    have := h.oE
    rw [hP0]
    unfold oo EE at *
    omega
  have hYP : (2 * ss k - t) * mm k - r ≤ 2 * P0 := by
    have : (2 * ss k - t) * mm k ≤ 2 * (ss k * mm k) := by
      rw [← mul_assoc]; exact Nat.mul_le_mul_right _ (by omega)
    omega
  obtain ⟨K, hK⟩ : ∃ K, K = cstar k * pp k ^ 3 := ⟨_, rfl⟩
  have hroot : pp k * root k = K * (2 ^ k) ^ P0 + GG k := by
    rw [p_root h, pow_mul, hLP, hK]
  obtain ⟨hG2, hS2⟩ := ex_GG_pow_nat h 2
  obtain ⟨hG1, hS1⟩ := ex_GG_pow_nat h 1
  rw [pow_one] at hG1 hS1
  -- the three parts of `(K b^P0 + G)²`
  have hT2 : 2 * K * (2 ^ k) ^ P0 * GG k = ∑ ν ∈ range (1 * ss k + 1),
      2 * K * ex_cN k 1 ν * (2 ^ k) ^ (P0 + (1 * ss k - ν) * mm k) := by
    rw [hG1, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν _
    rw [pow_add]
    ring
  obtain ⟨R1, hR1e, hR1b⟩ := ex_split_grid (w := 8) hb (ex_cN k 2) ht hw0
  obtain ⟨Z2, R2, hR2e, hR2b, hZ2⟩ := ex_split_high (m := mm k) (r := r) (w := 8)
    (M := 2 * ss k - t) (π0 := oo k) (n := 1 * ss k + 1) (d := pp k ^ 2) hb
    (fun ν => 2 * K * ex_cN k 1 ν) (fun ν => P0 + (1 * ss k - ν) * mm k)
    (fun ν => ss k + (1 * ss k - ν)) (fun ν _ => by rw [hP0]; ring) hg1 hM
    (fun ν => ⟨2 * cstar k * pp k * ex_cN k 1 ν, by rw [hK]; ring⟩)
  -- the grid part is `b^r W_t` exactly
  have hZg : ((∑ ν ∈ range (t + 1), ex_cN k 2 ν * (2 ^ k) ^ (r + (t - ν) * mm k) : ℕ) : ℤ)
      = 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t := by
    unfold pre
    push_cast
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ν _
    rw [ex_cN_cast h, ← pow_mul, ← pow_mul,
      show k * (r + (t - ν) * mm k) = k * r + k * mm k * (t - ν) by ring, pow_add]
    ring
  generalize (∑ ν ∈ range (t + 1), ex_cN k 2 ν * (2 ^ k) ^ (r + (t - ν) * mm k)) = Zg at hR1e hZg
  have hpow2 : (2 ^ k) ^ (2 * P0) = (2 ^ k) ^ ((2 * ss k - t) * mm k - r)
      * (2 ^ k) ^ (2 * P0 - ((2 * ss k - t) * mm k - r)) := by
    rw [← pow_add, Nat.add_sub_cancel' hYP]
  refine ⟨Zg + Z2 + K ^ 2 * (2 ^ k) ^ (2 * P0 - ((2 * ss k - t) * mm k - r)), R1 + R2, ?_, ?_, ?_⟩
  · rw [hroot, pow_mul]
    have e : (K * (2 ^ k) ^ P0 + GG k) ^ 2 = GG k ^ 2 + 2 * K * (2 ^ k) ^ P0 * GG k
        + K ^ 2 * (2 ^ k) ^ (2 * P0) := by ring
    rw [e, hT2, hG2, hR1e, hR2e, hpow2]
    ring
  · rw [pow_mul]
    have e2 : ∑ ν ∈ range (1 * ss k + 1), 2 * K * ex_cN k 1 ν
        = 2 * K * ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν := by rw [Finset.mul_sum]
    rw [e2] at hR2b
    have hbY : 0 < (2 ^ k) ^ ((2 * ss k - t) * mm k - r) := by positivity
    generalize (2 ^ k) ^ ((2 * ss k - t) * mm k - r) = bY at hR1b hR2b hbY ⊢
    generalize hS : (ss k + 1) * pp k ^ 3 = S at hS1 hS2
    have hKS : K + S ≤ 2 ^ k * pp k ^ 3 := by
      rw [hK, ← hS, ← add_mul]
      exact Nat.mul_le_mul_right _ (by have := h.cs; omega)
    have hpb : pp k ^ 3 < (2 ^ k) ^ 3 := Nat.pow_lt_pow_left (by omega) (by norm_num)
    have hX : ∑ ν ∈ range (2 * ss k + 1), ex_cN k 2 ν
        + 2 * K * ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν < (2 ^ k) ^ 8 := by
      calc _ ≤ S ^ 2 + 2 * K * S := add_le_add hS2 (Nat.mul_le_mul_left _ hS1)
        _ ≤ (K + S) ^ 2 := by
            have : (K + S) ^ 2 = S ^ 2 + 2 * K * S + K ^ 2 := by ring
            omega
        _ ≤ (2 ^ k * pp k ^ 3) ^ 2 := Nat.pow_le_pow_left hKS 2
        _ = (2 ^ k) ^ 2 * (pp k ^ 3) ^ 2 := by ring
        _ < (2 ^ k) ^ 2 * ((2 ^ k) ^ 3) ^ 2 :=
            Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left hpb (by norm_num)) (by positivity)
        _ = (2 ^ k) ^ 8 := by ring
    generalize ∑ ν ∈ range (2 * ss k + 1), ex_cN k 2 ν = A2 at hR1b hX
    generalize ∑ ν ∈ range (1 * ss k + 1), ex_cN k 1 ν = A1 at hR2b hX
    have hsum : (R1 + R2) * 2 ^ k * (2 ^ k) ^ 8 ≤ bY * (A2 + 2 * K * A1) := by
      calc (R1 + R2) * 2 ^ k * (2 ^ k) ^ 8
          = R1 * (2 ^ k) ^ (8 + 1) + R2 * (2 ^ k) ^ (8 + 1) := by ring
        _ ≤ bY * A2 + bY * (2 * K * A1) := add_le_add hR1b hR2b
        _ = bY * (A2 + 2 * K * A1) := by ring
    have h1 : bY * (A2 + 2 * K * A1) < bY * (2 ^ k) ^ 8 :=
      Nat.mul_lt_mul_of_pos_left hX hbY
    exact Nat.lt_of_mul_lt_mul_right (lt_of_le_of_lt hsum h1)
  · have hrest : pp k ^ 2 ∣ Z2 + K ^ 2 * (2 ^ k) ^ (2 * P0 - ((2 * ss k - t) * mm k - r)) := by
      refine Nat.dvd_add hZ2 (Dvd.dvd.mul_right ?_ _)
      rw [hK]
      exact ⟨cstar k ^ 2 * pp k ^ 4, by ring⟩
    obtain ⟨q, hq⟩ := hrest
    generalize (2 ^ k) ^ (2 * P0 - ((2 * ss k - t) * mm k - r)) = T at hq ⊢
    rw [Int.modEq_iff_dvd]
    refine ⟨-(q : ℤ), ?_⟩
    have hq' : ((Z2 + K ^ 2 * T : ℕ) : ℤ) = ((pp k ^ 2 * q : ℕ) : ℤ) := by rw [hq]
    push_cast at hq' ⊢
    linear_combination -hq' - hZg

theorem nd3 {p W u A B : ℤ} (hW : W ≡ u + p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u + p * A + p ^ 2 * B [ZMOD p] := Int.ModEq.of_dvd ⟨p ^ 2, by ring⟩ hW
  have h2 : p ∣ u + p * A + p ^ 2 * B := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u + p * A + p ^ 2 * B) - p * (A + p * B) := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

theorem nd3' {p W u A B : ℤ} (hW : W ≡ u - p * A + p ^ 2 * B [ZMOD p ^ 3]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u - p * A + p ^ 2 * B [ZMOD p] := Int.ModEq.of_dvd ⟨p ^ 2, by ring⟩ hW
  have h2 : p ∣ u - p * A + p ^ 2 * B := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u - p * A + p ^ 2 * B) - p * (-A + p * B) := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

theorem nd2 {p W u A : ℤ} (hW : W ≡ u + p * A [ZMOD p ^ 2]) (hu : ¬ p ∣ u) : ¬ p ∣ W := by
  intro hd
  have h1 : W ≡ u + p * A [ZMOD p] := Int.ModEq.of_dvd ⟨p, by ring⟩ hW
  have h2 : p ∣ u + p * A := (Int.ModEq.dvd_iff h1).1 hd
  apply hu
  have e : u = (u + p * A) - p * A := by ring
  rw [e]
  exact dvd_sub h2 (dvd_mul_right _ _)

/-- the prefixes are prime to `p` (they are `≡ 1` or `≡ -2`, and `p` is odd) -/
theorem pre_unit {k : ℕ} (h : Side k) {t : ℕ} :
    (t < 3 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 3) (2 ^ (k * mm k)) t)
      ∧ (t < 2 * ss k → ¬ (pp k : ℤ) ∣ pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) := by
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp : 4095 ≤ pp k := by omega
  have hpZ : (4095 : ℤ) ≤ (pp k : ℤ) := by exact_mod_cast hp
  have hs2 := h.s2
  have n1 : ¬ (pp k : ℤ) ∣ 1 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) hd
    omega
  have n1' : ¬ (pp k : ℤ) ∣ -1 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) ((dvd_neg).1 hd)
    omega
  have n2 : ¬ (pp k : ℤ) ∣ -2 := by
    intro hd
    have := Int.le_of_dvd (by norm_num) ((dvd_neg).1 hd)
    omega
  have hi : t % ss k < ss k := Nat.mod_lt _ (by omega)
  have hdm := Nat.div_add_mod t (ss k)
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  constructor
  · intro ht
    have hq : t / ss k < 3 := Nat.div_lt_of_lt_mul (by omega)
    obtain ⟨q, hqdef⟩ : ∃ q, q = t / ss k := ⟨_, rfl⟩
    rw [← hqdef] at hdm hq
    interval_cases q
    · rw [Nat.mul_zero, Nat.zero_add] at hdm
      rw [← hdm]
      exact nd3 (cube_prefix0 (rel_of_side h) hs2 hi) n1
    · rw [Nat.mul_one] at hdm
      rw [← hdm]
      exact nd3' (cube_prefix1 (rel_of_side h) hs2 hi) n2
    · have e : t = 2 * ss k + t % ss k := by omega
      rw [e]
      exact nd3 (cube_prefix2 (rel_of_side h) hs2 hi) n1
  · intro ht
    have hq : t / ss k < 2 := Nat.div_lt_of_lt_mul (by omega)
    have hsq := sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB
      (by omega : 1 ≤ ss k) hi
    obtain ⟨q, hqdef⟩ : ∃ q, q = t / ss k := ⟨_, rfl⟩
    rw [← hqdef] at hdm hq
    interval_cases q
    · rw [Nat.mul_zero, Nat.zero_add] at hdm
      rw [← hdm]
      exact nd2 hsq.1 n1
    · rw [Nat.mul_one] at hdm
      rw [← hdm]
      exact nd2 hsq.2 n1'

/-- the digit as the floor of the orbit value (PROOF Lemma 3.2) -/
theorem cube_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) ((3 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
          / pp k ^ 3 := by
  obtain ⟨Z, R, hsplit, hR, hZ⟩ := cube_split h ht hr
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hb : 2 ≤ 2 ^ k := by omega
  have hp1 : 1 ≤ pp k := by omega
  have hr12 : r + 12 < mm k := by
    unfold rowsC at hr
    rw [Finset.mem_filter] at hr
    exact hr.2.1
  obtain ⟨y, hy1, hy2⟩ : ∃ y, (3 * ss k - t) * mm k - r = y + 1 ∧ (3 * ss k - t) * mm k - 1 - r = y := by
    have h1 : mm k ≤ (3 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
    exact ⟨(3 * ss k - t) * mm k - r - 1, by omega, by omega⟩
  rw [hy2]
  rw [hy1] at hsplit hR
  have hQ : 0 < pp k ^ 3 := by positivity
  have hQN : pp k ^ 3 * root k ^ 3 = Z * (2 ^ k) ^ (y + 1) + R := by
    rw [← mul_pow, hsplit, ← pow_mul]
  have hbpos : 0 < (2 ^ k) ^ y := by positivity
  have hRlt : R < (2 ^ k) ^ y := by
    have e : 2 ^ (k * (y + 1)) = (2 ^ k) ^ y * 2 ^ k := by rw [pow_mul, pow_succ]
    rw [e] at hR
    exact Nat.lt_of_mul_lt_mul_right hR
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have h2p : (2 : ℤ) ^ k ≡ 1 [ZMOD (pp k : ℤ)] := by
    rw [← hsZ, Int.modEq_iff_dvd]
    exact ⟨-1, by ring⟩
  have hZp : (Z : ℤ) ≡ pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := by
    have h1 : (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.of_dvd ⟨(pp k : ℤ) ^ 2, by ring⟩ hZ
    have h2 : (2 : ℤ) ^ (k * r) ≡ 1 [ZMOD (pp k : ℤ)] := by
      rw [pow_mul]
      simpa using h2p.pow r
    calc (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := h1
      _ ≡ 1 * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := Int.ModEq.mul_right _ h2
      _ = pre (Apoly k ^ 3) (2 ^ (k * mm k)) t := one_mul _
  have hnd : ¬ pp k ^ 3 ∣ 2 ^ k * Z := by
    intro hd
    have h1 : ((pp k ^ 3 : ℕ) : ℤ) ∣ ((2 ^ k * Z : ℕ) : ℤ) := Int.natCast_dvd_natCast.2 hd
    have h1' : (pp k : ℤ) ^ 3 ∣ (2 : ℤ) ^ k * (Z : ℤ) := by exact_mod_cast h1
    have h2 : (pp k : ℤ) ∣ (2 : ℤ) ^ k * (Z : ℤ) := dvd_trans (dvd_pow_self _ (by norm_num)) h1'
    have h3 : (2 : ℤ) ^ k * (Z : ℤ) ≡ 1 * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.mul h2p hZp
    rw [one_mul] at h3
    exact (pre_unit h).1 ht ((Int.ModEq.dvd_iff h3).1 h2)
  have key := dig_of_approx (b := 2 ^ k) (Q := pp k ^ 3) (N := root k ^ 3) (i := y) (Z := Z) hb hQ hnd
    (by rw [hQN]; omega) (by rw [hQN]; omega)
  rw [key]
  have hZ' : (Z : ℤ) % (pp k : ℤ) ^ 3
      = (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3 := hZ
  have hx : ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
      = Z % pp k ^ 3 := by
    rw [← hZ']
    have e : (Z : ℤ) % (pp k : ℤ) ^ 3 = ((Z % pp k ^ 3 : ℕ) : ℤ) := by push_cast; rfl
    rw [e, Int.toNat_natCast]
  rw [hx]

theorem sq_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) ((2 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
          / pp k ^ 2 := by
  obtain ⟨Z, R, hsplit, hR, hZ⟩ := sq_split h ht hr
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hb : 2 ≤ 2 ^ k := by omega
  have hp1 : 1 ≤ pp k := by omega
  have hr12 : r + 8 < mm k := by
    unfold rowsS at hr
    rw [Finset.mem_filter] at hr
    exact hr.2.1
  obtain ⟨y, hy1, hy2⟩ : ∃ y, (2 * ss k - t) * mm k - r = y + 1 ∧ (2 * ss k - t) * mm k - 1 - r = y := by
    have h1 : mm k ≤ (2 * ss k - t) * mm k := Nat.le_mul_of_pos_left _ (by omega)
    exact ⟨(2 * ss k - t) * mm k - r - 1, by omega, by omega⟩
  rw [hy2]
  rw [hy1] at hsplit hR
  have hQ : 0 < pp k ^ 2 := by positivity
  have hQN : pp k ^ 2 * root k ^ 2 = Z * (2 ^ k) ^ (y + 1) + R := by
    rw [← mul_pow, hsplit, ← pow_mul]
  have hbpos : 0 < (2 ^ k) ^ y := by positivity
  have hRlt : R < (2 ^ k) ^ y := by
    have e : 2 ^ (k * (y + 1)) = (2 ^ k) ^ y * 2 ^ k := by rw [pow_mul, pow_succ]
    rw [e] at hR
    exact Nat.lt_of_mul_lt_mul_right hR
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have h2p : (2 : ℤ) ^ k ≡ 1 [ZMOD (pp k : ℤ)] := by
    rw [← hsZ, Int.modEq_iff_dvd]
    exact ⟨-1, by ring⟩
  have hZp : (Z : ℤ) ≡ pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := by
    have h1 : (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.of_dvd ⟨(pp k : ℤ), by ring⟩ hZ
    have h2 : (2 : ℤ) ^ (k * r) ≡ 1 [ZMOD (pp k : ℤ)] := by
      rw [pow_mul]
      simpa using h2p.pow r
    calc (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := h1
      _ ≡ 1 * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] := Int.ModEq.mul_right _ h2
      _ = pre (Apoly k ^ 2) (2 ^ (k * mm k)) t := one_mul _
  have hnd : ¬ pp k ^ 2 ∣ 2 ^ k * Z := by
    intro hd
    have h1 : ((pp k ^ 2 : ℕ) : ℤ) ∣ ((2 ^ k * Z : ℕ) : ℤ) := Int.natCast_dvd_natCast.2 hd
    have h1' : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ k * (Z : ℤ) := by exact_mod_cast h1
    have h2 : (pp k : ℤ) ∣ (2 : ℤ) ^ k * (Z : ℤ) := dvd_trans (dvd_pow_self _ (by norm_num)) h1'
    have h3 : (2 : ℤ) ^ k * (Z : ℤ) ≡ 1 * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ)] :=
      Int.ModEq.mul h2p hZp
    rw [one_mul] at h3
    exact (pre_unit h).2 ht ((Int.ModEq.dvd_iff h3).1 h2)
  have key := dig_of_approx (b := 2 ^ k) (Q := pp k ^ 2) (N := root k ^ 2) (i := y) (Z := Z) hb hQ hnd
    (by rw [hQN]; omega) (by rw [hQN]; omega)
  rw [key]
  have hZ' : (Z : ℤ) % (pp k : ℤ) ^ 2
      = (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2 := hZ
  have hx : ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
      = Z % pp k ^ 2 := by
    rw [← hZ']
    have e : (Z : ℤ) % (pp k : ℤ) ^ 2 = ((Z % pp k ^ 2 : ℕ) : ℤ) := by push_cast; rfl
    rw [e, Int.toNat_natCast]
  rw [hx]

/-! ## The five digit formulas (PROOF Lemmas 4.1, 4.3 in lifted form) -/

theorem dig_T0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 i r) = fT0 k (i, r) := by
  have hpos : posC k 0 i r = (3 * ss k - i) * mm k - 1 - r := by unfold posC; simp
  have ht : i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) i) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : lT0 k r < pp k ^ 2 := by
    unfold lT0
    have hvm := h.vm
    have h1 : v0 k + r + 1 ≤ pp k := by omega
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW : pre (Apoly k ^ 3) (2 ^ (k * mm k)) i
      ≡ 1 + (pp k : ℤ) * (v0 k : ℤ) + (pp k : ℤ) ^ 2 * ((aa k : ℤ) - 2 * (i : ℤ)) [ZMOD (pp k : ℤ) ^ 3] :=
    cube_prefix0 (rel_of_side h) h.s2 hi
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT0 k r : ℤ) + (pp k : ℤ) ^ 2 * yT0 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) i [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (1 + (pp k : ℤ) * (v0 k : ℤ) + (pp k : ℤ) ^ 2 * ((aa k : ℤ) - 2 * (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW
      _ ≡ (lT0 k r : ℤ) + (pp k : ℤ) ^ 2 * yT0 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * ((aa k : ℤ) - 2 * (i : ℤ)) + ((r.choose 2 : ℕ) : ℤ) * (v0 k : ℤ)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * ((aa k : ℤ) - 2 * (i : ℤ))), ?_⟩
          unfold lT0 yT0
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_T1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 1 i r) = fT1 k (i, r) := by
  have hpos : posC k 1 i r = (3 * ss k - (ss k + i)) * mm k - 1 - r := by unfold posC; simp
  have ht : ss k + i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i)) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hvm := h.vm
  have h1 : v0 k + v2 k + 2 * r + 2 ≤ pp k := by omega
  have hle : pp k * (v0 k + v2 k + 2 * r) + 2 ≤ pp k ^ 2 := by
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsum : lT1 k r + (2 + pp k * (v0 k + v2 k + 2 * r)) = pp k ^ 2 := by unfold lT1; omega
  have hl : lT1 k r < pp k ^ 2 := by omega
  have hlZ : (lT1 k r : ℤ) = (pp k : ℤ) ^ 2 - 2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k + 2 * r) := by
    have := congrArg (Nat.cast : ℕ → ℤ) hsum
    push_cast at this
    linarith
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW := cube_prefix1 (rel_of_side h) h.s2 hi
  rw [← (dd_facts h).1] at hW
  have hW' : pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i)
      ≡ -2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k) + (pp k : ℤ) ^ 2 * (dd k + 1 + (i : ℤ))
        [ZMOD (pp k : ℤ) ^ 3] := hW
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT1 k r : ℤ) + (pp k : ℤ) ^ 2 * yT1 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (ss k + i) [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (-2 - (pp k : ℤ) * ((v0 k : ℤ) + v2 k) + (pp k : ℤ) ^ 2 * (dd k + 1 + (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW'
      _ ≡ (lT1 k r : ℤ) + (pp k : ℤ) ^ 2 * yT1 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (dd k + 1 + (i : ℤ)) - ((r.choose 2 : ℕ) : ℤ) * ((v0 k : ℤ) + v2 k)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * (dd k + 1 + (i : ℤ))), ?_⟩
          rw [hlZ]
          unfold yT1
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_T2 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 i r) = fT2 k (i, r) := by
  have hpos : posC k 2 i r = (3 * ss k - (2 * ss k + i)) * mm k - 1 - r := by unfold posC; simp
  have ht : 2 * ss k + i < 3 * ss k := by omega
  rw [hpos, cube_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := mem_rowsC_lt hr
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp3pos : (0 : ℤ) < (pp k : ℤ) ^ 3 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i)) % (pp k : ℤ) ^ 3 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp3pos)
  have hxlt : X < (pp k : ℤ) ^ 3 := Int.emod_lt_of_pos _ hp3pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 3 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 3 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : lT2 k r < pp k ^ 2 := by
    unfold lT2
    have hvm := h.vm
    have h1 : v2 k + r + 1 ≤ pp k := by omega
    nlinarith [Nat.mul_le_mul_left (pp k) h1]
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2
      [ZMOD (pp k : ℤ) ^ 3] := by
    have h0 := pow_b_mod_cube (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hW : pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i)
      ≡ 1 + (pp k : ℤ) * (v2 k : ℤ) + (pp k : ℤ) ^ 2 * ((cc k : ℤ) + (i : ℤ)) [ZMOD (pp k : ℤ) ^ 3] :=
    cube_prefix2 (rel_of_side h) h.s2 hi
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ (lT2 k r : ℤ) + (pp k : ℤ) ^ 2 * yT2 k i r [ZMOD (pp k : ℤ) ^ 3] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) (2 * ss k + i) [ZMOD (pp k : ℤ) ^ 3] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) ^ 2)
            * (1 + (pp k : ℤ) * (v2 k : ℤ) + (pp k : ℤ) ^ 2 * ((cc k : ℤ) + (i : ℤ)))
            [ZMOD (pp k : ℤ) ^ 3] := Int.ModEq.mul hpow hW
      _ ≡ (lT2 k r : ℤ) + (pp k : ℤ) ^ 2 * yT2 k i r [ZMOD (pp k : ℤ) ^ 3] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * ((cc k : ℤ) + (i : ℤ)) + ((r.choose 2 : ℕ) : ℤ) * (v2 k : ℤ)
            + ((r.choose 2 : ℕ) : ℤ) * (pp k : ℤ) * ((cc k : ℤ) + (i : ℤ))), ?_⟩
          unfold lT2 yT2
          push_cast
          ring
  have hfl := cube_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_S0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 0 i r) = fS0 k (i, r) := by
  have hpos : posS k 0 i r = (2 * ss k - i) * mm k - 1 - r := by unfold posS; simp
  have ht : i < 2 * ss k := by omega
  rw [hpos, sq_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp2pos : (0 : ℤ) < (pp k : ℤ) ^ 2 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) i) % (pp k : ℤ) ^ 2 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp2pos)
  have hxlt : X < (pp k : ℤ) ^ 2 := Int.emod_lt_of_pos _ hp2pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 2 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 2 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : 1 < pp k := by omega
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k [ZMOD (pp k : ℤ) ^ 2] := by
    have h0 := pow_b_mod_sq (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  have hW : pre (Apoly k ^ 2) (2 ^ (k * mm k)) i
      ≡ 1 + (pp k : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))) [ZMOD (pp k : ℤ) ^ 2] :=
    (sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB (by have := h.s2; omega) hi).1
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ ((1 : ℕ) : ℤ) + (pp k : ℤ) * yS0 k i r [ZMOD (pp k : ℤ) ^ 2] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) i [ZMOD (pp k : ℤ) ^ 2] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k)
            * (1 + (pp k : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))))
            [ZMOD (pp k : ℤ) ^ 2] := Int.ModEq.mul hpow hW
      _ ≡ ((1 : ℕ) : ℤ) + (pp k : ℤ) * yS0 k i r [ZMOD (pp k : ℤ) ^ 2] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (2 * (hh k : ℤ) + (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))), ?_⟩
          unfold yS0 st
          push_cast
          ring
  have hfl := sq_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

theorem dig_S1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 1 i r) = fS1 k (i, r) := by
  have hpos : posS k 1 i r = (2 * ss k - (ss k + i)) * mm k - 1 - r := by unfold posS; simp
  have ht : ss k + i < 2 * ss k := by omega
  rw [hpos, sq_raw h ht hr]
  have hsucc := pp_succ k
  have h2k : 4096 ≤ 2 ^ k := by
    calc 4096 = 2 ^ 12 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) h.k12
  have hp2 : 2 ≤ pp k := by omega
  have hrm : r < mm k := by
    unfold rowsS at hr
    rw [Finset.mem_filter, Finset.mem_range] at hr
    exact hr.1
  have hpZ : (0 : ℤ) < (pp k : ℤ) := by exact_mod_cast (by omega : 0 < pp k)
  have hp2pos : (0 : ℤ) < (pp k : ℤ) ^ 2 := by positivity
  set X : ℤ := (2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i)) % (pp k : ℤ) ^ 2 with hX
  have hxnn : 0 ≤ X := Int.emod_nonneg _ (ne_of_gt hp2pos)
  have hxlt : X < (pp k : ℤ) ^ 2 := Int.emod_lt_of_pos _ hp2pos
  have hxcast : ((X.toNat : ℕ) : ℤ) = X := Int.toNat_of_nonneg hxnn
  have hxb : X.toNat < pp k ^ 2 := by
    have : ((X.toNat : ℕ) : ℤ) < ((pp k ^ 2 : ℕ) : ℤ) := by rw [hxcast]; push_cast; exact hxlt
    exact_mod_cast this
  have hl : pp k - 1 < pp k := by omega
  have hsZ : ((pp k : ℤ) + 1) = (2 : ℤ) ^ k := by exact_mod_cast hsucc
  have hpow : ((2 : ℤ) ^ (k * r)) ≡ 1 + (r : ℤ) * pp k [ZMOD (pp k : ℤ) ^ 2] := by
    have h0 := pow_b_mod_sq (pp k) r
    have h1 := (Int.natCast_modEq_iff.2 h0)
    push_cast at h1
    rw [pow_mul, ← hsZ]
    exact h1
  have hB : (pp k : ℤ) ^ 2 ∣ (2 : ℤ) ^ (k * mm k) - (1 + (mm k : ℤ) * (pp k : ℤ)) := by
    obtain ⟨w, hw⟩ := (rel_of_side h).Bm
    exact ⟨(pp k : ℤ) * w + (bet k : ℤ), by linear_combination hw⟩
  have hW : pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i)
      ≡ -1 + (pp k : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
          - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ))) [ZMOD (pp k : ℤ) ^ 2] :=
    (sq_prefix (hh k : ℤ) (zz k : ℤ) (DD k : ℤ) (fun ι => (TT k ι : ℤ)) hB (by have := h.s2; omega) hi).2
  have hs1 : 1 ≤ ss k := by have := h.s2; omega
  have hy10 : (y10 k : ℤ) = 2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ) - 1 := by
    unfold y10 st
    have hge : 1 ≤ 2 * zz k + (ss k - 1) * (mm k + 2 * DD k) + mm k := by omega
    rw [Nat.cast_sub hge]
    push_cast [Nat.cast_sub hs1]
    ring
  have hcong : ((X.toNat : ℕ) : ℤ) ≡ ((pp k - 1 : ℕ) : ℤ) + (pp k : ℤ) * yS1 k i r [ZMOD (pp k : ℤ) ^ 2] := by
    rw [hxcast]
    calc X ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) (ss k + i) [ZMOD (pp k : ℤ) ^ 2] :=
          Int.mod_modEq _ _
      _ ≡ (1 + (r : ℤ) * pp k)
            * (-1 + (pp k : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
                - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))) [ZMOD (pp k : ℤ) ^ 2] := Int.ModEq.mul hpow hW
      _ ≡ ((pp k - 1 : ℕ) : ℤ) + (pp k : ℤ) * yS1 k i r [ZMOD (pp k : ℤ) ^ 2] := by
          rw [Int.modEq_iff_dvd]
          refine ⟨-((r : ℤ) * (2 * (zz k : ℤ) + ((ss k : ℤ) - 1) * ((mm k : ℤ) + 2 * (DD k : ℤ)) + (mm k : ℤ)
            - (i : ℤ) * ((mm k : ℤ) + 2 * (DD k : ℤ)))), ?_⟩
          unfold yS1
          rw [hy10, Nat.cast_sub (by omega : 1 ≤ pp k)]
          unfold st
          push_cast
          ring
  have hfl := sq_floor hp2 hxb hl hcong
  rw [hsucc] at hfl
  exact hfl

end F6A

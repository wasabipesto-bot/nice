import R6Check69
import R6EncSound
import R6LedgerDefs

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part A

The decoding `decode : Row69 → Row`, the rational helpers, N1 (`Row.side`), N2 (`Row.consts`) and the
certificates of `Z₀`.
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-! ## Kernel helpers are identities -/

theorem forceN_eq {α : Type} (n : ℕ) (k : ℕ → α) : forceN n k = k n := by cases n <;> rfl

theorem forceQ_eq {α : Type} (a : NQ) (k : NQ → α) : forceQ a k = k a := by
  unfold forceQ; rw [forceN_eq, forceN_eq]

/-! ## Rationals -/

/-- the value of a numerator–denominator pair -/
def qv (a : NQ) : ℚ := (a.1 : ℚ) / a.2

theorem qadd_snd (a b : NQ) : (qadd a b).2 = a.2 * b.2 := rfl
theorem qmul_snd (a b : NQ) : (qmul a b).2 = a.2 * b.2 := rfl
theorem qsub_snd (a b : NQ) : (qsub a b).2 = a.2 * b.2 := rfl

theorem qv_add {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : qv (qadd a b) = qv a + qv b := by
  unfold qv qadd
  simp only [eA, eM]
  have ha' : (a.2 : ℚ) ≠ 0 := by exact_mod_cast ha.ne'
  have hb' : (b.2 : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  push_cast
  field_simp

theorem qv_mul (a b : NQ) : qv (qmul a b) = qv a * qv b := by
  unfold qv qmul
  simp only [eM]
  push_cast
  rw [div_mul_div_comm]

theorem qv_sub {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : qv (qsub a b) = max 0 (qv a - qv b) := by
  unfold qv qsub
  simp only [eM, eS]
  have ha' : (0 : ℚ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℚ) < b.2 := by exact_mod_cast hb
  have e : (a.1 : ℚ) / a.2 - b.1 / b.2 = ((a.1 : ℚ) * b.2 - b.1 * a.2) / (a.2 * b.2) := by
    field_simp
  rw [e]
  rcases le_total (b.1 * a.2) (a.1 * b.2) with h | h
  · rw [Nat.cast_sub h]
    push_cast
    have : (0 : ℚ) ≤ ((a.1 : ℚ) * b.2 - b.1 * a.2) / (a.2 * b.2) := by
      apply div_nonneg _ (by positivity)
      have : ((b.1 * a.2 : ℕ) : ℚ) ≤ ((a.1 * b.2 : ℕ) : ℚ) := by exact_mod_cast h
      push_cast at this; linarith
    rw [max_eq_right this]
  · rw [Nat.sub_eq_zero_of_le h]
    have : ((a.1 : ℚ) * b.2 - b.1 * a.2) / (a.2 * b.2) ≤ 0 := by
      apply div_nonpos_of_nonpos_of_nonneg _ (by positivity)
      have : ((a.1 * b.2 : ℕ) : ℚ) ≤ ((b.1 * a.2 : ℕ) : ℚ) := by exact_mod_cast h
      push_cast at this; linarith
    rw [max_eq_left this]; simp

theorem qle_iff {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : qle a b = true ↔ qv a ≤ qv b := by
  unfold qle qv
  rw [Nat.ble_eq, eM, eM]
  have ha' : (0 : ℚ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℚ) < b.2 := by exact_mod_cast hb
  rw [div_le_div_iff₀ ha' hb']
  constructor
  · intro h; exact_mod_cast h
  · intro h; exact_mod_cast h

theorem qlt_iff {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : qlt a b = true ↔ qv a < qv b := by
  unfold qlt qv
  rw [Nat.blt_eq, eM, eM]
  have ha' : (0 : ℚ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℚ) < b.2 := by exact_mod_cast hb
  rw [div_lt_div_iff₀ ha' hb']
  constructor
  · intro h; exact_mod_cast h
  · intro h; exact_mod_cast h

theorem qv_nonneg (a : NQ) : 0 ≤ qv a := by unfold qv; positivity

theorem qadd_pos {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : 0 < (qadd a b).2 := Nat.mul_pos ha hb
theorem qmul_pos {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : 0 < (qmul a b).2 := Nat.mul_pos ha hb
theorem qsub_pos {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : 0 < (qsub a b).2 := Nat.mul_pos ha hb

/-- positivity of a denominator built by `qadd`, `qmul`, `qsub` from hypotheses and literals -/
syntax "qpos" : tactic
macro_rules
  | `(tactic| qpos) => `(tactic| first
      | assumption
      | (apply qadd_pos <;> qpos)
      | (apply qmul_pos <;> qpos)
      | (apply qsub_pos <;> qpos)
      | (simp only [M, eM, eP, D, piLoN, piDen]; norm_num)
      | (simp only [eM]; apply Nat.mul_pos <;> qpos)
      | norm_num)

/-! ## Decoding -/

/-- the parameters -/
def decP (r : Row69) : Par :=
  ⟨(r.wn : ℚ) / r.wd, (r.hn : ℚ) / r.hd, (r.pn : ℚ) / r.pd, (r.cn : ℚ) / r.cd, (r.fn : ℚ) / r.fd⟩

/-- `D` as a rational -/
def Dq : ℚ := (D : ℚ)

/-- both signs of each primitive direction, with `(B, C, Ulo, cap)` -/
def decDirs (pk : ℕ) : ℕ → List Dir69 → List ((ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ)
  | _, [] => []
  | i, e :: l =>
      ((e.L, (e.N : ℤ)), (e.B : ℚ) / Dq, (getC pk i : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap) ::
      ((e.L, -(e.N : ℤ)), (e.B : ℚ) / Dq, (getC pk i : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap) ::
      decDirs pk (i + 1) l

def decH : List (ℕ × ℕ × ℕ) → List ℕ → List (ℕ × ℚ)
  | e :: es, h :: hs => (e.1, (h : ℚ) / Dq) :: decH es hs
  | _, _ => []

/-- the frozen `Row` a `Row69` stands for (`pp` the shared list of prime powers) -/
def decode (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Row where
  g := r.g
  d := r.d
  Q := r.Q
  t := r.t
  P := decP r
  S := (r.S : ℚ) / Dq
  b₀ := (r.b0 : ℚ) / Dq
  mu := (r.mu : ℚ) / Dq
  dirs := decDirs r.Cpk 0 r.dirs
  θ := (r.th : ℚ) / Dq
  H := decH pp r.H
  ub := [(r.tailUb : ℚ) / Dq]

theorem Dq_pos : (0 : ℚ) < Dq := by unfold Dq; norm_num [D]

theorem eHiN_eq (g d Q t : ℕ) : eHiN g d Q t = eHi g d Q t := by
  unfold eHiN eHi BNn BN; simp only [eM]; ring_nf

theorem Z0N_eq (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Z0N r = (decode pp r).Z₀ := by
  unfold Z0N Row.Z₀ decode; simp only [eDv, eHiN_eq]; rfl

theorem eLoN_eq (d Q t : ℕ) : eLoN d Q t = eLo d Q t := rfl

/-! ## N1: the side conditions -/

theorem side_sound (r : Row69) (h : sideOK r = true) :
    SideOK r.g r.Q r.t (decP r) ∧ 0 < r.wd ∧ 0 < r.hd ∧ 0 < r.pd ∧ 0 < r.cd ∧ 0 < r.fd ∧ 0 < r.Q ∧
      0 < r.hn ∧ 0 < r.cn ∧ 0 < r.d ∧ 0 < r.t := by
  unfold sideOK at h
  simp only [Bool.and_eq_true, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hwd, hhd⟩, hpd, hcd, hfd⟩, hQ, hd0, ht0⟩, ⟨h1, h2⟩, ⟨h3, hhn⟩, ⟨h4, hcn⟩, ⟨h5, h6⟩, ⟨h7, h8⟩, h9⟩ := h
  refine ⟨?_, hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩
  simp only [SideOK]
  have p1 : (0 : ℕ) < 1 := one_pos
  have pM : (0 : ℕ) < M := by unfold M; norm_num
  have p10 : (0 : ℕ) < 10 := by norm_num
  have p20 : (0 : ℕ) < 20 := by norm_num
  -- the values
  have vw : qv (wq r) = (decP r).w := rfl
  have vh : qv (hq r) = (decP r).h := rfl
  have vp : qv (pq r) = (decP r).p := rfl
  have vc : qv (cq r) = (decP r).c := rfl
  have vf : qv (fq r) = (decP r).f := rfl
  have hM : ((M : ℕ) : ℚ) = 16000000 := by unfold M; norm_num
  have qn : ∀ n : ℕ, qv (n, 1) = (n : ℚ) := fun n => by unfold qv; simp
  -- each conjunct
  have pw : 0 < (wq r).2 := hwd
  have ph : 0 < (hq r).2 := hhd
  have pp' : 0 < (pq r).2 := hpd
  have pc : 0 < (cq r).2 := hcd
  have pf : 0 < (fq r).2 := hfd
  have pQ2 : 0 < (1, Nat.mul 2 r.Q).2 := by simp only [eM]; omega
  have X_pos : 0 < (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M)).2 := by qpos
  have vX : qv (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M)) = 2 * r.Q * (decP r).f + 9 / 16000000 := by
    rw [qv_add (by qpos) pM, qv_mul, qn, vf]
    unfold qv; simp only [eM, Nat.cast_mul, Nat.cast_ofNat, hM] <;> ring
  have hα := (qlt_iff X_pos p10).1 h2
  rw [vX] at hα
  have v110 : qv (1, 10) = 1 / 10 := by unfold qv; norm_num
  rw [v110] at hα
  have v11 : qv (1, 1) = 1 := by unfold qv; simp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have := (qlt_iff p1 (by qpos)).1 h1
    rw [qv_mul, vf] at this
    have e : qv (M, 1) = 16000000 := by unfold qv; simp [hM]
    rw [e] at this
    have e2 : qv (2, 1) = 2 := by unfold qv; norm_num
    rw [e2] at this; exact this
  · linarith
  · have := (qlt_iff (by qpos) pM).1 h3
    rw [qv_add pw ph, vw, vh] at this
    have e : qv (Nat.mul r.g 1599995, M) = r.g * (1599995 / 16000000) := by
      unfold qv; simp only [eM, Nat.cast_mul, hM]; push_cast; ring
    rw [e] at this
    show (decP r).w + (decP r).h < r.g * (1 / 10 - 5 / 16000000)
    have e3 : (1 : ℚ) / 10 - 5 / 16000000 = 1599995 / 16000000 := by norm_num
    rw [e3]; exact this
  · show (0 : ℚ) < (r.hn : ℚ) / r.hd
    have : (0 : ℚ) < r.hn := by exact_mod_cast hhn
    have : (0 : ℚ) < r.hd := by exact_mod_cast hhd
    positivity
  · have := (qle_iff ph pw).1 h4
    rwa [vh, vw] at this
  · show (0 : ℚ) < (r.cn : ℚ) / r.cd
    have : (0 : ℚ) < r.cn := by exact_mod_cast hcn
    have : (0 : ℚ) < r.cd := by exact_mod_cast hcd
    positivity
  · have := (qle_iff pc pp').1 h5
    rwa [vc, vp] at this
  · have := (qlt_iff (by qpos) p1).1 h6
    rwa [qv_add pw ph, vw, vh, v11] at this
  · have := (qlt_iff (by qpos) p1).1 h7
    rwa [qv_add pp' pc, vp, vc, v11] at this
  · have := (qlt_iff (by qpos) p20).1 h8
    rw [qv_mul, vf, qn] at this
    have e : qv (1, 20) = 1 / 20 := by unfold qv; norm_num
    rwa [e] at this
  · -- the window inequality (3)
    have hpc := (qlt_iff (by qpos) p1).1 h7
    rw [qv_add pp' pc, vp, vc, v11] at hpc
    have pα : 0 < (qsub (1, 10) (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M))).2 := by qpos
    have vα : qv (qsub (1, 10) (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M))) =
        1 / 10 - 2 * r.Q * (decP r).f - 9 / 16000000 := by
      rw [qv_sub p10 X_pos, vX, v110]
      rw [max_eq_right (by linarith)]; ring
    set α' := qsub (1, 10) (qadd (qmul (Nat.mul 2 r.Q, 1) (fq r)) (9, M)) with hα'
    have pm : 0 < (qsub (1, 1) (qmul α' (r.t, 1))).2 := qsub_pos p1 (qmul_pos pα p1)
    have vm : qv (qsub (1, 1) (qmul α' (r.t, 1))) = max 0 (1 - (1 / 10 - 2 * r.Q * (decP r).f - 9 / 16000000) * r.t) := by
      rw [qv_sub p1 (qmul_pos pα p1), qv_mul, vα, v11, qn]
    set m := qsub (1, 1) (qmul α' (r.t, 1)) with hm
    have e1 : qv (1, Nat.mul 2 r.Q) = 1 / (2 * r.Q) := by
      unfold qv; simp only [eM, Nat.cast_mul]; push_cast; ring
    have pA : 0 < (qmul m (1, Nat.mul 2 r.Q)).2 := qmul_pos pm pQ2
    have vA : qv (qmul m (1, Nat.mul 2 r.Q)) = max 0 (1 - (1 / 10 - 2 * r.Q * (decP r).f - 9 / 16000000) * r.t) *
        (1 / (2 * r.Q)) := by rw [qv_mul, vm, e1]
    set A := qmul m (1, Nat.mul 2 r.Q) with hA
    have p2M : 0 < (r.t, Nat.mul 2 M).2 := by simp only [eM, M]; norm_num
    have e2 : qv (r.t, Nat.mul 2 M) = r.t / (2 * 16000000) := by
      unfold qv; simp only [eM, Nat.cast_mul, hM]; push_cast; ring
    have pB : 0 < (qadd A (r.t, Nat.mul 2 M)).2 := qadd_pos pA p2M
    have vB : qv (qadd A (r.t, Nat.mul 2 M)) = qv A + r.t / (2 * 16000000) := by rw [qv_add pA p2M, e2]
    set B := qadd A (r.t, Nat.mul 2 M) with hB
    have ptf : 0 < (qmul (r.t, 1) (fq r)).2 := qmul_pos p1 pf
    have pC : 0 < (qadd B (qmul (r.t, 1) (fq r))).2 := qadd_pos pB ptf
    have vC : qv (qadd B (qmul (r.t, 1) (fq r))) = qv B + r.t * (decP r).f := by
      rw [qv_add pB ptf, qv_mul, qn, vf]
    set C := qadd B (qmul (r.t, 1) (fq r)) with hC
    have pg : 0 < (qmul (r.g, 1) C).2 := qmul_pos p1 pC
    have p2g : 0 < (Nat.mul 2 r.g, M).2 := pM
    have e3 : qv (Nat.mul 2 r.g, M) = 2 * r.g / 16000000 := by
      unfold qv; simp only [eM, Nat.cast_mul, hM]; push_cast; ring
    have pL : 0 < (qadd (qmul (r.g, 1) C) (Nat.mul 2 r.g, M)).2 := qadd_pos pg p2g
    have vL : qv (qadd (qmul (r.g, 1) C) (Nat.mul 2 r.g, M)) = r.g * qv C + 2 * r.g / 16000000 := by
      rw [qv_add pg p2g, qv_mul, qn, e3]
    have pR1 : 0 < (qsub (1, 1) (pq r)).2 := qsub_pos p1 pp'
    have pR : 0 < (qsub (qsub (1, 1) (pq r)) (cq r)).2 := qsub_pos pR1 pc
    have hc0 : (0 : ℚ) ≤ (decP r).c := by simp only [decP]; positivity
    have vR : qv (qsub (qsub (1, 1) (pq r)) (cq r)) = 1 - (decP r).p - (decP r).c := by
      rw [qv_sub pR1 pc, qv_sub p1 pp', v11, vp, vc]
      rw [max_eq_right (by linarith : (0 : ℚ) ≤ 1 - (decP r).p),
        max_eq_right (by linarith : (0 : ℚ) ≤ 1 - (decP r).p - (decP r).c)]
    have := (qlt_iff pL pR).1 h9
    rw [vL, vC, vB, vA, vR] at this
    show (r.g : ℚ) * (max 0 (1 - (1 / 10 - 2 * (r.Q : ℚ) * (decP r).f - 9 / 16000000) * r.t) / (2 * r.Q) +
      r.t / (2 * 16000000) + r.t * (decP r).f) + 2 * r.g / 16000000 < 1 - (decP r).p - (decP r).c
    have e4 : max 0 (1 - (1 / 10 - 2 * (r.Q : ℚ) * (decP r).f - 9 / 16000000) * r.t) / (2 * r.Q) =
        max 0 (1 - (1 / 10 - 2 * (r.Q : ℚ) * (decP r).f - 9 / 16000000) * r.t) * (1 / (2 * r.Q)) := by ring
    rw [e4]
    linarith

/-! ## N1 + N2 and the certificates of `Z₀` -/

theorem sqrt_div_le' {a e T S : ℝ} (he : 0 < e) (hT : 0 < T) (hS : 0 ≤ S) (ha : 0 ≤ a)
    (h : a ≤ e * (S * T) ^ 2) : Real.sqrt (a / e) / T ≤ S := by
  rw [div_le_iff₀ hT, Real.sqrt_le_left (by positivity), div_le_iff₀ he]
  linarith

theorem inv_four_sqrt_le {T b : ℝ} (hT : 0 < T) (hb : 0 ≤ b) (h : 1 ≤ 16 * b ^ 2 * T) :
    1 / (4 * Real.sqrt T) ≤ b := by
  have hs := Real.sqrt_pos.2 hT
  have hs2 := Real.sq_sqrt hT.le
  rw [div_le_iff₀ (by positivity)]
  by_contra hc
  push_neg at hc
  have h0 : 0 ≤ b * (4 * Real.sqrt T) := by positivity
  have := mul_self_lt_mul_self h0 hc
  nlinarith

theorem inv_sqrt_le {Z Dd i : ℝ} (hZ : 0 < Z) (hD : 0 < Dd) (hi : 0 ≤ i) (h : Dd * Dd ≤ i * i * Z) :
    1 / Real.sqrt Z ≤ i / Dd := by
  have hs := Real.sqrt_pos.2 hZ
  have hs2 := Real.mul_self_sqrt hZ.le
  rw [div_le_div_iff₀ hs hD, one_mul]
  by_contra hc
  push_neg at hc
  have h0 : 0 ≤ i * Real.sqrt Z := by positivity
  have := mul_self_lt_mul_self h0 hc
  nlinarith

theorem rpow_neg_quarter_le {Z Dd A : ℝ} (hZ : 0 < Z) (hD : 0 < Dd) (hA : 0 ≤ A) (h : Dd ^ 4 ≤ A ^ 4 * Z) :
    Z ^ (-(1 / 4 : ℝ)) ≤ A / Dd := by
  have hz : 0 < Z ^ (1 / 4 : ℝ) := Real.rpow_pos_of_pos hZ _
  have hz4 : (Z ^ (1 / 4 : ℝ)) ^ (4 : ℕ) = Z := by
    rw [show (1 / 4 : ℝ) = ((4 : ℕ) : ℝ)⁻¹ by norm_num]; exact Real.rpow_inv_natCast_pow hZ.le (by norm_num)
  rw [Real.rpow_neg hZ.le, ← one_div, div_le_div_iff₀ hz hD, one_mul]
  by_contra hc
  push_neg at hc
  have := pow_lt_pow_left₀ hc (by positivity) (by norm_num : (4 : ℕ) ≠ 0)
  rw [mul_pow, hz4] at this
  linarith

theorem rpow_sixth_le {a v : ℝ} (ha : 0 ≤ a) (hv : 0 ≤ v) (h : a ≤ v ^ 6) : a ^ (1 / 6 : ℝ) ≤ v := by
  calc a ^ (1 / 6 : ℝ) ≤ (v ^ (6 : ℕ)) ^ (1 / 6 : ℝ) := Real.rpow_le_rpow ha h (by norm_num)
    _ = v := by rw [show (1 / 6 : ℝ) = ((6 : ℕ) : ℝ)⁻¹ by norm_num]; exact Real.pow_rpow_inv_natCast hv (by norm_num)

theorem Dq_cast : ((Dq : ℚ) : ℝ) = ((D : ℕ) : ℝ) := by unfold Dq; exact Rat.cast_natCast _

theorem cast_qD (a : ℕ) : ((((a : ℚ) / Dq : ℚ)) : ℝ) = (a : ℝ) / (D : ℕ) := by
  push_cast; rw [Dq_cast]

/-- the facts `n12OK` gives, in the form the later parts use -/
structure N12 (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : Prop where
  side : (decode pp r).side
  consts : (decode pp r).consts
  pos : 0 < r.wd ∧ 0 < r.hd ∧ 0 < r.pd ∧ 0 < r.cd ∧ 0 < r.fd ∧ 0 < r.Q ∧ 0 < r.hn ∧ 0 < r.cn ∧ 0 < r.d ∧ 0 < r.t
  b0S : r.b0 < r.S
  Z0big : 2048 < Z0N r
  iZ : (1 : ℝ) / Real.sqrt (Z0N r : ℝ) ≤ (r.iZ : ℝ) / (D : ℕ)
  A1 : ((Z0N r : ℝ)) ^ (-(1 / 4 : ℝ)) ≤ (r.A1 : ℝ) / (D : ℕ)
  V3 : ((32 : ℝ) ^ 3 / (4 * (Z0N r : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (r.V3 : ℝ) / (D : ℕ)
  lZ : Real.logb 2 (Z0N r : ℝ) ≤ (r.lZ : ℝ) / 256

theorem n12_sound (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (h : n12OK r = true) : N12 pp r := by
  unfold n12OK at h
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, forceN_eq] at h
  obtain ⟨⟨hs, hmu, hbS⟩, ⟨hZ, hc⟩, hS2, hb2⟩ := h
  obtain ⟨hSide, hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := side_sound r hs
  unfold certOK at hc
  simp only [Bool.and_eq_true, Nat.ble_eq] at hc
  obtain ⟨⟨hi, ha⟩, hv, hl⟩ := hc
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  have hZr : (2048 : ℝ) < (Z0N r : ℝ) := by exact_mod_cast hZ
  have hZp : (0 : ℝ) < (Z0N r : ℝ) := by linarith
  -- f M − 1 as a real number
  have hfd' : (0 : ℝ) < r.fd := by exact_mod_cast hfd
  have hf2 : (2 : ℚ) < (r.fn : ℚ) / r.fd * 16000000 := hSide.1
  have hle : r.fd ≤ r.fn * 16000000 := by
    have h2 : (2 : ℚ) * r.fd < (r.fn : ℚ) * 16000000 := by
      rw [div_mul_eq_mul_div, lt_div_iff₀ (by exact_mod_cast hfd)] at hf2; linarith
    have : (r.fd : ℚ) < ((r.fn * 16000000 : ℕ) : ℚ) := by push_cast; linarith
    exact_mod_cast this.le
  have hTe : (((r.fn : ℚ) / r.fd : ℚ) : ℝ) * 16000000 - 1 = ((r.fn : ℝ) * 16000000 - r.fd) / r.fd := by
    push_cast; field_simp
  have hTp : (0 : ℝ) < ((r.fn : ℝ) * 16000000 - r.fd) / r.fd := by
    have : (r.fd : ℝ) ≤ (r.fn : ℝ) * 16000000 := by exact_mod_cast hle
    have h2 : (2 : ℝ) * r.fd < (r.fn : ℝ) * 16000000 := by
      have : (2 : ℚ) * r.fd < (r.fn : ℚ) * 16000000 := by
        rw [div_mul_eq_mul_div, lt_div_iff₀ (by exact_mod_cast hfd)] at hf2; linarith
      exact_mod_cast this
    apply div_pos _ hfd'; linarith
  have hsub : (((r.fn * 16000000 - r.fd : ℕ)) : ℝ) = (r.fn : ℝ) * 16000000 - r.fd := by
    rw [Nat.cast_sub hle]; push_cast; ring
  refine ⟨⟨hSide, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩, hbS, hZ, ?_, ?_, ?_, ?_⟩
  · show (0 : ℚ) < (r.mu : ℚ) / Dq
    have : (0 : ℚ) < r.mu := by exact_mod_cast hmu
    exact div_pos this Dq_pos
  · show (r.b0 : ℚ) / Dq < (r.S : ℚ) / Dq
    have : (r.b0 : ℚ) < r.S := by exact_mod_cast hbS
    exact div_lt_div_of_pos_right this Dq_pos
  · show 2 * I₀ ^ 2 < (decode pp r).Z₀
    rw [← Z0N_eq]; unfold I₀; omega
  -- N2, first: √(M/e₋)/(fM − 1) ≤ S
  · show Real.sqrt (16000000 / (eLo r.d r.Q r.t : ℝ)) / (((((r.fn : ℚ) / r.fd : ℚ)) : ℝ) * 16000000 - 1) ≤
      ((((r.S : ℚ) / Dq : ℚ)) : ℝ)
    rw [hTe, cast_qD]
    have heLo : (0 : ℝ) < (eLo r.d r.Q r.t : ℝ) := by
      have : 0 < eLo r.d r.Q r.t := Nat.lcm_pos hd0 (Nat.gcd_pos_of_pos_left _ hQ)
      exact_mod_cast this
    apply sqrt_div_le' heLo hTp (by positivity) (by norm_num)
    have key := (Nat.cast_le (α := ℝ)).2 hS2
    simp only [eM, eS, M, eLoN_eq] at key
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, hsub] at key
    push_cast at key
    have e : (eLo r.d r.Q r.t : ℝ) * ((r.S : ℝ) / (D : ℕ) * (((r.fn : ℝ) * 16000000 - r.fd) / r.fd)) ^ 2 =
        ((eLo r.d r.Q r.t : ℝ) * ((r.S : ℝ) * ((r.fn : ℝ) * 16000000 - r.fd) * ((r.S : ℝ) * ((r.fn : ℝ) * 16000000 - r.fd)))) /
          ((((D : ℕ) : ℝ) * r.fd) * (((D : ℕ) : ℝ) * r.fd)) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    linarith
  -- N2, second: 1/(4√(fM − 1)) ≤ b₀
  · show 1 / (4 * Real.sqrt ((((r.fn : ℚ) / r.fd : ℚ) : ℝ) * 16000000 - 1)) ≤ ((((r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    rw [hTe, cast_qD]
    apply inv_four_sqrt_le hTp (by positivity)
    have key := (Nat.cast_le (α := ℝ)).2 hb2
    simp only [eM, eS, M] at key
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, hsub] at key
    push_cast at key
    have e : 16 * ((r.b0 : ℝ) / (D : ℕ)) ^ 2 * (((r.fn : ℝ) * 16000000 - r.fd) / r.fd) =
        (16 * ((r.b0 : ℝ) * r.b0) * ((r.fn : ℝ) * 16000000 - r.fd)) / ((((D : ℕ) : ℝ) * (D : ℕ)) * r.fd) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    linarith
  -- the certificates
  · apply inv_sqrt_le hZp Dp (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 hi
    simp only [eM] at k; push_cast at k; linarith
  · apply rpow_neg_quarter_le hZp Dp (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 ha
    simp only [eM, eP] at k; push_cast at k; linarith
  · apply rpow_sixth_le (by positivity) (by positivity)
    have k := (Nat.cast_le (α := ℝ)).2 hv
    simp only [eM, eP] at k; push_cast at k
    rw [div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [k]
  · have := logUpOK_sound 256 (Z0N r) 1 r.lZ (by norm_num) (by omega) one_pos hl
    simpa using this

end F12S.R6.C69

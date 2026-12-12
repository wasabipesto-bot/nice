import Conj5.Formal

/-!
# The design (BLUEPRINT-F5 §4.6, module `Design`; PROOF §5)

Nominal offsets `t⁰` (Definition 5.1, 0-indexed: `t⁰ j = 3/20 + jσ + ε₀(4^j − 1)`, `j : Fin b`), the box,
the chamber, the marginals and IC (Definition 5.2), the ideal map (Definition 5.3), the Jacobian bound
(Lemma 5.4), and Proposition IC for `b ≥ 4096` (F5-D4).  Everything is in `ℚ`.
-/

namespace Conj5

open Finset

/-- `N₁ = ⌊5p/4⌋` -/
def N1 (b : ℕ) : ℕ := 5 * (b - 1) / 4

/-- `σ = (3/20)/(N₁ + 1/4)` -/
noncomputable def sig (b : ℕ) : ℚ := (3 / 20) / ((N1 b : ℚ) + 1 / 4)

/-- `ε₀ = σ · 4^{−(q+2)}` -/
noncomputable def eps0 (b : ℕ) : ℚ := sig b / 4 ^ (b + 2)

/-- `ρ = ε₀ / 12` -/
noncomputable def rho (b : ℕ) : ℚ := eps0 b / 12

/-- the nominal offsets (0-indexed) -/
noncomputable def t0 (b : ℕ) (j : ℕ) : ℚ := 3 / 20 + j * sig b + eps0 b * (4 ^ j - 1)

/-- `z = t⁰_q` -/
noncomputable def zz (b : ℕ) : ℚ := t0 b (b - 1)

/-- `w_l = (t⁰_{l+1} − t⁰_l)/(z − t_1)`, `1 ≤ l ≤ p` (0-indexed: `l` ↦ `t0 l − t0 (l−1)`) -/
noncomputable def wt (b l : ℕ) : ℚ := (t0 b l - t0 b (l - 1)) / (zz b - 3 / 20)

/-- the formal key of a macro monomial: column, then the nominal offset sum -/
noncomputable def tsum {ns : ℕ} (b : ℕ) (s : Var b ns →₀ ℕ) : ℚ := ∑ j : Fin b, (s (.Z j) : ℚ) * t0 b j

/-- the box `𝒦_r` -/
def InBox (b : ℕ) (r : ℚ) (t : Fin b → ℚ) : Prop := ∀ j, |t j - t0 b j| ≤ r

/-- Definition 6.4: `(V, x)` is `Θ`-separated (for sums of at most three offsets) -/
def Sep (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  P ∣ V ∧ (∀ j, P ∣ x j) ∧ (∀ j < b, 0 < x j) ∧ StrictMonoOn x (Set.Iio b) ∧ x (b - 1) < 2 * x 0 ∧
    3 * x (b - 1) + Θ ≤ V ∧
    ∀ s s' : Fin 3 → Option (Fin b), (∑ i, (s i).elim 0 (fun j => x j)) ≠ (∑ i, (s' i).elim 0 (fun j => x j)) →
      (∑ i, (s i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s' i).elim 0 (fun j => x j)) ∨ (∑ i, (s' i).elim 0 (fun j => x j)) + Θ ≤ (∑ i, (s i).elim 0 (fun j => x j))

/-- Definition 7.1: the chamber `𝒬_Θ` -/
def Chamber (b P Θ V : ℕ) (x : ℕ → ℕ) : Prop :=
  0 < V ∧ P ∣ V ∧ (∀ j, P ∣ x j) ∧ InBox b (rho b) (fun j => (x j : ℚ) / V) ∧ 2 * (Θ : ℚ) ≤ eps0 b * V

/-! ### DESIGN leg: auxiliary lemmas on the constants (prefix `des_`) -/

lemma des_N1_bounds {b : ℕ} (hb : 1 ≤ b) :
    5 * ((b : ℚ) - 1) - 3 ≤ 4 * (N1 b : ℚ) ∧ 4 * (N1 b : ℚ) ≤ 5 * ((b : ℚ) - 1) := by
  have h1 : 4 * N1 b ≤ 5 * (b - 1) := by unfold N1; omega
  have h2 : 5 * (b - 1) ≤ 4 * N1 b + 3 := by unfold N1; omega
  have hc : ((b - 1 : ℕ) : ℚ) = (b : ℚ) - 1 := by rw [Nat.cast_sub hb]; simp
  have h1' := (Nat.cast_le (α := ℚ)).2 h1
  have h2' := (Nat.cast_le (α := ℚ)).2 h2
  simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, hc] at h1' h2'
  constructor <;> linarith

lemma des_sig_pos (b : ℕ) : 0 < sig b := by unfold sig; positivity

lemma des_sig_mul (b : ℕ) : sig b * (4 * (N1 b : ℚ) + 1) = 3 / 5 := by
  unfold sig
  have : (N1 b : ℚ) + 1 / 4 ≠ 0 := by positivity
  field_simp
  ring

lemma des_sig_bounds {b : ℕ} (hb : 1 ≤ b) :
    (5 * (b : ℚ) - 7) * sig b ≤ 3 / 5 ∧ 3 / 5 ≤ (5 * (b : ℚ) - 4) * sig b := by
  obtain ⟨h1, h2⟩ := des_N1_bounds hb
  have hm := des_sig_mul b
  have hs := (des_sig_pos b).le
  constructor
  · have := mul_le_mul_of_nonneg_right (show 5 * (b : ℚ) - 7 ≤ 4 * (N1 b : ℚ) + 1 by linarith) hs
    linarith
  · have := mul_le_mul_of_nonneg_right (show 4 * (N1 b : ℚ) + 1 ≤ 5 * (b : ℚ) - 4 by linarith) hs
    linarith

lemma des_eps0_pos (b : ℕ) : 0 < eps0 b := by unfold eps0; have := des_sig_pos b; positivity

lemma des_eps0_pow {b j : ℕ} (hj : j ≤ b - 1) (hb : 1 ≤ b) :
    eps0 b * 4 ^ j * 4 ^ (b - 1 - j) = sig b / 64 := by
  unfold eps0
  have h : (4 : ℚ) ^ (b + 2) = 4 ^ j * 4 ^ (b - 1 - j) * 64 := by
    rw [← pow_add, show (64 : ℚ) = 4 ^ 3 by norm_num, ← pow_add]
    congr 1; omega
  rw [h]
  field_simp

lemma des_eps0_pow_le {b j : ℕ} (hj : j ≤ b - 1) (hb : 1 ≤ b) : eps0 b * 4 ^ j ≤ sig b / 64 := by
  rw [← des_eps0_pow hj hb]
  have h0 : 0 ≤ eps0 b * 4 ^ j := by have := des_eps0_pos b; positivity
  exact le_mul_of_one_le_right h0 (one_le_pow₀ (by norm_num))

lemma des_eps0_pow_le' {b j : ℕ} (hj : j ≤ b - 2) (hb : 2 ≤ b) : eps0 b * 4 ^ j ≤ sig b / 256 := by
  have h := des_eps0_pow (b := b) (j := j) (by omega) (by omega)
  have h4 : (4 : ℚ) ≤ 4 ^ (b - 1 - j) := by
    calc (4 : ℚ) = 4 ^ 1 := by norm_num
      _ ≤ 4 ^ (b - 1 - j) := pow_le_pow_right₀ (by norm_num) (by omega)
  have h0 : 0 ≤ eps0 b * 4 ^ j := by have := des_eps0_pos b; positivity
  have := mul_le_mul_of_nonneg_left h4 h0
  linarith

lemma des_eps0_le {b : ℕ} (hb : 1 ≤ b) : eps0 b ≤ sig b / 64 := by
  have := des_eps0_pow_le (b := b) (j := 0) (by omega) hb
  simpa using this

lemma des_t0_zero (b : ℕ) : t0 b 0 = 3 / 20 := by simp [t0]

lemma des_t0_succ (b j : ℕ) : t0 b (j + 1) - t0 b j = sig b + 3 * (eps0 b * 4 ^ j) := by
  unfold t0; push_cast; ring

lemma des_t0_lt {b i j : ℕ} (hij : i < j) : t0 b i + sig b ≤ t0 b j := by
  have h1 : (4 : ℚ) ^ i ≤ 4 ^ j := pow_le_pow_right₀ (by norm_num) hij.le
  have h2 : (i : ℚ) + 1 ≤ j := by exact_mod_cast hij
  have h3 := mul_le_mul_of_nonneg_left h1 (des_eps0_pos b).le
  have h4 := mul_le_mul_of_nonneg_right h2 (des_sig_pos b).le
  unfold t0
  nlinarith

lemma des_t0_mono {b : ℕ} : StrictMono (fun j : ℕ => t0 b j) := by
  intro i j hij
  have := des_t0_lt (b := b) hij
  have := des_sig_pos b
  simp only
  linarith

lemma des_t0_le_zz {b j : ℕ} (hj : j ≤ b - 1) : t0 b j ≤ zz b := by
  unfold zz; exact des_t0_mono.monotone hj

lemma des_t0_ge {b : ℕ} (j : ℕ) : 3 / 20 ≤ t0 b j := by
  rw [← des_t0_zero b]; exact des_t0_mono.monotone (Nat.zero_le j)

/-- `D = z − t₁` lies in `[(b−1)σ, (b−1)σ + σ/64]` -/
lemma des_D_bounds {b : ℕ} (hb : 1 ≤ b) :
    ((b : ℚ) - 1) * sig b ≤ zz b - 3 / 20 ∧ zz b - 3 / 20 ≤ ((b : ℚ) - 1) * sig b + sig b / 64 := by
  have hc : ((b - 1 : ℕ) : ℚ) = (b : ℚ) - 1 := by rw [Nat.cast_sub hb]; simp
  have hz : zz b - 3 / 20 = ((b : ℚ) - 1) * sig b + (eps0 b * 4 ^ (b - 1) - eps0 b) := by
    unfold zz t0; rw [hc]; ring
  have h1 := des_eps0_pow_le (b := b) (j := b - 1) le_rfl hb
  have h2 : eps0 b ≤ eps0 b * 4 ^ (b - 1) :=
    le_mul_of_one_le_right (des_eps0_pos b).le (one_le_pow₀ (by norm_num))
  have h3 := des_eps0_pos b
  rw [hz]; constructor <;> linarith

lemma des_D_pos {b : ℕ} (hb : 2 ≤ b) : 0 < zz b - 3 / 20 := by
  have := (des_D_bounds (b := b) (by omega)).1
  have h2 : (1 : ℚ) ≤ (b : ℚ) - 1 := by
    have : (2 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  have := des_sig_pos b
  nlinarith

lemma des_zz_upper {b : ℕ} (hb : 20 ≤ b) : zz b + 4 * sig b ≤ 3 / 10 := by
  have hx : (20 : ℚ) ≤ b := by exact_mod_cast hb
  obtain ⟨hs1, -⟩ := des_sig_bounds (b := b) (by omega)
  obtain ⟨-, hD⟩ := des_D_bounds (b := b) (by omega)
  have hs := des_sig_pos b
  nlinarith [mul_nonneg (show (0 : ℚ) ≤ (b : ℚ) - 20 by linarith) hs.le]

/-! ### Separation of sums of at most three offsets (counts version) -/

lemma des_base4_lt (c : ℕ → ℕ) (hc : ∀ i, c i ≤ 3) : ∀ n, ∑ i ∈ range n, c i * 4 ^ i < 4 ^ n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, pow_succ]
    have := Nat.mul_le_mul_right (4 ^ n) (hc n)
    omega

lemma des_base4_inj (c c' : ℕ → ℕ) (hc : ∀ i, c i ≤ 3) (hc' : ∀ i, c' i ≤ 3) :
    ∀ n, ∑ i ∈ range n, c i * 4 ^ i = ∑ i ∈ range n, c' i * 4 ^ i → ∀ i < n, c i = c' i := by
  intro n
  induction n with
  | zero => intro _ i hi; omega
  | succ n ih =>
    intro h i hi
    rw [sum_range_succ, sum_range_succ] at h
    have hA := des_base4_lt c hc n
    have hA' := des_base4_lt c' hc' n
    have hn : c n = c' n := by
      rcases lt_trichotomy (c n) (c' n) with hlt | heq | hgt
      · exfalso
        have : (c n + 1) * 4 ^ n ≤ c' n * 4 ^ n := Nat.mul_le_mul_right _ hlt
        rw [add_one_mul] at this
        generalize c n * 4 ^ n = A at h this
        generalize c' n * 4 ^ n = A' at h this
        omega
      · exact heq
      · exfalso
        have : (c' n + 1) * 4 ^ n ≤ c n * 4 ^ n := Nat.mul_le_mul_right _ hgt
        rw [add_one_mul] at this
        generalize c n * 4 ^ n = A at h this
        generalize c' n * 4 ^ n = A' at h this
        omega
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | hi
    · rw [hn] at h
      exact ih (Nat.add_right_cancel h) i hi
    · rw [hi]; exact hn

/-- extension of a count function on `Fin b` by zero -/
def desExt {b : ℕ} (c : Fin b → ℕ) (i : ℕ) : ℕ := if h : i < b then c ⟨i, h⟩ else 0

lemma des_sum_ext {b : ℕ} (c : Fin b → ℕ) :
    ∑ j : Fin b, c j * 4 ^ (j : ℕ) = ∑ i ∈ range b, desExt c i * 4 ^ i := by
  rw [← Fin.sum_univ_eq_sum_range (fun i => desExt c i * 4 ^ i) b]
  refine sum_congr rfl fun j _ => ?_
  simp [desExt, j.isLt]

lemma des_ext_le {b : ℕ} (c : Fin b → ℕ) (hc : ∑ j, c j ≤ 3) (i : ℕ) : desExt c i ≤ 3 := by
  unfold desExt
  split_ifs with h
  · exact le_trans (single_le_sum (f := c) (fun _ _ => Nat.zero_le _) (mem_univ _)) hc
  · omega

lemma des_counts_formula {b : ℕ} (d : Fin b → ℕ) :
    ∑ j, (d j : ℚ) * t0 b j = ((∑ j, d j : ℕ) : ℚ) * (3 / 20) + sig b * ((∑ j, d j * (j : ℕ) : ℕ) : ℚ) +
      eps0 b * (((∑ j : Fin b, d j * 4 ^ (j : ℕ) : ℕ) : ℚ) - ((∑ j, d j : ℕ) : ℚ)) := by
  push_cast
  rw [sum_mul, mul_sum, ← sum_sub_distrib, mul_sum, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun j _ => ?_
  unfold t0; ring

lemma des_counts_err {b : ℕ} (hb : 1 ≤ b) (d : Fin b → ℕ) (hd : ∑ j, d j ≤ 3) :
    0 ≤ eps0 b * (((∑ j : Fin b, d j * 4 ^ (j : ℕ) : ℕ) : ℚ) - ((∑ j, d j : ℕ) : ℚ)) ∧
      eps0 b * (((∑ j : Fin b, d j * 4 ^ (j : ℕ) : ℕ) : ℚ) - ((∑ j, d j : ℕ) : ℚ)) ≤ 3 * sig b / 64 := by
  have he : (((∑ j : Fin b, d j * 4 ^ (j : ℕ) : ℕ) : ℚ) - ((∑ j, d j : ℕ) : ℚ)) =
      ∑ j : Fin b, (d j : ℚ) * (4 ^ (j : ℕ) - 1) := by
    push_cast; rw [← sum_sub_distrib]; exact sum_congr rfl fun j _ => by ring
  rw [he, mul_sum]
  have hε := des_eps0_pos b
  constructor
  · refine sum_nonneg fun j _ => ?_
    have : (1 : ℚ) ≤ 4 ^ (j : ℕ) := one_le_pow₀ (by norm_num)
    have : (0 : ℚ) ≤ d j := Nat.cast_nonneg _
    have : 0 ≤ (d j : ℚ) * (4 ^ (j : ℕ) - 1) := by nlinarith
    positivity
  · have hd' : ((∑ j, d j : ℕ) : ℚ) ≤ 3 := by exact_mod_cast hd
    calc ∑ j : Fin b, eps0 b * ((d j : ℚ) * (4 ^ (j : ℕ) - 1))
        ≤ ∑ j : Fin b, (d j : ℚ) * (sig b / 64) := by
          refine sum_le_sum fun j _ => ?_
          have h1 := des_eps0_pow_le (b := b) (j := j) (by omega) hb
          have h0 : (0 : ℚ) ≤ d j := Nat.cast_nonneg _
          have := mul_le_mul_of_nonneg_left h1 h0
          nlinarith
      _ = ((∑ j, d j : ℕ) : ℚ) * (sig b / 64) := by push_cast; rw [sum_mul]
      _ ≤ 3 * sig b / 64 := by
          have := des_sig_pos b
          nlinarith

/-- Lemma 5.1 (b), counts form: distinct count vectors of total at most three give nominal sums `ε₀` apart -/
lemma des_sep_counts {b : ℕ} (hb : 20 ≤ b) (c c' : Fin b → ℕ) (hc : ∑ j, c j ≤ 3) (hc' : ∑ j, c' j ≤ 3)
    (hne : c ≠ c') :
    eps0 b ≤ |(∑ j, (c j : ℚ) * t0 b j) - ∑ j, (c' j : ℚ) * t0 b j| := by
  rw [des_counts_formula c, des_counts_formula c']
  obtain ⟨e1, e2⟩ := des_counts_err (by omega) c hc
  obtain ⟨e1', e2'⟩ := des_counts_err (by omega) c' hc'
  set r := ∑ j, c j
  set r' := ∑ j, c' j
  set I := ∑ j, c j * (j : ℕ)
  set I' := ∑ j, c' j * (j : ℕ)
  set E := ∑ j : Fin b, c j * 4 ^ (j : ℕ)
  set E' := ∑ j : Fin b, c' j * 4 ^ (j : ℕ)
  set e := eps0 b * ((E : ℚ) - r)
  set e' := eps0 b * ((E' : ℚ) - r')
  have hσ := des_sig_pos b
  have hε := des_eps0_le (b := b) (by omega)
  have hε0 := des_eps0_pos b
  have hm := des_sig_mul b
  -- the integer `m`
  set k : ℤ := ((r : ℤ) - r') * (N1 b : ℤ) + ((I : ℤ) - I') with hk
  have hdiff : (r : ℚ) * (3 / 20) + sig b * I + e - ((r' : ℚ) * (3 / 20) + sig b * I' + e') =
      sig b * (((4 * k + ((r : ℤ) - r') : ℤ) : ℚ) / 4) + (e - e') := by
    rw [hk]; push_cast
    have : (3 : ℚ) / 20 = sig b * (4 * (N1 b : ℚ) + 1) / 4 := by rw [hm]; norm_num
    rw [this]; ring
  rw [hdiff]
  by_cases hm0 : 4 * k + ((r : ℤ) - r') = 0
  · have hrr : r = r' := by omega
    have hkk : k = 0 := by omega
    have hII : I = I' := by
      rw [hk, hrr, sub_self, zero_mul, zero_add] at hkk; omega
    have hEE : E ≠ E' := by
      intro hE
      apply hne
      have := des_base4_inj (desExt c) (desExt c') (des_ext_le c hc) (des_ext_le c' hc') b
        (by rw [← des_sum_ext, ← des_sum_ext]; exact hE)
      funext j
      have := this j j.isLt
      simpa [desExt, j.isLt] using this
    rw [hm0]
    have hee : e - e' = eps0 b * ((E : ℚ) - E') := by
      simp only [e, e', hrr]; ring
    rw [hee]
    simp only [Int.cast_zero, zero_div, mul_zero, zero_add]
    rw [abs_mul, abs_of_pos hε0]
    have : (1 : ℚ) ≤ |(E : ℚ) - E'| := by
      have h1 : ((E : ℤ) - E') ≠ 0 := by omega
      have := Int.one_le_abs h1
      exact_mod_cast this
    nlinarith
  · have h1 : (1 : ℚ) ≤ |(((4 * k + ((r : ℤ) - r') : ℤ) : ℚ))| := by
      exact_mod_cast Int.one_le_abs hm0
    set M : ℚ := (((4 * k + ((r : ℤ) - r') : ℤ) : ℚ))
    have h2 : sig b / 4 ≤ |sig b * (M / 4)| := by
      rw [abs_mul, abs_of_pos hσ, abs_div, abs_of_pos (by norm_num : (0 : ℚ) < 4)]
      nlinarith
    have h3 : |e - e'| ≤ 3 * sig b / 64 := by rw [abs_le]; constructor <;> linarith
    have h4 := abs_sub_abs_le_abs_add (sig b * (M / 4)) (e - e')
    have h5 : |sig b * (M / 4)| - |e - e'| ≤ |sig b * (M / 4) + (e - e')| := by
      have := abs_sub (sig b * (M / 4)) (-(e - e'))
      have h6 : |sig b * (M / 4)| ≤ |sig b * (M / 4) + (e - e')| + |e - e'| := by
        calc |sig b * (M / 4)| = |(sig b * (M / 4) + (e - e')) + (-(e - e'))| := by ring_nf
          _ ≤ |sig b * (M / 4) + (e - e')| + |-(e - e')| := abs_add_le _ _
          _ = _ := by rw [abs_neg]
      linarith
    linarith

lemma des_sum_opt {R : Type*} [CommSemiring R] {b : ℕ} (s : Fin 3 → Option (Fin b)) (g : Fin b → R) :
    ∑ i, (s i).elim 0 g = ∑ j, ((univ.filter (fun i => s i = some j)).card : R) * g j := by
  have h1 : ∀ i, (s i).elim 0 g = ∑ j, if s i = some j then g j else 0 := by
    intro i
    rcases s i with _ | k
    · simp
    · simp
  rw [sum_congr rfl (fun i _ => h1 i), sum_comm]
  refine sum_congr rfl fun j _ => ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul]

/-- the count vector of a triple of optional offsets -/
def desCnt {b : ℕ} (s : Fin 3 → Option (Fin b)) (j : Fin b) : ℕ := (univ.filter (fun i => s i = some j)).card

lemma des_cnt_sum {b : ℕ} (s : Fin 3 → Option (Fin b)) : ∑ j, desCnt s j ≤ 3 := by
  have h := des_sum_opt (R := ℕ) s (fun _ => 1)
  simp only [mul_one, Nat.cast_id] at h
  unfold desCnt
  rw [← h]
  calc ∑ i, (s i).elim 0 (fun _ => 1) ≤ ∑ _i : Fin 3, 1 :=
        sum_le_sum fun i _ => by rcases s i with _ | k <;> simp
    _ = 3 := by simp

lemma des_cnt_ne {b : ℕ} (s s' : Fin 3 → Option (Fin b))
    (h : Multiset.map (fun i => s i) Finset.univ.val ≠ Multiset.map (fun i => s' i) Finset.univ.val) :
    desCnt s ≠ desCnt s' := by
  intro hc
  apply h
  have hcount : ∀ (u : Fin 3 → Option (Fin b)) (j : Fin b),
      Multiset.count (some j) (Multiset.map (fun i => u i) univ.val) = desCnt u j := by
    intro u j
    rw [Multiset.count_map]
    unfold desCnt
    rw [Finset.card_def, Finset.filter_val]
    congr 1
    exact Multiset.filter_congr (fun i _ => eq_comm)
  have htot : ∀ u : Fin 3 → Option (Fin b), Multiset.count none (Multiset.map (fun i => u i) univ.val) +
      ∑ j : Fin b, Multiset.count (some j) (Multiset.map (fun i => u i) univ.val) = 3 := by
    intro u
    have := Multiset.sum_count_eq_card (s := (univ : Finset (Option (Fin b))))
      (m := Multiset.map (fun i => u i) univ.val) (fun a _ => mem_univ a)
    rw [Fintype.sum_option] at this
    simpa using this
  refine Multiset.ext' fun a => ?_
  rcases a with _ | j
  · have h1 := htot s
    have h2 := htot s'
    simp only [hcount] at h1 h2
    rw [hc] at h1
    omega
  · rw [hcount, hcount, hc]

/-- Lemma 5.1 (b) -/
theorem t0_sums_sep {b : ℕ} (hb : 20 ≤ b) (s s' : Fin 3 → Option (Fin b))
    (h : Multiset.map (fun i => s i) Finset.univ.val ≠ Multiset.map (fun i => s' i) Finset.univ.val) :
    eps0 b ≤ |(∑ i, (s i).elim 0 (fun j => t0 b j)) - (∑ i, (s' i).elim 0 (fun j => t0 b j))| := by
  rw [des_sum_opt s, des_sum_opt s']
  exact des_sep_counts hb (desCnt s) (desCnt s') (des_cnt_sum s) (des_cnt_sum s') (des_cnt_ne s s' h)

/-- Lemma 5.1 (a), (b) (the shape of `t⁰`) -/
theorem t0_shape {b : ℕ} (hb : 20 ≤ b) :
    t0 b (b - 1) < 2 * t0 b 0 ∧ eps0 b ≤ 1 - 3 * zz b ∧ StrictMono (fun j : ℕ => t0 b j) ∧
      0 < eps0 b ∧ (∀ l ∈ Icc 1 (b - 1), wt b l ≤ 67 / (64 * ((b : ℚ) - 1))) := by
  have hz := des_zz_upper hb
  have hσ := des_sig_pos b
  have hε := des_eps0_le (b := b) (by omega)
  refine ⟨?_, ?_, des_t0_mono, des_eps0_pos b, ?_⟩
  · rw [des_t0_zero]; unfold zz at hz; linarith
  · linarith
  · intro l hl
    rw [mem_Icc] at hl
    have hx : (20 : ℚ) ≤ b := by exact_mod_cast hb
    have hD := (des_D_bounds (b := b) (by omega)).1
    have hDp := des_D_pos (b := b) (by omega)
    have hnum : t0 b l - t0 b (l - 1) ≤ sig b * (259 / 256) := by
      have h1 := des_t0_succ b (l - 1)
      rw [show l - 1 + 1 = l by omega] at h1
      have h2 := des_eps0_pow_le' (b := b) (j := l - 1) (by omega) (by omega)
      linarith
    unfold wt
    rw [div_le_div_iff₀ hDp (by nlinarith)]
    have h3 := mul_le_mul_of_nonneg_right hnum (show (0 : ℚ) ≤ 64 * ((b : ℚ) - 1) by linarith)
    nlinarith

/-! ### The chamber (DESIGN leg) -/

lemma des_box {b P Θ V : ℕ} {x : ℕ → ℕ} (h : Chamber b P Θ V x) (j : Fin b) :
    |(x j : ℚ) / V - t0 b j| ≤ rho b := h.2.2.2.1 j

lemma des_rho (b : ℕ) : rho b = eps0 b / 12 := rfl

lemma des_box_sum {b P Θ V : ℕ} {x : ℕ → ℕ} (h : Chamber b P Θ V x) (d : Fin b → ℕ)
    (hd : ∑ j, d j ≤ 3) :
    |((∑ j, d j * x j : ℕ) : ℚ) / V - ∑ j, (d j : ℚ) * t0 b j| ≤ 3 * rho b := by
  have he : ((∑ j, d j * x j : ℕ) : ℚ) / V - ∑ j, (d j : ℚ) * t0 b j =
      ∑ j, (d j : ℚ) * ((x j : ℚ) / V - t0 b j) := by
    push_cast; rw [sum_div, ← sum_sub_distrib]; refine sum_congr rfl fun j _ => ?_; ring
  rw [he]
  have hρ : 0 ≤ rho b := by rw [des_rho]; have := des_eps0_pos b; positivity
  calc |∑ j, (d j : ℚ) * ((x j : ℚ) / V - t0 b j)|
      ≤ ∑ j, |(d j : ℚ) * ((x j : ℚ) / V - t0 b j)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, (d j : ℚ) * rho b := sum_le_sum fun j _ => by
        rw [abs_mul, Nat.abs_cast]; exact mul_le_mul_of_nonneg_left (des_box h j) (Nat.cast_nonneg _)
    _ = ((∑ j, d j : ℕ) : ℚ) * rho b := by push_cast; rw [sum_mul]
    _ ≤ 3 * rho b := mul_le_mul_of_nonneg_right (by exact_mod_cast hd) hρ

/-- in the chamber, a strictly smaller nominal sum gives an actual sum smaller by `ε₀V/2` -/
lemma des_chamber_lt {b P Θ V : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (c c' : Fin b → ℕ)
    (hc : ∑ j, c j ≤ 3) (hc' : ∑ j, c' j ≤ 3) (hne : c ≠ c')
    (hlt : ∑ j, (c j : ℚ) * t0 b j < ∑ j, (c' j : ℚ) * t0 b j) :
    ((∑ j, c j * x j : ℕ) : ℚ) + eps0 b * V / 2 ≤ ((∑ j, c' j * x j : ℕ) : ℚ) := by
  have hV : (0 : ℚ) < V := by exact_mod_cast h.1
  have hsep := des_sep_counts hb c c' hc hc' hne
  rw [abs_sub_comm, abs_of_pos (sub_pos.2 hlt)] at hsep
  have h1 := des_box_sum h c hc
  have h2 := des_box_sum h c' hc'
  rw [abs_le] at h1 h2
  have hρ := des_rho b
  have h3 : eps0 b / 2 ≤ ((∑ j, c' j * x j : ℕ) : ℚ) / V - ((∑ j, c j * x j : ℕ) : ℚ) / V := by linarith
  have h4 := mul_le_mul_of_nonneg_right h3 hV.le
  rw [sub_mul, div_mul_cancel₀ _ hV.ne', div_mul_cancel₀ _ hV.ne'] at h4
  linarith

lemma des_sum_opt_nat {b : ℕ} (s : Fin 3 → Option (Fin b)) (g : Fin b → ℕ) :
    ∑ i, (s i).elim 0 g = ∑ j, desCnt s j * g j := by
  rw [des_sum_opt]; rfl

/-- Lemma 5.1 (c) + Definition 7.1: the chamber is `Θ`-separated -/
theorem chamber_sep {b P Θ V : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hx : ∀ j < b, 0 < x j) :
    Sep b P Θ V x := by
  have hV' : (0 : ℚ) < V := by exact_mod_cast h.1
  have hσ := des_sig_pos b
  have hε := des_eps0_le (b := b) (by omega)
  have hε0 := des_eps0_pos b
  have hρ := des_rho b
  have hz := des_zz_upper hb
  unfold zz at hz
  have hbx : ∀ j : ℕ, j < b → |(x j : ℚ) / V - t0 b j| ≤ rho b := fun j hj => des_box h ⟨j, hj⟩
  refine ⟨h.2.1, h.2.2.1, hx, ?_, ?_, ?_, ?_⟩
  · intro i hi j hj hij
    simp only [Set.mem_Iio] at hi hj
    have h1 := hbx i hi
    have h2 := hbx j hj
    have h3 := des_t0_lt (b := b) hij
    rw [abs_le] at h1 h2
    have : (x i : ℚ) / V < (x j : ℚ) / V := by linarith
    have := (div_lt_div_iff_of_pos_right hV').1 this
    exact_mod_cast this
  · have h1 := hbx (b - 1) (by omega)
    have h2 := hbx 0 (by omega)
    rw [abs_le] at h1 h2
    rw [des_t0_zero] at h2
    have : (x (b - 1) : ℚ) / V < (2 * (x 0 : ℚ)) / V := by rw [mul_div_assoc]; linarith
    have := (div_lt_div_iff_of_pos_right hV').1 this
    exact_mod_cast this
  · have h1 := hbx (b - 1) (by omega)
    rw [abs_le] at h1
    have hΘ : (Θ : ℚ) / V ≤ eps0 b / 2 := by rw [div_le_iff₀ hV']; linarith [h.2.2.2.2]
    have h5 : 3 * ((x (b - 1) : ℚ) / V) + (Θ : ℚ) / V ≤ 1 := by linarith
    have key : 3 * (x (b - 1) : ℚ) + Θ = V * (3 * ((x (b - 1) : ℚ) / V) + (Θ : ℚ) / V) := by
      field_simp
    have : 3 * (x (b - 1) : ℚ) + Θ ≤ V := by rw [key]; exact mul_le_of_le_one_right hV'.le h5
    exact_mod_cast this
  · intro s s' hne
    rw [des_sum_opt_nat s, des_sum_opt_nat s'] at hne ⊢
    have hcne : desCnt s ≠ desCnt s' := fun hc => hne (by rw [hc])
    have hsep := des_sep_counts hb _ _ (des_cnt_sum s) (des_cnt_sum s') hcne
    have hΘ := h.2.2.2.2
    rcases lt_trichotomy (∑ j, (desCnt s j : ℚ) * t0 b j) (∑ j, (desCnt s' j : ℚ) * t0 b j)
      with hlt | heq | hgt
    · left
      have := des_chamber_lt hb h _ _ (des_cnt_sum s) (des_cnt_sum s') hcne hlt
      have : ((∑ j, desCnt s j * x j : ℕ) : ℚ) + Θ ≤ ((∑ j, desCnt s' j * x j : ℕ) : ℚ) := by linarith
      exact_mod_cast this
    · rw [heq, sub_self, abs_zero] at hsep; linarith
    · right
      have := des_chamber_lt hb h _ _ (des_cnt_sum s') (des_cnt_sum s) (Ne.symm hcne) hgt
      have : ((∑ j, desCnt s' j * x j : ℕ) : ℚ) + Θ ≤ ((∑ j, desCnt s j * x j : ℕ) : ℚ) := by linarith
      exact_mod_cast this

lemma des_mpos_macro {b ns V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) (s : Var b ns →₀ ℕ)
    (hm : macroPart s = s) : mpos V x E s = s .Y * V + ∑ j : Fin b, s (.Z j) * x j := by
  have hz : ∀ v, isMacroVar v = false → s v = 0 := by
    intro v hv
    rw [← hm]; unfold macroPart; rw [Finsupp.filter_apply]; simp [hv]
  have hsub : s.support ⊆ insert (Var.Y) (univ.image (fun j : Fin b => (Var.Z j : Var b ns))) := by
    intro v hv
    rw [Finsupp.mem_support_iff] at hv
    rcases v with _ | j | ν | ν | ν | ν | ν | _ <;> first | exact absurd (hz _ rfl) hv | simp
  unfold mpos
  rw [Finsupp.sum_of_support_subset s hsub _ (fun _ _ => by simp), sum_insert (by simp),
    sum_image (fun a _ b _ h => by injection h)]
  simp [vpos]

lemma des_lex {V a a' X X' : ℕ} (hX : X < V) (hX' : X' < V) :
    a * V + X < a' * V + X' ↔ a < a' ∨ (a = a' ∧ X < X') := by
  constructor
  · intro h
    rcases lt_trichotomy a a' with h1 | h1 | h1
    · exact Or.inl h1
    · subst h1; exact Or.inr ⟨rfl, by omega⟩
    · exfalso
      have : (a' + 1) * V ≤ a * V := Nat.mul_le_mul_right V h1
      rw [add_one_mul] at this
      generalize a * V = A at *
      generalize a' * V = A' at *
      omega
  · rintro (h1 | ⟨rfl, h2⟩)
    · have : (a + 1) * V ≤ a' * V := Nat.mul_le_mul_right V h1
      rw [add_one_mul] at this
      generalize a * V = A at *
      generalize a' * V = A' at *
      omega
    · omega

lemma des_offsets_lt {b P Θ V : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (d : Fin b → ℕ)
    (hd : ∑ j, d j ≤ 3) : ∑ j, d j * x j < V := by
  have hV : (0 : ℚ) < V := by exact_mod_cast h.1
  have hz := des_zz_upper hb
  have hσ := des_sig_pos b
  have hε := des_eps0_le (b := b) (by omega)
  have hρ := des_rho b
  have hz0 : 0 ≤ zz b := by have := des_t0_ge (b := b) (b - 1); unfold zz; linarith
  have hN : ∑ j, (d j : ℚ) * t0 b j ≤ 3 * zz b := by
    calc ∑ j, (d j : ℚ) * t0 b j ≤ ∑ j, (d j : ℚ) * zz b :=
          sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (des_t0_le_zz (by omega)) (Nat.cast_nonneg _)
      _ = ((∑ j, d j : ℕ) : ℚ) * zz b := by push_cast; rw [sum_mul]
      _ ≤ 3 * zz b := mul_le_mul_of_nonneg_right (by exact_mod_cast hd) hz0
  have h1 := des_box_sum h d hd
  rw [abs_le] at h1
  have : ((∑ j, d j * x j : ℕ) : ℚ) / V < 1 := by linarith
  have := (div_lt_one hV).1 this
  exact_mod_cast this

/-- in the chamber the order of the positions of macro monomials is the formal order
(column, then `tsum`) -/
theorem chamber_order {b P Θ V ns : ℕ} {x : ℕ → ℕ} (hb : 20 ≤ b) (h : Chamber b P Θ V x) (hΘ : 1 ≤ Θ)
    (E : HighExp ns) (s s' : Var b ns →₀ ℕ) (hs : zdeg s ≤ 3) (hs' : zdeg s' ≤ 3)
    (hm : macroPart s = s) (hm' : macroPart s' = s') :
    mpos V x E s < mpos V x E s' ↔ (s .Y < s' .Y ∨ (s .Y = s' .Y ∧ tsum b s < tsum b s')) := by
  rw [des_mpos_macro E s hm, des_mpos_macro E s' hm']
  have key : ∀ c c' : Fin b → ℕ, ∑ j, c j ≤ 3 → ∑ j, c' j ≤ 3 →
      (∑ j, c j * x j < ∑ j, c' j * x j ↔ ∑ j, (c j : ℚ) * t0 b j < ∑ j, (c' j : ℚ) * t0 b j) := by
    intro c c' hc hc'
    have hV : (0 : ℚ) < V := by exact_mod_cast h.1
    have hε0 := des_eps0_pos b
    have hεV : 0 < eps0 b * V / 2 := by positivity
    by_cases hcc : c = c'
    · subst hcc; simp
    · have hsep := des_sep_counts hb c c' hc hc' hcc
      constructor
      · intro hX
        rcases lt_trichotomy (∑ j, (c j : ℚ) * t0 b j) (∑ j, (c' j : ℚ) * t0 b j) with h1 | h1 | h1
        · exact h1
        · rw [h1, sub_self, abs_zero] at hsep; linarith
        · exfalso
          have := des_chamber_lt hb h c' c hc' hc (Ne.symm hcc) h1
          have hX' : ((∑ j, c j * x j : ℕ) : ℚ) < ((∑ j, c' j * x j : ℕ) : ℚ) := by exact_mod_cast hX
          linarith
      · intro hN
        have := des_chamber_lt hb h c c' hc hc' hcc hN
        have : ((∑ j, c j * x j : ℕ) : ℚ) < ((∑ j, c' j * x j : ℕ) : ℚ) := by linarith
        exact_mod_cast this
  rw [des_lex (des_offsets_lt hb h (fun j => s (.Z j)) hs) (des_offsets_lt hb h (fun j => s' (.Z j)) hs'),
    key (fun j => s (.Z j)) (fun j => s' (.Z j)) hs hs']
  rfl

/-! ### Marginals, IC, the ideal map -/

/-- `Q = 5/b − 3u_0` -/
noncomputable def QQ (b : ℕ) : ℚ := 5 / b - 3 * uu b 0

/-- `Ā`: `Ā_0 = Q`, `Ā_c = (5/b − 3u_c)/2` (`1 ≤ c ≤ p − 1`) -/
noncomputable def Abar (b c : ℕ) : ℚ := if c = 0 then QQ b else (5 / b - 3 * uu b c) / 2

/-- `A_*` -/
noncomputable def Astar (b c : ℕ) : ℚ :=
  if c = 0 then QQ b / (2 * (1 - 3 / 20)) else (1 - QQ b / (2 * (1 - 3 / 20))) / ((b : ℚ) - 2)

/-- `A′ = (Ā − (1 + t_1 − z)A_*)/(z − t_1)` -/
noncomputable def Aprime (b c : ℕ) : ℚ := (Abar b c - (1 + 3 / 20 - zz b) * Astar b c) / (zz b - 3 / 20)

/-- `ε = 1/20` -/
def epsD : ℚ := 1 / 20

/-- `A_l = A′ + ε(e_{l−1} − w)` (`1 ≤ l ≤ p`; `w` indexed by residues `0, …, p − 1`) -/
noncomputable def Al (b l c : ℕ) : ℚ := Aprime b c + epsD * ((if c = l - 1 then 1 else 0) - wt b (c + 1))

/-- the state marginals: `A^{(0)} = A^{(q)} = A_*`, `A^{(l)} = A_l` -/
noncomputable def Amarg (b l c : ℕ) : ℚ := if l = 0 ∨ b ≤ l then Astar b c else Al b l c

/-- **IC(b)** -/
def IC (b : ℕ) : Prop :=
  ∀ c < b - 1, 1 / (2 * ((b : ℚ) - 2)) ≤ Astar b c ∧ ∀ l ∈ Icc 1 (b - 1), 1 / (2 * ((b : ℚ) - 2)) ≤ Al b l c

/-- the square's ideal law `S(t)` (Definition 5.3; `t : Fin b → ℚ`, `t ⟨0⟩ = t_1`, `t ⟨b−1⟩ = t_q`) -/
noncomputable def Sid (b : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ :=
  if c = 0 then (1 - t 0) * Astar b 0
  else if c < b - 1 then
    (1 + t 0 - t (b - 1)) * Astar b c + ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c
  else ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l 0 + (2 * t 0 - t (b - 1)) * Astar b 0

/-- the ideal map `F^id(t) = m(2S(t) + 3u)` -/
noncomputable def Fid (b m : ℕ) (t : ℕ → ℚ) (c : ℕ) : ℚ := m * (2 * Sid b t c + 3 * uu b c)

/-- `ι = (1 + 3/(A_*)_0)/ε` -/
noncomputable def iota (b : ℕ) : ℚ := (1 + 3 / Astar b 0) / epsD

/-! ### DESIGN leg: sums of the marginals, the ideal map -/

lemma des_range_split' (f : ℕ → ℚ) {n : ℕ} (hn : 1 ≤ n) :
    ∑ c ∈ range n, f c = f 0 + ∑ c ∈ range (n - 1), f (c + 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [sum_range_succ', Nat.add_sub_cancel]; ring

lemma des_range_split (f : ℕ → ℚ) {b : ℕ} (hb : 2 ≤ b) :
    ∑ c ∈ range b, f c = f 0 + ∑ c ∈ range (b - 2), f (c + 1) + f (b - 1) := by
  obtain ⟨k, rfl⟩ : ∃ k, b = k + 2 := ⟨b - 2, by omega⟩
  rw [sum_range_succ, sum_range_succ', show k + 2 - 2 = k by omega, show k + 2 - 1 = k + 1 by omega]
  ring

lemma des_sum_Icc_one (f : ℕ → ℚ) (n : ℕ) : ∑ l ∈ Icc 1 n, f l = ∑ l ∈ range n, f (l + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]

lemma des_telescope (f : ℕ → ℚ) (n : ℕ) : ∑ l ∈ Icc 1 n, (f l - f (l - 1)) = f n - f 0 := by
  rw [des_sum_Icc_one]
  simp only [Nat.add_sub_cancel]
  exact sum_range_sub f n

lemma des_telescope_Ico (f : ℕ → ℚ) {j n : ℕ} (h : j ≤ n) :
    ∑ c ∈ Ico j n, (f (c + 1) - f c) = f n - f j := by
  rw [sum_Ico_eq_sum_range]
  have := sum_range_sub (fun k => f (j + k)) (n - j)
  simp only [add_zero, ← add_assoc] at this
  rw [show j + (n - j) = n by omega] at this
  exact this

lemma des_cast_sub2 {b : ℕ} (hb : 2 ≤ b) : ((b - 2 : ℕ) : ℚ) = (b : ℚ) - 2 := by
  rw [Nat.cast_sub hb]; simp

lemma des_Astar_pos_idx {b c : ℕ} (hc : c ≠ 0) : Astar b c = (1 - Astar b 0) / ((b : ℚ) - 2) := by
  unfold Astar; rw [if_neg hc, if_pos rfl]

lemma des_sum_Astar_tail {b : ℕ} (hb : 3 ≤ b) :
    ∑ c ∈ range (b - 2), Astar b (c + 1) = 1 - Astar b 0 := by
  rw [sum_congr rfl (fun c _ => des_Astar_pos_idx (b := b) (c := c + 1) (by omega)), sum_const,
    card_range, nsmul_eq_mul, des_cast_sub2 (by omega)]
  have : (b : ℚ) - 2 ≠ 0 := by
    have : (3 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  field_simp

lemma des_sum_Astar {b : ℕ} (hb : 3 ≤ b) : ∑ c ∈ range (b - 1), Astar b c = 1 := by
  rw [des_range_split' _ (by omega), show b - 1 - 1 = b - 2 by omega, des_sum_Astar_tail hb]; ring

lemma des_sum_Abar {b : ℕ} (hb : 7 ≤ b) : ∑ c ∈ range (b - 1), Abar b c = 1 := by
  have hu := sum_uu hb
  have hs := uu_symm hb
  rw [des_range_split _ (by omega)] at hu
  rw [des_range_split' _ (by omega), show b - 1 - 1 = b - 2 by omega]
  have h1 : ∑ c ∈ range (b - 2), Abar b (c + 1) =
      ∑ c ∈ range (b - 2), (5 / (b : ℚ) / 2 - 3 / 2 * uu b (c + 1)) :=
    sum_congr rfl fun c _ => by unfold Abar; rw [if_neg (by omega)]; ring
  rw [h1, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, ← mul_sum, des_cast_sub2 (by omega)]
  have hb0 : (b : ℚ) ≠ 0 := by positivity
  have h0 : Abar b 0 = 5 / (b : ℚ) - 3 * uu b 0 := by unfold Abar QQ; simp
  rw [h0]
  rw [← hs] at hu
  have h2 : ((b : ℚ) - 2) * (5 / b / 2) = 5 / 2 - 5 / b := by field_simp
  linarith

lemma des_wt_succ {b c : ℕ} : wt b (c + 1) = (t0 b (c + 1) - t0 b c) / (zz b - 3 / 20) := by
  unfold wt; simp

lemma des_sum_wt {b : ℕ} (hb : 2 ≤ b) : ∑ c ∈ range (b - 1), wt b (c + 1) = 1 := by
  simp only [des_wt_succ]
  rw [← sum_div, sum_range_sub (fun j => t0 b j), des_t0_zero]
  exact div_self (des_D_pos hb).ne'

lemma des_sum_Aprime {b : ℕ} (hb : 7 ≤ b) : ∑ c ∈ range (b - 1), Aprime b c = 1 := by
  unfold Aprime
  rw [← sum_div, sum_sub_distrib, ← mul_sum, des_sum_Abar hb, des_sum_Astar (by omega)]
  rw [div_eq_one_iff_eq (des_D_pos (by omega)).ne']
  ring

lemma des_sum_Al {b l : ℕ} (hb : 7 ≤ b) (hl : 1 ≤ l) (hl' : l ≤ b - 1) :
    ∑ c ∈ range (b - 1), Al b l c = 1 := by
  unfold Al
  rw [sum_add_distrib, ← mul_sum, sum_sub_distrib, des_sum_Aprime hb, des_sum_wt (by omega)]
  have : ∑ c ∈ range (b - 1), (if c = l - 1 then (1 : ℚ) else 0) = 1 := by
    rw [sum_ite_eq']; simp; omega
  rw [this]; ring

lemma des_sum_Al_tail {b l : ℕ} (hb : 7 ≤ b) (hl : 1 ≤ l) (hl' : l ≤ b - 1) :
    ∑ c ∈ range (b - 2), Al b l (c + 1) = 1 - Al b l 0 := by
  have := des_sum_Al hb hl hl'
  rw [des_range_split' _ (by omega), show b - 1 - 1 = b - 2 by omega] at this
  linarith

/-- `Σ_l (f_l − f_{l−1}) (A_l)_c` -/
lemma des_sum_Al_mul (f : ℕ → ℚ) {b c : ℕ} (hc : c < b - 1) :
    ∑ l ∈ Icc 1 (b - 1), (f l - f (l - 1)) * Al b l c =
      (f (b - 1) - f 0) * (Aprime b c - epsD * wt b (c + 1)) + epsD * (f (c + 1) - f c) := by
  have h1 : ∀ l ∈ Icc 1 (b - 1), (f l - f (l - 1)) * Al b l c =
      (f l - f (l - 1)) * (Aprime b c - epsD * wt b (c + 1)) +
        epsD * (if l = c + 1 then f (c + 1) - f c else 0) := by
    intro l hl
    rw [mem_Icc] at hl
    unfold Al
    rcases eq_or_ne l (c + 1) with h | h
    · subst h; simp
      ring
    · rw [if_neg (by omega), if_neg h]; ring
  rw [sum_congr rfl h1, sum_add_distrib, ← sum_mul, des_telescope, ← mul_sum, sum_ite_eq']
  rw [if_pos (by rw [mem_Icc]; omega)]

lemma des_Sid_zero (b : ℕ) (t : ℕ → ℚ) : Sid b t 0 = (1 - t 0) * Astar b 0 := by
  unfold Sid; simp

lemma des_Sid_mid {b c : ℕ} (t : ℕ → ℚ) (h1 : c ≠ 0) (h2 : c < b - 1) :
    Sid b t c = (1 + t 0 - t (b - 1)) * Astar b c + ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c := by
  unfold Sid; rw [if_neg h1, if_pos h2]

lemma des_Sid_last {b : ℕ} (t : ℕ → ℚ) (hb : 2 ≤ b) :
    Sid b t (b - 1) = ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l 0 + (2 * t 0 - t (b - 1)) * Astar b 0 := by
  unfold Sid; rw [if_neg (by omega), if_neg (by omega)]

/-- Lemma 5.4 (a), (b) -/
theorem Sid_sum {b : ℕ} (hb : 20 ≤ b) (t : ℕ → ℚ) : ∑ c ∈ range b, Sid b t c = 1 := by
  rw [des_range_split _ (by omega), des_Sid_zero, des_Sid_last t (by omega)]
  have hmid : ∑ c ∈ range (b - 2), Sid b t (c + 1) =
      (1 + t 0 - t (b - 1)) * (1 - Astar b 0) +
        ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * (1 - Al b l 0) := by
    rw [sum_congr rfl (fun c hc => des_Sid_mid t (by omega) (by rw [mem_range] at hc; omega)),
      sum_add_distrib, ← mul_sum, des_sum_Astar_tail (by omega), sum_comm]
    congr 1
    refine sum_congr rfl fun l hl => ?_
    rw [mem_Icc] at hl
    rw [← mul_sum, des_sum_Al_tail (by omega) hl.1 hl.2]
  rw [hmid]
  have hs : ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * (1 - Al b l 0) +
      ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l 0 = t (b - 1) - t 0 := by
    rw [← sum_add_distrib, ← des_telescope]
    exact sum_congr rfl fun l _ => by ring
  linear_combination hs

theorem Fid_t0 {b m : ℕ} (hb : 20 ≤ b) (c : ℕ) (hc : c < b) :
    Fid b m (fun j => t0 b j) c = 5 * m / b := by
  have hD := (des_D_pos (b := b) (by omega)).ne'
  have hb0 : (b : ℚ) ≠ 0 := by positivity
  have hA0 : Astar b 0 = QQ b / (2 * (1 - 3 / 20)) := by unfold Astar; simp
  have hAp : ∀ c, (zz b - 3 / 20) * Aprime b c = Abar b c - (1 + 3 / 20 - zz b) * Astar b c := by
    intro c; unfold Aprime; rw [mul_comm]; exact div_mul_cancel₀ _ hD
  have hw : ∀ c, (zz b - 3 / 20) * wt b (c + 1) = t0 b (c + 1) - t0 b c := by
    intro c; rw [des_wt_succ, mul_comm]; exact div_mul_cancel₀ _ hD
  have hS : ∀ c, c < b - 1 → ∑ l ∈ Icc 1 (b - 1), (t0 b l - t0 b (l - 1)) * Al b l c =
      Abar b c - (1 + 3 / 20 - zz b) * Astar b c := by
    intro c hc
    rw [des_sum_Al_mul (fun j => t0 b j) hc, des_t0_zero, ← hAp]
    have := hw c
    have hz : t0 b (b - 1) = zz b := rfl
    rw [hz]
    linear_combination (-epsD) * this
  unfold Fid
  rcases Nat.eq_zero_or_pos c with rfl | hc0
  · rw [des_Sid_zero, des_t0_zero, hA0]; unfold QQ; field_simp; ring
  · rcases lt_or_eq_of_le (Nat.le_sub_one_of_lt hc) with hc1 | hc1
    · rw [des_Sid_mid _ (by omega) hc1, hS c hc1, des_t0_zero]
      unfold Abar; rw [if_neg (by omega)]
      unfold zz; field_simp; ring
    · subst hc1
      rw [des_Sid_last _ (by omega), hS 0 (by omega), des_t0_zero, ← uu_symm (by omega)]
      have hAb0 : Abar b 0 = QQ b := by simp [Abar]
      rw [hAb0, hA0]; unfold QQ zz; field_simp; ring

/-! ### Consequences of IC -/

lemma des_thr_pos {b : ℕ} (hb : 3 ≤ b) : 0 < 1 / (2 * ((b : ℚ) - 2)) := by
  have : (3 : ℚ) ≤ b := by exact_mod_cast hb
  have : (0 : ℚ) < (b : ℚ) - 2 := by linarith
  positivity

lemma des_ic_Astar {b c : ℕ} (hb : 3 ≤ b) (hic : IC b) (hc : c < b - 1) : 0 < Astar b c :=
  lt_of_lt_of_le (des_thr_pos hb) (hic c hc).1

lemma des_ic_Al {b c l : ℕ} (hb : 3 ≤ b) (hic : IC b) (hc : c < b - 1) (hl : l ∈ Icc 1 (b - 1)) :
    0 < Al b l c :=
  lt_of_lt_of_le (des_thr_pos hb) ((hic c hc).2 l hl)

lemma des_Astar0_le_half {b : ℕ} (hb : 3 ≤ b) (hic : IC b) : Astar b 0 ≤ 1 / 2 := by
  have h := (hic 1 (by omega)).1
  rw [des_Astar_pos_idx (by omega)] at h
  have hx : (0 : ℚ) < (b : ℚ) - 2 := by
    have : (3 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  rw [div_le_div_iff₀ (by positivity) hx] at h
  nlinarith

/-- Lemma 5.4 (c): the Jacobian of `S` in `t_1, …, t_p` (digits `0 … p−1`) has `|J⁻¹ r|_∞ ≤ ι ‖r‖₁`,
stated as a lower bound (F5-D6); `τ (b − 1) = 0` (t_q fixed) -/
theorem jac_lower {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) (hτ : τ (b - 1) = 0) (j : ℕ) (hj : j < b - 1) :
    |τ j| ≤ iota b * ∑ c ∈ range (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| := by
  set R := ∑ c ∈ range (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| with hR
  have hA0 : 0 < Astar b 0 := des_ic_Astar (by omega) hic (by omega)
  have hR0 : 0 ≤ R := sum_nonneg (fun _ _ => abs_nonneg _)
  have hr0 : Sid b (fun i => t i + τ i) 0 - Sid b t 0 = -(τ 0 * Astar b 0) := by
    rw [des_Sid_zero, des_Sid_zero]; ring
  have hle0 : |Sid b (fun i => t i + τ i) 0 - Sid b t 0| ≤ R :=
    single_le_sum (f := fun c => |Sid b (fun i => t i + τ i) c - Sid b t c|)
      (fun _ _ => abs_nonneg _) (mem_range.2 (by omega))
  have hτ0 : |τ 0| ≤ R / Astar b 0 := by
    rw [hr0, abs_neg, abs_mul, abs_of_pos hA0] at hle0
    rw [le_div_iff₀ hA0]; exact hle0
  have hιR : iota b * R = 20 * R + 60 * (R / Astar b 0) := by
    unfold iota epsD; field_simp; ring
  have hRA : 0 ≤ R / Astar b 0 := div_nonneg hR0 hA0.le
  rw [hιR]
  rcases Nat.eq_zero_or_pos j with rfl | hj0
  · linarith
  -- the middle rows
  have hmid : ∀ c, 1 ≤ c → c < b - 1 → epsD * (τ (c + 1) - τ c) =
      (Sid b (fun i => t i + τ i) c - Sid b t c) - τ 0 * (Astar b c - Al b 1 c) := by
    intro c h1 h2
    have e1 : Sid b (fun i => t i + τ i) c - Sid b t c =
        (τ 0 - τ (b - 1)) * Astar b c + ∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l c := by
      rw [des_Sid_mid _ (by omega) h2, des_Sid_mid _ (by omega) h2]
      have : ∑ l ∈ Icc 1 (b - 1), ((t l + τ l) - (t (l - 1) + τ (l - 1))) * Al b l c =
          ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c +
            ∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l c := by
        rw [← sum_add_distrib]; exact sum_congr rfl (fun l _ => by ring)
      rw [this]; ring
    have hAl1 : Al b 1 c = Aprime b c - epsD * wt b (c + 1) := by
      unfold Al; rw [if_neg (by omega)]; ring
    rw [e1, des_sum_Al_mul τ h2, hτ, hAl1]
    ring
  have htel := des_telescope_Ico τ (show j ≤ b - 1 by omega)
  rw [hτ] at htel
  have hsum : epsD * τ j = -∑ c ∈ Ico j (b - 1),
      ((Sid b (fun i => t i + τ i) c - Sid b t c) - τ 0 * (Astar b c - Al b 1 c)) := by
    rw [← sum_congr rfl (fun c hc => hmid c (by rw [mem_Ico] at hc; omega)
      (by rw [mem_Ico] at hc; omega)), ← mul_sum, htel]
    ring
  have hsub : Ico j (b - 1) ⊆ range (b - 1) := by
    intro c hc; rw [mem_Ico] at hc; rw [mem_range]; omega
  have hb1 : ∑ c ∈ Ico j (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| ≤ R :=
    sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => abs_nonneg _)
  have hb2 : ∑ c ∈ Ico j (b - 1), Astar b c ≤ 1 := by
    rw [← des_sum_Astar (b := b) (by omega)]
    exact sum_le_sum_of_subset_of_nonneg hsub
      (fun c hc _ => (des_ic_Astar (by omega) hic (by rw [mem_range] at hc; exact hc)).le)
  have hb3 : ∑ c ∈ Ico j (b - 1), Al b 1 c ≤ 1 := by
    rw [← des_sum_Al (b := b) (l := 1) (by omega) le_rfl (by omega)]
    exact sum_le_sum_of_subset_of_nonneg hsub
      (fun c hc _ => (des_ic_Al (by omega) hic (by rw [mem_range] at hc; exact hc)
        (by rw [mem_Icc]; omega)).le)
  have hbound : |epsD * τ j| ≤ R + |τ 0| * 2 := by
    rw [hsum, abs_neg]
    calc |∑ c ∈ Ico j (b - 1), ((Sid b (fun i => t i + τ i) c - Sid b t c) - τ 0 * (Astar b c - Al b 1 c))|
        ≤ ∑ c ∈ Ico j (b - 1), |(Sid b (fun i => t i + τ i) c - Sid b t c) - τ 0 * (Astar b c - Al b 1 c)| :=
          abs_sum_le_sum_abs _ _
      _ ≤ ∑ c ∈ Ico j (b - 1), (|Sid b (fun i => t i + τ i) c - Sid b t c| +
            |τ 0| * (Astar b c + Al b 1 c)) := by
          refine sum_le_sum fun c hc => ?_
          rw [mem_Ico] at hc
          have ha := (des_ic_Astar (b := b) (c := c) (by omega) hic (by omega)).le
          have hl := (des_ic_Al (b := b) (c := c) (l := 1) (by omega) hic (by omega)
            (by rw [mem_Icc]; omega)).le
          have hk : |Astar b c - Al b 1 c| ≤ Astar b c + Al b 1 c := by
            rw [abs_le]; constructor <;> linarith
          calc _ ≤ |Sid b (fun i => t i + τ i) c - Sid b t c| + |τ 0 * (Astar b c - Al b 1 c)| :=
                abs_sub _ _
            _ ≤ _ := by
                rw [abs_mul]
                exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hk (abs_nonneg _))
      _ = ∑ c ∈ Ico j (b - 1), |Sid b (fun i => t i + τ i) c - Sid b t c| +
            |τ 0| * (∑ c ∈ Ico j (b - 1), Astar b c + ∑ c ∈ Ico j (b - 1), Al b 1 c) := by
          rw [sum_add_distrib, ← mul_sum, sum_add_distrib]
      _ ≤ R + |τ 0| * 2 := by
          have := mul_le_mul_of_nonneg_left (add_le_add hb2 hb3) (abs_nonneg (τ 0))
          linarith
  rw [abs_mul, show |epsD| = 1 / 20 by unfold epsD; norm_num] at hbound
  linarith

lemma des_sum_Icc_abs (τ : ℕ → ℚ) (n : ℕ) :
    ∑ l ∈ Icc 1 n, (|τ l| + |τ (l - 1)|) = 2 * ∑ j ∈ range (n + 1), |τ j| - |τ 0| - |τ n| := by
  rw [sum_add_distrib, des_sum_Icc_one, des_sum_Icc_one]
  simp only [Nat.add_sub_cancel]
  have h1 := sum_range_succ (fun j => |τ j|) n
  have h2 := sum_range_succ' (fun j => |τ j|) n
  linarith

/-- every column of the ideal map moves by at most `3` in `ℓ¹` per unit of `t_j` (Lemma 5.4 (c), last line) -/
theorem Sid_lip {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (t τ : ℕ → ℚ) :
    ∑ c ∈ range b, |Sid b (fun i => t i + τ i) c - Sid b t c| ≤ 3 * ∑ j ∈ range b, |τ j| := by
  set T := ∑ j ∈ range b, |τ j| with hT
  have hA0 : 0 < Astar b 0 := des_ic_Astar (by omega) hic (by omega)
  have hA0h := des_Astar0_le_half (b := b) (by omega) hic
  have hAst : ∀ c, c < b - 1 → 0 ≤ Astar b c := fun c hc => (des_ic_Astar (by omega) hic hc).le
  have hAl : ∀ l ∈ Icc 1 (b - 1), ∀ c, c < b - 1 → 0 ≤ Al b l c :=
    fun l hl c hc => (des_ic_Al (by omega) hic hc hl).le
  have hdl : ∀ c, ∑ l ∈ Icc 1 (b - 1), ((t l + τ l) - (t (l - 1) + τ (l - 1))) * Al b l c -
      ∑ l ∈ Icc 1 (b - 1), (t l - t (l - 1)) * Al b l c =
        ∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l c := by
    intro c; rw [← sum_sub_distrib]; exact sum_congr rfl (fun l _ => by ring)
  have d0 : Sid b (fun i => t i + τ i) 0 - Sid b t 0 = -(τ 0 * Astar b 0) := by
    rw [des_Sid_zero, des_Sid_zero]; ring
  have dmid : ∀ c, c < b - 2 → Sid b (fun i => t i + τ i) (c + 1) - Sid b t (c + 1) =
      (τ 0 - τ (b - 1)) * Astar b (c + 1) + ∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l (c + 1) := by
    intro c hc
    rw [des_Sid_mid _ (by omega) (by omega), des_Sid_mid _ (by omega) (by omega), ← hdl]; ring
  have dlast : Sid b (fun i => t i + τ i) (b - 1) - Sid b t (b - 1) =
      ∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l 0 + (2 * τ 0 - τ (b - 1)) * Astar b 0 := by
    rw [des_Sid_last _ (by omega), des_Sid_last _ (by omega), ← hdl]; ring
  rw [des_range_split _ (by omega), d0, dlast]
  set Δ : ℕ → ℚ := fun l => |τ l - τ (l - 1)|
  have bmid : ∑ c ∈ range (b - 2), |Sid b (fun i => t i + τ i) (c + 1) - Sid b t (c + 1)| ≤
      |τ 0 - τ (b - 1)| * (1 - Astar b 0) + ∑ l ∈ Icc 1 (b - 1), Δ l * (1 - Al b l 0) := by
    calc _ ≤ ∑ c ∈ range (b - 2), (|τ 0 - τ (b - 1)| * Astar b (c + 1) +
            ∑ l ∈ Icc 1 (b - 1), Δ l * Al b l (c + 1)) := by
          refine sum_le_sum fun c hc => ?_
          rw [mem_range] at hc
          rw [dmid c hc]
          refine (abs_add_le _ _).trans (add_le_add ?_ ((abs_sum_le_sum_abs _ _).trans ?_))
          · rw [abs_mul, abs_of_nonneg (hAst _ (by omega))]
          · refine sum_le_sum fun l hl => ?_
            rw [abs_mul, abs_of_nonneg (hAl l hl _ (by omega))]
      _ = |τ 0 - τ (b - 1)| * ∑ c ∈ range (b - 2), Astar b (c + 1) +
            ∑ l ∈ Icc 1 (b - 1), Δ l * ∑ c ∈ range (b - 2), Al b l (c + 1) := by
          rw [sum_add_distrib, ← mul_sum, sum_comm]
          congr 1
          exact sum_congr rfl (fun l _ => (mul_sum _ _ _).symm)
      _ = _ := by
          rw [des_sum_Astar_tail (by omega)]
          congr 1
          refine sum_congr rfl fun l hl => ?_
          rw [mem_Icc] at hl
          rw [des_sum_Al_tail (by omega) hl.1 hl.2]
  have blast : |∑ l ∈ Icc 1 (b - 1), (τ l - τ (l - 1)) * Al b l 0 + (2 * τ 0 - τ (b - 1)) * Astar b 0| ≤
      ∑ l ∈ Icc 1 (b - 1), Δ l * Al b l 0 + |2 * τ 0 - τ (b - 1)| * Astar b 0 := by
    refine (abs_add_le _ _).trans (add_le_add ((abs_sum_le_sum_abs _ _).trans ?_) ?_)
    · refine sum_le_sum fun l hl => ?_
      rw [abs_mul, abs_of_nonneg (hAl l hl _ (by omega))]
    · rw [abs_mul, abs_of_pos hA0]
  have hΔ : ∑ l ∈ Icc 1 (b - 1), Δ l ≤ 2 * T - |τ 0| - |τ (b - 1)| := by
    have := des_sum_Icc_abs τ (b - 1)
    rw [show b - 1 + 1 = b by omega] at this
    rw [← hT] at this
    rw [← this]
    exact sum_le_sum fun l _ => abs_sub _ _
  have hsplit : ∑ l ∈ Icc 1 (b - 1), Δ l * (1 - Al b l 0) + ∑ l ∈ Icc 1 (b - 1), Δ l * Al b l 0 =
      ∑ l ∈ Icc 1 (b - 1), Δ l := by
    rw [← sum_add_distrib]; exact sum_congr rfl fun l _ => by ring
  have h0 : |-(τ 0 * Astar b 0)| = |τ 0| * Astar b 0 := by rw [abs_neg, abs_mul, abs_of_pos hA0]
  have ha : |τ 0| ≤ T := by
    rw [hT]
    exact single_le_sum (f := fun j => |τ j|) (fun _ _ => abs_nonneg _) (mem_range.2 (by omega))
  have e1 : |τ 0 - τ (b - 1)| * (1 - Astar b 0) ≤ (|τ 0| + |τ (b - 1)|) * (1 - Astar b 0) :=
    mul_le_mul_of_nonneg_right (abs_sub _ _) (by linarith)
  have e2 : |2 * τ 0 - τ (b - 1)| * Astar b 0 ≤ (2 * |τ 0| + |τ (b - 1)|) * Astar b 0 := by
    refine mul_le_mul_of_nonneg_right ?_ hA0.le
    calc |2 * τ 0 - τ (b - 1)| ≤ |2 * τ 0| + |τ (b - 1)| := abs_sub _ _
      _ = 2 * |τ 0| + |τ (b - 1)| := by rw [abs_mul]; norm_num
  have e3 : |τ 0| * Astar b 0 ≤ |τ 0| * (1 / 2) := mul_le_mul_of_nonneg_left hA0h (abs_nonneg _)
  rw [h0]
  nlinarith

theorem iota_pos {b : ℕ} (hb : 20 ≤ b) (hic : IC b) : 0 < iota b ∧ iota b ≤ 120 * ((b : ℚ) - 1) := by
  have hA0 : 0 < Astar b 0 := des_ic_Astar (by omega) hic (by omega)
  have hthr := (hic 0 (by omega)).1
  have hx : (20 : ℚ) ≤ b := by exact_mod_cast hb
  have hx2 : (0 : ℚ) < (b : ℚ) - 2 := by linarith
  have h3 : 3 / Astar b 0 ≤ 6 * ((b : ℚ) - 2) := by
    rw [div_le_iff₀ hA0]
    rw [div_le_iff₀ (by positivity)] at hthr
    nlinarith
  unfold iota epsD
  constructor
  · positivity
  · have : 0 ≤ 3 / Astar b 0 := by positivity
    rw [div_le_iff₀ (by norm_num)]
    nlinarith

/-! ### Proposition IC for `b ≥ 4096` (F5-D4 (a)) -/

lemma des_ic_D {b : ℕ} (hb : 4096 ≤ b) :
    (1199 / 10000 : ℚ) ≤ zz b - 3 / 20 ∧ zz b - 3 / 20 ≤ 1201 / 10000 := by
  have hx : (4096 : ℚ) ≤ b := by exact_mod_cast hb
  obtain ⟨hs1, hs2⟩ := des_sig_bounds (b := b) (by omega)
  obtain ⟨hD1, hD2⟩ := des_D_bounds (b := b) (by omega)
  have hσ := des_sig_pos b
  have hsmall : sig b ≤ 1 / 30000 := by
    have := mul_le_mul_of_nonneg_right (show (20473 : ℚ) ≤ 5 * b - 7 by linarith) hσ.le
    linarith
  constructor <;> nlinarith

/-- **Proposition IC** for `b ≥ 4096` (F5-D4) -/
theorem ic_of_large {b : ℕ} (hb : 4096 ≤ b) : IC b := by
  have hb20 : 20 ≤ b := by omega
  have hx : (4096 : ℚ) ≤ b := by exact_mod_cast hb
  have hx2 : (0 : ℚ) < (b : ℚ) - 2 := by linarith
  have hx1 : (0 : ℚ) < (b : ℚ) - 1 := by linarith
  set y : ℚ := 1 / ((b : ℚ) - 2) with hy
  have hy0 : 0 < y := by positivity
  have hthr : 1 / (2 * ((b : ℚ) - 2)) = y / 2 := by rw [hy]; field_simp
  have hinv1 : 999 / 1000 * y ≤ 1 / (b : ℚ) := by
    rw [hy, mul_one_div, div_le_div_iff₀ hx2 (by positivity)]; linarith
  have hinv3 : 1 / ((b : ℚ) - 1) ≤ y := by rw [hy]; exact one_div_le_one_div_of_le hx2 (by linarith)
  have hη : 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) ≤ y / 500 := by
    have e : 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) = 6 / ((b : ℚ) - 1) * y := by rw [hy]; field_simp
    have h6 : 6 / ((b : ℚ) - 1) ≤ 1 / 500 := by rw [div_le_iff₀ hx1]; linarith
    rw [e]
    have := mul_le_mul_of_nonneg_right h6 hy0.le
    linarith
  have hu : ∀ c < b, |uu b c - 1 / (b : ℚ)| ≤ y / 500 := fun c hc => (uu_close (by omega) hc).trans hη
  obtain ⟨hD1, hD2⟩ := des_ic_D hb
  have hDpos : 0 < zz b - 3 / 20 := by linarith
  have h5 : (5 : ℚ) / b = 5 * (1 / b) := by ring
  have hQ : 199 / 100 * y ≤ QQ b ∧ QQ b ≤ 201 / 100 * y := by
    have := hu 0 (by omega)
    rw [abs_le] at this
    have hinv2 : 1 / (b : ℚ) ≤ y := by rw [hy]; exact one_div_le_one_div_of_le hx2 (by linarith)
    unfold QQ; rw [h5]; constructor <;> linarith
  have hA0 : Astar b 0 = QQ b * (10 / 17) := by unfold Astar; norm_num; ring
  have hA0nn : 0 ≤ Astar b 0 := by rw [hA0]; nlinarith
  have hA0le : Astar b 0 ≤ 1 / 2 := by
    have : y ≤ 1 / 4094 := by rw [hy, div_le_div_iff₀ hx2 (by norm_num)]; linarith
    rw [hA0]; nlinarith
  have hAc : ∀ c, c ≠ 0 → Astar b c = (1 - Astar b 0) * y := by
    intro c hc; rw [des_Astar_pos_idx hc, hy]; ring
  have hAp : ∀ c, Aprime b c = (Abar b c - (1 - (zz b - 3 / 20)) * Astar b c) / (zz b - 3 / 20) := by
    intro c; unfold Aprime; ring
  intro c hc
  rw [hthr]
  have hw : wt b (c + 1) ≤ 67 / 64 * y := by
    have := (t0_shape hb20).2.2.2.2 (c + 1) (by rw [mem_Icc]; omega)
    have e : 67 / (64 * ((b : ℚ) - 1)) = 67 / 64 * (1 / ((b : ℚ) - 1)) := by field_simp
    rw [e] at this
    have := mul_le_mul_of_nonneg_left hinv3 (show (0 : ℚ) ≤ 67 / 64 by norm_num)
    linarith
  have hAl_lb : ∀ l ∈ Icc 1 (b - 1), Aprime b c - 1 / 20 * (67 / 64 * y) ≤ Al b l c := by
    intro l _
    unfold Al epsD
    have : (0 : ℚ) ≤ if c = l - 1 then 1 else 0 := by split_ifs <;> norm_num
    linarith
  rcases eq_or_ne c 0 with rfl | hc0
  · constructor
    · rw [hA0]; nlinarith
    · intro l hl
      have hA' : y ≤ Aprime b 0 := by
        rw [hAp, le_div_iff₀ hDpos]
        have hAb : Abar b 0 = QQ b := by simp [Abar]
        rw [hAb]
        have h1 := mul_nonneg hDpos.le hA0nn
        have h2 := mul_le_mul_of_nonneg_left hD2 hy0.le
        rw [hA0] at h1 ⊢
        nlinarith
      have := hAl_lb l hl
      linarith
  · constructor
    · rw [hAc c hc0]; nlinarith [mul_le_mul_of_nonneg_right hA0le hy0.le]
    · intro l hl
      have hAs : Astar b c ≤ y := by rw [hAc c hc0]; nlinarith
      have hAb : 1 / (b : ℚ) - 3 / 2 * (y / 500) ≤ Abar b c := by
        have := hu c (by omega)
        rw [abs_le] at this
        unfold Abar; rw [if_neg hc0, h5]; linarith
      have hA' : 96 / 100 * y ≤ Aprime b c := by
        rw [hAp, le_div_iff₀ hDpos]
        have h1 := mul_le_mul_of_nonneg_left hAs (show 0 ≤ 1 - (zz b - 3 / 20) by linarith)
        have h2 := mul_le_mul_of_nonneg_left hD1 hy0.le
        nlinarith
      have := hAl_lb l hl
      linarith


end Conj5

import F6A.Arith

/-!
# F6A.Inj: injectivity inside each of the five families (abstract)
(BLUEPRINT-F6A §6.2; replaces PROOF-v1 Lemmas 4.2, 5.1–5.3 and hypotheses H1a–H1c, H2). Each lemma is a
"small integer combination" argument: a multiple of `p` of absolute value `< p` is `0`.
-/

namespace F6A

open Finset

/-! ## Auxiliary lemmas (leg A) -/

/-- `2 C(r, 2) = r² - r` in `ℤ` -/
theorem choose2_int (r : ℕ) : 2 * ((r.choose 2 : ℕ) : ℤ) = (r : ℤ) * r - r := by
  induction r with
  | zero => simp
  | succ n ih =>
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast
    linear_combination ih

/-- `0 ≤ 2 C(r, 2) ≤ r²` -/
theorem choose2_bounds (r : ℕ) :
    0 ≤ ((r.choose 2 : ℕ) : ℤ) ∧ 2 * ((r.choose 2 : ℕ) : ℤ) ≤ (r : ℤ) * r := by
  have := choose2_int r
  refine ⟨by positivity, ?_⟩
  have : (0 : ℤ) ≤ r := by positivity
  linarith

/-- a multiple of `p` strictly between `-p` and `p` is `0` -/
theorem mul_p_eq_zero {p : ℤ} (hp : 0 < p) {Q X : ℤ} (h : X = Q * p) (h1 : X < p) (h2 : -p < X) :
    Q = 0 ∧ X = 0 := by
  rcases lt_trichotomy Q 0 with hQ | hQ | hQ
  · exfalso
    have : Q * p ≤ -p := by nlinarith
    linarith
  · subst hQ; simp [h]
  · exfalso
    have : p ≤ Q * p := by nlinarith
    linarith

/-- equal cube digits: `y - y' ≡ ε (mod p)` with `ε ∈ {-1, 0, 1}` -/
theorem cdig_eps {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l l' : ℕ} (h : cdig p y l = cdig p y' l') :
    ∃ ε N : ℤ, -1 ≤ ε ∧ ε ≤ 1 ∧ y - y' - ε = p * N := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have hY0 : 0 ≤ y % p := Int.emod_nonneg _ hp0.ne'
  have hY0' : 0 ≤ y' % p := Int.emod_nonneg _ hp0.ne'
  have e1 := Int.mul_ediv_add_emod y p
  have e2 := Int.mul_ediv_add_emod y' p
  rcases cdig_near hp h with h0 | ⟨h0, -⟩ | ⟨h0, -⟩
  · refine ⟨0, y / p - y' / p, by norm_num, by norm_num, ?_⟩
    unfold Int.ModEq at h0
    linear_combination -e1 + e2 + h0
  · have : y % p = y' % p + 1 := by omega
    refine ⟨1, y / p - y' / p, by norm_num, by norm_num, ?_⟩
    linear_combination -e1 + e2 + this
  · have : y' % p = y % p + 1 := by omega
    refine ⟨-1, y / p - y' / p, by norm_num, by norm_num, ?_⟩
    linear_combination -e1 + e2 - this

/-- the core of `inj_T2`: rows `r ≠ r'` (both `≥ 1`) never give `y - y' ≡ ε` -/
theorem inj_T2_core {p m s v2 : ℕ} {e2 : ℤ} (hp : 1 ≤ p) (h12 : 12 * (v2 : ℤ) = p + e2)
    (hlb : (s : ℤ) ≤ e2 + 66) (he : 0 ≤ e2) (hsz : (m : ℤ) * (e2 + 12 * m) + 12 * s + 12 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (hrr : r ≠ r') {ε N : ℤ} (hε1 : -1 ≤ ε) (hε2 : ε ≤ 1)
    (h : ((i : ℤ) + r * v2 + r.choose 2) - (i' + r' * v2 + r'.choose 2) - ε = p * N) : False := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  obtain ⟨c0, c1⟩ := choose2_bounds r
  obtain ⟨c0', c1'⟩ := choose2_bounds r'
  have q := choose2_int r
  have q' := choose2_int r'
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hrz : (r : ℤ) < m := by exact_mod_cast hr
  have hrz' : (r' : ℤ) < m := by exact_mod_cast hr'
  have h1z : (1 : ℤ) ≤ r := by exact_mod_cast h1
  have h1z' : (1 : ℤ) ≤ r' := by exact_mod_cast h1'
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hi0' : (0 : ℤ) ≤ i' := by positivity
  have hrne : (r : ℤ) ≠ r' := by exact_mod_cast hrr
  have hXp : 12 * ((i : ℤ) - i') + ((r : ℤ) - r') * e2
      + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 12 * ε = (12 * N - ((r : ℤ) - r')) * p := by
    linear_combination 12 * h - ((r : ℤ) - r') * h12
  have hDe1 : ((r : ℤ) - r') * e2 ≤ m * e2 := mul_le_mul_of_nonneg_right (by linarith) he
  have hDe2 : -(m : ℤ) * e2 ≤ ((r : ℤ) - r') * e2 := mul_le_mul_of_nonneg_right (by linarith) he
  have hrm : (r : ℤ) * r ≤ m * m := mul_self_le_mul_self (by positivity) hrz.le
  have hrm' : (r' : ℤ) * r' ≤ m * m := mul_self_le_mul_self (by positivity) hrz'.le
  have hmm1 : 2 * ((r.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hmm2 : 2 * ((r'.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hXlt : 12 * ((i : ℤ) - i') + ((r : ℤ) - r') * e2
      + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 12 * ε < p := by linarith
  have hXgt : -(p : ℤ) < 12 * ((i : ℤ) - i') + ((r : ℤ) - r') * e2
      + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 12 * ε := by linarith
  obtain ⟨hQ, hX0⟩ := mul_p_eq_zero hp0 hXp hXlt hXgt
  have hDN : (r : ℤ) - r' = 12 * N := by linarith
  have hB : 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) = 6 * ((r : ℤ) - r') * (r + r' - 1) := by
    linear_combination 6 * q - 6 * q'
  have hrel12 : 12 * (N * (e2 + 6 * (r + r' - 1))) = 12 * (ε - (i - i')) := by
    linear_combination hX0 - hB - (e2 + 6 * ((r : ℤ) + r' - 1)) * hDN
  have hrel : N * (e2 + 6 * (r + r' - 1)) = ε - (i - i') := by linarith
  rcases lt_trichotomy N 0 with hN | hN | hN
  · have hrr : (r : ℤ) + r' - 1 ≥ 13 := by linarith
    have hT : (0 : ℤ) ≤ e2 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ -1 - N by linarith) hT
    have e : (-1 - N) * (e2 + 6 * ((r : ℤ) + r' - 1))
        = -(e2 + 6 * ((r : ℤ) + r' - 1)) - N * (e2 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith
  · subst hN
    exact hrne (by linarith)
  · have hrr : (r : ℤ) + r' - 1 ≥ 13 := by linarith
    have hT : (0 : ℤ) ≤ e2 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ N - 1 by linarith) hT
    have e : (N - 1) * (e2 + 6 * ((r : ℤ) + r' - 1))
        = N * (e2 + 6 * ((r : ℤ) + r' - 1)) - (e2 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith

/-- a difference of two indices below `s < p` that is a multiple of `p` vanishes -/
theorem idx_eq_of_dvd {p s i i' : ℕ} (hsp : s ≤ p) (hi : i < s) (hi' : i' < s) {N : ℤ}
    (h : (i : ℤ) - i' = p * N) : i = i' := by
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hsz : (s : ℤ) ≤ p := by exact_mod_cast hsp
  have hp0 : (0 : ℤ) < p := by omega
  obtain ⟨hQ, hX⟩ := mul_p_eq_zero hp0 (Q := N) (X := (i : ℤ) - i') (by linarith) (by omega) (by omega)
  omega


/-- the core of `inj_T1`, `inj_T1y`: rows `r ≠ r'` (both `≥ 1`) never give `y - y' ≡ ε` -/
theorem inj_T1_core {p m s w : ℕ} {e1 : ℤ} (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (hrr : r ≠ r') {ε N : ℤ} (hε1 : -1 ≤ ε) (hε2 : ε ≤ 1)
    (h : ((i : ℤ) - r * w - 2 * r.choose 2) - (i' - r' * w - 2 * r'.choose 2) - ε = p * N) :
    False := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  obtain ⟨c0, c1⟩ := choose2_bounds r
  obtain ⟨c0', c1'⟩ := choose2_bounds r'
  have q := choose2_int r
  have q' := choose2_int r'
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hrz : (r : ℤ) < m := by exact_mod_cast hr
  have hrz' : (r' : ℤ) < m := by exact_mod_cast hr'
  have h1z : (1 : ℤ) ≤ r := by exact_mod_cast h1
  have h1z' : (1 : ℤ) ≤ r' := by exact_mod_cast h1'
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hi0' : (0 : ℤ) ≤ i' := by positivity
  have hrne : (r : ℤ) ≠ r' := by exact_mod_cast hrr
  have hXp : 6 * ((i : ℤ) - i') - ((r : ℤ) - r') * e1
      - 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 6 * ε = (6 * N + ((r : ℤ) - r')) * p := by
    linear_combination 6 * h + ((r : ℤ) - r') * h6
  have hDe1 : ((r : ℤ) - r') * e1 ≤ m * e1 := mul_le_mul_of_nonneg_right (by linarith) he
  have hDe2 : -(m : ℤ) * e1 ≤ ((r : ℤ) - r') * e1 := mul_le_mul_of_nonneg_right (by linarith) he
  have hrm : (r : ℤ) * r ≤ m * m := mul_self_le_mul_self (by positivity) hrz.le
  have hrm' : (r' : ℤ) * r' ≤ m * m := mul_self_le_mul_self (by positivity) hrz'.le
  have hmm1 : 2 * ((r.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hmm2 : 2 * ((r'.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hXlt : 6 * ((i : ℤ) - i') - ((r : ℤ) - r') * e1
      - 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 6 * ε < p := by linarith
  have hXgt : -(p : ℤ) < 6 * ((i : ℤ) - i') - ((r : ℤ) - r') * e1
      - 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 6 * ε := by linarith
  obtain ⟨hQ, hX0⟩ := mul_p_eq_zero hp0 hXp hXlt hXgt
  have hDN : (r : ℤ) - r' = -(6 * N) := by linarith
  have hB : 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) = 6 * ((r : ℤ) - r') * (r + r' - 1) := by
    linear_combination 6 * q - 6 * q'
  have hrel6 : 6 * (N * (e1 + 6 * (r + r' - 1))) = 6 * (ε - (i - i')) := by
    linear_combination hX0 + hB + (e1 + 6 * ((r : ℤ) + r' - 1)) * hDN
  have hrel : N * (e1 + 6 * (r + r' - 1)) = ε - (i - i') := by linarith
  rcases lt_trichotomy N 0 with hN | hN | hN
  · have hrr : (r : ℤ) + r' - 1 ≥ 7 := by linarith
    have hT : (0 : ℤ) ≤ e1 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ -1 - N by linarith) hT
    have e : (-1 - N) * (e1 + 6 * ((r : ℤ) + r' - 1))
        = -(e1 + 6 * ((r : ℤ) + r' - 1)) - N * (e1 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith
  · subst hN
    exact hrne (by linarith)
  · have hrr : (r : ℤ) + r' - 1 ≥ 7 := by linarith
    have hT : (0 : ℤ) ≤ e1 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ N - 1 by linarith) hT
    have e : (N - 1) * (e1 + 6 * ((r : ℤ) + r' - 1))
        = N * (e1 + 6 * ((r : ℤ) + r' - 1)) - (e1 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith

/-- the core of `inj_T0` (rows may be `0`): `y ≡ y'` forces the same position -/
theorem inj_T0_core {p m s v0 : ℕ} {e0 : ℤ} (hp : 1 ≤ p) (h12 : 12 * (v0 : ℤ) = p + e0)
    (hodd : e0 % 2 = 1) (hlb : (s : ℤ) ≤ e0 + 30) (he : 0 ≤ e0)
    (hsz : (m : ℤ) * (e0 + 12 * m) + 24 * s < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) {N : ℤ}
    (h : (-2 * (i : ℤ) + r * v0 + r.choose 2) - (-2 * (i' : ℤ) + r' * v0 + r'.choose 2) = p * N) :
    i = i' ∧ r = r' := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  obtain ⟨c0, c1⟩ := choose2_bounds r
  obtain ⟨c0', c1'⟩ := choose2_bounds r'
  have q := choose2_int r
  have q' := choose2_int r'
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hrz : (r : ℤ) < m := by exact_mod_cast hr
  have hrz' : (r' : ℤ) < m := by exact_mod_cast hr'
  have hr0 : (0 : ℤ) ≤ r := by positivity
  have hr0' : (0 : ℤ) ≤ r' := by positivity
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hi0' : (0 : ℤ) ≤ i' := by positivity
  have hXp : ((r : ℤ) - r') * e0 + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) - 24 * ((i : ℤ) - i')
      = (12 * N - ((r : ℤ) - r')) * p := by
    linear_combination 12 * h - ((r : ℤ) - r') * h12
  have hDe1 : ((r : ℤ) - r') * e0 ≤ m * e0 := mul_le_mul_of_nonneg_right (by linarith) he
  have hDe2 : -(m : ℤ) * e0 ≤ ((r : ℤ) - r') * e0 := mul_le_mul_of_nonneg_right (by linarith) he
  have hrm : (r : ℤ) * r ≤ m * m := mul_self_le_mul_self (by positivity) hrz.le
  have hrm' : (r' : ℤ) * r' ≤ m * m := mul_self_le_mul_self (by positivity) hrz'.le
  have hmm1 : 2 * ((r.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hmm2 : 2 * ((r'.choose 2 : ℕ) : ℤ) ≤ m * m := by linarith
  have hXlt : ((r : ℤ) - r') * e0 + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2)
      - 24 * ((i : ℤ) - i') < p := by linarith
  have hXgt : -(p : ℤ) < ((r : ℤ) - r') * e0 + 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2)
      - 24 * ((i : ℤ) - i') := by linarith
  obtain ⟨hQ, hX0⟩ := mul_p_eq_zero hp0 hXp hXlt hXgt
  have hDN : (r : ℤ) - r' = 12 * N := by linarith
  have hB : 12 * (((r.choose 2 : ℕ) : ℤ) - r'.choose 2) = 6 * ((r : ℤ) - r') * (r + r' - 1) := by
    linear_combination 6 * q - 6 * q'
  have hrel12 : 12 * (N * (e0 + 6 * (r + r' - 1))) = 12 * (2 * ((i : ℤ) - i')) := by
    linear_combination hX0 - hB - (e0 + 6 * ((r : ℤ) + r' - 1)) * hDN
  have hrel : N * (e0 + 6 * (r + r' - 1)) = 2 * ((i : ℤ) - i') := by linarith
  have hu : e0 = 2 * (e0 / 2) + 1 := by omega
  have hK : N = 2 * (((i : ℤ) - i') - N * (e0 / 2 + 3 * (r + r' - 1))) := by
    linear_combination hrel - N * hu
  rcases lt_trichotomy N 0 with hN | hN | hN
  · exfalso
    have hN2 : N ≤ -2 := by omega
    have hrr : (r : ℤ) + r' - 1 ≥ 23 := by linarith
    have hT : (0 : ℤ) ≤ e0 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ -2 - N by linarith) hT
    have e : (-2 - N) * (e0 + 6 * ((r : ℤ) + r' - 1))
        = -2 * (e0 + 6 * ((r : ℤ) + r' - 1)) - N * (e0 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith
  · subst hN
    have hrr : r = r' := by
      have : (r : ℤ) = r' := by linarith
      exact_mod_cast this
    subst hrr
    refine ⟨?_, rfl⟩
    have : (i : ℤ) = i' := by linarith
    exact_mod_cast this
  · exfalso
    have hN2 : 2 ≤ N := by omega
    have hrr : (r : ℤ) + r' - 1 ≥ 23 := by linarith
    have hT : (0 : ℤ) ≤ e0 + 6 * (r + r' - 1) := by linarith
    have hm := mul_nonneg (show (0 : ℤ) ≤ N - 2 by linarith) hT
    have e : (N - 2) * (e0 + 6 * ((r : ℤ) + r' - 1))
        = N * (e0 + 6 * ((r : ℤ) + r' - 1)) - 2 * (e0 + 6 * ((r : ℤ) + r' - 1)) := by ring
    rw [e] at hm
    linarith

/-- the core of `inj_S0`, `inj_S1`: `A st + D ≡ 0` with `|A| < s`, `|D| < m` forces `A = D = 0` -/
theorem inj_S_core {p m s st J : ℕ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {A D N : ℤ} (hA1 : -(s : ℤ) < A) (hA2 : A < s) (hD1 : -(m : ℤ) < D)
    (hD2 : D < m) (h : A * st + D = p * N) : A = 0 ∧ D = 0 := by
  have hp0 : (0 : ℤ) < p := by exact_mod_cast hp
  have h3z : 3 * (st : ℤ) = m + 2 * J * p := by exact_mod_cast h3
  have hszz : (s : ℤ) * m + 3 * m < p := by exact_mod_cast hsz
  have hm0 : (0 : ℤ) ≤ m := by positivity
  have hXp : A * m + 3 * D = (3 * N - 2 * J * A) * p := by
    linear_combination 3 * h - A * h3z
  have hAm1 : A * m ≤ (s - 1) * m := mul_le_mul_of_nonneg_right (by linarith) hm0
  have hAm2 : -((s : ℤ) - 1) * m ≤ A * m := mul_le_mul_of_nonneg_right (by linarith) hm0
  obtain ⟨hQ, hX0⟩ := mul_p_eq_zero hp0 hXp (by linarith) (by linarith)
  have hA3 : A % 3 = 0 := by
    rcases hJ with hJ | hJ <;> subst hJ <;> push_cast at hQ <;> omega
  have hAK : A = 3 * (A / 3) := by omega
  have hKD3 : 3 * ((A / 3) * m + D) = 0 := by linear_combination hX0 - m * hAK
  have hKD : (A / 3) * m + D = 0 := by linarith
  rcases lt_trichotomy (A / 3) 0 with hK | hK | hK
  · exfalso
    have := mul_le_mul_of_nonneg_right (show A / 3 ≤ -1 by omega) hm0
    linarith
  · rw [hK] at hKD hAK
    constructor <;> linarith
  · exfalso
    have := mul_le_mul_of_nonneg_right (show 1 ≤ A / 3 by omega) hm0
    linarith

/-- third 0: the values `a - 2i + r v₀ + C(r,2)` are distinct modulo `p` -/
theorem inj_T0 {p m s v0 : ℕ} {e0 a : ℤ} (h12 : 12 * (v0 : ℤ) = p + e0) (hodd : e0 % 2 = 1)
    (hlb : (s : ℤ) ≤ e0 + 30) (he : 0 ≤ e0) (hsz : (m : ℤ) * (e0 + 12 * m) + 24 * s < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : a - 2 * i + r * v0 + r.choose 2 ≡ a - 2 * i' + r' * v0 + r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r' := by
  have hp : 1 ≤ p := by
    have : (0 : ℤ) ≤ (m : ℤ) * (e0 + 12 * m) := by positivity
    have : (0 : ℤ) < p := by
      have : (0 : ℤ) ≤ s := by positivity
      linarith
    exact_mod_cast this
  obtain ⟨N, hN⟩ := h.dvd
  have := inj_T0_core hp h12 hodd hlb he hsz hi' hi hr' hr (N := N) (by linear_combination hN)
  exact ⟨this.1.symm, this.2.symm⟩

/-- third 2: the digits `cdig p (c + i + r v₂ + C(r,2)) (l r)` on rows `r ≥ 1` are distinct -/
theorem inj_T2 {p m s v2 : ℕ} {e2 c : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h12 : 12 * (v2 : ℤ) = p + e2)
    (hlb : (s : ℤ) ≤ e2 + 66) (he : 0 ≤ e2) (hsz : (m : ℤ) * (e2 + 12 * m) + 12 * s + 12 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (c + i + r * v2 + r.choose 2) (l r) = cdig p (c + i' + r' * v2 + r'.choose 2) (l r')) :
    i = i' ∧ r = r' := by
  by_cases hrr : r = r'
  · subst hrr
    refine ⟨?_, rfl⟩
    obtain ⟨N, hN⟩ := (cdig_inj hp h).dvd
    have hsp : s ≤ p := by
      have : (0 : ℤ) ≤ (m : ℤ) * (e2 + 12 * m) := by positivity
      have : (s : ℤ) < p := by linarith
      exact_mod_cast this.le
    exact (idx_eq_of_dvd hsp hi' hi (N := N) (by linear_combination hN)).symm
  · exfalso
    obtain ⟨ε, N, hε1, hε2, hN⟩ := cdig_eps hp h
    exact inj_T2_core hp h12 hlb he hsz hi hi' hr hr' h1 h1' hrr hε1 hε2 (N := N)
      (by linear_combination hN)

/-- third 1: the digits `cdig p (d + i - r w - 2 C(r,2)) (l r)`, `6 w = p + e₁`, on rows `r ≥ 1` -/
theorem inj_T1 {p m s w : ℕ} {e1 d : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (d + i - r * w - 2 * r.choose 2) (l r) = cdig p (d + i' - r' * w - 2 * r'.choose 2) (l r')) :
    i = i' ∧ r = r' := by
  have hsp : s ≤ p := by
    have : (0 : ℤ) ≤ (m : ℤ) * (e1 + 12 * m) := by positivity
    have : (s : ℤ) < p := by linarith
    exact_mod_cast this.le
  by_cases hrr : r = r'
  · subst hrr
    refine ⟨?_, rfl⟩
    obtain ⟨N, hN⟩ := (cdig_inj hp h).dvd
    exact (idx_eq_of_dvd hsp hi' hi (N := N) (by linear_combination hN)).symm
  · exfalso
    obtain ⟨ε, N, hε1, hε2, hN⟩ := cdig_eps hp h
    exact inj_T1_core hp h6 hlb he hsz hi hi' hr hr' h1 h1' hrr hε1 hε2 (N := N)
      (by linear_combination hN)

/-- the pre-carry values of third 1 are distinct modulo `p` (used for the count at the cuts) -/
theorem inj_T1y {p m s w : ℕ} {e1 d : ℤ} (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : d + i - r * w - 2 * r.choose 2 ≡ d + i' - r' * w - 2 * r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r' := by
  have hsp : s ≤ p := by
    have : (0 : ℤ) ≤ (m : ℤ) * (e1 + 12 * m) := by positivity
    have : (s : ℤ) < p := by linarith
    exact_mod_cast this.le
  by_cases hrr : r = r'
  · subst hrr
    refine ⟨?_, rfl⟩
    obtain ⟨N, hN⟩ := (h).dvd
    exact (idx_eq_of_dvd hsp hi' hi (N := N) (by linear_combination hN)).symm
  · exfalso
    obtain ⟨N, hN⟩ := h.dvd
    have hε1 : (-1 : ℤ) ≤ 0 := by norm_num
    have hε2 : (0 : ℤ) ≤ 1 := by norm_num
    exact inj_T1_core hp h6 hlb he hsz hi hi' hr hr' h1 h1' hrr hε1 hε2 (ε := 0) (N := -N)
      (by linear_combination -hN)

/-- squares, upper half: `y₀ + i st + r` with `3 st = m + 2 J p`, `J ∈ {1, 2}` -/
theorem inj_S0 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 + i * st + r ≡ y0 + i' * st + r' [ZMOD p]) : i = i' ∧ r = r' := by
  obtain ⟨N, hN⟩ := h.dvd
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hrz : (r : ℤ) < m := by exact_mod_cast hr
  have hrz' : (r' : ℤ) < m := by exact_mod_cast hr'
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hi0' : (0 : ℤ) ≤ i' := by positivity
  have hr0 : (0 : ℤ) ≤ r := by positivity
  have hr0' : (0 : ℤ) ≤ r' := by positivity
  obtain ⟨hA, hD⟩ := inj_S_core hp h3 hJ hsz (A := ((i' : ℤ) - i)) (D := ((r' : ℤ) - r)) (N := N)
    (by linarith) (by linarith) (by linarith) (by linarith) (by linear_combination hN)
  constructor
  · have : (i : ℤ) = i' := by linarith
    exact_mod_cast this
  · have : (r : ℤ) = r' := by linarith
    exact_mod_cast this

/-- squares, lower half -/
theorem inj_S1 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 - i * st - r ≡ y0 - i' * st - r' [ZMOD p]) : i = i' ∧ r = r' := by
  obtain ⟨N, hN⟩ := h.dvd
  have hiz : (i : ℤ) < s := by exact_mod_cast hi
  have hiz' : (i' : ℤ) < s := by exact_mod_cast hi'
  have hrz : (r : ℤ) < m := by exact_mod_cast hr
  have hrz' : (r' : ℤ) < m := by exact_mod_cast hr'
  have hi0 : (0 : ℤ) ≤ i := by positivity
  have hi0' : (0 : ℤ) ≤ i' := by positivity
  have hr0 : (0 : ℤ) ≤ r := by positivity
  have hr0' : (0 : ℤ) ≤ r' := by positivity
  obtain ⟨hA, hD⟩ := inj_S_core hp h3 hJ hsz (A := -((i' : ℤ) - i)) (D := -((r' : ℤ) - r)) (N := N)
    (by linarith) (by linarith) (by linarith) (by linarith) (by linear_combination hN)
  constructor
  · have : (i : ℤ) = i' := by linarith
    exact_mod_cast this
  · have : (r : ℤ) = r' := by linarith
    exact_mod_cast this

end F6A

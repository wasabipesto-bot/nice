import R8SDefs
import F12S.Next.C0

/-!
# Round 8, leg S5: W2 `middle_runs` (heavy-seven §4 with XII8 Lemmas 1 and 3) (`R8SMiddle`)

For `v + 4 ≤ k < v + min(u, v)` the digit of `n³` at position `k` is `⌊b{Fmid k/m}⌋` (XII8 Lemma 1 for `p = 3` and
Lemma 3: the exponents of `(a z^(u+v) + (c − a) z^v − c)³` above `k` are exactly those above `v`, and `k` is at least
four above the exponent `v`); the high square digits of `a` at addresses `1 … E − 4` are digits of `n²`
(`Next.C0.sq_key`); a nice `n` has no digit of `n²` equal to a digit of `n³` (`Next.C0.word_inj`).

Proof of the cube digit (integer form of XII8 Lemma 1): `m³n³ = P(b)`, `P = P_low + X^(v+w)·G` with
`P_low = −c³ + 3c²(c − a)z^v`, `w = min(u, v)`; with `K = k + 1 ≤ v + w`, `m³n³ = b^K·H + P_low(b)`,
`H = Σ_{f>v} Y_f b^(f−K) ≡ R (mod m³)`, `R = m²·Fmid(k)` (binomial expansion of `(1 + m)^t` mod `m³`), `m ∤ R`
because `R ≡ X (mod m)` and `m ∤ X`; `|P_low(b)| < b^k`, so `C0.floor_key` gives the digit `⌊b·(R mod m³)/m³⌋`.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness F12S.Next.C0

local notation "PC" => Polynomial.C
local notation "PX" => (Polynomial.X : Polynomial ℤ)

/-- `(m + 1)^t ≡ 1 + m·t + m²·C(t, 2) (mod m³)` -/
theorem mid_pow_cube (m : ℤ) (t : ℕ) :
    (m + 1) ^ t ≡ 1 + m * t + m ^ 2 * ((t : ℤ) * ((t : ℤ) - 1) / 2) [ZMOD m ^ 3] := by
  induction t with
  | zero => simp
  | succ t ih =>
    have e := F12S.C70.tri_succ (t : ℤ)
    push_cast
    rw [e, pow_succ (m + 1) t]
    set C := (t : ℤ) * ((t : ℤ) - 1) / 2
    refine (ih.mul_right (m + 1)).trans (Int.modEq_iff_dvd.mpr ⟨-C, ?_⟩)
    ring

/-- the part of the cube polynomial above `z^(v + w)` (exponents shifted by `v + w`, with `v = w + p`, `u = w + q`) -/
noncomputable def midG (a c : ℤ) (w p q : ℕ) : Polynomial ℤ :=
  -3 * PC c * (PC c - PC a) ^ 2 * PX ^ p + (PC c - PC a) ^ 3 * PX ^ (w + 2 * p) + 3 * PC a * PC c ^ 2 * PX ^ q
    - 6 * PC a * PC c * (PC c - PC a) * PX ^ (w + p + q) + 3 * PC a * (PC c - PC a) ^ 2 * PX ^ (2 * w + 2 * p + q)
    - 3 * PC a ^ 2 * PC c * PX ^ (2 * w + p + 2 * q) + 3 * PC a ^ 2 * (PC c - PC a) * PX ^ (3 * w + 2 * p + 2 * q)
    + PC a ^ 3 * PX ^ (4 * w + 2 * p + 3 * q)

/-- the cube polynomial splits at `v`: `P = −c³ + 3c²(c − a)z^v + z^(v+w)·G` -/
theorem mid_poly_split (a c : ℤ) {u v w p q : ℕ} (hv : v = w + p) (hu : u = w + q) :
    (PC a * PX ^ (u + v) + PC (c - a) * PX ^ v - PC c) ^ 3 =
      (PC (-c ^ 3) + PC (3 * c ^ 2 * (c - a)) * PX ^ v) + PX ^ (v + w) * midG a c w p q := by
  subst hv hu
  unfold midG
  simp only [map_neg, map_pow, map_mul, map_sub, map_ofNat]
  ring

/-- the low part of the cube is small: `|−c³ + 3c²(c − a)·V| < b^k` when `4m³ < b⁴` and `b⁴·V ≤ b^k` -/
theorem mid_PL_bound {M a c V B4 Bk : ℤ} (hM : 0 ≤ M) (ha0 : 0 ≤ a) (haM : a ≤ M) (hc0 : 0 ≤ c) (hcM : c ≤ M)
    (hV : 1 ≤ V) (h4 : 4 * M ^ 3 < B4) (hBk : B4 * V ≤ Bk) :
    |-c ^ 3 + 3 * c ^ 2 * (c - a) * V| < Bk := by
  have hc3 : c ^ 3 ≤ M ^ 3 := pow_le_pow_left₀ hc0 hcM 3
  have hc2 : c ^ 2 ≤ M ^ 2 := pow_le_pow_left₀ hc0 hcM 2
  have hc2n : 0 ≤ c ^ 2 := by positivity
  have hc3n : 0 ≤ c ^ 3 := by positivity
  have hM2 : 0 ≤ M ^ 2 := by positivity
  have t1 : c ^ 2 * (c - a) ≤ M ^ 2 * M :=
    (mul_le_mul_of_nonneg_left (by linarith : c - a ≤ M) hc2n).trans (mul_le_mul_of_nonneg_right hc2 hM)
  have t2 : -(M ^ 2 * M) ≤ c ^ 2 * (c - a) := by
    have h1 : c ^ 2 * (-M) ≤ c ^ 2 * (c - a) := mul_le_mul_of_nonneg_left (by linarith) hc2n
    have h2 : M ^ 2 * (-M) ≤ c ^ 2 * (-M) := mul_le_mul_of_nonpos_right hc2 (by linarith)
    linarith
  have hV0 : 0 ≤ V := by linarith
  have u1 : c ^ 2 * (c - a) * V ≤ M ^ 2 * M * V := mul_le_mul_of_nonneg_right t1 hV0
  have u2 : -(M ^ 2 * M) * V ≤ c ^ 2 * (c - a) * V := mul_le_mul_of_nonneg_right t2 hV0
  have u3 : M ^ 3 ≤ M ^ 3 * V := le_mul_of_one_le_right (by positivity) hV
  have u4 : 4 * M ^ 3 * V < B4 * V := mul_lt_mul_of_pos_right h4 (by linarith)
  have e1 : M ^ 2 * M * V = M ^ 3 * V := by ring
  have e2 : -(M ^ 2 * M) * V = -(M ^ 3 * V) := by ring
  have e3 : 3 * c ^ 2 * (c - a) * V = 3 * (c ^ 2 * (c - a) * V) := by ring
  have e4 : 4 * M ^ 3 * V = 4 * (M ^ 3 * V) := by ring
  rw [abs_lt, e3]
  constructor <;> linarith

/-- the floor step of XII8 Lemma 1 (integer form): `m³·N = b^(k+1)·H + P`, `|P| < b^k`, `H ≡ R (mod m³)`,
`R ≡ X (mod m)`, `m ∤ X` ⇒ the digit of `N` at position `k` is `⌊b·(R mod m³)/m³⌋` -/
theorem mid_floor {m N3 kn : ℕ} (hm : 1 ≤ m) {H R X PL : ℤ}
    (hN : (m : ℤ) ^ 3 * (N3 : ℤ) = ((m : ℤ) + 1) ^ (kn + 1) * H + PL) (hPL : |PL| < ((m : ℤ) + 1) ^ kn)
    (hHR : (m : ℤ) ^ 3 ∣ H - R) (hRX : (m : ℤ) ∣ R - X) (hX : ¬ (m : ℤ) ∣ X) :
    ((N3 / (m + 1) ^ kn % (m + 1) : ℕ) : ℤ) = ((m : ℤ) + 1) * (R % (m : ℤ) ^ 3) / (m : ℤ) ^ 3 := by
  set B : ℤ := (m : ℤ) + 1 with hB
  have hm3 : (0 : ℤ) < (m : ℤ) ^ 3 := by positivity
  set r : ℤ := H % (m : ℤ) ^ 3 with hrdef
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hm3.ne'
  have hrlt : r < (m : ℤ) ^ 3 := Int.emod_lt_of_pos _ hm3
  have hRr' : R % (m : ℤ) ^ 3 = r := (Int.modEq_iff_dvd.mpr hHR : R ≡ H [ZMOD (m : ℤ) ^ 3])
  have hrm : ¬ (m : ℤ) ∣ r := by
    intro h
    apply hX
    have h1 : (m : ℤ) ∣ H - r := (dvd_pow_self (m : ℤ) (by norm_num : 3 ≠ 0)).trans
      (Int.modEq_iff_dvd.mp (Int.mod_modEq H _))
    have h2 : (m : ℤ) ∣ H - R := (dvd_pow_self (m : ℤ) (by norm_num : 3 ≠ 0)).trans hHR
    have : X = r + (H - r) - (H - R) - (R - X) := by ring
    rw [this]
    exact ((h.add h1).sub h2).sub hRX
  have hr1 : 0 < r := lt_of_le_of_ne hr0 (fun h => hrm (h ▸ dvd_zero _))
  set b := m + 1 with hb
  have hbB : ((b : ℕ) : ℤ) = B := by rw [hb, hB]; push_cast; ring
  set Nn := N3 % b ^ (kn + 1) with hNn
  set Qt := N3 / b ^ (kn + 1) with hQt
  have hdiv : b ^ (kn + 1) * Qt + Nn = N3 := Nat.div_add_mod _ _
  have hNnlt : Nn < b ^ (kn + 1) := Nat.mod_lt _ (by positivity)
  have hBK : (0 : ℤ) < B ^ (kn + 1) := by positivity
  have hBkn : (0 : ℤ) < B ^ kn := by positivity
  have hBKk : B ^ (kn + 1) = B * B ^ kn := by rw [pow_succ]; ring
  have hBle : B ^ kn ≤ B ^ (kn + 1) := by
    rw [hBKk]; exact le_mul_of_one_le_left hBkn.le (by rw [hB]; linarith [(Nat.cast_nonneg m : (0 : ℤ) ≤ m)])
  set s : ℤ := H - (m : ℤ) ^ 3 * Qt with hs
  have hNnZ : (m : ℤ) ^ 3 * (Nn : ℤ) = B ^ (kn + 1) * s + PL := by
    have h2 : (N3 : ℤ) = B ^ (kn + 1) * Qt + Nn := by rw [← hdiv, ← hbB]; push_cast; ring
    rw [h2] at hN
    rw [hs]; linear_combination hN
  have hNn0 : (0 : ℤ) ≤ (m : ℤ) ^ 3 * (Nn : ℤ) := by positivity
  have hNnlt' : (m : ℤ) ^ 3 * (Nn : ℤ) < (m : ℤ) ^ 3 * B ^ (kn + 1) := by
    apply mul_lt_mul_of_pos_left _ hm3
    rw [← hbB]; exact_mod_cast hNnlt
  have hP1 := (abs_lt.mp hPL).1
  have hP2 := (abs_lt.mp hPL).2
  have hs0 : 0 ≤ s := by
    by_contra h
    have h' : s ≤ -1 := by omega
    have : B ^ (kn + 1) * s ≤ B ^ (kn + 1) * (-1) := mul_le_mul_of_nonneg_left h' hBK.le
    linarith
  have hsle : s ≤ (m : ℤ) ^ 3 := by
    by_contra h
    have h' : (m : ℤ) ^ 3 + 1 ≤ s := by omega
    have : B ^ (kn + 1) * ((m : ℤ) ^ 3 + 1) ≤ B ^ (kn + 1) * s := mul_le_mul_of_nonneg_left h' hBK.le
    have e : B ^ (kn + 1) * ((m : ℤ) ^ 3 + 1) = (m : ℤ) ^ 3 * B ^ (kn + 1) + B ^ (kn + 1) := by ring
    linarith
  have hsr : s % (m : ℤ) ^ 3 = r :=
    (Int.modEq_iff_dvd.mpr ⟨Qt, by rw [hs]; ring⟩ : s ≡ H [ZMOD (m : ℤ) ^ 3])
  have hseq : s = r := by
    rcases lt_or_eq_of_le hsle with h | h
    · rw [← hsr, Int.emod_eq_of_lt hs0 h]
    · exfalso; rw [h, Int.emod_self] at hsr; omega
  have hcop : Nat.Coprime (m ^ 3) b := by
    have : Nat.Coprime m b := Nat.isCoprime_iff_coprime.mp ⟨-1, 1, by rw [hb]; push_cast; ring⟩
    exact this.pow_left 3
  have hfloor : Nn / b ^ kn = b * r.toNat / m ^ 3 := by
    apply floor_key (E := -PL) (by positivity)
    · push_cast
      rw [Int.toNat_of_nonneg hr0, hbB, ← hseq, hNnZ, hBKk]; ring
    · rw [abs_neg]; push_cast; rw [hbB]; exact hPL
    · intro h
      have h1 : m ^ 3 ∣ r.toNat := hcop.dvd_of_dvd_mul_left h
      have h2 : 0 < r.toNat := by omega
      have h3 := Nat.le_of_dvd h2 h1
      have : (r.toNat : ℤ) < ((m ^ 3 : ℕ) : ℤ) := by push_cast; omega
      omega
  have hdig : N3 / b ^ kn % b = Nn / b ^ kn := by
    rw [hNn, pow_succ, Nat.mod_mul_right_div_self]
  rw [hdig, hfloor, hRr']
  push_cast
  rw [Int.toNat_of_nonneg hr0, hbB]

/-- `Fmid k / m = R / m³` with `R = Σ_{f>v} Y_f·(1 + m·t + m²·C(t, 2))`, `t = f − k − 1` -/
theorem mid_real {m a c u v kn : ℕ} (hm : 1 ≤ m) :
    Fmid m a c u v (kn : ℤ) / m =
      (Int.cast (∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), (cubeCoef a c u v f *
        (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) + (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)))) :
          ℝ) / ((m ^ 3 : ℕ) : ℝ) := by
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f) with hfs
  have hC : ∀ f : ℕ, ((((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2 : ℤ) : ℝ) =
      ((f : ℝ) - ((kn : ℤ) : ℝ) - 1) * ((f : ℝ) - ((kn : ℤ) : ℝ) - 2) / 2 := by
    intro f
    rw [Int.cast_div (Int.even_mul_pred_self _).two_dvd (by norm_num)]
    push_cast; ring
  have hRr : (Int.cast (∑ f ∈ fs, (cubeCoef a c u v f * (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) +
      (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)))) : ℝ) =
      ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) + (m : ℝ) * ∑ f ∈ fs, (f : ℝ) * (cubeCoef a c u v f : ℝ) -
        (m : ℝ) * (((kn : ℤ) : ℝ) + 1) * ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) +
        (m : ℝ) ^ 2 * ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) *
          (((f : ℝ) - ((kn : ℤ) : ℝ) - 1) * ((f : ℝ) - ((kn : ℤ) : ℝ) - 2) / 2) := by
    rw [Int.cast_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro f _
    simp only [Int.cast_mul, Int.cast_add, Int.cast_one, Int.cast_pow, Int.cast_natCast]
    rw [hC f]
    push_cast
    ring
  have hm0 : (m : ℝ) ≠ 0 := by positivity
  rw [hRr]
  simp only [Fmid]
  push_cast
  field_simp
  ring

/-- XII8 Lemma 1 (p = 3) and Lemma 3 at the first middle segment: the digit of `n³` at position `k` is
`⌊b{Fmid k/m}⌋` -/
theorem mid_cube_digit {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) {kn : ℕ} (hk1 : v + 4 ≤ kn)
    (hk2 : kn + 1 ≤ v + min u v)
    (hX : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) :
    digit m (Fmid m a c u v (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) kn : ℕ) : ℤ) := by
  have hm0 : 0 < m := by omega
  set w := min u v with hw
  have hwu : w ≤ u := min_le_left _ _
  have hwv : w ≤ v := min_le_right _ _
  obtain ⟨p, hp⟩ : ∃ p, v = w + p := ⟨v - w, by omega⟩
  obtain ⟨q, hq⟩ : ∃ q, u = w + q := ⟨u - w, by omega⟩
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f) with hfs
  set Pz : Polynomial ℤ := (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)) ^ 3 with hPz
  set Plow : Polynomial ℤ := PC (-(c : ℤ) ^ 3) + PC (3 * (c : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ v with hPlow
  have hcc : ∀ f, cubeCoef a c u v f = Pz.coeff f := fun f => rfl
  have hsplit : Pz = Plow + PX ^ (v + w) * midG a c w p q := mid_poly_split (a : ℤ) (c : ℤ) hp hq
  have hcoefLow : ∀ f, f ≤ v → Pz.coeff f = Plow.coeff f := by
    intro f hf
    rw [hsplit, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', if_neg (by omega), add_zero]
  have hcoefHigh : ∀ f, v < f → f < v + w → Pz.coeff f = 0 := by
    intro f h1 h2
    rw [hsplit, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', if_neg (by omega), add_zero]
    have hf0 : f ≠ 0 := by omega
    have hfv : f ≠ v := by omega
    rw [hPlow, Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul_X_pow, if_neg hf0, if_neg hfv,
      add_zero]
  -- the value `m³ n³ = P(b)`
  set B : ℤ := (m : ℤ) + 1 with hB
  have hD := two_run_eq hd
  push_cast at hD
  have hmn : (m : ℤ) * n = a * B ^ (u + v) + ((c : ℤ) - a) * B ^ v - c := by
    rw [hB]; linear_combination hD
  have heval : (m : ℤ) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = Pz.eval B := by
    simp only [hPz, Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_X]
    rw [← hmn]; push_cast; ring
  -- the sum over the exponents above `v`
  have hbase : (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)).natDegree ≤ u + v := by
    refine (Polynomial.natDegree_sub_le _ _).trans (max_le ((Polynomial.natDegree_add_le _ _).trans
      (max_le (Polynomial.natDegree_C_mul_X_pow_le _ _) ((Polynomial.natDegree_C_mul_X_pow_le _ _).trans
        (by omega)))) (by simp))
  have hdeg : Pz.natDegree < 3 * (u + v) + 1 := by
    have h3 : Pz.natDegree ≤ 3 * (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v -
        PC (c : ℤ)).natDegree := Polynomial.natDegree_pow_le
    omega
  have hdegL : Plow.natDegree < v + 1 := by
    have : Plow.natDegree ≤ v := (Polynomial.natDegree_add_le _ _).trans
      (max_le (by simp) (Polynomial.natDegree_C_mul_X_pow_le _ _))
    omega
  have hS : (Finset.range (3 * (u + v) + 1)).filter (fun f => ¬ v < f) = Finset.range (v + 1) := by
    ext f; simp only [mem_filter, mem_range]; omega
  have hhigh : ∑ f ∈ fs, Pz.coeff f * B ^ f = Pz.eval B - Plow.eval B := by
    rw [Polynomial.eval_eq_sum_range' hdeg, Polynomial.eval_eq_sum_range' hdegL,
      ← Finset.sum_filter_add_sum_filter_not (Finset.range (3 * (u + v) + 1)) (fun f => v < f), hS]
    have : ∑ f ∈ Finset.range (v + 1), Pz.coeff f * B ^ f = ∑ f ∈ Finset.range (v + 1), Plow.coeff f * B ^ f :=
      Finset.sum_congr rfl (fun f hf => by rw [hcoefLow f (by simp at hf; omega)])
    rw [this]; ring
  have hPL : Plow.eval B = -(c : ℤ) ^ 3 + 3 * (c : ℤ) ^ 2 * ((c : ℤ) - a) * B ^ v := by
    simp [hPlow]
  -- `H` and `R`
  set H : ℤ := ∑ f ∈ fs, Pz.coeff f * B ^ (f - (kn + 1)) with hH
  set R : ℤ := ∑ f ∈ fs, cubeCoef a c u v f * (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) +
      (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)) with hR
  set X : ℤ := ∑ f ∈ fs, cubeCoef a c u v f with hXdef
  have hHb : B ^ (kn + 1) * H = ∑ f ∈ fs, Pz.coeff f * B ^ f := by
    rw [hH, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro f hf
    have hvf := (Finset.mem_filter.mp hf).2
    by_cases h : f < v + w
    · rw [hcoefHigh f hvf h]; ring
    · rw [mul_left_comm, ← pow_add, show kn + 1 + (f - (kn + 1)) = f by omega]
  have hHR : (m : ℤ) ^ 3 ∣ H - R := by
    rw [hH, hR, ← Finset.sum_sub_distrib]
    apply Finset.dvd_sum
    intro f hf
    rw [hcc f]
    have hvf := (Finset.mem_filter.mp hf).2
    by_cases h : f < v + w
    · rw [hcoefHigh f hvf h]; simp
    · have ht : (f : ℤ) - (kn + 1) = ((f - (kn + 1) : ℕ) : ℤ) := by
        push_cast [Nat.cast_sub (by omega : kn + 1 ≤ f)]; ring
      rw [ht, ← mul_sub]
      exact Dvd.dvd.mul_left (mid_pow_cube (m : ℤ) (f - (kn + 1))).symm.dvd _
  have hRX : (m : ℤ) ∣ R - X := by
    rw [hR, hXdef, ← Finset.sum_sub_distrib]
    apply Finset.dvd_sum
    intro f _
    exact ⟨cubeCoef a c u v f * (((f : ℤ) - (kn + 1)) +
      (m : ℤ) * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)), by ring⟩
  -- the bound on the low part
  have hBv : (1 : ℤ) ≤ B ^ v := one_le_pow₀ (by rw [hB]; linarith [(Nat.cast_nonneg m : (0 : ℤ) ≤ m)])
  have hBk : B ^ 4 * B ^ v ≤ B ^ kn := by
    rw [← pow_add]; exact pow_le_pow_right₀ (by rw [hB]; linarith [(Nat.cast_nonneg m : (0 : ℤ) ≤ m)]) (by omega)
  have hm4 : 4 * (m : ℤ) ^ 3 < B ^ 4 := by
    have h0 : (0 : ℤ) ≤ m := Nat.cast_nonneg m
    have e : B ^ 4 = (m : ℤ) ^ 4 + 4 * (m : ℤ) ^ 3 + 6 * (m : ℤ) ^ 2 + 4 * m + 1 := by rw [hB]; ring
    rw [e]; nlinarith [pow_nonneg h0 4, pow_nonneg h0 2]
  have hPLb : |Plow.eval B| < B ^ kn := by
    rw [hPL]
    exact mid_PL_bound (Nat.cast_nonneg m) (Nat.cast_nonneg a) (by exact_mod_cast ham.le) (Nat.cast_nonneg c)
      (by exact_mod_cast hcm.le) hBv hm4 hBk
  have hN : (m : ℤ) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = ((m : ℤ) + 1) ^ (kn + 1) * H + Plow.eval B := by
    rw [heval, ← hB, hHb, hhigh]; ring
  have hfl := mid_floor (by omega) hN hPLb hHR hRX hX
  rw [mid_real (by omega), rat_digit m (m ^ 3) R (by positivity)]
  show _ = ((n ^ 3 / (m + 1) ^ kn % (m + 1) : ℕ) : ℤ)
  rw [hfl]
  push_cast
  ring

/-- W2 `middle_runs` (XII8 Lemma 3 at the first middle segment `v + 4 ≤ k < v + min(u, v)`): the high square of `a`
misses the middle cube labels `⌊b{Fmid k/m}⌋` -/
theorem middle_runs {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m)
    {E : ℕ} (hE : 8 ≤ E) (hEu : E ≤ u) (hEv : E ≤ v)
    (hX : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) :
    CrossWin m a E 1 1 (Fmid m a c u v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1) := by
  intro j k hj1 hj2 hk1 hk2
  have hm0 : 0 < m := by omega
  obtain ⟨jn, rfl⟩ : ∃ jn : ℕ, j = jn := ⟨j.toNat, by omega⟩
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  have hk1' : v + 4 ≤ kn := by omega
  have hk2' : kn + 1 ≤ v + min u v := by omega
  have hmin : min u v ≤ u := min_le_left _ _
  have hcube := mid_cube_digit (by omega) hd ha1 ham hc1 hcm hk1' hk2' hX
  -- the square digit is a digit of `n²`
  have hD := two_run_eq hd
  set J := jn + 1 with hJ
  have hJu : J + 3 ≤ u := by omega
  have hsqk := sq_key (b := m + 1) (n := n) (L := u + v) (v := v) (a := a) (c := c) (j := J) (by omega)
    (by omega) (by omega) (by omega) (by omega) hD (by omega)
  have hsq : square m a 1 (jn : ℤ) = ((dig (m + 1) (n ^ 2) (2 * (u + v) - J) : ℕ) : ℤ) := by
    rw [← square_high hm0 a jn]
    congr 1
    unfold dig fracDig
    rw [hsqk]
  -- positions inside `n²`, `n³`
  have hlen : len (m + 1) n = u + v := by
    unfold len; rw [hd, List.length_append, List.length_replicate, List.length_replicate]; omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < len (m + 1) n
    omega
  have a3 := PropV.len_cu_ge (by omega) (by omega : 1 ≤ u + v) h1
  have hpos2 : 2 * (u + v) - J < len (m + 1) (n ^ 2) := by
    have hq : (m + 1 - 1) ^ 2 ≤ (m + 1) ^ J * a ^ 2 := by
      calc (m + 1 - 1) ^ 2 ≤ (m + 1) ^ 2 := Nat.pow_le_pow_left (by omega) 2
        _ ≤ (m + 1) ^ J := Nat.pow_le_pow_right (by omega) (by omega)
        _ ≤ (m + 1) ^ J * a ^ 2 := Nat.le_mul_of_pos_right _ (by positivity)
    unfold len
    rw [Nat.lt_digits_length_iff (by omega), ← Nat.one_le_div_iff (Nat.pow_pos (by omega)), hsqk]
    exact (Nat.one_le_div_iff (Nat.pow_pos (by omega))).mpr hq
  have hpos3 : kn < len (m + 1) (n ^ 3) := by omega
  obtain ⟨_, _, i23⟩ := word_inj (by omega : 2 ≤ m + 1) hN
  rw [hcube, hsq]
  intro he
  exact i23 _ _ hpos2 hpos3 (by exact_mod_cast he.symm)

end F12S.R8.S

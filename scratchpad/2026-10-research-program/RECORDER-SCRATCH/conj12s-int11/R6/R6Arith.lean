import R6Base
import Arc
import Denominator

/-!
# Round 6, leg 2: the arithmetic of the relation `Q·x³ = g(mA + u)` (`DESIGN-ROUND6.md` §2.2, group A)

Statements A1 to A9 of the sketch `F12S/sketch/round6/R6Defs.lean`, same names and types (namespace `F12S.R6`).
Texts: PG §§1–2, §4, (5); XII15 Lemmas B, D(i), G; SL §1; NB §4. Package lemmas used: `Lumen.Address.long`
(module `Arc`, for `g ≤ 10` in A9). `Lumen.Projection.den`/`red`/`numer` (module `Denominator`) are unfolded in A3.
-/

set_option linter.unusedVariables false

namespace F12S.R6

open F12S

/-! ## Helpers -/

/-- `m / gcd(m, a·b) = (m / gcd(m, a)) / gcd(m / gcd(m, a), b)` -/
theorem div_gcd_mul (m a b : ℕ) (hm : 0 < m) :
    m / Nat.gcd m (a * b) = (m / Nat.gcd m a) / Nat.gcd (m / Nat.gcd m a) b := by
  have he : 0 < Nat.gcd m a := Nat.gcd_pos_of_pos_left _ hm
  have hcop := Nat.coprime_div_gcd_div_gcd he
  obtain ⟨Z, hZ⟩ := Nat.gcd_dvd_left m a
  obtain ⟨a', ha'⟩ := Nat.gcd_dvd_right m a
  generalize Nat.gcd m a = e at he hcop hZ ha' ⊢
  subst hZ
  subst ha'
  rw [Nat.mul_div_cancel_left Z he, Nat.mul_div_cancel_left a' he] at hcop
  rw [Nat.mul_div_cancel_left Z he]
  rw [mul_assoc, Nat.gcd_mul_left, Nat.Coprime.gcd_mul_left_cancel_right b hcop.symm,
    Nat.mul_div_mul_left _ _ he]

theorem igcd (Z : ℕ) (b : ℤ) : Int.gcd (Z : ℤ) b = Nat.gcd Z b.natAbs := rfl

theorem g_pos {m x : ℕ} (hm : 0 < m) : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm

theorem g_dvd_e (m Q x : ℕ) : gN m x ∣ eN m Q x :=
  Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    ((Nat.gcd_dvd_right m (x ^ 2)).trans
      (dvd_mul_of_dvd_right (pow_dvd_pow x (by norm_num)) _))

theorem Z_mul_e {m Q x : ℕ} : ZN m Q x * eN m Q x = m := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)

theorem Z_pos {m Q x : ℕ} (hm : 0 < m) : 0 < ZN m Q x := by
  have h := @Z_mul_e m Q x
  rcases Nat.eq_zero_or_pos (ZN m Q x) with h0 | h0
  · rw [h0, zero_mul] at h; omega
  · exact h0

/-- `x² = g·y` -/
theorem x2_eq (m x : ℕ) : ∃ y : ℕ, (x : ℤ) ^ 2 = (gN m x : ℤ) * y := by
  obtain ⟨y, hy⟩ := Nat.gcd_dvd_right m (x ^ 2)
  exact ⟨y, by exact_mod_cast hy⟩

/-- cancelling `g`: `Q·(x·y) = mA + u` where `x² = g·y` -/
theorem rel_cancel {m x Q y : ℕ} {A u : ℤ} (hm : 0 < m)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u))
    (hy : (x : ℤ) ^ 2 = (gN m x : ℤ) * y) : (Q : ℤ) * ((x : ℤ) * y) = (m : ℤ) * A + u := by
  have hg : (gN m x : ℤ) ≠ 0 := by exact_mod_cast (g_pos (x := x) hm).ne'
  apply mul_left_cancel₀ hg
  linear_combination hrel - (Q : ℤ) * x * hy

/-- `Z ∣ r(i,j)·(i + jR)` -/
theorem Z_dvd_r_mul {Z : ℕ} (R i j : ℤ) : (Z : ℤ) ∣ (rN Z R i j : ℤ) * (i + j * R) := by
  unfold rN
  have h1 := Int.gcd_dvd_left (Z : ℤ) (i + j * R)
  have h2 := Int.gcd_dvd_right (Z : ℤ) (i + j * R)
  generalize Int.gcd (Z : ℤ) (i + j * R) = G at h1 h2 ⊢
  generalize i + j * R = b at h2 ⊢
  obtain ⟨c, hc⟩ := h2
  have hGZ : G ∣ Z := Int.ofNat_dvd.mp h1
  refine ⟨c, ?_⟩
  rw [hc]
  have : ((Z / G : ℕ) : ℤ) * G = Z := by exact_mod_cast Nat.div_mul_cancel hGZ
  calc ((Z / G : ℕ) : ℤ) * (G * c) = ((Z / G : ℕ) : ℤ) * G * c := by ring
    _ = Z * c := by rw [this]

/-- `Z ≤ |j|·(Z/G)` when `G ∣ Z`, `G ∣ j`, `j ≠ 0` -/
theorem le_abs_mul_div {Z G : ℕ} {j : ℤ} (hGZ : G ∣ Z) (hGj : G ∣ j.natAbs) (hj : j ≠ 0) :
    (Z : ℝ) ≤ |(j : ℝ)| * ((Z / G : ℕ) : ℝ) := by
  have hle : G ≤ j.natAbs := Nat.le_of_dvd (Int.natAbs_pos.mpr hj) hGj
  have hN : Z ≤ j.natAbs * (Z / G) :=
    calc Z = G * (Z / G) := (Nat.mul_div_cancel' hGZ).symm
      _ ≤ j.natAbs * (Z / G) := Nat.mul_le_mul_right _ hle
  have habs : ((j.natAbs : ℕ) : ℝ) = |(j : ℝ)| := by
    rw [Nat.cast_natAbs, Int.cast_abs]
  rw [← habs]
  exact_mod_cast hN

/-! ## A1 -/

/-- A1 (XII15 Lemma G for the table's steps, PG §1): the step of the row `(g, d)` divides `x³/g`, hence
`gcd(g, Q·step)` divides `t`; inputs failing this are impossible -/
theorem step_dvd {m x Q : ℕ} {A u : ℤ} (hm : 0 < m) (hA : Adm m) (hx : 1 ≤ x)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u))
    {s : ℕ} {bs : List ℕ} (hrow : rowTbl (gN m x) (dN m x) = some (s, bs)) :
    (Nat.gcd (gN m x) (Q * s) : ℤ) ∣ u := by
  have hg0 : 0 < gN m x := g_pos hm
  have hgm : gN m x ∣ m := Nat.gcd_dvd_left _ _
  have hgx : gN m x ∣ x ^ 2 := Nat.gcd_dvd_right _ _
  have hcases : (gN m x = 3 ∧ s = 3) ∨ (gN m x = 4 ∧ s = 2) ∨ (gN m x = 7 ∧ s = 7) ∨
      (gN m x = 8 ∧ s = 8) ∨ (gN m x = 9 ∧ s = 3) := by
    generalize gN m x = g at hrow
    generalize dN m x = d at hrow
    unfold rowTbl at hrow
    split at hrow <;> simp_all
  -- g·s ∣ x³
  have key : gN m x * s ∣ x ^ 3 := by
    rcases hcases with ⟨hg, hs⟩ | ⟨hg, hs⟩ | ⟨hg, hs⟩ | ⟨hg, hs⟩ | ⟨hg, hs⟩ <;> rw [hg] at hgx <;>
      rw [hg, hs]
    · obtain ⟨a, ha⟩ := Nat.prime_three.dvd_of_dvd_pow hgx
      exact ⟨3 * a ^ 3, by rw [ha]; ring⟩
    · obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
      exact ⟨a ^ 3, by rw [ha]; ring⟩
    · obtain ⟨a, ha⟩ := (by norm_num : Nat.Prime 7).dvd_of_dvd_pow hgx
      exact ⟨7 * a ^ 3, by rw [ha]; ring⟩
    · obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
      have h2 : 2 ∣ a ^ 2 := by
        rw [ha] at hgx
        have : 4 * 2 ∣ 4 * a ^ 2 := by rw [show 4 * a ^ 2 = (2 * a) ^ 2 by ring]; exact hgx
        exact (Nat.mul_dvd_mul_iff_left (by norm_num)).mp this
      obtain ⟨b, hb⟩ := Nat.prime_two.dvd_of_dvd_pow h2
      exact ⟨b ^ 3, by rw [ha, hb]; ring⟩
    · obtain ⟨a, ha⟩ := Nat.prime_three.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
      exact ⟨a ^ 3, by rw [ha]; ring⟩
  -- Q·s ∣ mA + u
  have h1 : ((Q * s : ℕ) : ℤ) ∣ (m : ℤ) * A + u := by
    obtain ⟨c, hc⟩ := key
    refine ⟨c, ?_⟩
    have hc' : (x : ℤ) ^ 3 = (gN m x : ℤ) * s * c := by exact_mod_cast hc
    have hg : (gN m x : ℤ) ≠ 0 := by exact_mod_cast hg0.ne'
    apply mul_left_cancel₀ hg
    push_cast
    linear_combination -hrel + (Q : ℤ) * hc'
  have hk1 : ((Nat.gcd (gN m x) (Q * s) : ℕ) : ℤ) ∣ (m : ℤ) * A + u :=
    (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)).trans h1
  have hk2 : ((Nat.gcd (gN m x) (Q * s) : ℕ) : ℤ) ∣ (m : ℤ) * A :=
    Dvd.dvd.mul_right (Int.ofNat_dvd.mpr ((Nat.gcd_dvd_left _ _).trans hgm)) A
  have := dvd_sub hk1 hk2
  simpa using this

/-! ## A2 -/

/-- A2 (PG §2): B = gcd(Q,t) = gcd(Q,m); e₋ ∣ e ∣ e₊; g ∣ e -/
theorem e_bounds {m x Q : ℕ} {A u : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) :
    BN Q u.natAbs = Nat.gcd Q m ∧ eLo (dN m x) Q u.natAbs ∣ eN m Q x ∧
      eN m Q x ∣ eHi (gN m x) (dN m x) Q u.natAbs ∧ gN m x ∣ eN m Q x := by
  obtain ⟨y, hy⟩ := x2_eq m x
  have hX := rel_cancel hm hrel hy
  have hQA : IsCoprime (Q : ℤ) A := Int.isCoprime_iff_gcd_eq_one.mpr hco
  -- B = gcd(Q, m)
  have hB : BN Q u.natAbs = Nat.gcd Q m := by
    unfold BN
    apply Nat.dvd_antisymm
    · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
      have hrQ : ((Nat.gcd Q u.natAbs : ℕ) : ℤ) ∣ Q := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)
      have hru : ((Nat.gcd Q u.natAbs : ℕ) : ℤ) ∣ u := Int.ofNat_dvd_left.mpr (Nat.gcd_dvd_right _ _)
      have hmA : ((Nat.gcd Q u.natAbs : ℕ) : ℤ) ∣ (m : ℤ) * A := by
        have : (m : ℤ) * A = Q * ((x : ℤ) * y) - u := by linarith
        rw [this]; exact dvd_sub (dvd_mul_of_dvd_left hrQ _) hru
      have hcop : IsCoprime ((Nat.gcd Q u.natAbs : ℕ) : ℤ) A := hQA.of_isCoprime_of_dvd_left hrQ
      exact Int.ofNat_dvd.mp (hcop.dvd_of_dvd_mul_right hmA)
    · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
      have hqQ : ((Nat.gcd Q m : ℕ) : ℤ) ∣ Q := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)
      have hqm : ((Nat.gcd Q m : ℕ) : ℤ) ∣ m := Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)
      have : u = Q * ((x : ℤ) * y) - m * A := by linarith
      apply Int.ofNat_dvd_left.mp
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_left hqQ _) (dvd_mul_of_dvd_left hqm _)
  refine ⟨hB, ?_, ?_, g_dvd_e m Q x⟩
  · unfold eLo
    apply Nat.lcm_dvd
    · exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
        ((Nat.gcd_dvd_right m (x ^ 3)).trans (dvd_mul_left _ _))
    · rw [hB]
      exact Nat.dvd_gcd (Nat.gcd_dvd_right _ _)
        ((Nat.gcd_dvd_left Q m).trans (dvd_mul_of_dvd_left (dvd_pow_self Q (by norm_num)) _))
  · unfold eHi
    apply Nat.dvd_gcd
    · rw [hB]
      have h1 : eN m Q x ∣ Nat.gcd m (Q ^ 2) * Nat.gcd m (x ^ 3) := gcd_mul_dvd_mul_gcd _ _ _
      have h2 : Nat.gcd m (Q ^ 2) ∣ Nat.gcd m Q * Nat.gcd m Q := by
        rw [sq]; exact gcd_mul_dvd_mul_gcd _ _ _
      have h3 : Nat.gcd m (Q ^ 2) * Nat.gcd m (x ^ 3) ∣ Nat.gcd m Q * Nat.gcd m Q * dN m x :=
        Nat.mul_dvd_mul_right h2 _
      refine h1.trans (h3.trans (dvd_of_eq ?_))
      rw [Nat.gcd_comm Q m]; ring
    · have he1 : (eN m Q x : ℤ) ∣ (m : ℤ) := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)
      have he2 : (eN m Q x : ℤ) ∣ (Q : ℤ) ^ 2 * (x : ℤ) ^ 3 := by
        have := Int.ofNat_dvd.mpr (Nat.gcd_dvd_right m (Q ^ 2 * x ^ 3))
        push_cast at this; exact this
      have : (gN m x : ℤ) * Q * u = (Q : ℤ) ^ 2 * (x : ℤ) ^ 3 - m * ((gN m x : ℤ) * Q * A) := by
        linear_combination -(Q : ℤ) * hrel
      have h3 : (eN m Q x : ℤ) ∣ (gN m x : ℤ) * Q * u := by
        rw [this]; exact dvd_sub he2 (dvd_mul_of_dvd_left he1 _)
      have h4 := Int.ofNat_dvd_left.mp h3
      simpa [Int.natAbs_mul] using h4

/-! ## A3 -/

/-- A3 (PG §2): the reduced denominator of `Q²(i + jR)x³/m` is `Z / gcd(Z, i + jR)`, for every `R` -/
theorem den_eq (m x Q : ℕ) (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (R : ℤ) (i j : ℤ) :
    Lumen.Projection.den m (x : ℤ) R Q (i, j) = rN (ZN m Q x) R i j := by
  show m / Int.gcd ((Q : ℤ) ^ 2 * (i + j * R) * (x : ℤ) ^ 3) (m : ℤ) = rN (ZN m Q x) R i j
  unfold rN ZN eN
  rw [igcd, Int.gcd_comm, igcd]
  have : ((Q : ℤ) ^ 2 * (i + j * R) * (x : ℤ) ^ 3).natAbs =
      Q ^ 2 * x ^ 3 * (i + j * R).natAbs := by
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast]
    ring
  rw [this, div_gcd_mul _ _ _ hm]

/-! ## A4 -/

/-- A4: `R` is a unit modulo `Z` (since `g ∣ e`), so the axes have denominators `Z / gcd(Z, index)` -/
theorem R_unit {m x Q : ℕ} {R : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) : IsCoprime R (ZN m Q x : ℤ) := by
  obtain ⟨y, hy⟩ := x2_eq m x
  obtain ⟨f, hf⟩ := g_dvd_e m Q x
  have hZe := @Z_mul_e m Q x
  rw [hf] at hZe
  have hm' : (m : ℤ) = (ZN m Q x : ℤ) * ((gN m x : ℤ) * f) := by exact_mod_cast hZe.symm
  obtain ⟨c, hc⟩ := hR.dvd
  have hg : (gN m x : ℤ) ≠ 0 := by exact_mod_cast (g_pos (x := x) hm).ne'
  refine ⟨(y : ℤ), (f : ℤ) * c, ?_⟩
  apply mul_left_cancel₀ hg
  linear_combination -hc - R * hy - c * hm'

theorem axis_den {Z : ℕ} {R : ℤ} (hZ : 0 < Z) (hR : IsCoprime R (Z : ℤ)) {j : ℤ} (hj : j ≠ 0) :
    (Z : ℝ) ≤ |(j : ℝ)| * rN Z R 0 j ∧ (Z : ℝ) ≤ |(j : ℝ)| * rN Z R j 0 := by
  constructor
  · unfold rN
    have h1 := Int.gcd_dvd_left (Z : ℤ) (0 + j * R)
    have h2 := Int.gcd_dvd_right (Z : ℤ) (0 + j * R)
    generalize Int.gcd (Z : ℤ) (0 + j * R) = G at h1 h2 ⊢
    have hGZ : G ∣ Z := Int.ofNat_dvd.mp h1
    have hcop : IsCoprime (G : ℤ) R := (hR.of_isCoprime_of_dvd_right h1).symm
    rw [zero_add] at h2
    have hGj : (G : ℤ) ∣ j := hcop.dvd_of_dvd_mul_right h2
    exact le_abs_mul_div hGZ (Int.ofNat_dvd_left.mp hGj) hj
  · unfold rN
    have h1 := Int.gcd_dvd_left (Z : ℤ) (j + 0 * R)
    have h2 := Int.gcd_dvd_right (Z : ℤ) (j + 0 * R)
    generalize Int.gcd (Z : ℤ) (j + 0 * R) = G at h1 h2 ⊢
    have hGZ : G ∣ Z := Int.ofNat_dvd.mp h1
    rw [zero_mul, add_zero] at h2
    exact le_abs_mul_div hGZ (Int.ofNat_dvd_left.mp h2) hj

/-! ## A5, A6 -/

/-- A5 (NB §4, XII15 Lemma D(i)): `Z ∣ r(v)·r(v′)·det(v, v′)` -/
theorem det_dvd' {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (i j i' j' : ℤ) :
    (Z : ℤ) ∣ (rN Z R i j : ℤ) * rN Z R i' j' * (i * j' - i' * j) := by
  have h1 := Z_dvd_r_mul (Z := Z) R i j
  have h2 := Z_dvd_r_mul (Z := Z) R i' j'
  have := dvd_sub (dvd_mul_of_dvd_left h1 ((rN Z R i' j' : ℤ) * j'))
    (dvd_mul_of_dvd_left h2 ((rN Z R i j : ℤ) * j))
  convert this using 1
  ring

/-- A6: on a line, the k-th multiple has denominator `r / gcd(k, r)` -/
theorem den_multiple {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (L n : ℤ) (k : ℕ) (hk : 1 ≤ k) :
    rN Z R (k * L) (k * n) = rN Z R L n / Nat.gcd k (rN Z R L n) := by
  unfold rN
  rw [igcd, igcd]
  have : ((k : ℤ) * L + (k : ℤ) * n * R).natAbs = (L + n * R).natAbs * k := by
    rw [show (k : ℤ) * L + (k : ℤ) * n * R = (L + n * R) * k by ring, Int.natAbs_mul,
      Int.natAbs_natCast]
  rw [this, div_gcd_mul _ _ _ hZ, Nat.gcd_comm k]

/-! ## A7 -/

/-- A7 (PG (5)): along the exceptional line `(L, n)`, `H₀ = Z/r` divides `L³t² + g·n³·Q²` -/
theorem elim5 {m x Q : ℕ} {A u R : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u))
    (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (L n : ℤ) :
    ((ZN m Q x / rN (ZN m Q x) R L n : ℕ) : ℤ) ∣ L ^ 3 * u ^ 2 + (gN m x : ℤ) * n ^ 3 * (Q : ℤ) ^ 2 := by
  have hZpos : 0 < ZN m Q x := Z_pos hm
  have hZm : ZN m Q x ∣ m := ⟨eN m Q x, Z_mul_e.symm⟩
  have hdiv : ZN m Q x / rN (ZN m Q x) R L n = Int.gcd (ZN m Q x : ℤ) (L + n * R) := by
    unfold rN
    exact Nat.div_div_self (Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)) hZpos.ne'
  rw [hdiv]
  have hH1 : (Int.gcd (ZN m Q x : ℤ) (L + n * R) : ℤ) ∣ L + n * R := Int.gcd_dvd_right _ _
  have hH2 : (Int.gcd (ZN m Q x : ℤ) (L + n * R) : ℤ) ∣ (m : ℤ) :=
    (Int.gcd_dvd_left _ _).trans (Int.ofNat_dvd.mpr hZm)
  -- m ∣ R³u² − gQ²
  obtain ⟨y, hy⟩ := x2_eq m x
  have e1 := rel_cancel hm hrel hy
  obtain ⟨c, hc⟩ := hR.dvd
  have key : (m : ℤ) ∣ R ^ 3 * u ^ 2 - (gN m x : ℤ) * (Q : ℤ) ^ 2 := by
    refine ⟨-(R ^ 3 * A * (u + Q * ((x : ℤ) * y))) -
      (Q : ℤ) ^ 2 * c * (R ^ 2 * (y : ℤ) ^ 2 + R * y + 1), ?_⟩
    linear_combination (-(R ^ 3 * (u + Q * ((x : ℤ) * y)))) * e1 +
      (R ^ 3 * (Q : ℤ) ^ 2 * (y : ℤ) ^ 2 - (Q : ℤ) ^ 2 * (R ^ 2 * (y : ℤ) ^ 2 + R * y + 1) * R) * hy -
      (Q : ℤ) ^ 2 * (R ^ 2 * (y : ℤ) ^ 2 + R * y + 1) * hc
  have hid : L ^ 3 * u ^ 2 + (gN m x : ℤ) * n ^ 3 * (Q : ℤ) ^ 2 =
      (L + n * R) * ((L ^ 2 - L * n * R + n ^ 2 * R ^ 2) * u ^ 2) -
        n ^ 3 * (R ^ 3 * u ^ 2 - (gN m x : ℤ) * (Q : ℤ) ^ 2) := by ring
  rw [hid]
  exact dvd_sub (dvd_mul_of_dvd_left hH1 _) (dvd_mul_of_dvd_right (hH2.trans key) _)

/-! ## A8 -/

/-- A8 (PG §4): at g = d = 4 the input Q = 4, t = 8 is impossible -/
theorem no_4_4_4_8 {m x : ℕ} {A u : ℤ} (hm : 0 < m) (hx : 1 ≤ x) (hg : gN m x = 4) (hd : dN m x = 4)
    (hrel : (4 : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd 4 A = 1) (hu : u.natAbs = 8) :
    False := by
  have h4m : 4 ∣ m := hg ▸ Nat.gcd_dvd_left m (x ^ 2)
  have h4x : 4 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
  obtain ⟨w, hw⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) h4x)
  have h8m : ¬ 8 ∣ m := by
    intro h8
    have : 8 ∣ dN m x := Nat.dvd_gcd h8 ⟨w ^ 3, by rw [hw]; ring⟩
    rw [hd] at this; norm_num at this
  have hA : ¬ (2 : ℤ) ∣ A := by
    intro h2
    have := Int.dvd_gcd (show (2 : ℤ) ∣ 4 by norm_num) h2
    rw [hco] at this; norm_num at this
  have hx3 : (x : ℤ) ^ 3 = (m : ℤ) * A + u := by linarith [hrel]
  have hmk : (m : ℤ) = 8 * ((m / 8 : ℕ) : ℤ) + 4 := by omega
  have hAl : A = 2 * (A / 2) + 1 := by omega
  have hxw : (x : ℤ) = 2 * w := by exact_mod_cast hw
  rw [hxw, hmk, hAl] at hx3
  have hu' : u = 8 ∨ u = -8 := by omega
  generalize ((m / 8 : ℕ) : ℤ) = k at hx3
  generalize A / 2 = l at hx3
  have h8 : (8 : ℤ) * (w : ℤ) ^ 3 = 8 * (2 * (k * l) + k + l) + 4 + u := by linear_combination hx3
  generalize (w : ℤ) ^ 3 = P at h8
  generalize k * l = q at h8
  omega

/-! ## A9 -/

/-- A9 (SL §1, XII15 Lemmas B, G): `(g, d)` is one of the seven table rows -/
theorem gd_rows {m x : ℕ} (hm : 440 < m) (hA : Adm m) (hx : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hL : Long (m + 1) x) :
    (gN m x, dN m x) ∈ ([(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)] : List (ℕ × ℕ)) := by
  have hg10 := (Lumen.Address.long hm hx hxm hL).1
  have hgm : gN m x ∣ m := Nat.gcd_dvd_left _ _
  have hgx : gN m x ∣ x ^ 2 := Nat.gcd_dvd_right _ _
  have hdm : dN m x ∣ m := Nat.gcd_dvd_left _ _
  have hdx : dN m x ∣ x ^ 3 := Nat.gcd_dvd_right _ _
  have hgd : gN m x ∣ dN m x := Nat.dvd_gcd hgm (hgx.trans (pow_dvd_pow x (by norm_num)))
  have hdg : dN m x ∣ gN m x * gN m x := by
    have h1 : dN m x ∣ Nat.gcd m (x ^ 2) * Nat.gcd m x := by
      unfold dN; rw [show x ^ 3 = x ^ 2 * x by ring]; exact gcd_mul_dvd_mul_gcd _ _ _
    exact h1.trans (Nat.mul_dvd_mul_left _
      (Nat.dvd_gcd (Nat.gcd_dvd_left _ _) ((Nat.gcd_dvd_right m x).trans (dvd_pow_self x (by norm_num)))))
  have hk : ∀ k, k ∣ m → k ∣ x ^ 2 → k ∣ gN m x := fun k h1 h2 => Nat.dvd_gcd h1 h2
  obtain ⟨h5, h4⟩ := hA
  generalize gN m x = g at *
  generalize dN m x = d at *
  interval_cases g
  · -- g = 2
    exfalso
    obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow hgx
    have h4m : 4 ∣ m := by omega
    have := hk 4 h4m ⟨a ^ 2, by rw [ha]; ring⟩
    norm_num at this
  · -- g = 3
    obtain ⟨a, ha⟩ := Nat.prime_three.dvd_of_dvd_pow hgx
    have hd9 : d ≤ 9 := Nat.le_of_dvd (by norm_num) hdg
    interval_cases d <;> first | decide | exact absurd hdg (by decide) | exact absurd hgd (by decide) | skip
    have := hk 9 (dvd_trans (by norm_num) hdm) ⟨a ^ 2, by rw [ha]; ring⟩
    norm_num at this
  · -- g = 4
    obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
    have hd16 : d ≤ 16 := Nat.le_of_dvd (by norm_num) hdg
    interval_cases d <;> first | decide | exact absurd hdg (by decide) | exact absurd hgd (by decide) | skip
    -- d = 16
    have h16 : 8 * 2 ∣ 8 * a ^ 3 := by
      rw [show 8 * a ^ 3 = (2 * a) ^ 3 by ring, ← ha]; exact hdx
    obtain ⟨b, hb⟩ := Nat.prime_two.dvd_of_dvd_pow ((Nat.mul_dvd_mul_iff_left (by norm_num)).mp h16)
    have := hk 16 hdm ⟨b ^ 2, by rw [ha, hb]; ring⟩
    norm_num at this
  · -- g = 5
    exact absurd (dvd_trans (by norm_num) hgm) h5
  · -- g = 6
    exfalso
    obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
    have h2m : 2 ∣ m := dvd_trans (by norm_num) hgm
    have h4m : 4 ∣ m := by omega
    have := hk 4 h4m ⟨a ^ 2, by rw [ha]; ring⟩
    norm_num at this
  · -- g = 7
    obtain ⟨a, ha⟩ := (by norm_num : Nat.Prime 7).dvd_of_dvd_pow hgx
    have hd49 : d ≤ 49 := Nat.le_of_dvd (by norm_num) hdg
    interval_cases d <;> first | decide | exact absurd hdg (by decide) | exact absurd hgd (by decide) | skip
    have := hk 49 hdm ⟨a ^ 2, by rw [ha]; ring⟩
    norm_num at this
  · -- g = 8
    obtain ⟨a, ha⟩ := Nat.prime_two.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
    have h2 : 2 ∣ a ^ 2 := by
      have : 4 * 2 ∣ 4 * a ^ 2 := by rw [show 4 * a ^ 2 = (2 * a) ^ 2 by ring, ← ha]; exact hgx
      exact (Nat.mul_dvd_mul_iff_left (by norm_num)).mp this
    obtain ⟨b, hb⟩ := Nat.prime_two.dvd_of_dvd_pow h2
    have h16x : 16 ∣ x ^ 2 := ⟨b ^ 2, by rw [ha, hb]; ring⟩
    have hd64 : d ≤ 64 := Nat.le_of_dvd (by norm_num) hdg
    interval_cases d <;> first | decide | exact absurd hdg (by decide) | exact absurd hgd (by decide) | skip
    all_goals
      have := hk 16 (dvd_trans (by norm_num) hdm) h16x
      norm_num at this
  · -- g = 9
    obtain ⟨a, ha⟩ := Nat.prime_three.dvd_of_dvd_pow (dvd_trans (by norm_num) hgx)
    have hd81 : d ≤ 81 := Nat.le_of_dvd (by norm_num) hdg
    interval_cases d <;> first | decide | exact absurd hdg (by decide) | exact absurd hgd (by decide) | skip
    have h81 : 27 * 3 ∣ 27 * a ^ 3 := by
      rw [show 27 * a ^ 3 = (3 * a) ^ 3 by ring, ← ha]; exact hdx
    obtain ⟨b, hb⟩ := Nat.prime_three.dvd_of_dvd_pow ((Nat.mul_dvd_mul_iff_left (by norm_num)).mp h81)
    have := hk 81 hdm ⟨b ^ 2, by rw [ha, hb]; ring⟩
    norm_num at this
  · -- g = 10
    exact absurd (dvd_trans (by norm_num) hgm) h5

end F12S.R6

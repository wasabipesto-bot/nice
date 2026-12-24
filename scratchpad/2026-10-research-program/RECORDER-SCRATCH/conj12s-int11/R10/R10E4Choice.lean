import Mathlib

/-!
# Round 10, leg L11, part 4 (`R10E4Choice`): the choice of `k₀`, `C₀` and of the arc (F §2.3), in integers

With `f(k) = 4P²k + 4Pηk + κ` (`η = ±1`):
* `e4_choice`: some `k ∈ [kL, kU]` and `C` give `5|f(k) − 8P²C| ≤ 6P² + 60P` (F's `|d₀| ≤ .61`);
* `e4_choice_sp`: if `κ = 2P²I₀ + r₀`, `|r₀| ≤ 6P`, then `|f(k) − 8P²C| ≤ 4P(kL+1) + 2P(P − 2kU + 2) + 6P`
  for some `k ∈ [kL, kU]` (the special choice);
* `e4_arc_gen`, `e4_arc_sp`: placement of the residue arc.
Helpers carry the prefix `e4_`.
-/

namespace F12S.R10

lemma e4_fl {a b : ℤ} (hb : 0 < b) : b * (a / b) ≤ a ∧ a < b * (a / b) + b := by
  have h1 := Int.emod_add_mul_ediv a b
  have h2 := Int.emod_nonneg a hb.ne'
  have h3 := Int.emod_lt_of_pos a hb
  constructor <;> linarith

lemma e4_abs5 {x B : ℤ} (h1 : -B ≤ 5 * x) (h2 : 5 * x ≤ B) : 5 * |x| ≤ B := by
  rcases abs_cases x with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> linarith

lemma e4_choice {P η : ℤ} (hP : 100 ≤ P) (hη : η = 1 ∨ η = -1) (κ kL kU : ℤ)
    (hk : kL + 2 * (P / 5) + 4 ≤ kU) :
    ∃ k C : ℤ, kL ≤ k ∧ k ≤ kU ∧
      5 * |4 * P ^ 2 * k + 4 * P * η * k + κ - 8 * P ^ 2 * C| ≤ 6 * P ^ 2 + 60 * P := by
  have hP0 : 0 < P := by omega
  have hP2 : 0 < 4 * P ^ 2 := by positivity
  have h40 : 0 < 40 * P := by omega
  set w0 := 4 * P ^ 2 * kL + 4 * P * η * kL + κ with hw0
  obtain ⟨hJ1, hJ2⟩ := e4_fl (a := w0) hP2
  set J₀ := w0 / (4 * P ^ 2)
  have hP5 := e4_fl (a := P) (b := 5) (by norm_num)
  -- find i ∈ [0, P/5 + 1] and J with 5|w0 + 8Pηi − 4P²J| ≤ 6P² + 40P
  have step : ∃ i J : ℤ, 0 ≤ i ∧ i ≤ P / 5 + 1 ∧
      5 * |w0 + 8 * P * η * i - 4 * P ^ 2 * J| ≤ 6 * P ^ 2 + 40 * P := by
    by_cases c1 : 5 * (w0 - 4 * P ^ 2 * J₀) ≤ 6 * P ^ 2
    · refine ⟨0, J₀, le_rfl, by omega, ?_⟩
      refine e4_abs5 ?_ ?_ <;> nlinarith
    by_cases c2 : 5 * (4 * P ^ 2 * (J₀ + 1) - w0) ≤ 6 * P ^ 2
    · refine ⟨0, J₀ + 1, le_rfl, by omega, ?_⟩
      refine e4_abs5 ?_ ?_ <;> nlinarith
    push_neg at c1 c2
    rcases hη with rfl | rfl
    · obtain ⟨hi1, hi2⟩ := e4_fl (a := 5 * (4 * P ^ 2 * (J₀ + 1) - w0) - 6 * P ^ 2) h40
      set i := (5 * (4 * P ^ 2 * (J₀ + 1) - w0) - 6 * P ^ 2) / (40 * P)
      have hi0 : 0 ≤ i := by
        by_contra hneg; push_neg at hneg
        have : 40 * P * i ≤ 40 * P * (-1) := mul_le_mul_of_nonneg_left (by omega) h40.le
        nlinarith
      have hiP : i ≤ P / 5 + 1 := by
        by_contra hbig; push_neg at hbig
        have : 40 * P * (P / 5 + 2) ≤ 40 * P * i := mul_le_mul_of_nonneg_left (by omega) h40.le
        nlinarith
      refine ⟨i, J₀ + 1, hi0, hiP, ?_⟩
      refine e4_abs5 ?_ ?_ <;> nlinarith
    · obtain ⟨hi1, hi2⟩ := e4_fl (a := 5 * (w0 - 4 * P ^ 2 * J₀) - 6 * P ^ 2) h40
      set i := (5 * (w0 - 4 * P ^ 2 * J₀) - 6 * P ^ 2) / (40 * P)
      have hi0 : 0 ≤ i := by
        by_contra hneg; push_neg at hneg
        have : 40 * P * i ≤ 40 * P * (-1) := mul_le_mul_of_nonneg_left (by omega) h40.le
        nlinarith
      have hiP : i ≤ P / 5 + 1 := by
        by_contra hbig; push_neg at hbig
        have : 40 * P * (P / 5 + 2) ≤ 40 * P * i := mul_le_mul_of_nonneg_left (by omega) h40.le
        nlinarith
      refine ⟨i, J₀, hi0, hiP, ?_⟩
      refine e4_abs5 ?_ ?_ <;> nlinarith
  obtain ⟨i, J, hi0, hiP, hb⟩ := step
  rcases Int.even_or_odd J with ⟨u, hu⟩ | ⟨u, hu⟩
  · refine ⟨kL + 2 * i, i + u, by omega, by omega, ?_⟩
    have e : 4 * P ^ 2 * (kL + 2 * i) + 4 * P * η * (kL + 2 * i) + κ - 8 * P ^ 2 * (i + u) =
        w0 + 8 * P * η * i - 4 * P ^ 2 * J := by rw [hw0, hu]; ring
    rw [e]; exact hb.trans (by linarith)
  · refine ⟨kL + 2 * i + 1, i + u + 1, by omega, by omega, ?_⟩
    have e : 4 * P ^ 2 * (kL + 2 * i + 1) + 4 * P * η * (kL + 2 * i + 1) + κ - 8 * P ^ 2 * (i + u + 1) =
        (w0 + 8 * P * η * i - 4 * P ^ 2 * J) + 4 * P * η := by rw [hw0, hu]; ring
    rw [e]
    have hηa : |4 * P * η| = 4 * P := by rcases hη with rfl | rfl <;> simp [abs_of_pos hP0] <;> omega
    calc 5 * |w0 + 8 * P * η * i - 4 * P ^ 2 * J + 4 * P * η|
        ≤ 5 * (|w0 + 8 * P * η * i - 4 * P ^ 2 * J| + |4 * P * η|) := by
          have := abs_add_le (w0 + 8 * P * η * i - 4 * P ^ 2 * J) (4 * P * η); linarith
      _ ≤ 6 * P ^ 2 + 60 * P := by rw [hηa]; linarith

lemma e4_choice_sp {P η : ℤ} (hP : 100 ≤ P) (hη : η = 1 ∨ η = -1) (I₀ r₀ kL kU : ℤ)
    (hr₀ : |r₀| ≤ 6 * P) (hkL : 0 ≤ kL) (hkU : kL + 2 ≤ kU) (hkP : 2 * kU ≤ P) (B : ℤ)
    (hB1 : 4 * P * (kL + 1) ≤ B) (hB2 : 2 * P * (P - 2 * kU + 2) ≤ B) :
    ∃ k C : ℤ, kL ≤ k ∧ k ≤ kU ∧
      |4 * P ^ 2 * k + 4 * P * η * k + (2 * P ^ 2 * I₀ + r₀) - 8 * P ^ 2 * C| ≤ B + 6 * P := by
  have hP0 : 0 < P := by omega
  obtain ⟨hr1, hr2⟩ := abs_le.mp hr₀
  rcases Int.even_or_odd I₀ with ⟨v, hv⟩ | ⟨v, hv⟩
  · -- k near kL, with 2k + I₀ ≡ 0 (mod 4)
    have : ∃ k, (k = kL ∨ k = kL + 1) ∧ (2 * k + I₀) % 4 = 0 := by
      by_cases h : (2 * kL + I₀) % 4 = 0
      · exact ⟨kL, Or.inl rfl, h⟩
      · exact ⟨kL + 1, Or.inr rfl, by omega⟩
    obtain ⟨k, hk, hk4⟩ := this
    refine ⟨k, (2 * k + I₀) / 4, by omega, by omega, ?_⟩
    have hq : 2 * k + I₀ = 4 * ((2 * k + I₀) / 4) := by omega
    have e : 4 * P ^ 2 * k + 4 * P * η * k + (2 * P ^ 2 * I₀ + r₀) - 8 * P ^ 2 * ((2 * k + I₀) / 4) =
        4 * P * η * k + r₀ := by linear_combination (2 * P ^ 2) * hq
    rw [e]
    have hk0 : 0 ≤ k := by omega
    have hkk : k ≤ kL + 1 := by omega
    have h1 : |4 * P * η * k| ≤ 4 * P * (kL + 1) := by
      rcases hη with rfl | rfl
      · rw [abs_of_nonneg (by positivity)]; nlinarith
      · rw [abs_of_nonpos (by nlinarith)]; nlinarith
    have := abs_add_le (4 * P * η * k) r₀
    linarith
  · -- k near kU, with 2k + I₀ + η ≡ 0 (mod 4)
    have : ∃ k, (k = kU ∨ k = kU - 1) ∧ (2 * k + I₀ + η) % 4 = 0 := by
      by_cases h : (2 * kU + I₀ + η) % 4 = 0
      · exact ⟨kU, Or.inl rfl, h⟩
      · refine ⟨kU - 1, Or.inr rfl, ?_⟩
        rcases hη with rfl | rfl <;> omega
    obtain ⟨k, hk, hk4⟩ := this
    refine ⟨k, (2 * k + I₀ + η) / 4, by omega, by omega, ?_⟩
    have hq : 2 * k + I₀ + η = 4 * ((2 * k + I₀ + η) / 4) := by omega
    have e : 4 * P ^ 2 * k + 4 * P * η * k + (2 * P ^ 2 * I₀ + r₀) - 8 * P ^ 2 * ((2 * k + I₀ + η) / 4) =
        -(2 * P * η * (P - 2 * k)) + r₀ := by
      linear_combination (2 * P ^ 2) * hq
    rw [e]
    have hk1 : 0 ≤ P - 2 * k := by omega
    have hk2 : P - 2 * k ≤ P - 2 * kU + 2 := by omega
    have h1 : |-(2 * P * η * (P - 2 * k))| ≤ 2 * P * (P - 2 * kU + 2) := by
      rw [abs_neg]
      rcases hη with rfl | rfl
      · rw [abs_of_nonneg (by positivity)]; nlinarith
      · rw [abs_of_nonpos (by nlinarith)]; nlinarith
    have := abs_add_le (-(2 * P * η * (P - 2 * k))) r₀
    linarith

/-- the arc conditions at an offset `j` -/
def e4_inArc (P H δ₀ j : ℤ) : Prop :=
  0 ≤ j ∧ j ≤ P - 1 ∧ P + 8 * P * H - δ₀ ≤ 2 * P * j ∧ 2 * P * j ≤ 2 * P ^ 2 - 3 * P - δ₀ - 8 * P * H

lemma e4_arc_gen {P H R δ₀ : ℤ} (hP : 0 < P) (hH : 0 ≤ H) (hR : 0 ≤ R)
    (hA : |δ₀| + 5 * P + 8 * P * H + 4 * P * R ≤ 2 * P ^ 2)
    (hB : 6 * P + 16 * P * H + 4 * P * R ≤ 2 * P ^ 2) :
    ∃ j₀ : ℤ, ∀ j, j₀ - R ≤ j → j ≤ j₀ + R → e4_inArc P H δ₀ j := by
  have h2P : 0 < 2 * P := by omega
  obtain ⟨hd1, hd2⟩ := abs_le.mp (le_refl |δ₀|)
  have hPH : 0 ≤ P * H := by positivity
  have hPR : 0 ≤ P * R := by positivity
  rcases le_total 0 δ₀ with hδ | hδ
  · rw [abs_of_nonneg hδ] at hA
    obtain ⟨hq1, hq2⟩ := e4_fl (a := 2 * P ^ 2 - 3 * P - δ₀ - 8 * P * H) h2P
    set q := (2 * P ^ 2 - 3 * P - δ₀ - 8 * P * H) / (2 * P)
    have hq0 : 0 < q - 2 * R := by
      by_contra hneg; push_neg at hneg
      have : 2 * P * (q - 2 * R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2P.le hneg
      nlinarith
    have hqP : q ≤ P - 2 := by
      by_contra hbig; push_neg at hbig
      have : 2 * P * (P - 1) ≤ 2 * P * q := mul_le_mul_of_nonneg_left (by omega) h2P.le
      nlinarith
    refine ⟨q - R, fun j hj1 hj2 => ⟨by omega, by omega, ?_, ?_⟩⟩
    · have : 2 * P * (q - 2 * R) ≤ 2 * P * j := mul_le_mul_of_nonneg_left (by omega) h2P.le
      nlinarith
    · have : 2 * P * j ≤ 2 * P * q := mul_le_mul_of_nonneg_left (by omega) h2P.le
      linarith
  · rw [abs_of_nonpos hδ] at hA
    obtain ⟨hq1, hq2⟩ := e4_fl (a := P + 8 * P * H - δ₀ + 2 * P - 1) h2P
    set q := (P + 8 * P * H - δ₀ + 2 * P - 1) / (2 * P)
    have hq0 : 0 < q := by
      by_contra hneg; push_neg at hneg
      have : 2 * P * q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2P.le hneg
      nlinarith
    have hqP : q + 2 * R ≤ P - 1 := by
      by_contra hbig; push_neg at hbig
      have : 2 * P * P ≤ 2 * P * (q + 2 * R) := mul_le_mul_of_nonneg_left (by omega) h2P.le
      nlinarith
    refine ⟨q + R, fun j hj1 hj2 => ⟨by omega, by omega, ?_, ?_⟩⟩
    · have : 2 * P * q ≤ 2 * P * j := mul_le_mul_of_nonneg_left (by omega) h2P.le
      nlinarith
    · have : 2 * P * j ≤ 2 * P * (q + 2 * R) := mul_le_mul_of_nonneg_left (by omega) h2P.le
      nlinarith

/-- the special placement: an arc offset `j₀` and a square centre `p₀` in its window, aligned modulo `P` -/
lemma e4_arc_sp {P H S δ₀ σ c pmin room : ℤ} (hP : 0 < P) (hH : 0 ≤ H) (hS : 0 ≤ S)
    (hroomP : room < P) (hδ : |δ₀| ≤ 8 * P * H + 14 * P) (hgap : 2 * S + 8 * H + 11 ≤ room) :
    ∃ j₀ p₀ : ℤ, pmin ≤ p₀ ∧ p₀ ≤ pmin + room ∧ (c + p₀ - σ - j₀) % P = 0 ∧
      ∀ j, j₀ - S ≤ j → j ≤ j₀ + S → e4_inArc P H δ₀ j := by
  have h2P : 0 < 2 * P := by omega
  have hPH : 0 ≤ P * H := by positivity
  obtain ⟨hd1, hd2⟩ := abs_le.mp hδ
  obtain ⟨hu1, hu2⟩ := e4_fl (a := 2 * P ^ 2 - 3 * P - δ₀ - 8 * P * H) h2P
  set q := (2 * P ^ 2 - 3 * P - δ₀ - 8 * P * H) / (2 * P)
  obtain ⟨hl1, hl2⟩ := e4_fl (a := P + 8 * P * H - δ₀ + 2 * P - 1) h2P
  set q' := (P + 8 * P * H - δ₀ + 2 * P - 1) / (2 * P)
  have hin : ∀ j, max 0 q' ≤ j → j ≤ min (P - 1) q → e4_inArc P H δ₀ j := by
    intro j h1 h2
    have h1a : 0 ≤ j := le_trans (le_max_left _ _) h1
    have h1b : q' ≤ j := le_trans (le_max_right _ _) h1
    have h2a : j ≤ P - 1 := le_trans h2 (min_le_left _ _)
    have h2b : j ≤ q := le_trans h2 (min_le_right _ _)
    refine ⟨h1a, h2a, ?_, ?_⟩
    · have : 2 * P * q' ≤ 2 * P * j := mul_le_mul_of_nonneg_left h1b h2P.le
      linarith
    · have : 2 * P * j ≤ 2 * P * q := mul_le_mul_of_nonneg_left h2b h2P.le
      linarith
  have f1 : P - 4 - 8 * H ≤ q - q' := by
    by_contra hc; push_neg at hc
    have : 2 * P * (q - q') ≤ 2 * P * (P - 5 - 8 * H) := mul_le_mul_of_nonneg_left (by omega) h2P.le
    nlinarith
  have f2 : q' ≤ 0 → P - 9 - 8 * H ≤ q := by
    intro hq'
    have : 2 * P * q' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h2P.le hq'
    by_contra hc; push_neg at hc
    have : 2 * P * q ≤ 2 * P * (P - 10 - 8 * H) := mul_le_mul_of_nonneg_left (by omega) h2P.le
    nlinarith
  have f3 : P - 1 ≤ q → q' ≤ 8 * H + 10 := by
    intro hq
    have : 2 * P * (P - 1) ≤ 2 * P * q := mul_le_mul_of_nonneg_left hq h2P.le
    by_contra hc; push_neg at hc
    have : 2 * P * (8 * H + 11) ≤ 2 * P * q' := mul_le_mul_of_nonneg_left (by omega) h2P.le
    nlinarith
  have hlen : P - 11 - 8 * H ≤ min (P - 1) q - max 0 q' := by
    rcases le_total q' 0 with h1 | h1 <;> rcases le_total q (P - 1) with h2 | h2
    · rw [max_eq_left h1, min_eq_right h2]; have := f2 h1; omega
    · rw [max_eq_left h1, min_eq_left h2]; omega
    · rw [max_eq_right h1, min_eq_right h2]; omega
    · rw [max_eq_right h1, min_eq_left h2]; have := f3 h2; omega
  set Lb := max 0 q'
  set Ub := min (P - 1) q
  set jb := Lb + S
  have hr := Int.emod_add_mul_ediv (σ + jb - c - pmin) P
  have hr0 : 0 ≤ (σ + jb - c - pmin) % P := Int.emod_nonneg _ hP.ne'
  have hrP : (σ + jb - c - pmin) % P < P := Int.emod_lt_of_pos _ hP
  set r := (σ + jb - c - pmin) % P
  set m := (σ + jb - c - pmin) / P
  by_cases hroom : r ≤ room
  · refine ⟨jb, pmin + r, by omega, by omega, ?_, fun j h1 h2 => hin j (by omega) (by omega)⟩
    exact Int.emod_eq_zero_of_dvd ⟨-m, by linarith⟩
  · push_neg at hroom
    refine ⟨jb + (P - r), pmin, le_rfl, by omega, ?_, fun j h1 h2 => hin j (by omega) (by omega)⟩
    exact Int.emod_eq_zero_of_dvd ⟨-m - 1, by linarith⟩

end F12S.R10

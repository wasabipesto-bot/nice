import DigitSumCore.Fourier

/-!
# Major arcs carry little envelope mass (BLUEPRINT §3.6; PROOF Lemma 4.1, D3)

`g i a` is the weight of the value `a` of the digit of `h` with index `i` (low end).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- (A10) two different rationals with denominators `≤ Q` are `1/Q²` apart -/
theorem rat_sep {r r' : ℚ} {Q : ℕ} (hr : r.den ≤ Q) (hr' : r'.den ≤ Q) (hne : r ≠ r') :
    1 / (Q : ℝ) ^ 2 ≤ |(r : ℝ) - r'| := by
  have hd : (0 : ℝ) < r.den := by exact_mod_cast r.pos
  have hd' : (0 : ℝ) < r'.den := by exact_mod_cast r'.pos
  have hrQ : (r.den : ℝ) ≤ Q := by exact_mod_cast hr
  have hrQ' : (r'.den : ℝ) ≤ Q := by exact_mod_cast hr'
  have hnum : r.num * r'.den - r'.num * r.den ≠ 0 := by
    intro h; apply hne
    rw [Rat.eq_iff_mul_eq_mul]; linarith
  have hcast : (r : ℝ) - r' = ((r.num * r'.den - r'.num * r.den : ℤ) : ℝ) / ((r.den : ℝ) * r'.den) := by
    rw [Rat.cast_def r, Rat.cast_def r']; push_cast; field_simp
  rw [hcast, abs_div, abs_of_pos (mul_pos hd hd')]
  have h1 : (1 : ℝ) ≤ |((r.num * r'.den - r'.num * r.den : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hnum
  have h2 : (r.den : ℝ) * r'.den ≤ (Q : ℝ) ^ 2 := by
    rw [sq]; exact mul_le_mul hrQ hrQ' hd'.le (hd.le.trans hrQ)
  rw [div_le_div_iff₀ (by nlinarith) (mul_pos hd hd')]
  nlinarith

/-- D3 (a): two arc points with the same `p` leading digits are `2V` apart -/
theorem arc_close {b w Q V p s h h' : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (hps : p + s ≤ w) (hh : h < b ^ w) (hh' : h' < b ^ w)
    (hA : InArc b w Q V h) (hA' : InArc b w Q V h') (heq : h / b ^ (w - p) = h' / b ^ (w - p)) :
    |(h : ℤ) - h'| ≤ 2 * (V : ℤ) := by
  obtain ⟨r, hrQ, hr⟩ := hA
  obtain ⟨r', hrQ', hr'⟩ := hA'
  have hpw : p ≤ w := by omega
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  set X : ℝ := (b : ℝ) ^ (w - p) with hXdef
  set Y : ℝ := (b : ℝ) ^ p with hYdef
  have hBXY : (b : ℝ) ^ w = X * Y := by rw [hXdef, hYdef, ← pow_add, Nat.sub_add_cancel hpw]
  have hX0 : 0 < X := by positivity
  have hY0 : 0 < Y := by positivity
  have hB : (0 : ℝ) < (b : ℝ) ^ w := by positivity
  have hXV : 2 * (V : ℝ) + 1 ≤ X := by
    have h1 : ((2 * V + 1 : ℕ) : ℝ) ≤ (b : ℝ) ^ s := by exact_mod_cast hs
    have h2 : (b : ℝ) ^ s ≤ X := pow_le_pow_right₀ hb1 (by omega)
    push_cast at h1; linarith
  have hYQ : 2 * (Q : ℝ) ^ 2 ≤ Y := by
    have h1 : ((2 * Q ^ 2 : ℕ) : ℝ) ≤ (b : ℝ) ^ p := by exact_mod_cast hp
    push_cast at h1; linarith
  -- same leading digits: |h - h'| < b^(w-p)
  have hdiff : |(h : ℝ) - h'| < X := by
    obtain ⟨U, hU⟩ : ∃ U, U = b ^ (w - p) := ⟨_, rfl⟩
    rw [← hU] at heq
    have hU0 : 0 < U := by rw [hU]; positivity
    have e1 := Nat.div_add_mod h U
    have e2 := Nat.div_add_mod h' U
    have m1 := Nat.mod_lt h hU0
    have m2 := Nat.mod_lt h' hU0
    rw [heq] at e1
    have hz : |(h : ℤ) - h'| < (U : ℤ) := by
      rw [abs_lt]; constructor <;> omega
    have hc : |(h : ℝ) - h'| = ((|(h : ℤ) - h'| : ℤ) : ℝ) := by push_cast; rfl
    have hXU : X = ((U : ℤ) : ℝ) := by rw [hXdef, hU]; push_cast; rfl
    rw [hc, hXU]
    exact_mod_cast hz
  generalize hBg : (b : ℝ) ^ w = B at hB hBXY hr hr'
  have hE : |(h : ℝ) / B - r| * B ≤ V := (le_div_iff₀ hB).mp hr
  have hE' : |(h' : ℝ) / B - r'| * B ≤ V := (le_div_iff₀ hB).mp hr'
  have k1 : ((h : ℝ) / B - r) * B = h - r * B := by rw [sub_mul, div_mul_cancel₀ _ hB.ne']
  have k2 : ((h' : ℝ) / B - r') * B = h' - r' * B := by rw [sub_mul, div_mul_cancel₀ _ hB.ne']
  have hid : ((r : ℝ) - r') * B
      = ((h : ℝ) - h') - ((h : ℝ) / B - r) * B + ((h' : ℝ) / B - r') * B := by
    rw [k1, k2]; ring
  have hbound : |(r : ℝ) - r'| * B
      ≤ |(h : ℝ) - h'| + |(h : ℝ) / B - r| * B + |(h' : ℝ) / B - r'| * B := by
    have a1 : |((r : ℝ) - r') * B| = |(r : ℝ) - r'| * B := by rw [abs_mul, abs_of_pos hB]
    have a2 : |((h : ℝ) / B - r) * B| = |(h : ℝ) / B - r| * B := by rw [abs_mul, abs_of_pos hB]
    have a3 : |((h' : ℝ) / B - r') * B| = |(h' : ℝ) / B - r'| * B := by rw [abs_mul, abs_of_pos hB]
    rw [← a1, ← a2, ← a3, hid]
    have t1 := abs_add_le (((h : ℝ) - h') - ((h : ℝ) / B - r) * B) (((h' : ℝ) / B - r') * B)
    have t2 := abs_sub ((h : ℝ) - h') (((h : ℝ) / B - r) * B)
    linarith
  have hrr : r = r' := by
    by_contra hne
    have hsep := rat_sep hrQ hrQ' hne
    have hQ0 : (0 : ℝ) < (Q : ℝ) ^ 2 := by
      have : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
      positivity
    have h3 : B / (Q : ℝ) ^ 2 ≤ |(r : ℝ) - r'| * B := by
      rw [div_eq_mul_one_div, mul_comm]
      exact mul_le_mul_of_nonneg_right hsep hB.le
    have h4 : 2 * X ≤ B / (Q : ℝ) ^ 2 := by
      rw [le_div_iff₀ hQ0, hBXY]; nlinarith
    linarith
  subst hrr
  have hid2 : (h : ℝ) - h' = ((h : ℝ) / B - r) * B - ((h' : ℝ) / B - r) * B := by
    rw [k1, k2]; ring
  have hR : |(h : ℝ) - h'| ≤ 2 * (V : ℝ) := by
    rw [hid2]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_pos hB]
    linarith
  have hc : ((|(h : ℤ) - h'| : ℤ) : ℝ) ≤ ((2 * (V : ℤ) : ℤ) : ℝ) := by
    push_cast; exact hR
  exact_mod_cast hc

open scoped Classical in
/-- Lemma 4.1 (a) with constant 2 (D3 (c)) -/
theorem arc_mass {b w Q V p s : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (hps : p + s ≤ w) (G : ℝ) (hG : 1 ≤ G) (g : ℕ → ℕ → ℝ)
    (hg0 : ∀ i a, 0 ≤ g i a) (hg1 : ∀ i a, g i a ≤ 1) (hgG : ∀ i, ∑ a ∈ range b, g i a ≤ G) :
    ∑ h ∈ (range (b ^ w)).filter (InArc b w Q V),
        (∏ i ∈ Ico (w - p) w, g i (digit b i h)) * ∏ i ∈ range s, g i (digit b i h)
      ≤ 2 * G ^ (p + s) := by
  have hpw : p ≤ w := by omega
  have hbpos : 0 < b := by omega
  set u := b ^ (w - p) with hu
  set m := b ^ s with hm
  have hu0 : 0 < u := by positivity
  have hm0 : 0 < m := by positivity
  set A : ℕ → ℝ := fun π => ∏ j ∈ range p, g (w - p + j) (digit b j π) with hA
  set B : ℕ → ℝ := fun l => ∏ i ∈ range s, g i (digit b i l) with hB
  set S := (range (b ^ w)).filter (InArc b w Q V) with hS
  -- the summand as `A (h / u) * B (h % m)`
  have hsum : ∀ h ∈ S, (∏ i ∈ Ico (w - p) w, g i (digit b i h)) * ∏ i ∈ range s, g i (digit b i h)
      = A (h / u) * B (h % m) := by
    intro h _
    congr 1
    · rw [hA, Finset.prod_Ico_eq_prod_range, show w - (w - p) = p by omega]
      refine Finset.prod_congr rfl fun j _ => ?_
      congr 1
      simp only [digit, hu, Nat.div_div_eq_div_mul, ← pow_add]
    · rw [hB]
      refine Finset.prod_congr rfl fun i hi => ?_
      have hi' : i < s := Finset.mem_range.mp hi
      congr 1
      simp only [digit, hm]
      rw [show s = i + (s - i) by omega, pow_add, Nat.mod_mul_right_div_self,
        Nat.mod_mod_of_dvd _ (dvd_pow_self b (by omega))]
  rw [Finset.sum_congr rfl hsum]
  -- `h ↦ (h / u, h % m)` is injective on the arc set
  have hinj : Set.InjOn (fun h => (h / u, h % m)) (S : Set ℕ) := by
    intro h hh h' hh' he
    simp only [Prod.mk.injEq] at he
    simp only [hS, coe_filter, mem_range, Set.mem_ofPred_eq] at hh hh'
    have hc := arc_close hb hQ hp hs hps hh.1 hh'.1 hh.2 hh'.2 he.1
    have hmod : h ≡ h' [MOD m] := he.2
    have hdvd : (m : ℤ) ∣ (h' : ℤ) - h := (Nat.modEq_iff_dvd.mp hmod)
    have hlt : |(h' : ℤ) - h| < m := by
      rw [abs_sub_comm]
      have : ((2 * V + 1 : ℕ) : ℤ) ≤ (m : ℤ) := by exact_mod_cast hs
      push_cast at this
      linarith
    have := Int.eq_zero_of_abs_lt_dvd hdvd hlt
    omega
  rw [← Finset.sum_image (f := fun x : ℕ × ℕ => A x.1 * B x.2) hinj]
  have hsub : S.image (fun h => (h / u, h % m)) ⊆ range (b ^ p) ×ˢ range m := by
    intro x hx
    simp only [Finset.mem_image, hS, mem_filter, mem_range] at hx
    obtain ⟨h, ⟨hh, _⟩, rfl⟩ := hx
    simp only [Finset.mem_product, mem_range]
    refine ⟨?_, Nat.mod_lt _ hm0⟩
    rw [Nat.div_lt_iff_lt_mul hu0, hu, ← pow_add, Nat.add_sub_cancel' hpw]
    exact hh
  have hA0 : ∀ π, 0 ≤ A π := fun π => Finset.prod_nonneg fun j _ => hg0 _ _
  have hB0 : ∀ l, 0 ≤ B l := fun l => Finset.prod_nonneg fun j _ => hg0 _ _
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub fun x _ _ => mul_nonneg (hA0 _) (hB0 _)).trans ?_
  rw [Finset.sum_product, ← Finset.sum_mul_sum]
  have hG0 : 0 ≤ G := by linarith
  have hAs : ∑ π ∈ range (b ^ p), A π ≤ G ^ p := by
    rw [hA, sum_digitProd b p (fun j a => g (w - p + j) a)]
    calc ∏ j ∈ range p, ∑ a ∈ range b, g (w - p + j) a ≤ ∏ j ∈ range p, G :=
          Finset.prod_le_prod₀ (fun j _ => Finset.sum_nonneg fun a _ => hg0 _ _) (fun j _ => hgG _)
      _ = G ^ p := by simp
  have hBs : ∑ l ∈ range m, B l ≤ G ^ s := by
    rw [hB, hm, sum_digitProd b s g]
    calc ∏ j ∈ range s, ∑ a ∈ range b, g j a ≤ ∏ j ∈ range s, G :=
          Finset.prod_le_prod₀ (fun j _ => Finset.sum_nonneg fun a _ => hg0 _ _) (fun j _ => hgG _)
      _ = G ^ s := by simp
  have h1 : (∑ π ∈ range (b ^ p), A π) * ∑ l ∈ range m, B l ≤ G ^ p * G ^ s :=
    mul_le_mul hAs hBs (Finset.sum_nonneg fun l _ => hB0 l) (pow_nonneg hG0 _)
  rw [pow_add]
  have : 0 ≤ G ^ p * G ^ s := by positivity
  linarith

open scoped Classical in
/-- Lemma 4.1 (b) -/
theorem arc_mass_full {b w Q V p s : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (G : ℝ) (hG : 1 ≤ G) (g : ℕ → ℕ → ℝ)
    (hg0 : ∀ i a, 0 ≤ g i a) (hg1 : ∀ i a, g i a ≤ 1) (hgG : ∀ i, ∑ a ∈ range b, g i a ≤ G) :
    ∑ h ∈ (range (b ^ w)).filter (InArc b w Q V), ∏ i ∈ range w, g i (digit b i h)
      ≤ 2 * G ^ (p + s) := by
  have hG0 : 0 ≤ G := by linarith
  have hgp : ∀ (T : Finset ℕ) h, 0 ≤ ∏ i ∈ T, g i (digit b i h) :=
    fun T h => Finset.prod_nonneg fun i _ => hg0 _ _
  by_cases hps : p + s ≤ w
  · refine le_trans (Finset.sum_le_sum fun h _ => ?_) (arc_mass hb hQ hp hs hps G hG g hg0 hg1 hgG)
    have hdisj : Disjoint (Ico (w - p) w) (range s) := by
      rw [Finset.disjoint_left]
      intro i hi hi'
      simp only [mem_Ico, mem_range] at hi hi'
      omega
    have hsub : Ico (w - p) w ∪ range s ⊆ range w := by
      intro i hi
      simp only [mem_union, mem_Ico, mem_range] at hi ⊢
      omega
    rw [← Finset.prod_union hdisj, ← Finset.prod_sdiff hsub]
    exact mul_le_of_le_one_left (hgp _ _) (Finset.prod_le_one₀ (fun i _ => hg0 _ _)
      (fun i _ => hg1 _ _))
  · have hall : ∑ h ∈ (range (b ^ w)).filter (InArc b w Q V), ∏ i ∈ range w, g i (digit b i h)
        ≤ ∑ h ∈ range (b ^ w), ∏ i ∈ range w, g i (digit b i h) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun h _ _ => hgp _ _
    rw [sum_digitProd b w g] at hall
    have h2 : ∏ i ∈ range w, ∑ a ∈ range b, g i a ≤ G ^ w := by
      calc ∏ j ∈ range w, ∑ a ∈ range b, g j a ≤ ∏ j ∈ range w, G :=
            Finset.prod_le_prod₀ (fun j _ => Finset.sum_nonneg fun a _ => hg0 _ _) (fun j _ => hgG _)
        _ = G ^ w := by simp
    have h3 : G ^ w ≤ G ^ (p + s) := pow_le_pow_right₀ hG (by omega)
    have : 0 ≤ G ^ (p + s) := pow_nonneg hG0 _
    linarith

end DigitSum

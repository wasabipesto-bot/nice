import Mathlib
/-! Layer I, part 1: a kernel-checkable upper bound for |sin(π n/q)| (n q : ℕ), proved once. -/
namespace LayerI
open Real Finset Filter

/-- alternating Taylor bound: degree 17 partial sum is an upper bound of sin on [0,2]. -/
lemma sin_le_taylor {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    sin x ≤ ∑ i ∈ range 9, (-1:ℝ)^i * (x^(2*i+1) / ((2*i+1).factorial : ℝ)) := by
  have ht : Tendsto (fun n => ∑ i ∈ range n, (-1:ℝ)^i * (x^(2*i+1) / ((2*i+1).factorial : ℝ)))
      atTop (nhds (sin x)) := by
    have := (Real.hasSum_sin x).tendsto_sum_nat
    simpa [mul_div_assoc] using this
  have hanti : Antitone (fun i : ℕ => x^(2*i+1) / ((2*i+1).factorial : ℝ)) := by
    apply antitone_nat_of_succ_le
    intro n
    have hF : (((2*(n+1)+1).factorial : ℕ) : ℝ)
        = ((2*n+3:ℝ) * (2*n+2)) * ((2*n+1).factorial : ℝ) := by
      have : 2*(n+1)+1 = (2*n+1) + 1 + 1 := by ring
      rw [this, Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
    have hP : x^(2*(n+1)+1) = x^(2*n+1) * x^2 := by
      rw [← pow_add]; congr 1
    rw [hF, hP]
    have hA : 0 ≤ x^(2*n+1) := pow_nonneg h0 _
    have hFp : (0:ℝ) < ((2*n+1).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
    have hx2 : x^2 ≤ (2*n+3:ℝ) * (2*n+2) := by nlinarith
    have hc : (0:ℝ) < (2*n+3:ℝ) * (2*n+2) := by positivity
    rw [div_le_div_iff₀ (by positivity) hFp]
    calc x ^ (2*n+1) * x^2 * ((2*n+1).factorial : ℝ)
        ≤ x ^ (2*n+1) * ((2*n+3:ℝ) * (2*n+2)) * ((2*n+1).factorial : ℝ) := by gcongr
      _ = x ^ (2*n+1) * ((2*n+3:ℝ) * (2*n+2) * ((2*n+1).factorial : ℝ)) := by ring
  have := hanti.tendsto_le_alternating_series ht 4
  simpa using this

/-- π brackets (from Mathlib's 20 digits). -/
def LN : ℕ := 314159265358979323846
def HN : ℕ := 314159265358979323847
def PD : ℕ := 100000000000000000000

lemma pi_lo : (LN : ℝ) / PD < π := by
  have := Real.pi_gt_d20; unfold LN PD; norm_num at this ⊢; linarith
lemma pi_hi : π < (HN : ℝ) / PD := by
  have := Real.pi_lt_d20; unfold HN PD; norm_num at this ⊢; linarith

/-- |sin(π n/q)| = sin(π s/q) with s = min (n mod q) (q - n mod q). -/
lemma abs_sin_reduce (n q : ℕ) (hq : 0 < q) :
    |sin (π * n / q)| = sin (π * (min (n % q) (q - n % q) : ℕ) / q) := by
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  have hρ : n % q < q := Nat.mod_lt _ hq
  have hn : (n:ℝ) = (n % q : ℕ) + (n / q : ℕ) * q := by
    have h := Nat.mod_add_div n q
    have : (n:ℝ) = ((n % q + q * (n / q) : ℕ) : ℝ) := by rw [h]
    rw [this]; push_cast; ring
  have h1 : π * n / q = π * (n % q : ℕ) / q + (n / q : ℕ) * π := by
    rw [hn]; field_simp
  have hnonneg : 0 ≤ sin (π * (n % q : ℕ) / q) := by
    apply sin_nonneg_of_nonneg_of_le_pi (by positivity)
    rw [div_le_iff₀ hqR]
    have : ((n % q : ℕ) : ℝ) ≤ q := by exact_mod_cast hρ.le
    nlinarith [pi_pos]
  rw [h1, sin_add_nat_mul_pi, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_nonneg hnonneg]
  rcases le_total (n % q) (q - n % q) with h | h
  · rw [min_eq_left h]
  · rw [min_eq_right h]
    have : π * ((q - n % q : ℕ) : ℝ) / q = π - π * (n % q : ℕ) / q := by
      rw [Nat.cast_sub hρ.le]; field_simp
    rw [this, sin_pi_sub]

/-- Taylor coefficient helpers: c i = 17!/(2i+1)!. -/
def F17 : ℕ := 355687428096000
def cf : ℕ → ℕ
  | 0 => 355687428096000 | 1 => 59281238016000 | 2 => 2964061900800 | 3 => 70572902400
  | 4 => 980179200 | 5 => 8910720 | 6 => 57120 | 7 => 272 | _ => 1

lemma cf_spec (i : ℕ) (hi : i ≤ 8) : (cf i : ℝ) * ((2*i+1).factorial : ℝ) = F17 := by
  interval_cases i <;> simp [cf, F17, Nat.factorial] <;> norm_num

/-- the bracket: numerator parts and denominator (exact naturals). -/
def tm (X Q i : ℕ) : ℕ := Nat.mul (Nat.mul (Nat.pow X (2*i+1)) (Nat.pow Q (16-2*i))) (cf i)

def sinPos (A Q : ℕ) : ℕ :=
  Nat.add (Nat.add (Nat.add (Nat.add (tm A Q 0) (tm A Q 2)) (tm A Q 4)) (tm A Q 6)) (tm A Q 8)
def sinNeg (B Q : ℕ) : ℕ :=
  Nat.add (Nat.add (Nat.add (tm B Q 1) (tm B Q 3)) (tm B Q 5)) (tm B Q 7)

/-- upper bound of |sin (π n / q)| as numerator / denominator. -/
def sinU (n q : ℕ) : ℕ × ℕ :=
  let ρ := Nat.mod n q
  let s := min ρ (Nat.sub q ρ)
  let Q := Nat.mul PD q
  (Nat.sub (sinPos (Nat.mul HN s) Q) (sinNeg (Nat.mul LN s) Q), Nat.mul (Nat.pow Q 17) F17)

lemma tm_eq (X Q i : ℕ) (hi : i ≤ 8) (hQ : 0 < Q) :
    (tm X Q i : ℝ) / ((Q:ℝ)^17 * F17) = ((X:ℝ)/Q)^(2*i+1) / ((2*i+1).factorial : ℝ) := by
  have hQR : (Q:ℝ) ≠ 0 := by positivity
  have hf : ((2*i+1).factorial : ℝ) ≠ 0 := by positivity
  have h17 : (Q:ℝ)^17 = (Q:ℝ)^(2*i+1) * (Q:ℝ)^(16-2*i) := by
    rw [← pow_add]; congr 1; omega
  unfold tm
  simp only [Nat.mul_eq, Nat.pow_eq]
  push_cast
  have hc : (cf i : ℝ) ≠ 0 := by
    intro h0; have := cf_spec i hi; rw [h0, zero_mul] at this; unfold F17 at this; norm_num at this
  rw [← cf_spec i hi, h17, div_pow]
  field_simp

lemma sinU_den_pos (n q : ℕ) (hq : 0 < q) : 0 < (sinU n q).2 := by
  unfold sinU; simp only [Nat.mul_eq, Nat.pow_eq]
  have : 0 < PD * q := Nat.mul_pos (by unfold PD; norm_num) hq
  exact Nat.mul_pos (Nat.pow_pos this) (by unfold F17; norm_num)

lemma ePos_gen (A Q : ℕ) (hQ : 0 < Q) : (sinPos A Q : ℝ) / ((Q:ℝ)^17 * F17)
    = ∑ i ∈ ({0,2,4,6,8} : Finset ℕ), ((A:ℝ)/Q)^(2*i+1) / ((2*i+1).factorial : ℝ) := by
  unfold sinPos; simp only [Nat.add_eq]; push_cast
  simp only [add_div]
  rw [tm_eq _ _ 0 (by norm_num) hQ, tm_eq _ _ 2 (by norm_num) hQ, tm_eq _ _ 4 (by norm_num) hQ,
    tm_eq _ _ 6 (by norm_num) hQ, tm_eq _ _ 8 (by norm_num) hQ]
  simp [Finset.sum_insert]; ring

lemma eNeg_gen (B Q : ℕ) (hQ : 0 < Q) : (sinNeg B Q : ℝ) / ((Q:ℝ)^17 * F17)
    = ∑ i ∈ ({1,3,5,7} : Finset ℕ), ((B:ℝ)/Q)^(2*i+1) / ((2*i+1).factorial : ℝ) := by
  unfold sinNeg; simp only [Nat.add_eq]; push_cast
  simp only [add_div]
  rw [tm_eq _ _ 1 (by norm_num) hQ, tm_eq _ _ 3 (by norm_num) hQ, tm_eq _ _ 5 (by norm_num) hQ,
    tm_eq _ _ 7 (by norm_num) hQ]
  simp [Finset.sum_insert]; ring

/-- main bound. -/
theorem abs_sin_le_sinU (n q : ℕ) (hq : 0 < q) :
    |sin (π * n / q)| ≤ ((sinU n q).1 : ℝ) / (sinU n q).2 := by
  rw [abs_sin_reduce n q hq]
  have hval : sinU n q = (sinPos (HN * min (n % q) (q - n % q)) (PD * q)
      - sinNeg (LN * min (n % q) (q - n % q)) (PD * q), (PD * q)^17 * F17) := rfl
  rw [hval]; dsimp only
  have hρ : n % q < q := Nat.mod_lt _ hq
  have hs2 : 2 * min (n % q) (q - n % q) ≤ q := by omega
  generalize min (n % q) (q - n % q) = s at hs2 ⊢
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  have hPD : (0:ℝ) < PD := by unfold PD; norm_num
  have hsR : (2:ℝ) * s ≤ q := by exact_mod_cast hs2
  have eA : (HN:ℝ) / PD * s / q = ((HN * s : ℕ) : ℝ) / ((PD * q : ℕ) : ℝ) := by
    push_cast; field_simp
  have eB : (LN:ℝ) / PD * s / q = ((LN * s : ℕ) : ℝ) / ((PD * q : ℕ) : ℝ) := by
    push_cast; field_simp
  have hQ : 0 < PD * q := Nat.mul_pos (by unfold PD; norm_num) hq
  have ePos := ePos_gen (HN * s) (PD * q) hQ
  have eNeg := eNeg_gen (LN * s) (PD * q) hQ
  rw [← eA] at ePos; rw [← eB] at eNeg
  generalize PD * q = Q at hQ ePos eNeg ⊢
  have hx0 : 0 ≤ π * (s:ℝ) / q := by positivity
  have hx2 : π * (s:ℝ) / q ≤ 2 := by
    rw [div_le_iff₀ hqR]; nlinarith [pi_lt_four, pi_pos]
  have hT := sin_le_taylor hx0 hx2
  have hlo0 : 0 ≤ (LN:ℝ) / PD * s / q := by unfold LN PD; positivity
  have hxl : (LN:ℝ) / PD * s / q ≤ π * (s:ℝ) / q := by gcongr; exact pi_lo.le
  have hxh : π * (s:ℝ) / q ≤ (HN:ℝ) / PD * s / q := by gcongr; exact pi_hi.le
  have up : ∀ k : ℕ, (π * (s:ℝ) / q)^k ≤ ((HN:ℝ) / PD * s / q)^k :=
    fun k => pow_le_pow_left₀ hx0 hxh k
  have dn : ∀ k : ℕ, ((LN:ℝ) / PD * s / q)^k ≤ (π * (s:ℝ) / q)^k :=
    fun k => pow_le_pow_left₀ hlo0 hxl k
  have u1 := up 1; have u5 := up 5; have u9 := up 9; have u13 := up 13; have u17 := up 17
  have d3 := dn 3; have d7 := dn 7; have d11 := dn 11; have d15 := dn 15
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at hT
  norm_num [Nat.factorial] at hT ePos eNeg u1
  have key : sin (π * (s:ℝ) / q) ≤ (sinPos (HN*s) Q : ℝ) / ((Q:ℝ)^17 * F17)
      - (sinNeg (LN*s) Q : ℝ) / ((Q:ℝ)^17 * F17) := by
    rw [ePos, eNeg]; linarith
  have hsin0 : 0 ≤ sin (π * (s:ℝ) / q) := by
    apply sin_nonneg_of_nonneg_of_le_pi hx0
    rw [div_le_iff₀ hqR]; nlinarith [pi_pos]
  have hDp : (0:ℝ) < (Q:ℝ)^17 * F17 := by unfold F17; positivity
  have hle : sinNeg (LN*s) Q ≤ sinPos (HN*s) Q := by
    have h3 : (sinNeg (LN*s) Q : ℝ) ≤ sinPos (HN*s) Q := by
      have h4 := hsin0.trans key
      rw [← sub_div, div_nonneg_iff] at h4
      rcases h4 with ⟨h, _⟩ | ⟨_, h⟩
      · linarith
      · linarith
    exact_mod_cast h3
  rw [Nat.cast_sub hle, sub_div]
  push_cast
  exact key

end LayerI

#print axioms LayerI.abs_sin_le_sinU

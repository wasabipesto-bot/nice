import LayerSin
/-! Layer I, part 2: generic helpers (ceil division, square roots with checked fallbacks, sums, the
tent transform H₁ and its bound). -/
namespace LayerI
open Real Finset

def cdiv (a b : ℕ) : ℕ := (a + b - 1) / b

lemma cdiv_ge (a b : ℕ) (hb : 0 < b) : (a:ℝ) / b ≤ cdiv a b := by
  have h1 := Nat.div_add_mod (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  have h3 : a ≤ cdiv a b * b := by
    unfold cdiv
    generalize (a + b - 1) / b = t at h1 h2 ⊢
    generalize (a + b - 1) % b = m at h1 h2 ⊢
    rw [Nat.mul_comm]; generalize b * t = bt at h1 ⊢; omega
  rw [div_le_iff₀ (by exact_mod_cast hb)]; exact_mod_cast h3

/-- x ≤ cdiv(x·S4)/S4 form. -/
lemma le_cdiv_scaled (a b T : ℕ) (hb : 0 < b) (hT : 0 < T) :
    (a:ℝ) / b ≤ (cdiv (a * T) b : ℝ) / T := by
  have := cdiv_ge (a * T) b hb
  rw [le_div_iff₀ (by exact_mod_cast hT)]
  calc (a:ℝ) / b * T = ((a * T : ℕ) : ℝ) / b := by push_cast; ring
    _ ≤ _ := this

def sumTo (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | n+1, acc => sumTo f n (acc + f n)

lemma sumTo_eq (f : ℕ → ℕ) (n acc : ℕ) : sumTo f n acc = acc + ∑ i ∈ range n, f i := by
  induction n generalizing acc with
  | zero => simp [sumTo]
  | succ n ih => rw [sumTo, ih, Finset.sum_range_succ]; ring

/-- integer square root by Newton from above (no correctness proof needed: results are checked). -/
def nsqrtGo (n : ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | f+1, x => if (x + n / x) / 2 < x then nsqrtGo n f ((x + n / x) / 2) else x
def nsqrt (n : ℕ) : ℕ := nsqrtGo n 64 (2 ^ (Nat.log2 n / 2 + 1))
def sqrtLo (n : ℕ) : ℕ := if nsqrt n * nsqrt n ≤ n then max 1 (nsqrt n) else 1
def sqrtUp (n : ℕ) : ℕ :=
  if n ≤ nsqrt n * nsqrt n then nsqrt n
  else if n ≤ (nsqrt n + 1) * (nsqrt n + 1) then nsqrt n + 1 else n

lemma sqrtLo_spec (n : ℕ) (hn : 1 ≤ n) : sqrtLo n * sqrtLo n ≤ n ∧ 1 ≤ sqrtLo n := by
  unfold sqrtLo
  split_ifs with h
  · rcases le_total 1 (nsqrt n) with h1 | h1
    · rw [max_eq_right h1]; exact ⟨h, h1⟩
    · rw [max_eq_left h1]; omega
  · omega

lemma sqrtUp_spec (n : ℕ) : n ≤ sqrtUp n * sqrtUp n := by
  unfold sqrtUp
  split_ifs with h1 h2
  · exact h1
  · exact h2
  · rcases Nat.eq_zero_or_pos n with h | h
    · simp [h]
    · exact Nat.le_mul_of_pos_left n h

/-- √x ≥ sqrtLo(x S²)/S. -/
lemma sqrtLo_le (x S : ℕ) (hx : 1 ≤ x) (hS : 0 < S) :
    (sqrtLo (x * S * S) : ℝ) / S ≤ √(x:ℝ) := by
  have hxS : 1 ≤ x * S * S := by
    have : 1 ≤ S := hS; calc 1 = 1*1*1 := by ring
      _ ≤ x * S * S := by gcongr
  obtain ⟨h1, _⟩ := sqrtLo_spec _ hxS
  rw [div_le_iff₀ (by exact_mod_cast hS)]
  have hS' : (0:ℝ) ≤ S := by positivity
  rw [show √(x:ℝ) * S = √((x * S * S : ℕ) : ℝ) by
    push_cast; rw [mul_assoc, Real.sqrt_mul (by positivity), Real.sqrt_mul_self hS']]
  apply Real.le_sqrt_of_sq_le
  have : ((sqrtLo (x*S*S) * sqrtLo (x*S*S) : ℕ) : ℝ) ≤ ((x * S * S : ℕ) : ℝ) := by exact_mod_cast h1
  push_cast at this ⊢; nlinarith

lemma sqrtLo_pos (x S : ℕ) : 0 < sqrtLo (x * S * S) := by
  unfold sqrtLo; split_ifs <;> omega

/-- √x ≤ sqrtUp(x S²)/S. -/
lemma sqrt_le_sqrtUp (x S : ℕ) (hS : 0 < S) :
    √(x:ℝ) ≤ (sqrtUp (x * S * S) : ℝ) / S := by
  have h1 := sqrtUp_spec (x * S * S)
  rw [le_div_iff₀ (by exact_mod_cast hS)]
  have hS' : (0:ℝ) ≤ S := by positivity
  rw [show √(x:ℝ) * S = √((x * S * S : ℕ) : ℝ) by
    push_cast; rw [mul_assoc, Real.sqrt_mul (by positivity), Real.sqrt_mul_self hS']]
  apply Real.sqrt_le_iff.mpr
  refine ⟨by positivity, ?_⟩
  have : ((x * S * S : ℕ) : ℝ) ≤ ((sqrtUp (x*S*S) * sqrtUp (x*S*S) : ℕ) : ℝ) := by exact_mod_cast h1
  push_cast at this ⊢; nlinarith

/-- the tent transform at half-width 1/2: H₁(t) = (1/2) sinc²(t/2). -/
noncomputable def H1 (t : ℝ) : ℝ := if t = 0 then 1/2 else 2 * sin (π * t / 2) ^ 2 / (π ^ 2 * t ^ 2)

lemma H1_nonneg (t : ℝ) : 0 ≤ H1 t := by
  unfold H1; split_ifs
  · norm_num
  · positivity

/-- upper bound for H₁(p/d) as a fraction. -/
def hatQ (p d : ℕ) : ℕ × ℕ :=
  if p = 0 then (1, 2) else
  ((2 * (sinU p (2*d)).1 * (sinU p (2*d)).1 * d * d * PD * PD),
   ((sinU p (2*d)).2 * (sinU p (2*d)).2 * LN * LN * p * p))

lemma hatQ_den_pos (p d : ℕ) (hd : 0 < d) : 0 < (hatQ p d).2 := by
  unfold hatQ; split_ifs with h
  · norm_num
  · have := sinU_den_pos p (2*d) (by omega)
    have : 0 < LN := by unfold LN; norm_num
    positivity

lemma hatQ_num_nonneg (p d : ℕ) : (0:ℝ) ≤ ((hatQ p d).1 : ℝ) / (hatQ p d).2 := by positivity

lemma H1_le (z : ℤ) (d : ℕ) (hd : 0 < d) :
    H1 ((z:ℝ) / d) ≤ ((hatQ z.natAbs d).1 : ℝ) / (hatQ z.natAbs d).2 := by
  by_cases hz : z = 0
  · simp [H1, hatQ, hz]
  have hp : z.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr hz
  set p := z.natAbs with hpdef
  have hdR : (0:ℝ) < d := by exact_mod_cast hd
  have hpR : (0:ℝ) < p := by exact_mod_cast Nat.pos_of_ne_zero hp
  have hzR : (z:ℝ) ≠ 0 := by exact_mod_cast hz
  have hzp : (z:ℝ) = p ∨ (z:ℝ) = -p := by
    rcases Int.natAbs_eq z with h | h
    · left; rw [hpdef]; conv_lhs => rw [h]
      exact Int.cast_natCast _
    · right; rw [hpdef]; conv_lhs => rw [h]
      rw [Int.cast_neg, Int.cast_natCast]
  have hz2 : (z:ℝ)^2 = (p:ℝ)^2 := by
    rcases hzp with h | h <;> rw [h]; ring
  have hsin2 : sin (π * ((z:ℝ) / d) / 2) ^ 2 = sin (π * (p:ℝ) / ((2*d : ℕ) : ℝ)) ^ 2 := by
    push_cast
    rcases hzp with h | h <;> rw [h]
    · congr 2; field_simp
    · rw [show π * (-(p:ℝ) / d) / 2 = -(π * p / (2 * d)) by ring, sin_neg, neg_sq]
  have hS := abs_sin_le_sinU p (2*d) (by omega)
  have hden := sinU_den_pos p (2*d) (by omega)
  have hPD : (0:ℝ) < PD := by unfold PD; norm_num
  have hLN : (0:ℝ) < LN := by unfold LN; norm_num
  have hpi : ((LN:ℝ) / PD)^2 ≤ π^2 := pow_le_pow_left₀ (by positivity) pi_lo.le 2
  have e1 : H1 ((z:ℝ) / d) = 2 * sin (π * (p:ℝ) / ((2*d : ℕ) : ℝ)) ^ 2 * (d:ℝ)^2 / (π^2 * (p:ℝ)^2) := by
    unfold H1; rw [if_neg (div_ne_zero hzR hdR.ne'), hsin2, div_pow, hz2]; field_simp
  have hq : hatQ p d = (2 * (sinU p (2*d)).1 * (sinU p (2*d)).1 * d * d * PD * PD,
      (sinU p (2*d)).2 * (sinU p (2*d)).2 * LN * LN * p * p) := by
    unfold hatQ; rw [if_neg hp]
  rw [e1, hq]
  generalize sinU p (2*d) = su at hS hden ⊢
  have hsq : sin (π * (p:ℝ) / ((2*d : ℕ) : ℝ)) ^ 2 ≤ ((su.1:ℝ) / su.2)^2 := by
    rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hS 2
  have hsd : (0:ℝ) < su.2 := by exact_mod_cast hden
  calc 2 * sin (π * (p:ℝ) / ((2*d : ℕ) : ℝ)) ^ 2 * (d:ℝ)^2 / (π^2 * (p:ℝ)^2)
      ≤ 2 * ((su.1:ℝ) / su.2)^2 * (d:ℝ)^2 / (((LN:ℝ) / PD)^2 * (p:ℝ)^2) := by gcongr
    _ = _ := by push_cast; field_simp

end LayerI

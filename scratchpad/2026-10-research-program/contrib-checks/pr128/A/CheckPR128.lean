import Arc

/- Referee A, PR 128: statements as compiled, the package's definitions, axioms, and the use of
   test (1) of `unit-residuals/PROOF.md` derived from the contributed theorems. -/

open Lumen.Address F12S

#check @Lumen.Address.shift
#check @Lumen.Address.lemmaA
#check @Lumen.Address.corollaryA
#check @Lumen.Address.square_high
#check @Lumen.Address.square_low
#check @Lumen.Address.cube_eq
#check @Lumen.Address.high
#check @Lumen.Address.low
#check @Lumen.Address.Window.ten
#check @Lumen.Address.Window.length
#check @Lumen.Address.Window.forbidden
#check @Lumen.Address.long
#print Lumen.Address.Window
#print Lumen.Address.digit
#print Lumen.Address.square
#print Lumen.Address.shifted
#print Lumen.Address.phase
#print Lumen.Address.Inside
#print F12S.Long
#print F12S.JGe
#print F12S.KGe
#print F12S.LowOK
#print F12S.HighOK
#print F12S.bar
#print F12S.gN
#print Niceness.dig

/-- Lemma A + Lemma B(b),(d) in the form used as the address test: in the window delivered by `long`, at an
interior address, conditions (i) and (ii) of Lemma A cannot both hold. -/
theorem test_ii {m x : ℕ} (hm : 440 < m) (h₁ : 1 ≤ x) (hx : x < m) (h : F12S.Long (m+1) x) :
    ∃ ε A lo hi : ℤ, (ε = 1 ∧ A = 1 ∨ ε = -1 ∧ A = 3) ∧ (bar m : ℤ) - 6 ≤ hi - lo + 1 ∧
    ∀ k : ℤ, lo ≤ k → k ≤ hi → ∀ R j : ℤ, R * (x : ℤ)^2 ≡ gN m x [ZMOD (m : ℤ)] →
      Inside (M m x) (bar m) A (((R*j : ℤ) : ℝ)/M m x) → ∀ t : ℝ,
      phase m x k - ε*(x : ℝ)^2/m = t + gN m x * (j : ℝ) →
      ¬ (1/((m : ℝ)+1) ≤ shifted m x ε (phase m x k) ∧
         shifted m x ε (phase m x k) < 1 - 1/((m : ℝ)+1) ∧
         -shifted m x ε (phase m x k) ≤ t ∧ t < 1 - shifted m x ε (phase m x k)) := by
  obtain ⟨_, ε, A, lo, hi, hεA, hlen, w⟩ := long hm h₁ hx h
  refine ⟨ε, A, lo, hi, hεA, hlen, ?_⟩
  intro k hk hk' R j hr hin t he hc
  obtain ⟨h0, h1, h2, h3⟩ := hc
  obtain ⟨a, ha, ha', hd⟩ := lift (M_pos (by omega) x) hin
  exact w.disjoint a k ha.le ha'.le hk hk'
    (lemmaA (by omega) ε a j _ t (transfer hr hd) he h2 h3 h0 h1)

/-- The address interval of test (1) of `unit-residuals/PROOF.md` is interior to both arcs (g = 1). -/
theorem unit_inside {m : ℕ} (hm : 0 < m) {A : ℤ} (hA : A = 1 ∨ A = 3) (V : ℝ)
    (h0 : 7/(m : ℝ) ≤ Int.fract V) (h1 : Int.fract V ≤ 1/10 - 7/(m : ℝ)) :
    Inside m (bar m) A V := by
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hb : m ≤ 10 * bar m := by unfold bar cdiv; omega
  have hb' : (m : ℝ) ≤ 10 * (bar m : ℝ) := by exact_mod_cast hb
  have hA1 : (1 : ℝ) ≤ A := by rcases hA with h | h <;> (subst h; norm_num)
  have hA3 : (A : ℝ) ≤ 3 := by rcases hA with h | h <;> (subst h; norm_num)
  have hf : V - (⌊V⌋ : ℝ) = Int.fract V := rfl
  have e7 : 7/(m : ℝ) * m = 7 := div_mul_cancel₀ _ hmr.ne'
  have e10 : (1/10 - 7/(m : ℝ)) * m = (m : ℝ)/10 - 7 := by
    rw [sub_mul, div_mul_cancel₀ _ hmr.ne']; ring
  refine ⟨⌊V⌋, ?_, ?_⟩
  · rw [hf, div_lt_iff₀ hmr]
    have := mul_le_mul_of_nonneg_right h0 hmr.le
    linarith
  · rw [hf, lt_div_iff₀ hmr]
    have := mul_le_mul_of_nonneg_right h1 hmr.le
    linarith

/-- Test (1) of `unit-residuals/PROOF.md` exactly as written there (g = 1, z = {F/m + εx²/m}, t = F − εx²/m − j,
strict inequalities), derived from `long`, `lift`, `transfer`, `lemmaA` and `Window.disjoint`. -/
theorem test_one {m x : ℕ} (hm : 440 < m) (h₁ : 1 ≤ x) (hx : x < m) (hg : gN m x = 1)
    (h : F12S.Long (m+1) x) :
    ∃ ε A lo hi : ℤ, (ε = 1 ∧ A = 1 ∨ ε = -1 ∧ A = 3) ∧ (bar m : ℤ) - 6 ≤ hi - lo + 1 ∧
    ∀ k : ℤ, lo ≤ k → k ≤ hi → ∀ R j : ℤ, R * (x : ℤ)^2 ≡ 1 [ZMOD (m : ℤ)] →
      ¬ (1/((m : ℝ)+1) < Int.fract (phase m x k / m + ε*(x : ℝ)^2/m) ∧
         Int.fract (phase m x k / m + ε*(x : ℝ)^2/m) < 1 - 1/((m : ℝ)+1) ∧
         0 < Int.fract (phase m x k / m + ε*(x : ℝ)^2/m) + (phase m x k - ε*(x : ℝ)^2/m - j) ∧
         Int.fract (phase m x k / m + ε*(x : ℝ)^2/m) + (phase m x k - ε*(x : ℝ)^2/m - j) < 1 ∧
         7/(m : ℝ) ≤ Int.fract (((R*j : ℤ) : ℝ)/m) ∧
         Int.fract (((R*j : ℤ) : ℝ)/m) ≤ 1/10 - 7/(m : ℝ)) := by
  obtain ⟨ε, A, lo, hi, hεA, hlen, hT⟩ := test_ii hm h₁ hx h
  refine ⟨ε, A, lo, hi, hεA, hlen, ?_⟩
  intro k hk hk' R j hr hc
  obtain ⟨c0, c1, c2, c3, c4, c5⟩ := hc
  have hM : M m x = m := by unfold M; rw [hg, Nat.div_one]
  have hz : shifted m x ε (phase m x k) = Int.fract (phase m x k / m + ε*(x : ℝ)^2/m) := by
    unfold shifted
    have e : Int.fract (phase m x k / m) + ε*(x : ℝ)^2/m =
        (phase m x k / m + ε*(x : ℝ)^2/m) - ((⌊phase m x k / m⌋ : ℤ) : ℝ) := by
      unfold Int.fract; ring
    rw [e, Int.fract_sub_intCast]
  have hA : A = 1 ∨ A = 3 := by rcases hεA with ⟨_, h⟩ | ⟨_, h⟩ <;> simp [h]
  have hin := unit_inside (by omega) hA _ c4 c5
  have hin' : Inside (M m x) (bar m) A (((R*j : ℤ) : ℝ)/(M m x : ℝ)) := by rw [hM]; exact hin
  apply hT k hk hk' R j (by rw [hg]; exact_mod_cast hr) hin'
    (phase m x k - ε*(x : ℝ)^2/m - j) (by rw [hg]; push_cast; ring)
  rw [hz]
  refine ⟨c0.le, c1, by linarith, by linarith⟩

#print axioms Lumen.Address.shift
#print axioms Lumen.Address.lemmaA
#print axioms Lumen.Address.corollaryA
#print axioms Lumen.Address.square_high
#print axioms Lumen.Address.square_low
#print axioms Lumen.Address.cube_eq
#print axioms Lumen.Address.high
#print axioms Lumen.Address.low
#print axioms Lumen.Address.Window.ten
#print axioms Lumen.Address.Window.length
#print axioms Lumen.Address.Window.forbidden
#print axioms Lumen.Address.long
#print axioms test_ii
#print axioms unit_inside
#print axioms test_one

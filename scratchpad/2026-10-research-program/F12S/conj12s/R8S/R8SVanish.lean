import R8SDefs
import R6Zero
import Address

/-!
# Round 8, leg S2: T1 part 1 — the test product vanishes on the progression (`R8SVanish`)

heavy-seven §2: with `V(j) = (R/m)(F(k) − εx²/m − t(j))` (the address of the square window, translated to the
centre of the arc) and `y(j) = {F(k)/m} + εx²/m + t(j)/2` (here through `Lumen.Address.shifted`, which differs from
the text's `F(k)/m + εs/m + t/2` by an integer), the product `U(V)·(1 − P(y))` vanishes, where `U` has support in
the address arc (`w + h ≤ (E − 5)·g/m`) and `P` is centred at 0 with plateau `p − c ≥ |t| + 2/(m+1)`. The cube is
EXTERNAL (`CrossWin`: any quadratic `F`); the proof is Corollary A, which uses the cube only through `{F/m}`, its
digit, and the decomposition `F − εx²/m = t + g·j`. `R` is any `R` with `R·x² ≡ g (mod m)`
(`Lumen.Address.inverse`; equivalent to the text's `R·(s/g) ≡ 1 (mod N)`).

No statement of a sketch file is proved here (S2 has no frozen statement); the exported names are new.
-/

namespace F12S.R8.S

open Real Finset F12S Lumen.Address

/-- the cell trapezoid is `1` on its plateau -/
lemma trap_eq_one {p c y : ℝ} (hc : 0 < c) (hy : |y - round y| ≤ (p - c) / 2) : R6.trap p c y = 1 := by
  unfold R6.trap
  have h1 : 1 ≤ ((p + c) / 2 - |y - round y|) / c := by rw [le_div_iff₀ hc]; linarith
  rw [min_eq_left h1, max_eq_right zero_le_one]

/-- `g·M = m` over `ℝ` -/
lemma gM_real (m x : ℕ) : (gN m x : ℝ) * (M m x : ℝ) = m := by exact_mod_cast gM (m := m) x

/-- T1 part 1 (heavy-seven §2 "Then U(V(j))·(1 − P(y(j))) = 0"): at a position `k` of the cube window, if the lift
`t` satisfies `|t| + 2/(m+1) ≤ p − c`, the address trapezoid (support in the arc of the square window) times one
minus the cell trapezoid (centred at 0) vanishes -/
theorem vanish_sep {m x E : ℕ} {ε A lo hi : ℤ} {F : ℤ → ℝ} (W : CrossWin m x E ε A F lo hi) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m)
    {k j : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) {t : ℝ}
    (he : F k - ε * (x : ℝ) ^ 2 / m = t + gN m x * (j : ℝ))
    (ht : |t| + 2 / ((m : ℝ) + 1) ≤ p - c) :
    R6.trap w h (((R * j : ℤ) : ℝ) / M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x) *
      (1 - R6.trap p c (shifted m x ε (F k) + t / 2)) = 0 := by
  set V := ((R * j : ℤ) : ℝ) / M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x with hV
  rcases (R6.trap_range w h V).1.lt_or_eq with hpos | hzero
  · have hsup := R6.trap_support hh hpos
    have hMp : (0 : ℝ) < M m x := by exact_mod_cast M_pos hm x
    have hmR : (0 : ℝ) < m := by exact_mod_cast hm
    have harc' : w + h ≤ ((E : ℝ) - 5) / M m x := by
      have e : ((E : ℝ) - 5) * gN m x / m = ((E : ℝ) - 5) / M m x := by
        have hg0 : (gN m x : ℝ) ≠ 0 := by exact_mod_cast (Nat.gcd_pos_of_pos_left _ hm).ne'
        rw [← gM_real m x]; field_simp
      rw [← e]; exact harc
    have hin : Inside (M m x) E A (((R * j : ℤ) : ℝ) / M m x) := by
      have e3 : V = ((R * j : ℤ) : ℝ) / M m x -
          ((A : ℝ) / M m x + ((E : ℝ) - 5) / M m x / 2) := by rw [hV]; ring
      refine ⟨round V, ?_, ?_⟩
      · have h1 := (abs_lt.mp hsup).1
        linarith
      · have h1 := (abs_lt.mp hsup).2
        have e2 : ((A : ℝ) + E - 5) / M m x = (A : ℝ) / M m x + ((E : ℝ) - 5) / M m x := by ring
        rw [e2]
        linarith
    obtain ⟨a, ha, ha', hd⟩ := lift (M_pos hm x) hin
    obtain ⟨i, hi⟩ := corollaryA hm ε a j (F k) t (transfer hR hd) he (W a k ha.le ha'.le hk hk')
    have hdist : |shifted m x ε (F k) + t / 2 - round (shifted m x ε (F k) + t / 2)| ≤ (p - c) / 2 := by
      have := round_le (shifted m x ε (F k) + t / 2) i
      have e : |t| / 2 + 1 / ((m : ℝ) + 1) = (|t| + 2 / ((m : ℝ) + 1)) / 2 := by ring
      linarith
    rw [trap_eq_one hc hdist, sub_self, mul_zero]
  · rw [← hzero, zero_mul]

/-- the form used on a progression (S7): along `k = k₀ + q·j`, `|j| < T`, with the lift `t(j)` and the integer `J`
of `hcong` (`F(k) − εx²/m − t(j) = g·J`), the product vanishes at every `j` -/
theorem vanish_prog {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {k₀ : ℤ} {q T : ℕ}
    (W : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1))) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    {w h p c d₀ : ℝ} (hh : 0 < h) (hc : 0 < c) (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m)
    (t : ℤ → ℝ) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀) (hplat : d₀ + 2 / ((m : ℝ) + 1) ≤ p - c)
    (J : ℤ → ℤ) (hJ : ∀ j : ℤ, |j| < T → F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J j)
    (j : ℤ) (hj : |j| < T) :
    R6.trap w h (((R * J j : ℤ) : ℝ) / M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x) *
      (1 - R6.trap p c (shifted m x ε (F (k₀ + q * j)) + t j / 2)) = 0 := by
  have hj' := abs_lt.mp hj
  have hq : (0 : ℤ) ≤ q := Int.natCast_nonneg q
  have hk : k₀ - q * ((T : ℤ) - 1) ≤ k₀ + q * j := by nlinarith
  have hk' : k₀ + q * j ≤ k₀ + q * ((T : ℤ) - 1) := by nlinarith
  refine vanish_sep W hm hR hh hc harc hk hk' (by have := hJ j hj; linarith) ?_
  have := htd j hj
  linarith

end F12S.R8.S

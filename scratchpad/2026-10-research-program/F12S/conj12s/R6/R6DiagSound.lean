import R6DiagArith
import R6DiagId

/-!
# Round 6, leg 13 (builder C): I2 `leaf_sound`

A checked leaf excludes the end `ε` of every digit of its case whose `λ = 1/m` lies in its interval
(PG §5, "Limiting data" and "Finite certificate"): the certificate inequalities put the cube phase, the lift and the
address where `Lumen.Address.lemmaA` forces the cube digit to equal a square digit of the window, against
`Window.disjoint`. Frozen statement of `sketch/round6/R6Ledger.lean`. No `sorry`.
-/

set_option linter.unusedVariables false

namespace F12S.R6

open F12S

theorem fract_emod (p b : ℤ) (hb : 0 < b) : Int.fract ((p : ℝ) / b) = ((p % b : ℤ) : ℝ) / b := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [Int.fract_eq_iff]
  refine ⟨by have := Int.emod_nonneg p hb.ne'; positivity, ?_, p / b, ?_⟩
  · rw [div_lt_one hb']; exact_mod_cast Int.emod_lt_of_pos p hb
  · have h2 : ((p % b : ℤ) : ℝ) = (p : ℝ) - b * ((p / b : ℤ) : ℝ) := by
      rw [Int.emod_def]; push_cast; ring
    rw [h2]; field_simp; ring

theorem fract_fract_add (u v : ℝ) : Int.fract (Int.fract u + v) = Int.fract (u + v) := by
  rw [show Int.fract u + v = u + v - ((⌊u⌋ : ℤ) : ℝ) by unfold Int.fract; ring, Int.fract_sub_intCast]

theorem two_oK (ε : ℤ) (j : ℕ) : 2 * oK ε j = ok_ ε j * (ok_ ε j - 1) := by
  unfold oK
  obtain ⟨r, hr⟩ := Int.even_mul_succ_self (ok_ ε j - 1)
  rw [show ok_ ε j - 1 + 1 = ok_ ε j by ring] at hr
  have : ok_ ε j * (ok_ ε j - 1) = r + r := by rw [← hr]; ring
  rw [this]; omega

theorem oK_nonneg (ε : ℤ) (j : ℕ) : 0 ≤ oK ε j := by
  have h := two_oK ε j
  have : 0 ≤ ok_ ε j * (ok_ ε j - 1) := by
    rcases le_or_gt (ok_ ε j) 0 with h1 | h1
    · nlinarith
    · nlinarith
  omega

theorem rho_bound (h N a z ε l : ℝ) (hhpos : 0 < h) (hmM : 16000000 ≤ h * N) (ha0 : 0 ≤ a) (hah : a ≤ h)
    (hzR : z = 2 ∨ z = -2) (hεR : ε = 1 ∨ ε = -1) (hl1 : |l| < 1) :
    |ε * (4 + 2 * z * a / h + 4 / (h * N)) / (h * N) + l / (h * N)| ≤ 10 / 16000000 := by
    have hinv : 1 / ((h : ℝ) * N) ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) hmM
    have hinv0 : 0 < 1 / ((h : ℝ) * N) := one_div_pos.mpr (by linarith only [hmM])
    have hza : |2 * (z : ℝ) * a / h| ≤ 4 := by
      have : (a : ℝ) / h ≤ 1 := by rw [div_le_one hhpos]; exact hah
      have h0 : 0 ≤ (a : ℝ) / h := by positivity
      rw [show 2 * (z : ℝ) * a / h = 2 * z * (a / h) by ring, abs_mul, abs_mul, abs_of_nonneg h0]
      have : |(z : ℝ)| = 2 := by rcases hzR with h1 | h1 <;> rw [h1] <;> norm_num
      rw [this]; norm_num; linarith only [‹(a : ℝ) / h ≤ 1›]
    have hε1 : |(ε : ℝ)| = 1 := by rcases hεR with h1 | h1 <;> rw [h1] <;> norm_num
    have h4 : 4 / ((h : ℝ) * N) ≤ 1 := by
      have : 4 / ((h : ℝ) * N) = 4 * (1 / ((h : ℝ) * N)) := by ring
      rw [this]; linarith only [hinv]
    have h4' : 0 ≤ 4 / ((h : ℝ) * N) := by
      rw [show 4 / ((h : ℝ) * N) = 4 * (1 / ((h : ℝ) * N)) by ring]; linarith only [hinv0]
    have t1' : |ε * (4 + 2 * z * a / h + 4 / ((h : ℝ) * N)) / ((h : ℝ) * N)| ≤ 9 * (1 / 16000000) := by
      rw [show ε * (4 + 2 * z * a / h + 4 / ((h : ℝ) * N)) / ((h : ℝ) * N) =
        ε * (4 + 2 * z * a / h + 4 / ((h : ℝ) * N)) * (1 / ((h : ℝ) * N)) by ring, abs_mul, abs_mul, hε1,
        abs_of_pos hinv0]
      have : |4 + 2 * (z : ℝ) * a / h + 4 / ((h : ℝ) * N)| ≤ 9 := by
        calc _ ≤ |4 + 2 * (z : ℝ) * a / h| + |4 / ((h : ℝ) * N)| := abs_add_le _ _
          _ ≤ (4 + 4) + 1 := by
            gcongr
            · calc _ ≤ |(4 : ℝ)| + |2 * (z : ℝ) * a / h| := abs_add_le _ _
                _ ≤ _ := by norm_num; linarith only [hza]
            · rw [abs_of_nonneg h4']; exact h4
          _ = 9 := by norm_num
      rw [one_mul]; exact mul_le_mul this hinv hinv0.le (by norm_num)
    have t2' : |l / ((h : ℝ) * N)| ≤ 1 * (1 / 16000000) := by
      rw [div_eq_mul_one_div, abs_mul, abs_of_pos hinv0]
      exact mul_le_mul hl1.le hinv (by positivity) (by norm_num)
    calc _ ≤ _ := abs_add_le _ _
      _ ≤ 9 * (1 / 16000000) + 1 * (1 / 16000000) := add_le_add t1' t2'
      _ = _ := by norm_num

/-- the collision: a lift, a cube phase and an address placed by the certificate contradict the window -/
theorem collide {m x E : ℕ} {ε A lo' hi' R J k : ℤ} (W : Lumen.Address.Window m x E ε A lo' hi')
    (hm : 16000000 ≤ m) (hE : (m : ℝ) ≤ 10 * E) (hA : A = 1 ∨ A = 3) (hk1 : lo' ≤ k) (hk2 : k ≤ hi')
    (hg4 : gN m x = 4) (hR : R * (x : ℤ) ^ 2 ≡ 4 [ZMOD (m : ℤ)]) (l : ℝ)
    (hI1 : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m = l + (gN m x : ℝ) * (J : ℝ))
    (hz0 : 1 / 16000000 < Lumen.Address.shifted m x ε (Lumen.Address.phase m x k))
    (hzl0 : 0 < Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l)
    (hzl1 : Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l < 1)
    (hz1 : Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) < 1 - 1 / 16000000)
    (w0 : ℝ) (n0 : ℤ) (haddr : 4 * (R : ℝ) * J / m = w0 + n0) (hw0 : 38 / 16000000 < w0)
    (hw1 : w0 < 4 / 10 - 38 / 16000000) : False := by
  have hm0 : 0 < m := by omega
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hM : 4 * Lumen.Address.M m x = m := by have := Lumen.Address.gM (m := m) x; rw [hg4] at this; exact this
  have hMR : (Lumen.Address.M m x : ℝ) = m / 4 := by
    have : (4 : ℝ) * (Lumen.Address.M m x : ℝ) = m := by exact_mod_cast hM
    linarith
  have hp : 0 < Lumen.Address.M m x := by omega
  have hIn : Lumen.Address.Inside (Lumen.Address.M m x) E A (((R * J : ℤ) : ℝ) / (Lumen.Address.M m x : ℕ)) := by
    refine ⟨n0, ?_, ?_⟩
    · have e : ((R * J : ℤ) : ℝ) / (Lumen.Address.M m x : ℕ) - n0 = w0 := by
        rw [hMR]; push_cast; rw [show (R : ℝ) * J / (m / 4) = 4 * R * J / m by field_simp, haddr]; ring
      rw [e, hMR]
      have hA3 : (A : ℝ) ≤ 3 := by rcases hA with rfl | rfl <;> norm_num
      have : (A : ℝ) / (m / 4) ≤ 12 / 16000000 := by
        rw [div_div_eq_mul_div, div_le_div_iff₀ hmpos (by norm_num)]; nlinarith
      linarith
    · have e : ((R * J : ℤ) : ℝ) / (Lumen.Address.M m x : ℕ) - n0 = w0 := by
        rw [hMR]; push_cast; rw [show (R : ℝ) * J / (m / 4) = 4 * R * J / m by field_simp, haddr]; ring
      rw [e, hMR]
      have hA1 : (1 : ℝ) ≤ A := by rcases hA with rfl | rfl <;> norm_num
      have : 4 / 10 - 38 / 16000000 ≤ ((A : ℝ) + E - 5) / (m / 4) := by
        rw [div_div_eq_mul_div, le_div_iff₀ hmpos]; nlinarith
      linarith
  obtain ⟨a', h1, h2, h3⟩ := Lumen.Address.lift hp hIn
  have hR' : R * (x : ℤ) ^ 2 ≡ (gN m x : ℤ) [ZMOD (m : ℤ)] := by rw [hg4]; exact_mod_cast hR
  have ht := Lumen.Address.transfer hR' h3
  have hb : 1 / ((m : ℝ) + 1) ≤ Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) := by
    have : 1 / ((m : ℝ) + 1) ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    linarith
  have hb' : Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) < 1 - 1 / ((m : ℝ) + 1) := by
    have : 1 / ((m : ℝ) + 1) ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) (by linarith)
    linarith
  have hd := Lumen.Address.lemmaA hm0 ε a' J (Lumen.Address.phase m x k) l ht hI1 (by linarith) (by linarith) hb hb'
  exact W.disjoint a' k h1.le (by omega) hk1 hk2 hd

theorem leaf_sound (L : Leaf) (hc : L.check = true) {m x : ℕ} (hm : 16000000 ≤ m) (hm9 : m ≤ 10 ^ 9)
    (hcase : m % (4 * L.h ^ 3 * L.h) = L.h * L.Nres ∧ (x : ℤ) = L.z + L.a * (m / L.h))
    (hlam : (L.lo : ℝ) / (16000000 * 2 ^ 24) ≤ 1 / (m : ℝ) ∧ 1 / (m : ℝ) ≤ (L.hi : ℝ) / (16000000 * 2 ^ 24)) :
    (L.ε = 1 → ¬ KGe (m + 1) x (bar m)) ∧ (L.ε = -1 → ¬ JGe (m + 1) x (bar m)) := by
  obtain ⟨h, n, a, z, ε, B, lo, hi, j⟩ := L
  obtain ⟨hcase0, hεs, hj2, hj5, hlohi, hok⟩ := check_spec hc
  obtain ⟨hh, hn, ha0, hah, hcop, hz, -, -, -, -⟩ := caseOK_spec hcase0
  obtain ⟨N, R, Bc, J, t1, t2, hmN, hx, hg4, hR, h4R, hJ, hV, hA⟩ := leaf_int hc hm hcase
  simp only at hcase0 hεs hj2 hj5 hlohi hok hh hn ha0 hah hcop hz hmN hx hg4 hR h4R hJ hV hA hlam
  have hx1 : 1 ≤ x ∧ x < m := by
    clear hcase0 hok hJ hV hA hR h4R hlam hc hcase hcop
    have hmz : (m : ℤ) = h * N := by exact_mod_cast hmN
    have hN : (1700000 : ℤ) ≤ N := by rcases hh with rfl | rfl | rfl <;> omega
    have ha1 : (1 : ℤ) ≤ a := by exact_mod_cast ha0
    have hah' : (a : ℤ) ≤ h - 1 := by omega
    have e1 : (1 : ℤ) * N ≤ a * N := mul_le_mul_of_nonneg_right ha1 (by omega)
    have e2 : (a : ℤ) * N ≤ (h - 1) * N := mul_le_mul_of_nonneg_right hah' (by omega)
    have e3 : ((h : ℤ) - 1) * N = h * N - N := by ring
    constructor
    · have : (1 : ℤ) ≤ x := by rcases hz with rfl | rfl <;> omega
      exact_mod_cast this
    · have : (x : ℤ) < m := by rcases hz with rfl | rfl <;> omega
      exact_mod_cast this
  obtain ⟨hb1, hb1', hb2, hb2', hb3, hb3'⟩ := okCert_spec hok
  -- the core: a window of side ε containing k = εj is impossible
  have key : ∀ (A lo' hi' : ℤ), Lumen.Address.Window m x (bar m) ε A lo' hi' → (A = 1 ∨ A = 3) →
      lo' ≤ ok_ ε j → ok_ ε j ≤ hi' → False := by
    intro A lo' hi' W hA13 hk1 hk2
    -- reals
    have hm0 : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
    have hmR : (m : ℝ) = (h : ℝ) * N := by exact_mod_cast hmN
    have hxR : (x : ℝ) = (z : ℝ) + (a : ℝ) * N := by exact_mod_cast hx
    have hh0 : (h : ℝ) ≠ 0 := by
      have : 0 < h := by omega
      exact_mod_cast this.ne'
    have hhpos : (0 : ℝ) < h := by have : 0 < h := by omega
                                   exact_mod_cast this
    have hN0 : (N : ℝ) ≠ 0 := by
      intro h0; rw [h0, mul_zero] at hmR; linarith
    have hzR : (z : ℝ) = 2 ∨ (z : ℝ) = -2 := by rcases hz with rfl | rfl <;> norm_num
    have hεR : (ε : ℝ) = 1 ∨ (ε : ℝ) = -1 := by rcases hεs with rfl | rfl <;> norm_num
    have hK2 : 2 * ((oK ε j : ℤ) : ℝ) = ((ok_ ε j : ℤ) : ℝ) * (((ok_ ε j : ℤ) : ℝ) - 1) := by
      exact_mod_cast two_oK ε j
    have hJR : 4 * (h : ℝ) ^ 2 * (J : ℝ) = (h : ℝ) ^ 2 * ((z : ℝ) + a * N) ^ 3 * ((oK ε j : ℤ) : ℝ) +
        ((h : ℝ) * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * ((ok_ ε j : ℤ) : ℝ) +
          (3 * z * a ^ 2 + a ^ 3 * N) - ε * (2 * z * a + a ^ 2 * N) * h) - ((ov h n a z ε j : ℤ) : ℝ) := by
      exact_mod_cast hJ
    have hid := diag_ident (h : ℝ) N a z ε ((ok_ ε j : ℤ) : ℝ) ((oK ε j : ℤ) : ℝ) ((ov h n a z ε j : ℤ) : ℝ) J Bc
      hh0 hN0 hzR hεR hK2 hJR
    dsimp only at hid
    obtain ⟨I1, I2, I3⟩ := hid
    have hVR : ((h : ℝ) ^ 2 * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * ((oK ε j : ℤ) : ℝ) +
          (h : ℝ) * (3 * z * a ^ 2 + a ^ 3 * N) * ((ok_ ε j : ℤ) : ℝ) + (a : ℝ) ^ 3 +
          ε * (2 * z * a + a ^ 2 * N) * (h : ℝ) ^ 2) = ((oV h n a z ε j : ℤ) : ℝ) + (h : ℝ) ^ 3 * t1 := by
      exact_mod_cast hV
    have hAR : (((h : ℝ) ^ 2 * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * ((oK ε j : ℤ) : ℝ) +
          (h : ℝ) * (3 * z * a ^ 2 + a ^ 3 * N) * ((ok_ ε j : ℤ) : ℝ) + (a : ℝ) ^ 3 +
          ε * (2 * z * a + a ^ 2 * N) * (h : ℝ) ^ 2) -
          ε * ((2 * z * a + a ^ 2 * N) * (h : ℝ) ^ 2 + (a : ℝ) ^ 2 * h) + Bc * J * (h : ℝ) ^ 2) =
        ((oAp h n a z ε B j : ℤ) : ℝ) + (h : ℝ) ^ 3 * t2 := by
      exact_mod_cast hA
    -- names
    set kR : ℝ := ((ok_ ε j : ℤ) : ℝ) with hkR
    set KR : ℝ := ((oK ε j : ℤ) : ℝ) with hKR
    set vR : ℝ := ((ov h n a z ε j : ℤ) : ℝ) with hvR
    have hK0 : 0 ≤ KR := by rw [hKR]; exact_mod_cast oK_nonneg ε j
    have hkj : |kR| = j := by
      rw [hkR, ok_]; push_cast; rcases hεR with h1 | h1 <;> rw [h1] <;> simp
    set lam : ℝ := 1 / ((h : ℝ) * N) with hlamdef
    have hlam' : lam = 1 / (m : ℝ) := by rw [hmR]
    have hmM : (16000000 : ℝ) ≤ (h : ℝ) * N := by rw [← hmR]; exact_mod_cast hm
    set Δ : ℝ := 8 * KR * ((hi : ℝ) - lo) / (2 * 16000000 * 16777216) + (12 * j + 12) / 16000000 with hΔ
    set D : ℝ := (z : ℝ) ^ 3 * KR * ((lo : ℝ) + hi) / (2 * 16000000 * 16777216) with hD
    set δ : ℝ := ((z : ℝ) ^ 3 * KR + 12 * a * kR / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) / (h * N) +
      ((z : ℝ) ^ 3 * kR + 12 * a / h) / (h * N) ^ 2 + (z : ℝ) ^ 3 / (h * N) ^ 3 with hδ
    set σ : ℝ := ((z : ℝ) ^ 3 * kR + 12 * a / h - 4 * ε) / (h * N) + (z : ℝ) ^ 3 / (h * N) ^ 2 with hσ
    have herr := diag_err (h : ℝ) a z ε kR KR j ((h : ℝ) * N) hhpos (by positivity)
      (by exact_mod_cast hah) hzR hεR hkj (by exact_mod_cast hj5) hmM
    obtain ⟨herr1, herr2⟩ := herr
    -- |δ − D| ≤ Δ
    have hz3 : |(z : ℝ) ^ 3| = 8 := by rcases hzR with h1 | h1 <;> rw [h1] <;> norm_num
    have hlamI : |1 / ((h : ℝ) * N) - ((lo : ℝ) + hi) / (2 * 16000000 * 16777216)| ≤
        ((hi : ℝ) - lo) / (2 * 16000000 * 16777216) := by
      rw [← hmR]; obtain ⟨l1, l2⟩ := hlam
      rw [abs_le]; constructor <;> norm_num at l1 l2 ⊢ <;> linarith
    have he1 : |δ - D| ≤ Δ := by
      have : δ - D = (δ - (z : ℝ) ^ 3 * KR / (h * N)) +
          (z : ℝ) ^ 3 * KR * (1 / ((h : ℝ) * N) - ((lo : ℝ) + hi) / (2 * 16000000 * 16777216)) := by
        rw [hD]; ring
      rw [this]
      calc _ ≤ |δ - (z : ℝ) ^ 3 * KR / (h * N)| +
            |(z : ℝ) ^ 3 * KR * (1 / ((h : ℝ) * N) - ((lo : ℝ) + hi) / (2 * 16000000 * 16777216))| :=
            abs_add_le _ _
        _ ≤ (12 * j + 12) / 16000000 + 8 * KR * (((hi : ℝ) - lo) / (2 * 16000000 * 16777216)) := by
            have herr1' : |δ - (z : ℝ) ^ 3 * KR / (h * N)| ≤ (12 * j + 12) / 16000000 := herr1
            have h2 : |(z : ℝ) ^ 3 * KR * (1 / ((h : ℝ) * N) - ((lo : ℝ) + hi) / (2 * 16000000 * 16777216))| ≤
                8 * KR * (((hi : ℝ) - lo) / (2 * 16000000 * 16777216)) := by
              rw [abs_mul, abs_mul, hz3, abs_of_nonneg hK0]
              exact mul_le_mul_of_nonneg_left hlamI (by positivity)
            exact add_le_add herr1' h2
        _ = Δ := by rw [hΔ]; ring
    -- the certificate in real form
    have hT : (2 * 16000000 * 16777216 : ℝ) = ((oT : ℤ) : ℝ) := by unfold oT cM cS; push_cast; ring
    have hWpos : 0 < oW h := by
      unfold oW oh3 oh2 oT cM cS
      have : 0 < (h : ℤ) := by exact_mod_cast (show 0 < h by omega)
      positivity
    have hWR : ((oW h : ℤ) : ℝ) = (h : ℝ) ^ 3 * (2 * 16000000 * 16777216) := by
      unfold oW oh3 oh2 oT cM cS; push_cast; ring
    have hWR0 : (0 : ℝ) < ((oW h : ℤ) : ℝ) := by exact_mod_cast hWpos
    have hdiv : ∀ p q : ℤ, p < q → (p : ℝ) / (oW h : ℤ) < (q : ℝ) / (oW h : ℤ) := fun p q hpq =>
      div_lt_div_of_pos_right (by exact_mod_cast hpq) hWR0
    have herrW : ((oerr h ε lo hi j : ℤ) : ℝ) / (oW h : ℤ) = Δ := by
      rw [hWR, hΔ, hKR]; unfold oerr oh3 oh2 cS; push_cast; field_simp; ring
    have hunitW : ((ounit h : ℤ) : ℝ) / (oW h : ℤ) = 1 / 16000000 := by
      rw [hWR]; unfold ounit oh3 oh2 cS; push_cast; field_simp
    set u1 : ℝ := ((oV h n a z ε j : ℤ) : ℝ) / (h : ℝ) ^ 3 + D with hu1
    set u3 : ℝ := ((oAp h n a z ε B j : ℤ) : ℝ) / (h : ℝ) ^ 3 + D with hu3
    have hZ1 : ((oZ1 h n a z ε lo hi j : ℤ) : ℝ) / (oW h : ℤ) = Int.fract u1 := by
      rw [oZ1, ← fract_emod _ _ hWpos, hu1, hD, hWR, hKR]; unfold ochg oh3 oh2 oT cM cS; push_cast
      congr 1; field_simp; ring
    have hZ3 : ((oZ3 h n a z ε B lo hi j : ℤ) : ℝ) / (oW h : ℤ) = Int.fract u3 := by
      rw [oZ3, ← fract_emod _ _ hWpos, hu3, hD, hWR, hKR]; unfold ochg oh3 oh2 oT cM cS; push_cast
      congr 1; field_simp; ring
    have hZ2 : ((oZ2 h n a z ε lo hi j : ℤ) : ℝ) / (oW h : ℤ) = Int.fract u1 + vR / (h : ℝ) ^ 2 := by
      rw [← hZ1, hvR, oZ2]; push_cast; rw [hWR]; unfold oT cM cS; push_cast; field_simp; ring
    have c1 := hdiv _ _ hb1
    have c1' := hdiv _ _ hb1'
    have c2 := hdiv _ _ hb2
    have c2' := hdiv _ _ hb2'
    have c3 := hdiv _ _ hb3
    have c3' : ((5 * (oZ3 h n a z ε B lo hi j + (oerr h ε lo hi j + ounit h * 48)) : ℤ) : ℝ) / (oW h : ℤ) <
        ((2 * oW h : ℤ) : ℝ) / (oW h : ℤ) := hdiv _ _ hb3'
    push_cast at c1 c1' c2 c2' c3 c3'
    simp only [add_div, sub_div, mul_div_assoc] at c1 c1' c2 c2' c3 c3'
    rw [hZ1, herrW, hunitW] at c1 c1'
    rw [div_self hWR0.ne'] at c1' c2' c3'
    rw [hZ2, herrW] at c2 c2'
    rw [hZ3, herrW] at c3 c3'
    have k1 : Δ + 1 / 16000000 < Int.fract u1 := by linarith [c1]
    have k1' : Int.fract u1 < 1 - (Δ + 1 / 16000000) := by linarith [c1']
    have e2 : ((ounit h : ℤ) : ℝ) * (8 * ((j : ℝ) / (oW h : ℤ)) + 18 / (oW h : ℤ)) =
        1 / 16000000 * (8 * j + 18) := by rw [← hunitW]; field_simp
    have e3 : ((ounit h : ℤ) : ℝ) * (48 / (oW h : ℤ)) = 1 / 16000000 * 48 := by rw [← hunitW]; field_simp
    have k2 : Δ + (1 / 16000000) * (8 * j + 18) < Int.fract u1 + vR / (h : ℝ) ^ 2 := by linarith [c2, e2]
    have k2' : Int.fract u1 + vR / (h : ℝ) ^ 2 < 1 - (Δ + (1 / 16000000) * (8 * j + 18)) := by linarith [c2', e2]
    have k3 : Δ + (1 / 16000000) * 48 < Int.fract u3 := by linarith [c3, e3]
    have k3' : 5 * (Int.fract u3 + (Δ + (1 / 16000000) * 48)) < 2 := by linarith [c3', e3]
    -- the cube phase, the lift and the address
    have hF : Lumen.Address.phase m x (ok_ ε j) = ((z : ℝ) + a * N) ^ 3 * (kR * (kR - 1) / 2) +
        ((z : ℝ) + a * N) ^ 3 * kR / ((h : ℝ) * N) + ((z : ℝ) + a * N) ^ 3 / ((h : ℝ) * N) ^ 2 := by
      unfold Lumen.Address.phase; rw [hmR, hxR]
    have herr2' : |σ| ≤ (8 * j + 18) / 16000000 := herr2
    have hI2 : Lumen.Address.phase m x (ok_ ε j) / m + ε * (x : ℝ) ^ 2 / m =
        ((oV h n a z ε j : ℤ) : ℝ) / (h : ℝ) ^ 3 + δ + (t1 : ℝ) := by
      rw [hF, hmR, hxR, I2, hVR]; field_simp; ring
    have hz' : Lumen.Address.shifted m x ε (Lumen.Address.phase m x (ok_ ε j)) = Int.fract u1 + (δ - D) := by
      unfold Lumen.Address.shifted
      rw [fract_fract_add, hI2, show ((oV h n a z ε j : ℤ) : ℝ) / (h : ℝ) ^ 3 + δ + (t1 : ℝ) =
        (u1 + (δ - D)) + (t1 : ℝ) by rw [hu1]; ring, Int.fract_add_intCast]
      apply fract_shift
      · linarith only [(abs_le.mp he1).1, k1]
      · linarith only [(abs_le.mp he1).2, k1']
    set z' := Lumen.Address.shifted m x ε (Lumen.Address.phase m x (ok_ ε j)) with hz'def
    set l : ℝ := vR / (h : ℝ) ^ 2 + σ with hl
    have hzl0 : 0 < z' + l := by
      rw [hz', hl]; linarith only [(abs_le.mp he1).1, (abs_le.mp herr2').1, k2]
    have hzl1 : z' + l < 1 := by
      rw [hz', hl]; linarith only [(abs_le.mp he1).2, (abs_le.mp herr2').2, k2']
    have hz'0 : 1 / 16000000 < z' := by rw [hz']; linarith only [(abs_le.mp he1).1, k1]
    have hz'1 : z' < 1 - 1 / 16000000 := by rw [hz']; linarith only [(abs_le.mp he1).2, k1']
    have hl1 : |l| < 1 := by
      rw [abs_lt]; constructor
      · linarith only [hzl0, hz'1]
      · linarith only [hzl1, hz'0]
    have hI1 : Lumen.Address.phase m x (ok_ ε j) - ε * (x : ℝ) ^ 2 / m = l + (gN m x : ℝ) * (J : ℝ) := by
      rw [hg4, hF, hmR, hxR]; push_cast; rw [I1]
    -- the address 4RJ/m
    have hR4 : (4 : ℝ) * R = 4 + Bc * N := by exact_mod_cast h4R
    set ρ : ℝ := ε * (4 + 2 * z * a / h + 4 / ((h : ℝ) * N)) / ((h : ℝ) * N) + l / ((h : ℝ) * N) with hρ
    have hρb : |ρ| ≤ 10 / 16000000 :=
      rho_bound (h : ℝ) (N : ℝ) (a : ℝ) (z : ℝ) (ε : ℝ) l hhpos hmM (by positivity) (by exact_mod_cast hah.le) hzR hεR hl1
    have hI3 : 4 * (R : ℝ) * J / m = u3 + (δ - D) - ρ + ((t2 + ⌊u3⌋ : ℤ) : ℝ) - ((⌊u3⌋ : ℤ) : ℝ) := by
      rw [hmR, show 4 * (R : ℝ) * J = (4 + Bc * N) * J by rw [hR4], I3, hAR, hu3, hρ]
      push_cast; field_simp; ring
    have haddr : 4 * (R : ℝ) * J / m = (Int.fract u3 + (δ - D) - ρ) + ((t2 + ⌊u3⌋ : ℤ) : ℝ) := by
      rw [hI3, Int.fract]; push_cast; ring
    have hEm : (m : ℝ) ≤ 10 * (bar m : ℕ) := by
      have : m ≤ 10 * bar m := by unfold bar cdiv; omega
      exact_mod_cast this
    exact collide W hm hEm hA13 hk1 hk2 hg4 hR l hI1 hz'0 hzl0 hzl1 hz'1 _ _ haddr
      (by linarith only [k3, (abs_le.mp he1).1, (abs_le.mp hρb).2])
      (by linarith only [k3', (abs_le.mp he1).2, (abs_le.mp hρb).1])
  have hm0 : 0 < m := by omega
  have hbar : 1600000 ≤ bar m := by unfold bar cdiv; omega
  constructor
  · intro he hK
    subst he
    have W := Lumen.Address.high (by omega) hx1.1 hx1.2 (by omega) hK
    exact key 1 2 ((bar m : ℤ) - 5) W (Or.inl rfl) (by simp [ok_]; omega) (by simp [ok_]; omega)
  · intro he hJ'
    subst he
    have W := Lumen.Address.low (by omega) hx1.1 hx1.2 hJ'
    exact key 3 (-(bar m : ℤ)) (-1) W (Or.inr rfl) (by simp [ok_]; omega) (by simp [ok_]; omega)

end F12S.R6

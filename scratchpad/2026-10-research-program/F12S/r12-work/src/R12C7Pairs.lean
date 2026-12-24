import R12C5Odd
import R12R1Int
import R12R2Half
import R12N1bTab
import R12C6Five

/-!
# Round 12, leg L15: C7 `pairs` (ND §3, summary) (`R12C7Pairs`)

The design's `pairs_skel` (`F12S/sketch/round12/R12Skel.lean`) with its integer sub-goals closed: `t ≠ 0`;
for `q ≡ 2 (mod 4)` the data of R1 (`q` even, `H` odd, `t ≡ 2 (mod 4)`, the two sizes); for `d = 8` and odd `q`
the data of R2 (`t` odd); and the conditions of `Adm`: `gcd(q, t) = gcd(q, m) = gcd(q, 1152)` (`c7_gcd_rel`,
`c7_gcdm`), the 2-part of `t` is that of `q` (`c7_two`), and the conditions modulo three.

C6 `five` (L14) is builder 2's leg; until it is DONE the proof is the helper `c7_pairs`, which takes its frozen
type as an explicit hypothesis (brief rule 6). N1b `tab_complete` (L13, DONE 10:10 UTC) is imported. Helpers
carry the prefix `c7_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `gcd(q, 2^j) = gcd(q, 2^7)` for `1 ≤ q ≤ 143`, `j ≥ 7` -/
lemma c7_gcd2 {q j : ℕ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (hj : 7 ≤ j) :
    Nat.gcd q (2 ^ j) = Nat.gcd q (2 ^ 7) := by
  apply Nat.dvd_antisymm
  · obtain ⟨a, ha, he⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (Nat.gcd_dvd_right q (2 ^ j))
    have hle : 2 ^ a ≤ q := by rw [← he]; exact Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
    have ha7 : a ≤ 7 := by
      by_contra hc
      have h8 : 2 ^ 8 ≤ 2 ^ a := Nat.pow_le_pow_right (by norm_num) (by omega)
      norm_num at h8
      omega
    have hq' : 2 ^ a ∣ q := by rw [← he]; exact Nat.gcd_dvd_left q (2 ^ j)
    rw [he]
    exact Nat.dvd_gcd hq' (Nat.pow_dvd_pow 2 ha7)
  · exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) ((Nat.gcd_dvd_right _ _).trans (Nat.pow_dvd_pow 2 hj))

/-- `gcd(q, 9·2^i) = gcd(q, 1152)` for `1 ≤ q ≤ 143`, `i ≥ 7` -/
lemma c7_gcdm {q i : ℕ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (hi : 7 ≤ i) :
    Nat.gcd q (9 * 2 ^ i) = Nat.gcd q 1152 := by
  have h1 : Nat.Coprime 9 (2 ^ i) := Nat.Coprime.pow_right i (by decide)
  have h2 : Nat.Coprime 9 (2 ^ 7) := Nat.Coprime.pow_right 7 (by decide)
  rw [Nat.Coprime.gcd_mul q h1, show (1152 : ℕ) = 9 * 2 ^ 7 by norm_num, Nat.Coprime.gcd_mul q h2,
    c7_gcd2 hq1 hq hi]

/-- `gcd(q, t) = gcd(q, m)` from `qZ = mH + t` and `gcd(H, q) = 1` -/
lemma c7_gcd_rel {q m : ℕ} {Z H t : ℤ} (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    Int.gcd (q : ℤ) t = Int.gcd (q : ℤ) (m : ℤ) := by
  have hcop : IsCoprime H (q : ℤ) := Int.isCoprime_iff_gcd_eq_one.mpr hco
  apply Nat.dvd_antisymm
  · have h1 : ((Int.gcd (q : ℤ) t : ℕ) : ℤ) ∣ (q : ℤ) := Int.gcd_dvd_left _ _
    have h2 : ((Int.gcd (q : ℤ) t : ℕ) : ℤ) ∣ t := Int.gcd_dvd_right _ _
    have h3 : ((Int.gcd (q : ℤ) t : ℕ) : ℤ) ∣ (m : ℤ) * H := by
      have : (m : ℤ) * H = (q : ℤ) * Z - t := by linarith
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_left h1 Z) h2
    have h4 : IsCoprime ((Int.gcd (q : ℤ) t : ℕ) : ℤ) H := (hcop.of_isCoprime_of_dvd_right h1).symm
    exact Int.dvd_gcd h1 (h4.dvd_of_dvd_mul_right h3)
  · have h1 : ((Int.gcd (q : ℤ) (m : ℤ) : ℕ) : ℤ) ∣ (q : ℤ) := Int.gcd_dvd_left _ _
    have h2 : ((Int.gcd (q : ℤ) (m : ℤ) : ℕ) : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_right _ _
    have h3 : ((Int.gcd (q : ℤ) (m : ℤ) : ℕ) : ℤ) ∣ t := by
      have : t = (q : ℤ) * Z - (m : ℤ) * H := by linarith
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_left h1 Z) (dvd_mul_of_dvd_left h2 H)
    exact Int.dvd_gcd h1 h3

/-- the 2-part of `t` is the 2-part of `q` -/
lemma c7_two {i q : ℕ} {Z H t : ℤ} (hi58 : 58 ≤ i) (hq1 : 1 ≤ q) (hq : q ≤ 143) (hZ : Odd Z)
    (hrel : (q : ℤ) * Z = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) :
    (t.natAbs / Nat.gcd q 128) % 2 = 1 := by
  set g := Nat.gcd q 128 with hgdef
  obtain ⟨a, ha, hg⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (show g ∣ 2 ^ 7 from Nat.gcd_dvd_right q 128)
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  obtain ⟨u, hu⟩ : g ∣ q := Nat.gcd_dvd_left q 128
  have hu_odd : Odd u := by
    rcases Nat.even_or_odd u with ⟨v, hv⟩ | ho
    · exfalso
      rcases Nat.lt_or_ge a 7 with ha6 | ha7
      · have h1 : 2 * g ∣ q := ⟨v, by rw [hu, hv]; ring⟩
        have h2 : 2 * g ∣ 128 := by
          rw [hg, ← pow_succ', show (128 : ℕ) = 2 ^ 7 from rfl]
          exact Nat.pow_dvd_pow 2 (by omega)
        have h3 : 2 * g ∣ g := Nat.dvd_gcd h1 h2
        have := Nat.le_of_dvd hg0 h3
        omega
      · have ha7' : a = 7 := by omega
        rw [hg, ha7', hv, show (2 : ℕ) ^ 7 = 128 from rfl] at hu
        omega
    · exact ho
  -- `t = g·s` with `s = uZ − (m/g)·H` odd
  obtain ⟨j, hj⟩ : ∃ j, i = a + 1 + j := ⟨i - a - 1, by omega⟩
  have hmg : ((9 * 2 ^ i : ℕ) : ℤ) = (g : ℤ) * (2 * (9 * 2 ^ j)) := by
    rw [hg, hj]; push_cast; ring
  have ht : t = (g : ℤ) * ((u : ℤ) * Z - 2 * (9 * 2 ^ j) * H) := by
    have hq' : (q : ℤ) = (g : ℤ) * u := by exact_mod_cast hu
    rw [hq', hmg] at hrel
    linear_combination -hrel
  have hs : Odd ((u : ℤ) * Z - 2 * (9 * 2 ^ j) * H) := by
    have h1 : Odd ((u : ℤ) * Z) := by
      have : Odd (u : ℤ) := by
        obtain ⟨k, hk⟩ := hu_odd
        exact ⟨k, by rw [hk]; push_cast; ring⟩
      exact this.mul hZ
    exact h1.sub_even ⟨9 * 2 ^ j * H, by ring⟩
  rw [ht, Int.natAbs_mul, Int.natAbs_natCast, Nat.mul_div_cancel_left _ hg0]
  exact Nat.odd_iff.mp (Int.natAbs_odd.mpr hs)

/-- C7 against the frozen type of C6 `five` (brief rule 6; L14 is builder 2's) -/
theorem c7_pairs
    (hfive : ∀ {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ},
      Tested i m d X Z x ε A c₁ η c₀ lo hi → ∀ {q : ℕ} {H t : ℤ}, 1 ≤ q → q ≤ 143 → t ≠ 0 →
      |t| ≤ 700 → Int.gcd H q = 1 → (q : ℤ) * Z = (m : ℤ) * H + t → (44 / 100 : ℚ) ≤ S5q d q t.natAbs)
    {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d := by
  obtain ⟨q, H, t, hq1, hq, ht, hco, hrel⟩ := odd_rel hT
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨h | h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  have hm := hT.hm
  have hi58 := hT.i58
  have hmZ : (m : ℤ) = 9 * 2 ^ i := by exact_mod_cast hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hmbig : 9 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 2594073385365405696 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hcop2 := c4_cop2 hT.oddZ i
  obtain ⟨j, hj⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
  have h4m : (4 : ℤ) ∣ (m : ℤ) := ⟨9 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
  have h3m : (3 : ℤ) ∣ (m : ℤ) := ⟨3 * 2 ^ i, by rw [hmZ]; ring⟩
  -- `t = 0` would give `2^i | q·Z` with `Z` odd and `q ≤ 143`
  have ht0 : t ≠ 0 := by
    intro h0
    rw [h0, add_zero] at hrel
    have h1 : (2 : ℤ) ^ i ∣ (q : ℤ) * Z := by
      rw [hrel, hmZ]; exact Dvd.intro_left (9 * H) (by ring)
    have h2 : (2 : ℤ) ^ i ∣ (q : ℤ) := hcop2.dvd_of_dvd_mul_right h1
    have h3 := Int.le_of_dvd (by omega) h2
    have h4 : (2 : ℤ) ^ 58 ≤ 2 ^ i := by exact_mod_cast h2i
    have h5 : (q : ℤ) ≤ 143 := by exact_mod_cast hq
    linarith
  have h5 := hfive hT hq1 hq ht0 ht hco hrel
  -- R1: `q ≡ 2 (mod 4)` is impossible
  have hq4 : q % 4 ≠ 2 := by
    intro hq2
    have hqe : Even q := Nat.even_iff.mpr (by omega)
    have hHo : Odd H := by
      rcases Int.even_or_odd H with ⟨k, hk⟩ | ho
      · exfalso
        have h1 : ((2 : ℕ) : ℤ) ∣ H := ⟨k, by rw [hk]; push_cast; ring⟩
        have h2 : ((2 : ℕ) : ℤ) ∣ (q : ℤ) := by
          obtain ⟨k', hk'⟩ := hqe
          exact ⟨k', by rw [hk']; push_cast; ring⟩
        have := Int.dvd_gcd h1 h2
        rw [hco] at this
        omega
      · exact ho
    have ht4 : t % 4 = 2 := by
      obtain ⟨b, hb⟩ := hT.oddZ
      obtain ⟨c, hc⟩ := h4m
      have hq' : (q : ℤ) = 4 * ((q / 4 : ℕ) : ℤ) + 2 := by omega
      have : t = 4 * (2 * ((q / 4 : ℕ) : ℤ) * b + ((q / 4 : ℕ) : ℤ) + b - c * H) + 2 := by
        have : t = (q : ℤ) * Z - (m : ℤ) * H := by linarith
        rw [this, hq', hb, hc]; ring
      rw [this, show 4 * (2 * ((q / 4 : ℕ) : ℤ) * b + ((q / 4 : ℕ) : ℤ) + b - c * H) + 2 =
        2 + 4 * (2 * ((q / 4 : ℕ) : ℤ) * b + ((q / 4 : ℕ) : ℤ) + b - c * H) by ring,
        Int.add_mul_emod_self_left]
      norm_num
    have hp : |t| * (q : ℤ) ≤ 700 * 143 := mul_le_mul ht (by exact_mod_cast hq) (by positivity) (by norm_num)
    have hmZ' : (9 * 2 ^ 58 : ℤ) ≤ m := by exact_mod_cast hmbig
    have hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ) := by
      rcases hd with rfl | rfl | rfl
      · rw [show Dint 1 = 9 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
      · rw [show Dint 8 = 9 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
      · rw [show Dint 9 = 2 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
    have hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m := by
      rcases hd with rfl | rfl | rfl
      · rw [show Dint 1 = 9 from rfl]; omega
      · rw [show Dint 8 = 9 from rfl]; omega
      · rw [show Dint 9 = 2 from rfl]; omega
    exact refl_int hT.i58 hT.hm hd hT.hX hT.eta hT.lin hT.len hT.seg.cinj hqe hHo ht4 hrel hsize hroom
  -- R2: for `d = 8`, odd `q` is impossible
  have hq8 : d = 8 → 2 ∣ q := by
    intro hd8
    by_contra hodd
    obtain ⟨hc1, hη1, hc0⟩ := h8 hd8
    have hqo : Odd q := Nat.odd_iff.mpr (by omega)
    have hto : Odd t := by
      have h1 : Odd ((q : ℤ) * Z) := by
        have : Odd (q : ℤ) := by
          obtain ⟨k, hk⟩ := hqo
          exact ⟨k, by rw [hk]; push_cast; ring⟩
        exact this.mul hT.oddZ
      have h2 : Even ((m : ℤ) * H) := by
        obtain ⟨c, hc⟩ := h4m
        exact ⟨2 * c * H, by rw [hc]; ring⟩
      have : t = (q : ℤ) * Z - (m : ℤ) * H := by linarith
      rw [this]
      exact h1.sub_even h2
    have hX8 : X = 8 * Z := by
      have h := hT.hX
      rw [hd8] at h
      exact_mod_cast h
    have hcinj := hT.seg.cinj
    rw [hc1, hη1, hc0] at hcinj
    exact refl_half hT.i58 hT.hm hX8 hT.len hcinj hqo hq hto ht hrel
  have hadm : Adm d q t.natAbs := by
    refine ⟨hq1, hq, ?_, ?_, ?_, ?_, ?_, ?_, hq4, hq8⟩
    · exact Int.natAbs_pos.2 ht0
    · have : ((t.natAbs : ℕ) : ℤ) = |t| := Int.natCast_natAbs t
      omega
    · have h1 := c7_gcd_rel hco hrel
      have h2 : Int.gcd (q : ℤ) (m : ℤ) = Nat.gcd q 1152 := by
        show Nat.gcd q m = Nat.gcd q 1152
        rw [hm]; exact c7_gcdm hq1 hq (by omega)
      show Int.gcd (q : ℤ) t = Nat.gcd q 1152
      rw [h1, h2]
    · rw [hm] at hrel
      exact c7_two hi58 hq1 hq hT.oddZ hrel
    · intro hd9
      have h3Z : (3 : ℤ) ∣ Z := by
        rcases hT.row with ⟨h | h, -⟩ | ⟨-, h3⟩
        · omega
        · omega
        · exact h3
      have h3t : (3 : ℤ) ∣ t := by
        have : t = (q : ℤ) * Z - (m : ℤ) * H := by linarith
        rw [this]
        exact dvd_sub (dvd_mul_of_dvd_right h3Z _) (dvd_mul_of_dvd_left h3m H)
      exact Int.ofNat_dvd_left.mp (by exact_mod_cast h3t)
    · intro hd9 hq3 h3t
      have h3Z : ¬ (3 : ℤ) ∣ Z := by
        rcases hT.row with ⟨-, h3⟩ | ⟨h, -⟩
        · exact h3
        · exact absurd h hd9
      have h3t' : (3 : ℤ) ∣ t := by
        have : ((3 : ℕ) : ℤ) ∣ t := Int.ofNat_dvd_left.mpr h3t
        exact_mod_cast this
      have h3qZ : (3 : ℤ) ∣ (q : ℤ) * Z := by
        rw [hrel]; exact dvd_add (dvd_mul_of_dvd_left h3m H) h3t'
      rcases Int.prime_three.dvd_or_dvd h3qZ with h | h
      · exact hq3 (by exact_mod_cast h)
      · exact h3Z h
  exact ⟨q, H, t, hrel, hco, tab_complete hd hadm h5⟩

#print axioms c7_pairs

/-- C7 `pairs` (ND §3, summary): a tested phase has a relation `qZ = mH + t`, `gcd(q, H) = 1`, with `(q, |t|)`
in the list of its row. For `d = 8` the phase must be the end phase (R2). From C5, the arithmetic of `Adm`,
R1 (`q ≡ 2 (mod 4)`), R2 (`d = 8`, odd `q`), C6 and N1b -/
theorem pairs {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d :=
  c7_pairs five hT h8

end F12S.R12

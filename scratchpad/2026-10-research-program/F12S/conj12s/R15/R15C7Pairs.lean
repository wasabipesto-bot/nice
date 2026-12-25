import R12C7Pairs
import R14R1Int
import R15C5Odd
import R15R2Half
import R15N1bTab
import R15C6Seven
import R15Defs

/-!
# Round 15, leg C7 (`R15C7Pairs`): TD §5, summary: the necessary table

Leg C7 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module: `R12C7Pairs` (the arithmetic of `Adm41`: `gcd(q, 3·2^i) = gcd(q, 96)`, the 2-part `gcd(q, 32)`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `gcd(q, 2^j) = gcd(q, 2^5)` for `1 ≤ q ≤ 47`, `j ≥ 5` -/
lemma c7_gcd2_41 {q j : ℕ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (hj : 5 ≤ j) :
    Nat.gcd q (2 ^ j) = Nat.gcd q (2 ^ 5) := by
  apply Nat.dvd_antisymm
  · obtain ⟨a, ha, he⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (Nat.gcd_dvd_right q (2 ^ j))
    have hle : 2 ^ a ≤ q := by rw [← he]; exact Nat.le_of_dvd (by omega) (Nat.gcd_dvd_left _ _)
    have ha5 : a ≤ 5 := by
      by_contra hc
      have h6 : 2 ^ 6 ≤ 2 ^ a := Nat.pow_le_pow_right (by norm_num) (by omega)
      norm_num at h6
      omega
    have hq' : 2 ^ a ∣ q := by rw [← he]; exact Nat.gcd_dvd_left q (2 ^ j)
    rw [he]
    exact Nat.dvd_gcd hq' (Nat.pow_dvd_pow 2 ha5)
  · exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) ((Nat.gcd_dvd_right _ _).trans (Nat.pow_dvd_pow 2 hj))

/-- `gcd(q, 3·2^i) = gcd(q, 96)` for `1 ≤ q ≤ 47`, `i ≥ 5` -/
lemma c7_gcdm41 {q i : ℕ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (hi : 5 ≤ i) :
    Nat.gcd q (3 * 2 ^ i) = Nat.gcd q 96 := by
  have h1 : Nat.Coprime 3 (2 ^ i) := Nat.Coprime.pow_right i (by decide)
  have h2 : Nat.Coprime 3 (2 ^ 5) := Nat.Coprime.pow_right 5 (by decide)
  rw [Nat.Coprime.gcd_mul q h1, show (96 : ℕ) = 3 * 2 ^ 5 by norm_num, Nat.Coprime.gcd_mul q h2,
    c7_gcd2_41 hq1 hq hi]

/-- the 2-part of `t` is the 2-part of `q` -/
lemma c7_two41 {i q : ℕ} {Z H t : ℤ} (hi58 : 58 ≤ i) (hq1 : 1 ≤ q) (hq : q ≤ 47) (hZ : Odd Z)
    (hrel : (q : ℤ) * Z = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) :
    (t.natAbs / Nat.gcd q 32) % 2 = 1 := by
  set g := Nat.gcd q 32 with hgdef
  obtain ⟨a, ha, hg⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (show g ∣ 2 ^ 5 from Nat.gcd_dvd_right q 32)
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  obtain ⟨u, hu⟩ : g ∣ q := Nat.gcd_dvd_left q 32
  have hu_odd : Odd u := by
    rcases Nat.even_or_odd u with ⟨v, hv⟩ | ho
    · exfalso
      rcases Nat.lt_or_ge a 5 with ha4 | ha5
      · have h1 : 2 * g ∣ q := ⟨v, by rw [hu, hv]; ring⟩
        have h2 : 2 * g ∣ 32 := by
          rw [hg, ← pow_succ', show (32 : ℕ) = 2 ^ 5 from rfl]
          exact Nat.pow_dvd_pow 2 (by omega)
        have h3 : 2 * g ∣ g := Nat.dvd_gcd h1 h2
        have := Nat.le_of_dvd hg0 h3
        omega
      · have ha5' : a = 5 := by omega
        rw [hg, ha5', hv, show (2 : ℕ) ^ 5 = 32 from rfl] at hu
        omega
    · exact ho
  obtain ⟨j, hj⟩ : ∃ j, i = a + 1 + j := ⟨i - a - 1, by omega⟩
  have hmg : ((3 * 2 ^ i : ℕ) : ℤ) = (g : ℤ) * (2 * (3 * 2 ^ j)) := by
    rw [hg, hj]; push_cast; ring
  have ht : t = (g : ℤ) * ((u : ℤ) * Z - 2 * (3 * 2 ^ j) * H) := by
    have hq' : (q : ℤ) = (g : ℤ) * u := by exact_mod_cast hu
    rw [hq', hmg] at hrel
    linear_combination -hrel
  have hs : Odd ((u : ℤ) * Z - 2 * (3 * 2 ^ j) * H) := by
    have h1 : Odd ((u : ℤ) * Z) := by
      have : Odd (u : ℤ) := by
        obtain ⟨k, hk⟩ := hu_odd
        exact ⟨k, by rw [hk]; push_cast; ring⟩
      exact this.mul hZ
    exact h1.sub_even ⟨3 * 2 ^ j * H, by ring⟩
  rw [ht, Int.natAbs_mul, Int.natAbs_natCast, Nat.mul_div_cancel_left _ hg0]
  exact Nat.odd_iff.mp (Int.natAbs_odd.mpr hs)

/-- C7 `pairs41` (TD §5, summary): a tested phase has a relation `qZ = mH + t`, `gcd(q, H) = 1`, with
`(q, |t|)` in the list of its row. For `d = 8` the phase must be the end phase (R2). From C5, the arithmetic of
`Adm41`, round 14's `refl_int41` (`q ≡ 2 (mod 4)`), R2 (`d = 8`, odd `q`), C6 and N1b. Round 12's `pairs` -/
theorem pairs41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab41 d := by
  obtain ⟨q, H, t, hq1, hq, ht, hco, hrel⟩ := odd_rel41 hT
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨h | h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  have hm := hT.hm
  have hi58 := hT.i58
  have hmZ : (m : ℤ) = 3 * 2 ^ i := by exact_mod_cast hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hmbig : 3 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 864691128455135232 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E41 m
  have hcop2 := c4_cop2 hT.oddZ i
  obtain ⟨j, hj⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
  have h4m : (4 : ℤ) ∣ (m : ℤ) := ⟨3 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
  have h3m : (3 : ℤ) ∣ (m : ℤ) := ⟨2 ^ i, by rw [hmZ]⟩
  -- `t = 0` would give `2^i | q·Z` with `Z` odd and `q ≤ 47`
  have ht0 : t ≠ 0 := by
    intro h0
    rw [h0, add_zero] at hrel
    have h1 : (2 : ℤ) ^ i ∣ (q : ℤ) * Z := by
      rw [hrel, hmZ]; exact Dvd.intro_left (3 * H) (by ring)
    have h2 : (2 : ℤ) ^ i ∣ (q : ℤ) := hcop2.dvd_of_dvd_mul_right h1
    have h3 := Int.le_of_dvd (by omega) h2
    have h4 : (2 : ℤ) ^ 58 ≤ 2 ^ i := by exact_mod_cast h2i
    have h5 : (q : ℤ) ≤ 47 := by exact_mod_cast hq
    linarith
  have h5 := seven41 hT hq1 hq ht0 ht hco hrel
  -- round 14's R1: `q ≡ 2 (mod 4)` is impossible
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
    have hp : |t| * (q : ℤ) ≤ 200 * 47 := mul_le_mul ht (by exact_mod_cast hq) (by positivity) (by norm_num)
    have hmZ' : (3 * 2 ^ 58 : ℤ) ≤ m := by exact_mod_cast hmbig
    have hsize : 71 * (d : ℤ) * |t| * q * (Dint14 d : ℤ) ^ 2 ≤ 10 * (m : ℤ) := by
      rcases hd with rfl | rfl | rfl
      · rw [show Dint14 1 = 12 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
      · rw [show Dint14 8 = 3 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
      · rw [show Dint14 3 = 2 from rfl]; push_cast; linarith only [hp, hmZ', abs_nonneg t]
    have hroom : m / (4 * d * Dint14 d) + 4 * q * Dint14 d + 6 ≤ E41 m := by
      rcases hd with rfl | rfl | rfl
      · rw [show Dint14 1 = 12 from rfl]; omega
      · rw [show Dint14 8 = 3 from rfl]; omega
      · rw [show Dint14 3 = 2 from rfl]; omega
    exact refl_int41 (by omega) hT.hm hd hT.hX hT.eta hT.lin hT.len hT.seg.cinj hqe hHo ht4 hrel hsize hroom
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
    exact refl_half41 hT.i58 hT.hm hX8 hT.len hcinj hqo hq hto ht hrel
  have hadm : Adm41 d q t.natAbs := by
    refine ⟨hq1, hq, ?_, ?_, ?_, ?_, ?_, ?_, hq4, hq8⟩
    · exact Int.natAbs_pos.2 ht0
    · have : ((t.natAbs : ℕ) : ℤ) = |t| := Int.natCast_natAbs t
      omega
    · have h1 := c7_gcd_rel hco hrel
      have h2 : Int.gcd (q : ℤ) (m : ℤ) = Nat.gcd q 96 := by
        show Nat.gcd q m = Nat.gcd q 96
        rw [hm]; exact c7_gcdm41 hq1 hq (by omega)
      show Int.gcd (q : ℤ) t = Nat.gcd q 96
      rw [h1, h2]
    · rw [hm] at hrel
      exact c7_two41 hi58 hq1 hq hT.oddZ hrel
    · intro hd3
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
    · intro hd3 hq3 h3t
      have h3Z : ¬ (3 : ℤ) ∣ Z := by
        rcases hT.row with ⟨-, h3⟩ | ⟨h, -⟩
        · exact h3
        · exact absurd h hd3
      have h3t' : (3 : ℤ) ∣ t := by
        have : ((3 : ℕ) : ℤ) ∣ t := Int.ofNat_dvd_left.mpr h3t
        exact_mod_cast this
      have h3qZ : (3 : ℤ) ∣ (q : ℤ) * Z := by
        rw [hrel]; exact dvd_add (dvd_mul_of_dvd_left h3m H) h3t'
      rcases Int.prime_three.dvd_or_dvd h3qZ with h | h
      · exact hq3 (by exact_mod_cast h)
      · exact h3Z h
  exact ⟨q, H, t, hrel, hco, tab_complete41 hd hadm h5⟩

end F12S.R15

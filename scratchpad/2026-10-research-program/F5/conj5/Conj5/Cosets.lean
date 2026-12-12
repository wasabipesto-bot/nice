import Conj5.Arith

/-!
# Cosets, the lift average, the orbit identity, the averaged law (BLUEPRINT-F5 §4.3, module `Cosets`;
PROOF Definition 2.3, Lemmas 2.4, 2.5, Definition 2.6)
-/

namespace Conj5

open Finset

/-- `𝔤 = gcd(3k′, d²/p)` -/
def gg (b k' : ℕ) : ℕ := Nat.gcd (3 * k') (dd b ^ 2 / (b - 1))

/-- the coset `𝒦_{k′}(δ) ⊆ ℤ/d²` (as representatives in `[0, d²)`) -/
def Kset (b k' δ : ℕ) : Finset ℕ :=
  (range (dd b ^ 2)).filter (fun ξ => ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1)))

/-- `ω_{k′}(δ)`: the law of the first digit `⌊bξ/d²⌋` on the coset -/
noncomputable def omg (b k' δ c : ℕ) : ℚ :=
  (((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card : ℚ) / (Kset b k' δ).card

/-- `u^{(k′)} = (p − 1)⁻¹ Σ_{δ=1}^{p−1} ω_{k′}(δ)` -/
noncomputable def uk (b k' c : ℕ) : ℚ := (∑ δ ∈ Icc 1 (b - 2), omg b k' δ c) / ((b : ℚ) - 2)

/-- Definition 2.6: the cube's ideal digit law `u = (2u⁽¹⁾ + u⁽²⁾)/3` -/
noncomputable def uu (b c : ℕ) : ℚ := (2 * uk b 1 c + uk b 2 c) / 3

/-! ### Auxiliary lemmas (leg COSETS)

Residue classes inside `[0, q M)`, sums over multiplier orbits, and the arithmetic of `𝔤`, `p`, `d`. -/

/-- `j ↦ (t + q j) mod q M` is injective on `[0, M)` -/
theorem resClass_injOn {q M t : ℕ} (hq : 0 < q) :
    Set.InjOn (fun j => (t + q * j) % (q * M)) (range M : Set ℕ) := by
  intro j hj j' hj' h
  simp only [coe_range, Set.mem_Iio] at hj hj'
  have h1 : t + q * j ≡ t + q * j' [MOD q * M] := h
  have h2 := Nat.ModEq.add_left_cancel' t h1
  have h3 : j ≡ j' [MOD M] := Nat.ModEq.mul_left_cancel' (Nat.pos_iff_ne_zero.mp hq) h2
  unfold Nat.ModEq at h3
  rwa [Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hj'] at h3

/-- the residue class of `t` modulo `q` in `[0, q M)` is the image of `j ↦ (t + q j) mod q M` on `[0, M)` -/
theorem image_resClass {q M t : ℕ} (hq : 0 < q) :
    (range M).image (fun j => (t + q * j) % (q * M)) = (range (q * M)).filter (fun η => η % q = t % q) := by
  have hmaps : ∀ j ∈ range M,
      (t + q * j) % (q * M) ∈ (range (q * M)).filter (fun η => η % q = t % q) := by
    intro j hj
    have hM : 0 < M := by simp only [mem_range] at hj; omega
    simp only [mem_filter, mem_range]
    refine ⟨Nat.mod_lt _ (Nat.mul_pos hq hM), ?_⟩
    rw [Nat.mod_mul_right_mod, Nat.add_mul_mod_self_left]
  have hcard : ((range (q * M)).filter (fun η => η % q = t % q)).card ≤ M := by
    have := Finset.card_le_card_of_injOn (fun η => η / q)
      (s := (range (q * M)).filter (fun η => η % q = t % q)) (t := range M) ?_ ?_
    · simpa using this
    · intro η hη
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hη
      simp only [coe_range, Set.mem_Iio]
      exact Nat.div_lt_of_lt_mul hη.1
    · intro η hη η' hη' h
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hη hη'
      simp only at h
      rw [← Nat.div_add_mod η q, ← Nat.div_add_mod η' q, h, hη.2, hη'.2]
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    rw [mem_image] at hx
    obtain ⟨j, hj, rfl⟩ := hx
    exact hmaps j hj
  · rw [card_image_of_injOn (resClass_injOn hq), card_range]
    exact hcard

theorem card_resClass {q M t : ℕ} (hq : 0 < q) :
    ((range (q * M)).filter (fun η => η % q = t % q)).card = M := by
  rw [← image_resClass hq, card_image_of_injOn (resClass_injOn hq), card_range]

theorem sum_resClass {R : Type*} [AddCommMonoid R] {q M t : ℕ} (hq : 0 < q) (G : ℕ → R) :
    ∑ η ∈ (range (q * M)).filter (fun η => η % q = t % q), G η
      = ∑ j ∈ range M, G ((t + q * j) % (q * M)) := by
  rw [← image_resClass hq, sum_image (resClass_injOn hq)]

/-- a unit multiplier permutes `[0, M)`; summing over `s` periods -/
theorem sum_range_mul_mod {R : Type*} [AddCommMonoid R] {m M : ℕ} (hM : 0 < M) (hcop : Nat.Coprime m M)
    (F : ℕ → R) (s : ℕ) :
    ∑ Δ ∈ range (s * M), F (m * Δ % M) = s • ∑ j ∈ range M, F j := by
  have hinj : Set.InjOn (fun Δ => m * Δ % M) (range M : Set ℕ) := by
    intro a ha a' ha' h
    simp only [coe_range, Set.mem_Iio] at ha ha'
    have h1 : m * a ≡ m * a' [MOD M] := h
    have h2 : a ≡ a' [MOD M] := Nat.ModEq.cancel_left_of_coprime (Nat.Coprime.symm hcop) h1
    unfold Nat.ModEq at h2
    rwa [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt ha'] at h2
  have himg : (range M).image (fun Δ => m * Δ % M) = range M := by
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      rw [mem_image] at hx
      obtain ⟨Δ, _, rfl⟩ := hx
      exact mem_range.mpr (Nat.mod_lt _ hM)
    · rw [card_image_of_injOn hinj]
  have base : ∑ Δ ∈ range M, F (m * Δ % M) = ∑ j ∈ range M, F j := by
    conv_rhs => rw [← himg]
    rw [sum_image hinj]
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Nat.succ_mul, sum_range_add, ih, succ_nsmul, ← base]
    congr 1
    apply sum_congr rfl
    intro x _
    rw [show m * (s * M + x) = m * x + (m * s) * M by ring, Nat.add_mul_mod_self_right]

/-- the orbit sum: `Δ ↦ (t + q m Δ) mod q M` over `s` periods covers the residue class `s` times -/
theorem sum_orbit_resClass {R : Type*} [AddCommMonoid R] {q M m t : ℕ} (hq : 0 < q) (hM : 0 < M)
    (hcop : Nat.Coprime m M) (s : ℕ) (G : ℕ → R) :
    ∑ Δ ∈ range (s * M), G ((t + q * (m * Δ)) % (q * M))
      = s • ∑ η ∈ (range (q * M)).filter (fun η => η % q = t % q), G η := by
  rw [sum_resClass hq, ← sum_range_mul_mod hM hcop (fun j => G ((t + q * j) % (q * M)))]
  apply sum_congr rfl
  intro Δ _
  congr 1
  conv_lhs => rw [← Nat.mod_add_div (m * Δ) M]
  rw [show t + q * (m * Δ % M + M * (m * Δ / M)) = t + q * (m * Δ % M) + (m * Δ / M) * (q * M) by ring,
    Nat.add_mul_mod_self_right]

/-- the two shapes of `d` -/
theorem dd_cases (b : ℕ) :
    (dd b = b - 1 ∧ (b - 1) % 2 = 1) ∨ (dd b = 2 * (b - 1) ∧ (b - 1) % 2 = 0) := by
  unfold dd
  split_ifs with h
  · exact Or.inl ⟨rfl, h⟩
  · exact Or.inr ⟨rfl, by omega⟩

/-- `d² = p · (d²/p)` and `p ∣ d²/p` -/
theorem ddsq_eq {b : ℕ} (hb : 2 ≤ b) :
    dd b ^ 2 = (b - 1) * (dd b ^ 2 / (b - 1)) ∧ (b - 1) ∣ dd b ^ 2 / (b - 1) := by
  have hp : 0 < b - 1 := by omega
  rcases dd_cases b with ⟨h1, _⟩ | ⟨h1, _⟩
  · rw [h1, sq, Nat.mul_div_cancel _ hp]
    exact ⟨rfl, dvd_rfl⟩
  · rw [h1, show (2 * (b - 1)) ^ 2 = (b - 1) * (4 * (b - 1)) by ring, Nat.mul_div_cancel_left _ hp]
    exact ⟨rfl, Dvd.intro_left 4 rfl⟩

theorem gg_dvd (b k' : ℕ) : gg b k' ∣ 3 * k' := Nat.gcd_dvd_left _ _

theorem gg_pos {b k' : ℕ} (hk : k' = 1 ∨ k' = 2) : 0 < gg b k' :=
  Nat.gcd_pos_of_pos_left _ (by rcases hk with rfl | rfl <;> norm_num)

theorem gg_mul_mm (b k' : ℕ) : gg b k' * (3 * k' / gg b k') = 3 * k' :=
  Nat.mul_div_cancel' (gg_dvd b k')

/-- `𝔤 p ∣ d²` -/
theorem gp_dvd {b k' : ℕ} (hb : 2 ≤ b) : gg b k' * (b - 1) ∣ dd b ^ 2 := by
  have hN := (ddsq_eq hb).1
  set N := dd b ^ 2 / (b - 1) with hNdef
  obtain ⟨e, he⟩ : gg b k' ∣ N := Nat.gcd_dvd_right _ _
  exact ⟨e, by rw [hN, he]; ring⟩

/-- the size `d²/(𝔤p)` of a coset -/
def csz (b k' : ℕ) : ℕ := dd b ^ 2 / (gg b k' * (b - 1))

theorem csz_mul {b k' : ℕ} (hb : 2 ≤ b) : gg b k' * (b - 1) * csz b k' = dd b ^ 2 :=
  Nat.mul_div_cancel' (gp_dvd hb)

/-- Lemma 2.4 (a): `3k′/𝔤` is prime to `p` -/
theorem coprime_mm {b k' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    Nat.Coprime (3 * k' / gg b k') (b - 1) := by
  apply Nat.coprime_of_dvd
  intro r hr hrm hrp
  have hg := gg_mul_mm b k'
  have hr3k : r ∣ 3 * k' := hrm.trans (Nat.div_dvd_of_dvd (gg_dvd b k'))
  have hr6 : r ∣ 6 := hr3k.trans (by rcases hk with rfl | rfl <;> norm_num)
  have hrN : r ∣ dd b ^ 2 / (b - 1) := hrp.trans (ddsq_eq (by omega)).2
  have hrg : r ∣ gg b k' := Nat.dvd_gcd hr3k hrN
  have hrr : r * r ∣ 3 * k' := hg ▸ Nat.mul_dvd_mul hrg hrm
  have hr6' : r ≤ 6 := Nat.le_of_dvd (by norm_num) hr6
  have hr2 := hr.two_le
  interval_cases r <;> rcases hk with rfl | rfl <;> norm_num at hrr

theorem csz_pos {b k' : ℕ} (hb : 2 ≤ b) (_hk : k' = 1 ∨ k' = 2) : 0 < csz b k' := by
  have h := csz_mul (k' := k') hb
  have hd : 0 < dd b := by rcases dd_cases b with ⟨h1, _⟩ | ⟨h1, _⟩ <;> rw [h1] <;> omega
  rcases Nat.eq_zero_or_pos (csz b k') with h0 | h0
  · rw [h0, mul_zero] at h
    have := pow_pos hd 2
    omega
  · exact h0

/-- `3 · csz ≥ p`, `csz ∣ 4p`, and `3k′/𝔤` is prime to `csz` -/
theorem csz_props {b k' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    b - 1 ≤ 3 * csz b k' ∧ csz b k' ∣ 4 * (b - 1) ∧ Nat.Coprime (3 * k' / gg b k') (csz b k') := by
  have h := csz_mul (k' := k') (by omega : 2 ≤ b)
  have hcop := coprime_mm hb hk
  have hp : 0 < b - 1 := by omega
  have hg6 : gg b k' ≤ 6 := Nat.le_of_dvd (by norm_num) ((gg_dvd b k').trans (by rcases hk with rfl | rfl <;> norm_num))
  have hgN : gg b k' ∣ dd b ^ 2 / (b - 1) := Nat.gcd_dvd_right _ _
  rcases dd_cases b with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · -- `d = p` odd: `csz · 𝔤 = p`
    have hN : dd b ^ 2 / (b - 1) = b - 1 := by rw [h1, sq, Nat.mul_div_cancel _ hp]
    rw [hN] at hgN
    have hcg : csz b k' * gg b k' = b - 1 := by
      rw [h1] at h
      have : (csz b k' * gg b k') * (b - 1) = (b - 1) * (b - 1) := by rw [sq] at h; rw [← h]; ring
      exact Nat.eq_of_mul_eq_mul_right hp this
    have hg3 : gg b k' ≤ 3 := by
      have hodd : ¬ 2 ∣ gg b k' := fun h2' => by
        have := h2'.trans hgN; omega
      have := gg_pos (b := b) hk
      have hg6' : gg b k' ∣ 6 := (gg_dvd b k').trans (by rcases hk with rfl | rfl <;> norm_num)
      generalize gg b k' = g at *
      interval_cases g <;> omega
    have hMp : csz b k' ∣ b - 1 := Dvd.intro _ hcg
    refine ⟨?_, hMp.trans (Dvd.intro_left 4 rfl), Nat.Coprime.coprime_dvd_right hMp hcop⟩
    calc b - 1 = csz b k' * gg b k' := hcg.symm
      _ ≤ csz b k' * 3 := Nat.mul_le_mul_left _ hg3
      _ = 3 * csz b k' := by ring
  · -- `d = 2p`, `p` even: `csz · 𝔤 = 4p`
    have hcg : csz b k' * gg b k' = 4 * (b - 1) := by
      rw [h1] at h
      have : (csz b k' * gg b k') * (b - 1) = (4 * (b - 1)) * (b - 1) := by
        rw [show 4 * (b - 1) * (b - 1) = (2 * (b - 1)) ^ 2 by ring, ← h]; ring
      exact Nat.eq_of_mul_eq_mul_right hp this
    have hM4 : csz b k' ∣ 4 * (b - 1) := Dvd.intro _ hcg
    refine ⟨?_, hM4, ?_⟩
    · have : 4 * (b - 1) ≤ csz b k' * 6 := hcg ▸ Nat.mul_le_mul_left _ hg6
      omega
    · apply Nat.Coprime.coprime_dvd_right hM4
      apply Nat.Coprime.mul_right _ hcop
      have hm2 : ¬ 2 ∣ 3 * k' / gg b k' := fun h2' => by
        have := Nat.Coprime.coprime_dvd_left h2' hcop
        have h2p : 2 ∣ b - 1 := by omega
        have := Nat.Coprime.eq_one_of_dvd this h2p
        omega
      have : Nat.Coprime (3 * k' / gg b k') 2 :=
        (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hm2))
      simpa using Nat.Coprime.pow_right 2 this

/-- `b` is prime to `d²` -/
theorem coprime_b_ddsq {b : ℕ} (hb : 2 ≤ b) : Nat.Coprime b (dd b ^ 2) := by
  apply Nat.Coprime.pow_right
  have h1 : Nat.Coprime b (b - 1) := by
    obtain ⟨q, rfl⟩ : ∃ q, b = q + 1 := ⟨b - 1, by omega⟩
    simp
  rcases dd_cases b with ⟨h, _⟩ | ⟨h, h2⟩
  · rw [h]; exact h1
  · rw [h]
    apply Nat.Coprime.mul_right _ h1
    exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega) |>.symm

/-- `𝔤 p ∣ 3k′δ ↔ p ∣ δ` -/
theorem gp_dvd_iff {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    gg b k' * (b - 1) ∣ 3 * k' * δ ↔ (b - 1) ∣ δ := by
  rw [← gg_mul_mm b k', mul_assoc, Nat.mul_dvd_mul_iff_left (gg_pos hk)]
  exact Nat.Coprime.dvd_mul_left (coprime_mm hb hk).symm

/-- `Kset` as a residue class in `[0, 𝔤p · csz)` -/
theorem Kset_eq {b k' δ : ℕ} (hb : 2 ≤ b) :
    Kset b k' δ = (range (gg b k' * (b - 1) * csz b k')).filter
      (fun ξ => ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1))) := by
  unfold Kset
  rw [csz_mul hb]

theorem Kset_card' {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    (Kset b k' δ).card = csz b k' := by
  rw [Kset_eq (by omega)]
  exact card_resClass (Nat.mul_pos (gg_pos hk) (by omega))

theorem mem_Kset {b k' δ ξ : ℕ} :
    ξ ∈ Kset b k' δ ↔ ξ < dd b ^ 2 ∧ ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1)) := by
  unfold Kset; simp

/-- Lemma 2.4 (a), (b) -/
theorem Kset_card {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    (Kset b k' δ).card * (gg b k' * (b - 1)) = dd b ^ 2 := by
  rw [Kset_card' hb hk, mul_comm]
  exact csz_mul (by omega)

theorem zero_mem_Kset {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    0 ∈ Kset b k' δ ↔ (b - 1) ∣ δ := by
  have hd : 0 < dd b ^ 2 := by
    have := csz_mul (k' := k') (by omega : 2 ≤ b)
    have := csz_pos (k' := k') (by omega : 2 ≤ b) hk
    have := gg_pos (b := b) hk
    rw [← csz_mul (k' := k') (by omega : 2 ≤ b)]
    apply Nat.mul_pos (Nat.mul_pos (gg_pos hk) (by omega)) (csz_pos (by omega) hk)
  rw [mem_Kset, ← gp_dvd_iff hb hk, Nat.zero_mod, Nat.dvd_iff_mod_eq_zero]
  constructor
  · rintro ⟨_, h⟩; exact h.symm
  · intro h; exact ⟨hd, h.symm⟩

theorem Kset_disjoint {b k' δ δ' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (h : δ % (b - 1) ≠ δ' % (b - 1)) :
    Disjoint (Kset b k' δ) (Kset b k' δ') := by
  rw [Finset.disjoint_left]
  intro ξ h1 h2
  rw [mem_Kset] at h1 h2
  have h3 : 3 * k' * δ ≡ 3 * k' * δ' [MOD gg b k' * (b - 1)] := h1.2.symm.trans h2.2
  rw [← gg_mul_mm b k', mul_assoc, mul_assoc] at h3
  have h4 := Nat.ModEq.mul_left_cancel' (Nat.pos_iff_ne_zero.mp (gg_pos hk)) h3
  exact h (Nat.ModEq.cancel_left_of_coprime (coprime_mm hb hk).symm h4)

/-- Lemma 2.4 (c): multiplication by `b` permutes the coset -/
theorem mul_b_mem_Kset {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hξ : ξ ∈ Kset b k' δ) :
    b * ξ % dd b ^ 2 ∈ Kset b k' δ := by
  rw [mem_Kset] at hξ ⊢
  have hd : 0 < dd b ^ 2 := by
    rcases Nat.eq_zero_or_pos (dd b ^ 2) with h | h
    · rw [h] at hξ; omega
    · exact h
  refine ⟨Nat.mod_lt _ hd, ?_⟩
  rw [Nat.mod_mod_of_dvd _ (gp_dvd (by omega)), ← hξ.2]
  -- `𝔤 ∣ ξ`, so `b ξ ≡ ξ (mod 𝔤 p)`
  have hgξ : gg b k' ∣ ξ := by
    have h1 : ξ % gg b k' = 3 * k' * δ % gg b k' := by
      rw [← Nat.mod_mod_of_dvd ξ (Dvd.intro _ rfl : gg b k' ∣ gg b k' * (b - 1)), hξ.2,
        Nat.mod_mod_of_dvd _ (Dvd.intro _ rfl : gg b k' ∣ gg b k' * (b - 1))]
    rw [Nat.dvd_iff_mod_eq_zero, h1, ← Nat.dvd_iff_mod_eq_zero]
    exact (gg_dvd b k').mul_right δ
  obtain ⟨e, he⟩ := hgξ
  rw [show b * ξ = ξ + e * (gg b k' * (b - 1)) by rw [he]; obtain ⟨q, rfl⟩ : ∃ q, b = q + 1 := ⟨b - 1, by omega⟩; simp; ring,
    Nat.add_mul_mod_self_right]

/-- iterating Lemma 2.4 (c) -/
theorem pow_mul_mem_Kset {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hξ : ξ ∈ Kset b k' δ) (r : ℕ) :
    b ^ r * ξ % dd b ^ 2 ∈ Kset b k' δ := by
  induction r with
  | zero =>
    rw [pow_zero, one_mul, Nat.mod_eq_of_lt (mem_Kset.mp hξ).1]; exact hξ
  | succ r ih =>
    have := mul_b_mem_Kset hb hk ih
    rwa [Nat.mul_mod_mod, ← mul_assoc, ← pow_succ'] at this

/-- `ξ ↦ b^r ξ mod d²` permutes the coset: sums are invariant -/
theorem sum_Kset_pow {R : Type*} [AddCommMonoid R] {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (r : ℕ)
    (F : ℕ → R) :
    ∑ ξ ∈ Kset b k' δ, F (b ^ r * ξ % dd b ^ 2) = ∑ ξ ∈ Kset b k' δ, F ξ := by
  have hinj : Set.InjOn (fun ξ => b ^ r * ξ % dd b ^ 2) (Kset b k' δ : Set ℕ) := by
    intro x hx x' hx' h
    simp only [mem_coe] at hx hx'
    have h1 : b ^ r * x ≡ b ^ r * x' [MOD dd b ^ 2] := h
    have h2 := Nat.ModEq.cancel_left_of_coprime
      (Nat.Coprime.pow_left r (coprime_b_ddsq (by omega : 2 ≤ b))).symm h1
    unfold Nat.ModEq at h2
    rwa [Nat.mod_eq_of_lt (mem_Kset.mp hx).1, Nat.mod_eq_of_lt (mem_Kset.mp hx').1] at h2
  have himg : (Kset b k' δ).image (fun ξ => b ^ r * ξ % dd b ^ 2) = Kset b k' δ := by
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      rw [mem_image] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      exact pow_mul_mem_Kset hb hk hy r
    · rw [card_image_of_injOn hinj]
  conv_rhs => rw [← himg]
  rw [sum_image hinj]

/-- off `p ∣ δ`, no element of the coset is `0` -/
theorem ne_zero_of_mem_Kset {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (hξ : ξ ∈ Kset b k' δ) : ξ ≠ 0 := by
  rintro rfl
  exact hδ ((zero_mem_Kset hb hk).mp hξ)

/-- `perVec` as a sum of indicators -/
theorem perVec_eq_sum (b D P f : ℕ) (neg : Bool) (c : ℕ) :
    perVec b D P f neg c = ∑ r ∈ range P, if gdig b D (b ^ r * f % D) neg = c then 1 else 0 := by
  unfold perVec; rw [card_filter]

/-- on a coset off `p ∣ δ` the digit does not depend on the sign -/
theorem sum_Kset_gdig0 {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (neg : Bool) (c : ℕ) :
    ∑ η ∈ Kset b k' δ, (if gdig b (dd b ^ 2) η neg = c then 1 else 0 : ℕ)
      = ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card := by
  rw [card_filter]
  apply sum_congr rfl
  intro η hη
  unfold gdig
  simp only [ne_zero_of_mem_Kset hb hk hδ hη, ↓reduceIte]

theorem sum_Kset_gdig {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ) (r : ℕ)
    (neg : Bool) (c : ℕ) :
    ∑ η ∈ Kset b k' δ, (if gdig b (dd b ^ 2) (b ^ r * η % dd b ^ 2) neg = c then 1 else 0 : ℕ)
      = ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card := by
  have := sum_Kset_pow (δ := δ) hb hk r (fun η => (if gdig b (dd b ^ 2) η neg = c then 1 else 0 : ℕ))
  rw [this, sum_Kset_gdig0 hb hk hδ]

/-- `b^r = (p + 1)^r ≡ 1 + r p (mod p²)` -/
theorem pow_succ_modEq_sq (p r : ℕ) : (p + 1) ^ r ≡ 1 + r * p [MOD p * p] := by
  induction r with
  | zero => simp [Nat.ModEq.refl]
  | succ r ih =>
    rw [pow_succ]
    calc (p + 1) ^ r * (p + 1) ≡ (1 + r * p) * (p + 1) [MOD p * p] := ih.mul_right _
      _ = 1 + (r + 1) * p + r * (p * p) := by ring
      _ ≡ 1 + (r + 1) * p [MOD p * p] := by unfold Nat.ModEq; rw [Nat.add_mul_mod_self_right]

theorem omg_eq {b k' δ c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    omg b k' δ c = (((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card : ℚ) / csz b k' := by
  unfold omg; rw [Kset_card' hb hk]

/-- Lemma 2.4 (d), (e) (the lift average, F5-D5): averaging over the lift difference `Δ ∈ [0, 4p)` gives the
coset law, for every starting point `ξ` of the coset -/
theorem lift_average {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hδ : ¬ (b - 1) ∣ δ)
    (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (∑ Δ ∈ range (4 * (b - 1)),
        (perVec b (dd b ^ 2) (PP b) ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) neg c : ℚ))
      = 4 * ((b : ℚ) - 1) * PP b * omg b k' δ c := by
  have hq : 0 < gg b k' * (b - 1) := Nat.mul_pos (gg_pos hk) (by omega)
  obtain ⟨_, ⟨s, hs⟩, h5⟩ := csz_props hb hk
  have hK : (range (gg b k' * (b - 1) * csz b k')).filter
      (fun η => η % (gg b k' * (b - 1)) = ξ % (gg b k' * (b - 1))) = Kset b k' δ := by
    rw [Kset_eq (by omega), (mem_Kset.mp hξ).2]
  have key : ∀ r, ∑ Δ ∈ range (4 * (b - 1)),
      (if gdig b (dd b ^ 2) (b ^ r * ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) % dd b ^ 2) neg = c
        then 1 else 0 : ℕ)
      = s * ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card := by
    intro r
    have := sum_orbit_resClass (R := ℕ) hq (csz_pos (by omega) hk) h5 s (t := ξ)
      (fun η => if gdig b (dd b ^ 2) (b ^ r * η % dd b ^ 2) neg = c then 1 else 0)
    rw [hK, csz_mul (by omega)] at this
    rw [smul_eq_mul] at this
    rw [← sum_Kset_gdig hb hk hδ r neg c, ← this, hs, mul_comm (csz b k') s]
    apply sum_congr rfl
    intro Δ _
    have hm := gg_mul_mm b k'
    rw [show gg b k' * (b - 1) * (3 * k' / gg b k' * Δ) = (gg b k' * (3 * k' / gg b k')) * (b - 1) * Δ by ring,
      hm]
  have hnat : ∑ Δ ∈ range (4 * (b - 1)),
      perVec b (dd b ^ 2) (PP b) ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) neg c
      = PP b * (s * ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card) := by
    simp only [perVec_eq_sum]
    rw [sum_comm, sum_congr rfl (fun r _ => key r), sum_const, card_range, smul_eq_mul]
  rw [omg_eq hb hk]
  have hcast : (∑ Δ ∈ range (4 * (b - 1)),
      (perVec b (dd b ^ 2) (PP b) ((ξ + 3 * k' * (b - 1) * Δ) % dd b ^ 2) neg c : ℚ))
      = (PP b : ℚ) * (s * ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card) := by
    exact_mod_cast hnat
  rw [hcast]
  have hs' : 4 * ((b : ℚ) - 1) = (csz b k' : ℚ) * s := by
    have : ((4 * (b - 1) : ℕ) : ℚ) = ((csz b k' * s : ℕ) : ℚ) := by rw [hs]
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)] at this
    exact this
  have hM : (csz b k' : ℚ) ≠ 0 := by exact_mod_cast (csz_pos (by omega) hk).ne'
  rw [hs']
  field_simp

/-- Lemma 2.4 (f) (orbit identity), `p ≥ 5` prime -/
theorem orbit_identity {b k' δ ξ : ℕ} (hb : 7 ≤ b) (hp : (b - 1).Prime) (hk : k' = 1 ∨ k' = 2)
    (hδ : ¬ (b - 1) ∣ δ) (hξ : ξ ∈ Kset b k' δ) (neg : Bool) (c : ℕ) :
    (perVec b (dd b ^ 2) (PP b) ξ neg c : ℚ) = PP b * omg b k' δ c := by
  have hp1 : (b - 1) % 2 = 1 := Nat.odd_iff.mp (hp.odd_of_ne_two (by omega))
  have hdd : dd b = b - 1 := by simp only [dd, hp1, ↓reduceIte]
  have hpos : 0 < b - 1 := by omega
  have hg1 : gg b k' = 1 := by
    unfold gg
    rw [hdd, sq, Nat.mul_div_cancel _ hpos]
    apply Nat.Coprime.gcd_eq_one
    apply Nat.Coprime.symm
    rw [Nat.Prime.coprime_iff_not_dvd hp]
    intro h
    have := Nat.le_of_dvd (by rcases hk with rfl | rfl <;> norm_num) h
    rcases hk with rfl | rfl <;> omega
  have hcsz : csz b k' = b - 1 := by
    have := csz_mul (k' := k') (by omega : 2 ≤ b)
    rw [hg1, hdd, one_mul, sq] at this
    exact Nat.eq_of_mul_eq_mul_left hpos this
  have hξ2 := (mem_Kset.mp hξ).2
  rw [hg1, one_mul] at hξ2
  have hcop : Nat.Coprime ξ (b - 1) := by
    apply Nat.Coprime.symm
    rw [Nat.Prime.coprime_iff_not_dvd hp]
    intro h
    have h' : (b - 1) ∣ 3 * k' * δ := by
      rw [Nat.dvd_iff_mod_eq_zero, ← hξ2, ← Nat.dvd_iff_mod_eq_zero]; exact h
    rcases (Nat.Prime.dvd_mul hp).mp h' with h3 | h3
    · rcases (Nat.Prime.dvd_mul hp).mp h3 with h4 | h4
      · have := Nat.le_of_dvd (by norm_num) h4; omega
      · have := Nat.le_of_dvd (by rcases hk with rfl | rfl <;> norm_num) h4
        rcases hk with rfl | rfl <;> omega
    · exact hδ h3
  have hK : (range ((b - 1) * (b - 1))).filter (fun η => η % (b - 1) = ξ % (b - 1)) = Kset b k' δ := by
    rw [Kset_eq (by omega), hg1, one_mul, hcsz, hξ2]
  -- the orbit `r ↦ b^r ξ mod p²` is `r ↦ (ξ + p (ξ r)) mod p²`
  have horb : ∀ r, b ^ r * ξ % dd b ^ 2 = (ξ + (b - 1) * (ξ * r)) % ((b - 1) * (b - 1)) := by
    intro r
    rw [hdd, sq]
    have h1 := (pow_succ_modEq_sq (b - 1) r).mul_right ξ
    rw [show b - 1 + 1 = b by omega] at h1
    rw [h1]
    congr 1
    ring
  have hnat : perVec b (dd b ^ 2) (PP b) ξ neg c
      = (b - 1) * (b - 1) * ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card := by
    rw [perVec_eq_sum, show PP b = (b - 1) * (b - 1) * (b - 1) by rw [PP, hdd]; ring]
    simp only [horb]
    have := sum_orbit_resClass (R := ℕ) hpos hpos hcop ((b - 1) * (b - 1)) (t := ξ)
      (fun η => if gdig b (dd b ^ 2) η neg = c then 1 else 0)
    rw [hK, sum_Kset_gdig0 hb hk hδ, smul_eq_mul] at this
    rw [← this]
  rw [hnat, omg_eq hb hk, hcsz, PP, hdd]
  have hp' : ((b - 1 : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hpos.ne'
  push_cast
  field_simp

/-! ### The averaged law (Lemma 2.5): counting on `{𝔤 ξ′ : p ∤ ξ′}` -/

/-- the union of the cosets `δ = 1, …, p − 1` with first digit `c` -/
def WW (b k' c : ℕ) : Finset ℕ :=
  (range (dd b ^ 2)).filter
    (fun ξ => gg b k' ∣ ξ ∧ ¬ gg b k' * (b - 1) ∣ ξ ∧ b * ξ / dd b ^ 2 = c)

theorem gg_dvd_of_mod {b k' δ ξ : ℕ}
    (h : ξ % (gg b k' * (b - 1)) = 3 * k' * δ % (gg b k' * (b - 1))) : gg b k' ∣ ξ := by
  have h1 : ξ % gg b k' = 3 * k' * δ % gg b k' := by
    rw [← Nat.mod_mod_of_dvd ξ (Dvd.intro _ rfl : gg b k' ∣ gg b k' * (b - 1)), h,
      Nat.mod_mod_of_dvd _ (Dvd.intro _ rfl : gg b k' ∣ gg b k' * (b - 1))]
  rw [Nat.dvd_iff_mod_eq_zero, h1, ← Nat.dvd_iff_mod_eq_zero]
  exact (gg_dvd b k').mul_right δ

/-- Lemma 2.5, first step: the cosets `δ = 1, …, p − 1` partition `{ξ < d² : 𝔤 ∣ ξ, 𝔤p ∤ ξ}` -/
theorem sum_card_Kset_filter {b k' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (c : ℕ) :
    ∑ δ ∈ Icc 1 (b - 2), ((Kset b k' δ).filter (fun ξ => b * ξ / dd b ^ 2 = c)).card
      = (WW b k' c).card := by
  rw [← card_biUnion]
  · congr 1
    ext ξ
    simp only [mem_biUnion, mem_filter, mem_Icc, mem_Kset, WW, mem_range]
    constructor
    · rintro ⟨δ, ⟨h1, h2⟩, ⟨hξD, hξm⟩, hc⟩
      refine ⟨hξD, gg_dvd_of_mod hξm, ?_, hc⟩
      intro hdv
      rw [Nat.dvd_iff_mod_eq_zero.mp hdv, eq_comm, ← Nat.dvd_iff_mod_eq_zero, gp_dvd_iff hb hk] at hξm
      have := Nat.le_of_dvd (by omega) hξm
      omega
    · rintro ⟨hξD, ⟨e, rfl⟩, hn, hc⟩
      have hp1 : 1 < b - 1 := by omega
      have hcop := coprime_mm hb hk
      have hne : ¬ (b - 1) ∣ e := fun h => hn (Nat.mul_dvd_mul_left _ h)
      obtain ⟨m', _, hmm'⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop hp1
      have hmm1 : 3 * k' / gg b k' * m' ≡ 1 [MOD b - 1] := by
        unfold Nat.ModEq; rw [hmm', Nat.mod_eq_of_lt hp1]
      -- `δ := e m′ mod p` solves `(3k′/𝔤) δ ≡ e (mod p)`
      have hδ : 3 * k' / gg b k' * (e * m' % (b - 1)) ≡ e [MOD b - 1] := by
        calc 3 * k' / gg b k' * (e * m' % (b - 1)) ≡ 3 * k' / gg b k' * (e * m') [MOD b - 1] :=
              (Nat.mod_modEq _ _).mul_left _
          _ = e * (3 * k' / gg b k' * m') := by ring
          _ ≡ e * 1 [MOD b - 1] := hmm1.mul_left _
          _ = e := mul_one e
      refine ⟨e * m' % (b - 1), ⟨?_, ?_⟩, ⟨hξD, ?_⟩, hc⟩
      · by_contra h0
        have h0' : e * m' % (b - 1) = 0 := by omega
        rw [h0', mul_zero] at hδ
        exact hne (Nat.modEq_zero_iff_dvd.mp hδ.symm)
      · have := Nat.mod_lt (e * m') (by omega : 0 < b - 1); omega
      · have h := (Nat.ModEq.mul_left' (gg b k') hδ).symm
        unfold Nat.ModEq at h
        rw [h, ← mul_assoc, gg_mul_mm]
  · intro δ hδ δ' hδ' hne
    simp only [coe_Icc, Set.mem_Icc] at hδ hδ'
    apply Finset.disjoint_filter_filter
    apply Kset_disjoint hb hk
    rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)]
    exact hne

/-- the number of multiples of `a` with first digit `c`, against `d²/(ab)` -/
theorem card_mult_digit {a b D E c : ℕ} (ha : 0 < a) (hb : 0 < b) (hD : 0 < D) (hDE : D = a * E) (hc : c < b) :
    D < b * a * (((range D).filter (fun ξ => a ∣ ξ ∧ b * ξ / D = c)).card + 1) ∧
      b * a * ((range D).filter (fun ξ => a ∣ ξ ∧ b * ξ / D = c)).card < D + b * a := by
  set n := b * a with hn
  have hn0 : 0 < n := Nat.mul_pos hb ha
  set L := (c * D + n - 1) / n with hL
  set R := ((c + 1) * D + n - 1) / n with hR
  -- the multiples `a t`, `t < E`, with `c D ≤ n t < (c + 1) D` form `[L, R)`
  have hcard : ((range D).filter (fun ξ => a ∣ ξ ∧ b * ξ / D = c)).card = (Ico L R).card := by
    apply Finset.card_nbij' (fun ξ => ξ / a) (fun t => a * t)
    · intro ξ hξ
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hξ
      obtain ⟨hξD, ⟨t, rfl⟩, hc'⟩ := hξ
      simp only [coe_Ico, Set.mem_Ico]
      rw [Nat.mul_div_cancel_left _ ha]
      have h1 : c * D ≤ n * t := by
        rw [← Nat.le_div_iff_mul_le hD, show n * t = b * (a * t) by rw [hn]; ring]; omega
      have h2 : n * t < (c + 1) * D := by
        rw [← Nat.div_lt_iff_lt_mul hD, show n * t = b * (a * t) by rw [hn]; ring]; omega
      constructor
      · rw [hL, Nat.div_le_iff_le_mul_add_pred hn0]; omega
      · by_contra hle
        replace hle := not_lt.mp hle
        rw [hR, Nat.div_le_iff_le_mul_add_pred hn0] at hle
        omega
    · intro t ht
      simp only [coe_Ico, Set.mem_Ico] at ht
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq]
      have h1 : c * D ≤ n * t := by
        have := ht.1
        rw [hL, Nat.div_le_iff_le_mul_add_pred hn0] at this; omega
      have h2 : n * t < (c + 1) * D := by
        by_contra hle
        replace hle := not_lt.mp hle
        have : R ≤ t := by rw [hR, Nat.div_le_iff_le_mul_add_pred hn0]; omega
        omega
      have hbt : b * (a * t) = n * t := by rw [hn]; ring
      refine ⟨?_, Dvd.intro t rfl, ?_⟩
      · -- `n t < (c + 1) D ≤ b D = n E`
        have h3 : (c + 1) * D ≤ b * D := Nat.mul_le_mul_right _ hc
        have h4 : n * t < n * E := by
          calc n * t < (c + 1) * D := h2
            _ ≤ b * D := h3
            _ = n * E := by rw [hn, hDE]; ring
        have := Nat.lt_of_mul_lt_mul_left h4
        rw [hDE]
        calc a * t < a * E := Nat.mul_lt_mul_of_pos_left this ha
          _ = a * E := rfl
      · rw [hbt]
        apply le_antisymm
        · rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul hD]; exact h2
        · rw [Nat.le_div_iff_mul_le hD]; exact h1
    · intro ξ hξ
      simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hξ
      exact Nat.mul_div_cancel' hξ.2.1
    · intro t _
      simp only
      exact Nat.mul_div_cancel_left _ ha
  rw [hcard, Nat.card_Ico]
  -- `n L ∈ [c D, c D + n)`, `n R ∈ [(c+1) D, (c+1) D + n)`
  have hLb := Nat.div_add_mod (c * D + n - 1) n
  have hRb := Nat.div_add_mod ((c + 1) * D + n - 1) n
  have hLm := Nat.mod_lt (c * D + n - 1) hn0
  have hRm := Nat.mod_lt ((c + 1) * D + n - 1) hn0
  rw [← hL] at hLb
  rw [← hR] at hRb
  have hc1 : (c + 1) * D = c * D + D := by ring
  have hLR : L ≤ R := Nat.div_le_div_right (by rw [hc1]; omega)
  have hmul : n * (R - L) = n * R - n * L := Nat.mul_sub n R L
  rw [hmul]
  have hnLR : n * L ≤ n * R := Nat.mul_le_mul_left n hLR
  constructor
  · rw [mul_add, hmul, mul_one]; omega
  · omega

/-- Lemma 2.5: `u⁽ᵏ′⁾_c` as a count -/
theorem uk_eq {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    uk b k' c = ((WW b k' c).card : ℚ) / (csz b k' * ((b : ℚ) - 2)) := by
  unfold uk
  simp only [omg_eq hb hk]
  rw [← Finset.sum_div, div_div]
  congr 1
  exact_mod_cast sum_card_Kset_filter hb hk c

/-- `#W_c = #{𝔤 ∣ ξ} − #{𝔤p ∣ ξ}` (with the digit `c`) -/
theorem card_WW {b k' c : ℕ} :
    (WW b k' c).card + ((range (dd b ^ 2)).filter
        (fun ξ => gg b k' * (b - 1) ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).card
      = ((range (dd b ^ 2)).filter (fun ξ => gg b k' ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).card := by
  have h := card_filter_add_card_filter_not
    (s := (range (dd b ^ 2)).filter (fun ξ => gg b k' ∣ ξ ∧ b * ξ / dd b ^ 2 = c))
    (fun ξ => gg b k' * (b - 1) ∣ ξ)
  have hA : ((range (dd b ^ 2)).filter (fun ξ => gg b k' ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).filter
      (fun ξ => gg b k' * (b - 1) ∣ ξ)
      = (range (dd b ^ 2)).filter (fun ξ => gg b k' * (b - 1) ∣ ξ ∧ b * ξ / dd b ^ 2 = c) := by
    rw [filter_filter]
    apply filter_congr
    intro ξ _
    constructor
    · rintro ⟨⟨_, h2⟩, h3⟩; exact ⟨h3, h2⟩
    · rintro ⟨h3, h2⟩; exact ⟨⟨(Dvd.intro _ rfl).trans h3, h2⟩, h3⟩
  have hB : ((range (dd b ^ 2)).filter (fun ξ => gg b k' ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).filter
      (fun ξ => ¬ gg b k' * (b - 1) ∣ ξ) = WW b k' c := by
    unfold WW
    rw [filter_filter]
    apply filter_congr
    intro ξ _
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h3, h2⟩
    · rintro ⟨h1, h3, h2⟩; exact ⟨⟨h1, h2⟩, h3⟩
  rw [← h, hA, hB, add_comm]

/-- reflection `ξ ↦ d² − ξ` maps the digit `c` to `b − 1 − c` -/
theorem mem_WW_reflect {b k' c ξ : ℕ} (hb : 7 ≤ b) (hξ : ξ ∈ WW b k' c) : dd b ^ 2 - ξ ∈ WW b k' (b - 1 - c) := by
  unfold WW at hξ ⊢
  simp only [mem_filter, mem_range] at hξ ⊢
  obtain ⟨hξD, hg, hgp, hc⟩ := hξ
  have hξ0 : ξ ≠ 0 := by rintro rfl; exact hgp (dvd_zero _)
  have hgD : gg b k' ∣ dd b ^ 2 := (Dvd.intro _ rfl).trans (gp_dvd (k' := k') (by omega))
  have hgpD : gg b k' * (b - 1) ∣ dd b ^ 2 := gp_dvd (by omega)
  refine ⟨by omega, Nat.dvd_sub hgD hg, ?_, ?_⟩
  · intro h
    apply hgp
    have := Nat.dvd_sub hgpD h
    rwa [Nat.sub_sub_self hξD.le] at this
  · set D := dd b ^ 2 with hDdef
    have hD : 0 < D := by omega
    have hr0 : b * ξ % D ≠ 0 := by
      intro h0
      have h1 : D ∣ ξ * b := by rw [mul_comm]; exact Nat.dvd_of_mod_eq_zero h0
      have h2 := Nat.Coprime.dvd_of_dvd_mul_right (coprime_b_ddsq (by omega : 2 ≤ b)).symm h1
      have := Nat.le_of_dvd (Nat.pos_of_ne_zero hξ0) h2
      omega
    have hcb : c < b := by
      rw [← hc]; apply Nat.div_lt_of_lt_mul; nlinarith
    have hdm := Nat.div_add_mod (b * ξ) D
    rw [hc] at hdm
    have hrD := Nat.mod_lt (b * ξ) hD
    obtain ⟨e, he⟩ : ∃ e, b = c + 1 + e := ⟨b - 1 - c, by omega⟩
    have he' : b - 1 - c = e := by omega
    rw [he']
    have hbD : b * D = c * D + D + e * D := by rw [he]; ring
    have hsub : b * (D - ξ) = b * D - b * ξ := Nat.mul_sub b D ξ
    apply Nat.div_eq_of_lt_le
    · rw [hsub]
      have : b * ξ ≤ b * D := Nat.mul_le_mul_left b hξD.le
      rw [mul_comm D c] at hdm
      omega
    · rw [hsub]
      have : b * ξ ≤ b * D := Nat.mul_le_mul_left b hξD.le
      rw [mul_comm D c] at hdm
      rw [add_mul, one_mul]
      omega

theorem card_WW_symm {b k' c : ℕ} (hb : 7 ≤ b) (hc : c < b) :
    (WW b k' c).card = (WW b k' (b - 1 - c)).card := by
  apply Finset.card_nbij' (fun ξ => dd b ^ 2 - ξ) (fun ξ => dd b ^ 2 - ξ)
  · intro ξ hξ; exact mem_WW_reflect hb hξ
  · intro ξ hξ
    have := mem_WW_reflect hb hξ
    rwa [show b - 1 - (b - 1 - c) = c by omega] at this
  · intro ξ hξ
    have : ξ < dd b ^ 2 := by unfold WW at hξ; simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hξ; exact hξ.1
    simp only; omega
  · intro ξ hξ
    have : ξ < dd b ^ 2 := by unfold WW at hξ; simp only [coe_filter, mem_range, Set.mem_ofPred_eq] at hξ; exact hξ.1
    simp only; omega

theorem omg_nonneg (b k' δ c : ℕ) : 0 ≤ omg b k' δ c := by
  unfold omg; positivity

theorem sum_omg {b k' δ : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    ∑ c ∈ range b, omg b k' δ c = 1 := by
  simp only [omg_eq hb hk]
  rw [← Finset.sum_div]
  have hM : (csz b k' : ℚ) ≠ 0 := by exact_mod_cast (csz_pos (by omega) hk).ne'
  rw [div_eq_one_iff_eq hM, ← Kset_card' (δ := δ) hb hk]
  norm_cast
  rw [card_eq_sum_card_fiberwise (f := fun ξ => b * ξ / dd b ^ 2) (t := range b)]
  intro ξ hξ
  simp only [mem_coe, mem_range] at hξ ⊢
  have := (mem_Kset.mp hξ).1
  apply Nat.div_lt_of_lt_mul
  nlinarith

/-- Lemma 2.5: `|u⁽ᵏ′⁾_c − 1/b| ≤ 6/(p(p−1))` -/
theorem uk_close {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    |uk b k' c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := by
  rw [uk_eq hb hk]
  obtain ⟨h3, _, _⟩ := csz_props hb hk
  have hD : dd b ^ 2 = gg b k' * (b - 1) * csz b k' := (csz_mul (by omega)).symm
  have hgpos := gg_pos (b := b) hk
  have hMpos := csz_pos (k' := k') (by omega : 2 ≤ b) hk
  have hDpos : 0 < dd b ^ 2 := by
    rw [hD]; exact Nat.mul_pos (Nat.mul_pos hgpos (by omega)) hMpos
  obtain ⟨hA1, hA1'⟩ := card_mult_digit (a := gg b k') (E := (b - 1) * csz b k') hgpos (by omega : 0 < b)
    hDpos (by rw [hD]; ring) hc
  obtain ⟨hA2, hA2'⟩ := card_mult_digit (a := gg b k' * (b - 1)) (E := csz b k')
    (Nat.mul_pos hgpos (by omega)) (by omega : 0 < b) hDpos hD hc
  have hW := card_WW (b := b) (k' := k') (c := c)
  set W := (WW b k' c).card
  set A1 := ((range (dd b ^ 2)).filter (fun ξ => gg b k' ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).card
  set A2 := ((range (dd b ^ 2)).filter
    (fun ξ => gg b k' * (b - 1) ∣ ξ ∧ b * ξ / dd b ^ 2 = c)).card
  set M := csz b k'
  set g := gg b k'
  -- cancel `𝔤` (and `𝔤p`)
  have e1 : (b - 1) * M < b * (A1 + 1) := Nat.lt_of_mul_lt_mul_left (a := g) (by
    calc g * ((b - 1) * M) = dd b ^ 2 := by rw [hD]; ring
      _ < b * g * (A1 + 1) := hA1
      _ = g * (b * (A1 + 1)) := by ring)
  have e2 : b * A1 < (b - 1) * M + b := Nat.lt_of_mul_lt_mul_left (a := g) (by
    calc g * (b * A1) = b * g * A1 := by ring
      _ < dd b ^ 2 + b * g := hA1'
      _ = g * ((b - 1) * M + b) := by rw [hD]; ring)
  have e3 : M < b * (A2 + 1) := Nat.lt_of_mul_lt_mul_left (a := g * (b - 1)) (by
    calc g * (b - 1) * M = dd b ^ 2 := hD.symm
      _ < b * (g * (b - 1)) * (A2 + 1) := hA2
      _ = g * (b - 1) * (b * (A2 + 1)) := by ring)
  have e4 : b * A2 < M + b := Nat.lt_of_mul_lt_mul_left (a := g * (b - 1)) (by
    calc g * (b - 1) * (b * A2) = b * (g * (b - 1)) * A2 := by ring
      _ < dd b ^ 2 + b * (g * (b - 1)) := hA2'
      _ = g * (b - 1) * (M + b) := by rw [hD]; ring)
  have hb1 : ((b - 1 : ℕ) : ℚ) = (b : ℚ) - 1 := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  have q1 := (Nat.cast_lt (α := ℚ)).mpr e1
  have q2 := (Nat.cast_lt (α := ℚ)).mpr e2
  have q3 := (Nat.cast_lt (α := ℚ)).mpr e3
  have q4 := (Nat.cast_lt (α := ℚ)).mpr e4
  have qW : (W : ℚ) + A2 = A1 := by exact_mod_cast hW
  have q5 : ((b - 1 : ℕ) : ℚ) ≤ 3 * M := by exact_mod_cast h3
  push_cast at q1 q2 q3 q4 q5
  rw [hb1] at q1 q2 q5
  have hbq : (0 : ℚ) < b := by exact_mod_cast (by omega : 0 < b)
  have hb2 : (0 : ℚ) < (b : ℚ) - 2 := by
    have : (7 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  have hMq : (0 : ℚ) < M := by exact_mod_cast hMpos
  have hW' : (b : ℚ) * W + b * A2 = b * A1 := by rw [← qW]; ring
  have key : |(b : ℚ) * W - ((b : ℚ) - 2) * M| ≤ 2 * b := by
    rw [abs_le]; constructor <;> nlinarith
  have hrw : (W : ℚ) / (M * ((b : ℚ) - 2)) - 1 / b
      = ((b : ℚ) * W - ((b : ℚ) - 2) * M) / (b * M * ((b : ℚ) - 2)) := by
    field_simp
  have hden : (0 : ℚ) < b * M * ((b : ℚ) - 2) := mul_pos (mul_pos hbq hMq) hb2
  rw [hrw, abs_div, abs_of_pos hden, div_le_div_iff₀ hden (mul_pos (by linarith) hb2)]
  have h6 := mul_le_mul_of_nonneg_left q5 (le_of_lt (mul_pos (mul_pos two_pos hbq) hb2))
  calc |(b : ℚ) * W - ((b : ℚ) - 2) * M| * (((b : ℚ) - 1) * ((b : ℚ) - 2))
      ≤ 2 * b * (((b : ℚ) - 1) * ((b : ℚ) - 2)) :=
        mul_le_mul_of_nonneg_right key (le_of_lt (mul_pos (by linarith) hb2))
    _ ≤ 6 * (b * M * ((b : ℚ) - 2)) := by nlinarith

/-- Lemma 2.5: symmetry `u_c = u_{p−c}` -/
theorem uk_symm {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) (hc : c < b) :
    uk b k' c = uk b k' (b - 1 - c) := by
  rw [uk_eq hb hk, uk_eq hb hk, card_WW_symm hb hc]

theorem uu_close {b c : ℕ} (hb : 7 ≤ b) (hc : c < b) :
    |uu b c - 1 / b| ≤ 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) := by
  have h1 := uk_close hb (Or.inl rfl) hc
  have h2 := uk_close hb (Or.inr rfl) hc
  unfold uu
  rw [abs_le] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

theorem uu_symm {b : ℕ} (hb : 7 ≤ b) : uu b 0 = uu b (b - 1) := by
  have h1 := uk_symm (k' := 1) hb (Or.inl rfl) (show 0 < b by omega)
  have h2 := uk_symm (k' := 2) hb (Or.inr rfl) (show 0 < b by omega)
  simp only [Nat.sub_zero] at h1 h2
  unfold uu
  rw [h1, h2]

theorem sum_uk {b k' : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) : ∑ c ∈ range b, uk b k' c = 1 := by
  unfold uk
  rw [← Finset.sum_div, Finset.sum_comm]
  simp only [sum_omg hb hk, sum_const, Nat.card_Icc, nsmul_eq_mul, mul_one]
  have : ((b - 2 + 1 - 1 : ℕ) : ℚ) = (b : ℚ) - 2 := by
    rw [show b - 2 + 1 - 1 = b - 2 by omega]
    push_cast [Nat.cast_sub (by omega : 2 ≤ b)]
    ring
  rw [this]
  apply div_self
  have : (7 : ℚ) ≤ b := by exact_mod_cast hb
  linarith

theorem sum_uu {b : ℕ} (hb : 7 ≤ b) : ∑ c ∈ range b, uu b c = 1 := by
  unfold uu
  rw [← Finset.sum_div, sum_add_distrib, ← mul_sum, sum_uk hb (Or.inl rfl), sum_uk hb (Or.inr rfl)]
  norm_num

end Conj5

import WeylTop.Vinogradov

/-!
# Lemma V′ (BLUEPRINT-T §1.3; stage S2, milestone W1)

A sharper Vinogradov-type lemma: no factor `q` in the conclusion, and `ηH ≥ 2` instead of
`H ≥ 64/η²`. `coprime_approx` (Dirichlet in lowest terms) is also used by `WeylLow.Quadratic`.
The count is by `m_h := q·n_h − h·z` (BLUEPRINT-T §1.3): `good_class_card` (one class of `m_h`),
`good_card_le_pos` (`ν > 0`), `good_card_le` (any `ν ≠ 0`, by `β ↦ −β`).
-/

open Finset WeylTop

namespace WeylLow

/-- Dirichlet's theorem with the fraction in lowest terms (BLUEPRINT-T §3.3, `coprime_approx`;
the hypothesis `1 ≤ N` is that of `WeylTop.dirichlet`). -/
theorem coprime_approx (β : ℝ) (N : ℕ) (hN : 1 ≤ N) :
    ∃ (q : ℕ) (z : ℤ), 1 ≤ q ∧ q ≤ N ∧ Int.gcd z q = 1 ∧
      |(q : ℝ) * β - z| ≤ 1 / ((N : ℝ) + 1) := by
  obtain ⟨Q, hQ1, hQN, hQd⟩ := dirichlet β N hN
  set z₀ : ℤ := round ((Q : ℝ) * β) with hz₀
  set g : ℕ := Int.gcd z₀ (Q : ℤ) with hg
  have hQ0 : (Q : ℤ) ≠ 0 := by exact_mod_cast (show Q ≠ 0 by omega)
  have hgpos : 0 < g := Int.gcd_pos_of_ne_zero_right _ hQ0
  have hgQ : g ∣ Q := by
    have := Int.gcd_dvd_right z₀ (Q : ℤ)
    rw [← hg] at this
    exact_mod_cast this
  have hgz : (g : ℤ) ∣ z₀ := Int.gcd_dvd_left z₀ (Q : ℤ)
  refine ⟨Q / g, z₀ / g, ?_, (Nat.div_le_self _ _).trans hQN, ?_, ?_⟩
  · exact (Nat.one_le_div_iff hgpos).2 (Nat.le_of_dvd (by omega) hgQ)
  · have h := Int.gcd_ediv_gcd_ediv_gcd_of_ne_zero_right (n := z₀) hQ0
    rw [← hg] at h
    have hc : ((Q / g : ℕ) : ℤ) = (Q : ℤ) / (g : ℤ) := by push_cast [Nat.cast_div hgQ]; rfl
    rw [hc]; exact h
  · have hgR : (0 : ℝ) < g := by exact_mod_cast hgpos
    have hq : ((Q / g : ℕ) : ℝ) = (Q : ℝ) / g := Nat.cast_div hgQ (ne_of_gt hgR)
    have hz : (((z₀ / g : ℤ)) : ℝ) = (z₀ : ℝ) / g := by
      rw [Int.cast_div hgz (by exact_mod_cast (ne_of_gt hgpos))]; rfl
    rw [hq, hz]
    have : (Q : ℝ) / g * β - z₀ / g = ((Q : ℝ) * β - z₀) / g := by field_simp
    rw [this, abs_div, abs_of_pos hgR]
    have hg1 : (1 : ℝ) ≤ g := by exact_mod_cast hgpos
    calc |(Q : ℝ) * β - z₀| / g ≤ |(Q : ℝ) * β - z₀| := div_le_self (abs_nonneg _) hg1
      _ = distInt (Q * β) := rfl
      _ ≤ 1 / ((N : ℝ) + 1) := hQd

private theorem distInt_neg' (x : ℝ) : distInt (-x) = distInt x := by
  apply le_antisymm
  · have := distInt_le (-x) (-round x)
    calc distInt (-x) ≤ |-x - ((-round x : ℤ) : ℝ)| := this
      _ = distInt x := by unfold distInt; push_cast; rw [← abs_neg]; ring_nf
  · have := distInt_le x (-round (-x))
    calc distInt x ≤ |x - ((-round (-x) : ℤ) : ℝ)| := this
      _ = distInt (-x) := by unfold distInt; push_cast; rw [← abs_neg]; ring_nf

/-- The class identity: for `qβ = z + ν` and `m_h := q·round(hβ) − h·z`,
`|hν − m_h| = q‖hβ‖`. -/
theorem m_near (β ν : ℝ) (q h : ℕ) (z : ℤ) (hqν : (q : ℝ) * β = z + ν) :
    |(h : ℝ) * ν - (((q : ℤ) * round ((h : ℝ) * β) - h * z : ℤ) : ℝ)| = q * distInt (h * β) := by
  unfold distInt
  have : (h : ℝ) * ν - (((q : ℤ) * round ((h : ℝ) * β) - h * z : ℤ) : ℝ) =
      q * ((h : ℝ) * β - round ((h : ℝ) * β)) := by
    push_cast; linear_combination (-(h : ℝ)) * hqν
  rw [this, abs_mul, Nat.abs_cast]

/-- One class of `m_h` (BLUEPRINT-T §3.3, `good_class_card`): for coprime `(z, q)`, `ν ≠ 0`, the
good `h` with a given value `w` of `m_h` number at most `2ε/|ν| + 1` (they are congruent mod `q`
and lie in an interval of length `2qε/|ν|`). -/
theorem good_class_card (β ν ε : ℝ) (q : ℕ) (z w : ℤ) (hq : 1 ≤ q) (hcop : Int.gcd z q = 1)
    (hqν : (q : ℝ) * β = z + ν) (hν : ν ≠ 0) (hε0 : 0 ≤ ε) (S : Finset ℕ)
    (hS : ∀ h ∈ S, distInt (h * β) ≤ ε ∧ (q : ℤ) * round ((h : ℝ) * β) - h * z = w) :
    (S.card : ℝ) ≤ 2 * ε / |ν| + 1 := by
  classical
  have hνpos : 0 < |ν| := abs_pos.2 hν
  rcases S.eq_empty_or_nonempty with hSe | ⟨h₀, hh₀⟩
  · rw [hSe, card_empty, Nat.cast_zero]; positivity
  set r := h₀ % q with hr
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  -- every element of `S` is `≡ h₀ (mod q)`
  have hmod : ∀ h ∈ S, h % q = r := by
    intro h hh
    obtain ⟨-, hw⟩ := hS h hh
    obtain ⟨-, hw₀⟩ := hS h₀ hh₀
    have hd : (q : ℤ) ∣ ((h : ℤ) - h₀) * z := by
      refine ⟨round ((h : ℝ) * β) - round ((h₀ : ℝ) * β), ?_⟩
      linear_combination hw₀ - hw
    have hcop' : Int.gcd (q : ℤ) z = 1 := by rw [Int.gcd_comm]; exact hcop
    have hd' := Int.dvd_of_dvd_mul_left_of_gcd_one hd hcop'
    have := (Nat.modEq_iff_dvd (n := q) (a := h₀) (b := h)).2 hd'
    exact this.symm
  have hinj : Set.InjOn (fun h : ℕ => h / q) S := by
    intro a ha b hb hab
    simp only at hab
    have e1 := Nat.mod_add_div a q
    have e2 := Nat.mod_add_div b q
    rw [hmod a ha] at e1; rw [hmod b hb] at e2
    rw [← e1, ← e2, hab]
  rw [← card_image_of_injOn hinj]
  apply le_trans (card_nat_le _ (((w : ℝ) / ν - r) / q) (ε / |ν|) (by positivity) ?_)
  · rw [mul_div_assoc]
  intro u hu
  obtain ⟨h, hh, rfl⟩ := mem_image.1 hu
  obtain ⟨hgood, hw⟩ := hS h hh
  have hnear := m_near β ν q h z hqν
  rw [hw] at hnear
  have hdec : (h : ℝ) = r + q * ((h / q : ℕ) : ℝ) := by
    have := Nat.mod_add_div h q
    rw [hmod h hh] at this
    exact_mod_cast this.symm
  have hid : ((h / q : ℕ) : ℝ) - ((w : ℝ) / ν - r) / q = ((h : ℝ) * ν - w) / (q * ν) := by
    rw [hdec]; field_simp; ring
  rw [hid, abs_div, abs_mul, Nat.abs_cast, hnear, div_le_div_iff₀ (by positivity) hνpos]
  have := mul_le_mul_of_nonneg_left hgood hqR.le
  nlinarith [mul_le_mul_of_nonneg_right this hνpos.le]

/-- The zero class: good `h ∈ [1, H]` with `m_h = 0` are multiples `qj` of `q` with `jν ≤ ε`: at
most `ε/ν` of them (`ν > 0`). -/
theorem good_zero_card (β ν ε : ℝ) (q H : ℕ) (z : ℤ) (hq : 1 ≤ q) (hcop : Int.gcd z q = 1)
    (hqν : (q : ℝ) * β = z + ν) (hν : 0 < ν) (hε0 : 0 ≤ ε) :
    ((((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).filter
        (fun h : ℕ => (q : ℤ) * round ((h : ℝ) * β) - h * z = 0)).card : ℝ) ≤ ε / ν := by
  classical
  set S := ((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).filter
        (fun h : ℕ => (q : ℤ) * round ((h : ℝ) * β) - h * z = 0) with hSdef
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hdvd : ∀ h ∈ S, q ∣ h := by
    intro h hh
    simp only [hSdef, mem_filter] at hh
    have hd : (q : ℤ) ∣ (h : ℤ) * z := ⟨round ((h : ℝ) * β), by linear_combination -hh.2⟩
    have hcop' : Int.gcd (q : ℤ) z = 1 := by rw [Int.gcd_comm]; exact hcop
    exact_mod_cast Int.dvd_of_dvd_mul_left_of_gcd_one hd hcop'
  have hinj : Set.InjOn (fun h : ℕ => h / q) S := by
    intro a ha b hb hab
    simp only at hab
    rw [← Nat.div_mul_cancel (hdvd a ha), ← Nat.div_mul_cancel (hdvd b hb), hab]
  have hsub : S.image (fun h : ℕ => h / q) ⊆ Icc 1 ⌊ε / ν⌋₊ := by
    intro j hj
    obtain ⟨h, hh, rfl⟩ := mem_image.1 hj
    have hhq := Nat.div_mul_cancel (hdvd h hh)
    have hnear := m_near β ν q h z hqν
    simp only [hSdef, mem_filter, mem_Icc] at hh
    obtain ⟨⟨⟨h1, -⟩, hgood⟩, h0⟩ := hh
    rw [h0] at hnear
    rw [mem_Icc]
    constructor
    · rcases Nat.eq_zero_or_pos (h / q) with h' | h'
      · rw [h', zero_mul] at hhq; omega
      · exact h'
    · apply Nat.le_floor
      rw [le_div_iff₀ hν]
      have hc : (h : ℝ) = ((h / q : ℕ) : ℝ) * q := by exact_mod_cast hhq.symm
      have hp : 0 ≤ (h : ℝ) * ν := by positivity
      push_cast at hnear
      rw [sub_zero, abs_of_nonneg hp] at hnear
      have := mul_le_mul_of_nonneg_left hgood hqR.le
      have h2 : ((h / q : ℕ) : ℝ) * ν * q ≤ ε * q := by
        have h3 : (h : ℝ) * ν ≤ q * ε := hnear ▸ this
        rw [hc] at h3; linarith
      exact le_of_mul_le_mul_right h2 hqR
  calc (S.card : ℝ) = ((S.image (fun h : ℕ => h / q)).card : ℝ) := by
        rw [card_image_of_injOn hinj]
    _ ≤ ((Icc 1 ⌊ε / ν⌋₊).card : ℝ) := by exact_mod_cast card_le_card hsub
    _ = (⌊ε / ν⌋₊ : ℝ) := by rw [Nat.card_Icc]; simp
    _ ≤ ε / ν := Nat.floor_le (div_nonneg hε0 hν.le)

/-- The count of Lemma V′ for `ν > 0` (BLUEPRINT-T §1.3, `good_card_le`): at most
`2ε/ν + 2εH + Hν + 1/2` integers `h ∈ [1, H]` have `‖hβ‖ ≤ ε` (the class `m_h = 0` has `≤ ε/ν`
elements; the values `m_h ≥ 1` are `≤ Hν + 1/2` in number, each class `≤ 2ε/ν + 1`). -/
theorem good_card_le_pos (β ν ε : ℝ) (q H : ℕ) (z : ℤ) (hq : 1 ≤ q) (hcop : Int.gcd z q = 1)
    (hqν : (q : ℝ) * β = z + ν) (hν : 0 < ν) (hε0 : 0 ≤ ε) (hqε : q * ε ≤ 1 / 2) :
    (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ) ≤
      2 * ε / ν + 2 * ε * H + H * ν + 1 / 2 := by
  classical
  set G := (Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε) with hG
  set m : ℕ → ℤ := fun h => (q : ℤ) * round ((h : ℝ) * β) - h * z with hm
  set G' := G.filter (fun h => ¬ m h = 0) with hG'
  have hsplit := Finset.card_filter_add_card_filter_not (s := G) (fun h => m h = 0)
  have h0 : ((G.filter (fun h => m h = 0)).card : ℝ) ≤ ε / ν :=
    good_zero_card β ν ε q H z hq hcop hqν hν hε0
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  -- the values of `m` on `G'`
  have hK : G'.image m ⊆ Icc 1 ⌊(H : ℝ) * ν + 1 / 2⌋ := by
    intro w hw
    obtain ⟨h, hh, rfl⟩ := mem_image.1 hw
    simp only [hG', hG, mem_filter, mem_Icc] at hh
    obtain ⟨⟨⟨h1, hH⟩, hgood⟩, hne⟩ := hh
    have hnear := m_near β ν q h z hqν
    have hle : |(h : ℝ) * ν - (m h : ℝ)| ≤ 1 / 2 := by
      rw [hnear]; exact (mul_le_mul_of_nonneg_left hgood hqR.le).trans hqε
    rw [abs_le] at hle
    have hhR : (h : ℝ) ≤ H := by exact_mod_cast hH
    have hpos : 0 ≤ (h : ℝ) * ν := by positivity
    rw [mem_Icc]
    constructor
    · have : (-1 : ℝ) < (m h : ℝ) := by linarith
      have : (-1 : ℤ) < m h := by exact_mod_cast this
      omega
    · apply Int.le_floor.2
      nlinarith
  have hKcard : ((G'.image m).card : ℝ) ≤ H * ν + 1 / 2 := by
    have h1 := card_le_card hK
    rw [Int.card_Icc] at h1
    have h2 : (((G'.image m).card : ℤ) : ℝ) ≤
        (((⌊(H : ℝ) * ν + 1 / 2⌋ + 1 - 1).toNat : ℤ) : ℝ) := by exact_mod_cast h1
    rw [Int.toNat_eq_max] at h2
    push_cast at h2
    have h3 := Int.floor_le ((H : ℝ) * ν + 1 / 2)
    have h4 : (0 : ℝ) ≤ H * ν + 1 / 2 := by positivity
    exact h2.trans (max_le (by linarith) h4)
  have hfib : ∀ w ∈ G'.image m, ((G'.filter (fun h => m h = w)).card : ℝ) ≤ 2 * ε / ν + 1 := by
    intro w _
    have := good_class_card β ν ε q z w hq hcop hqν (ne_of_gt hν) hε0 (G'.filter (fun h => m h = w))
      (by
        intro h hh
        simp only [hG', hG, mem_filter] at hh
        exact ⟨hh.1.1.2, hh.2⟩)
    rwa [abs_of_pos hν] at this
  have h1 : (G'.card : ℝ) ≤ (H * ν + 1 / 2) * (2 * ε / ν + 1) := by
    rw [Finset.card_eq_sum_card_image m G']
    push_cast
    calc ∑ w ∈ G'.image m, ((G'.filter (fun h => m h = w)).card : ℝ)
        ≤ ∑ w ∈ G'.image m, (2 * ε / ν + 1) := Finset.sum_le_sum hfib
      _ = (G'.image m).card * (2 * ε / ν + 1) := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right hKcard (by positivity)
  have hexp : (H * ν + 1 / 2) * (2 * ε / ν + 1) = ε / ν + 2 * ε * H + H * ν + 1 / 2 := by
    field_simp; ring
  have hc : (G.card : ℝ) = ((G.filter (fun h => m h = 0)).card : ℝ) + (G'.card : ℝ) := by
    rw [← hsplit]; push_cast; rfl
  rw [hc]
  have : 2 * ε / ν = ε / ν + ε / ν := by ring
  linarith

/-- The count of Lemma V′ for any `ν ≠ 0` (BLUEPRINT-T §3.3, `good_card_le`): the case `ν < 0`
is the case `ν > 0` for `−β` (`‖h(−β)‖ = ‖hβ‖`). -/
theorem good_card_le (β ν ε : ℝ) (q H : ℕ) (z : ℤ) (hq : 1 ≤ q) (hcop : Int.gcd z q = 1)
    (hqν : (q : ℝ) * β = z + ν) (hν : ν ≠ 0) (hε0 : 0 ≤ ε) (hqε : q * ε ≤ 1 / 2) :
    (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ) ≤
      2 * ε / |ν| + 2 * ε * H + H * |ν| + 1 / 2 := by
  rcases lt_or_gt_of_ne hν with hneg | hpos
  · have hcop' : Int.gcd (-z) q = 1 := by
      rw [Int.gcd_comm, Int.gcd_neg, Int.gcd_comm]; exact hcop
    have hqν' : (q : ℝ) * (-β) = ((-z : ℤ) : ℝ) + -ν := by push_cast; linarith
    have h := good_card_le_pos (-β) (-ν) ε q H (-z) hq hcop' hqν' (by linarith) hε0 hqε
    have hfeq : (Icc 1 H).filter (fun h : ℕ => distInt (h * (-β)) ≤ ε) =
        (Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε) := by
      apply Finset.filter_congr
      intro h _
      rw [mul_neg, distInt_neg']
    rw [hfeq] at h
    rwa [abs_of_neg hneg]
  · rw [abs_of_pos hpos]
    exact good_card_le_pos β ν ε q H z hq hcop hqν hpos hε0 hqε

/-- Lemma V′ (BLUEPRINT-T §1.3): no `q` in the conclusion, `ηH ≥ 2` instead of `H ≥ 64/η²`. -/
theorem vinogradov2 (β : ℝ) (H : ℕ) (η ε : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hε0 : 0 ≤ ε)
    (hε : ε ≤ η / 16) (hH : 2 ≤ η * H)
    (hgood : η * H ≤ (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ)) :
    ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ 8 / η ∧ distInt (q * β) ≤ 4 * ε / (η * H) := by
  set Q₁ := ⌊8 / η⌋₊ with hQ₁
  have h8 : (8 : ℝ) ≤ 8 / η := by rw [le_div_iff₀ hη]; linarith
  have hQ₁1 : 1 ≤ Q₁ := Nat.le_floor (by push_cast; linarith)
  obtain ⟨q, z, hq1, hqQ, hcop, hqd⟩ := coprime_approx β Q₁ hQ₁1
  have hqle : (q : ℝ) ≤ 8 / η := (Nat.cast_le.2 hqQ).trans (Nat.floor_le (by positivity))
  refine ⟨q, hq1, hqle, ?_⟩
  set ν := (q : ℝ) * β - z with hν
  have hlt : 8 / η < Q₁ + 1 := Nat.lt_floor_add_one _
  have hν8 : |ν| ≤ η / 8 := by
    have h' := (div_lt_iff₀ hη).1 hlt
    calc |ν| ≤ 1 / ((Q₁ : ℝ) + 1) := hqd
      _ ≤ η / 8 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith
  have hHpos : 0 < η * H := by linarith
  apply (distInt_le _ z).trans
  rw [← hν]
  by_cases hν0 : ν = 0
  · rw [hν0, abs_zero]; positivity
  have hνpos : 0 < |ν| := abs_pos.2 hν0
  have hqε : (q : ℝ) * ε ≤ 1 / 2 := by
    calc (q : ℝ) * ε ≤ 8 / η * (η / 16) := mul_le_mul hqle hε hε0 (by positivity)
      _ = 1 / 2 := by field_simp; norm_num
  have hcount := good_card_le β ν ε q H z hq1 hcop (by rw [hν]; ring) hν0 hε0 hqε
  have hH0 : (0 : ℝ) ≤ H := Nat.cast_nonneg H
  have hb1 : 2 * ε * H ≤ η * H / 8 := by nlinarith
  have hb2 : (H : ℝ) * |ν| ≤ η * H / 8 := by nlinarith
  have hkey : η * H / 2 ≤ 2 * ε / |ν| := by linarith
  rw [le_div_iff₀ hνpos] at hkey
  rw [le_div_iff₀ hHpos]
  linarith

end WeylLow

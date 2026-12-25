import R6Check69SoundN4a

/-!
# Round 6, leg 10, N4 half (builder C): soundness, part b — a certificate gives every class, and N4

`certQ_sound`: from a checked certificate of a prime power `q` (prime `p = minFac q`), every class
`{D ∈ boxDirs I₀ | q ∣ D.1 + D.2·v}` (`v < q` prime to `q`) has at most one member, or its slope sum is the sum over
one emitted run (for `v` or for the mirror class `q − v`). `classes_sound'`: N4, with the prime-power facts as
explicit hypotheses. Nothing here depends on `M`. No `sorry`.
-/

namespace F12S.R6.C69

open F12S.R6 Finset

/-! ## Prime powers -/

theorem pp_prime {q : ℕ} (hq : IsPrimePow q) : (Nat.minFac q).Prime ∧ ∃ k, 0 < k ∧ (Nat.minFac q) ^ k = q := by
  obtain ⟨r, k, hr, hk, hrk⟩ := (isPrimePow_nat_iff q).mp hq
  have h1 : q ≠ 1 := by rw [← hrk]; exact (Nat.one_lt_pow hk.ne' hr.one_lt).ne'
  have hmf := Nat.minFac_prime h1
  have : Nat.minFac q = r := by
    have hd : Nat.minFac q ∣ r ^ k := hrk ▸ Nat.minFac_dvd q
    exact (Nat.prime_dvd_prime_iff_eq hmf hr).mp (hmf.dvd_of_dvd_pow hd)
  rw [this]; exact ⟨hr, k, hk, hrk⟩

theorem coprime_of_not_dvd {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) :
    IsCoprime n (q : ℤ) := by
  obtain ⟨hpr, k, hk, hpk⟩ := pp_prime hq
  rw [← hp] at hpr hpk
  have h1 : IsCoprime (p : ℤ) n :=
    (Nat.prime_iff_prime_int.mp hpr).irreducible.coprime_iff_not_dvd.mpr hn
  rw [← hpk]; push_cast
  exact h1.symm.pow_right

/-! ## Classes -/

/-- the classed box directions -/
def classedF (p : ℕ) : Finset (ℕ × ℤ) := (boxDirs I₀).filter (fun D => ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs)

/-- the list behind `nClassed` -/
def classedL (p : ℕ) (l : List (ℕ × ℕ)) : List (ℕ × ℤ) :=
  (l.filter (fun e => decide (¬ p ∣ e.1 ∧ ¬ p ∣ e.2))).flatMap (fun e => [(e.1, (e.2 : ℤ)), (e.1, -(e.2 : ℤ))])

theorem nClassedAux_eq (p : ℕ) (l : List (ℕ × ℕ)) : nClassedAux p l = (classedL p l).length := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    simp only [nClassedAux, classedL, List.filter_cons] at ih ⊢
    have key : (!Nat.beq (Nat.mod e.1 p) 0 && !Nat.beq (Nat.mod e.2 p) 0) = decide (¬ p ∣ e.1 ∧ ¬ p ∣ e.2) := by
      simp only [Nat.dvd_iff_mod_eq_zero, nmod]
      cases h1 : Nat.beq (e.1 % p) 0 <;> cases h2 : Nat.beq (e.2 % p) 0 <;>
        simp_all [Nat.beq_eq_true_eq, ← Bool.not_eq_true, Nat.beq_eq]
    rw [key]
    by_cases hc : (¬ p ∣ e.1 ∧ ¬ p ∣ e.2)
    · simp only [hc, decide_true, cond_true, if_true, List.flatMap_cons, List.length_append, ih]
      simp; omega
    · simp only [hc, decide_false, cond_false]
      simp only [Bool.false_eq_true, if_false]
      exact ih

theorem classedF_sub (p : ℕ) : classedF p ⊆ (classedL p (primAll 32)).toFinset := by
  intro D hD
  unfold classedF at hD
  rw [Finset.mem_filter, mem_boxDirs] at hD
  obtain ⟨⟨hprim, hn0⟩, h1, h2⟩ := hD
  rw [List.mem_toFinset]
  unfold classedL
  rw [List.mem_flatMap]
  refine ⟨(D.1, D.2.natAbs), List.mem_filter.mpr ⟨hprim, by simp [h1, h2]⟩, ?_⟩
  obtain ⟨L, n⟩ := D
  rcases Int.natAbs_eq n with h | h <;> simp only at h ⊢ <;> rw [h] <;> simp

theorem card_classedF_le (p : ℕ) : (classedF p).card ≤ nClassed p := by
  unfold nClassed; rw [nClassedAux_eq]
  exact (Finset.card_le_card (classedF_sub p)).trans (List.toFinset_card_le _)

/-- a direction in a class of a unit `v` is classed -/
theorem classed_of_mem {q p v : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) (hv : Nat.Coprime v q)
    {D : ℕ × ℤ} (hD : D ∈ boxDirs I₀) (hdv : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) :
    ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs := by
  obtain ⟨hpr, k, hk, hpk⟩ := pp_prime hq
  rw [← hp] at hpr hpk
  have hpq : (p : ℤ) ∣ (q : ℤ) := by rw [← hpk]; push_cast; exact dvd_pow_self _ hk.ne'
  have hpd := hpq.trans hdv
  rw [mem_boxDirs, mem_primAll 32 le_rfl] at hD
  obtain ⟨⟨-, -, -, -, hg⟩, -⟩ := hD
  have hpr' := Nat.prime_iff_prime_int.mp hpr
  constructor
  · intro h1
    have h2 : (p : ℤ) ∣ D.2 * v := by
      have : (p : ℤ) ∣ (D.1 : ℤ) := by exact_mod_cast h1
      have := dvd_sub hpd this; simpa using this
    rcases hpr'.dvd_or_dvd h2 with h3 | h3
    · have h3' : p ∣ D.2.natAbs := Int.natAbs_dvd_natAbs.mpr h3 |>.trans (by simp)
      have := Nat.dvd_gcd h1 h3'; rw [hg] at this; exact hpr.one_lt.ne' (Nat.dvd_one.mp this)
    · have h3' : p ∣ v := by exact_mod_cast h3
      have := Nat.dvd_gcd h3' (show p ∣ q by rw [← hpk]; exact dvd_pow_self _ hk.ne')
      rw [hv] at this; exact hpr.one_lt.ne' (Nat.dvd_one.mp this)
  · intro h1
    have h1' : (p : ℤ) ∣ D.2 := Int.natCast_dvd.mpr h1
    have h2 : (p : ℤ) ∣ (D.1 : ℤ) := by
      have := dvd_sub hpd (dvd_mul_of_dvd_left h1' (v : ℤ)); simpa using this
    have h2' : p ∣ D.1 := by exact_mod_cast h2
    have := Nat.dvd_gcd h2' h1; rw [hg] at this; exact hpr.one_lt.ne' (Nat.dvd_one.mp this)

/-- the class of a classed direction is unique -/
theorem class_unique {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {D : ℕ × ℤ}
    (hn : ¬ p ∣ D.2.natAbs) {v v' : ℕ} (hv : v < q) (hv' : v' < q)
    (h1 : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) (h2 : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v') : v = v' := by
  have hn' : ¬ (p : ℤ) ∣ D.2 := fun h => hn (Int.natAbs_dvd_natAbs.mpr h |>.trans (by simp))
  have hc := coprime_of_not_dvd hq hp hn'
  have h3 : (q : ℤ) ∣ D.2 * ((v : ℤ) - v') := by
    have := dvd_sub h1 h2; rw [show (D.1 : ℤ) + D.2 * v - (D.1 + D.2 * v') = D.2 * ((v : ℤ) - v') by ring] at this
    exact this
  have h4 : (q : ℤ) ∣ (v : ℤ) - v' := hc.symm.dvd_of_dvd_mul_left h3
  obtain ⟨t, ht⟩ := h4
  have : t = 0 := by
    rcases lt_trichotomy t 0 with h | h | h
    · nlinarith
    · exact h
    · nlinarith
  rw [this, mul_zero] at ht; omega

/-- the core: from a checked certificate, a class with two or more members is a listed class -/
theorem certQ_core {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {cl : List (ℕ × List ℕ)} {clsq : List ℕ}
    (h : certQ q p cl clsq = true) {v : ℕ} (hv : v < q) (hcop : Nat.Coprime v q)
    (h2 : 2 ≤ ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card) :
    ∃ c ∈ cl, c.1 = v ∧ (c.2.map dirOfM).Nodup ∧
      (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) = (c.2.map dirOfM).toFinset := by
  obtain ⟨hcl, hord, hlen, -⟩ := certQ_spec h
  -- members of a class
  have hmem : ∀ c ∈ cl, ∀ m ∈ c.2, memOK q p c.1 m = true := fun c hc m hm =>
    ((memsOK_spec (hcl c hc).2).1 m hm).1
  have hcnd : ∀ c ∈ cl, (c.2.map dirOfM).Nodup := by
    intro c hc
    refine List.Nodup.map_on (fun m hm m' hm' hmm => ?_) ((memsOK_spec (hcl c hc).2).2.nodup)
    exact dirOfM_inj (memOK_spec (hmem c hc m hm)).2.2.2.2.2.2.2.2.2
      (memOK_spec (hmem c hc m' hm')).2.2.2.2.2.2.2.2.2 hmm
  set Mem := cl.flatMap (fun c => c.2.map dirOfM) with hMem
  have hinMem : ∀ D ∈ Mem, ∃ c ∈ cl, D ∈ c.2.map dirOfM := fun D hD => List.mem_flatMap.mp hD
  have hdirs : ∀ c ∈ cl, ∀ D ∈ c.2.map dirOfM, D ∈ boxDirs I₀ ∧ (q : ℤ) ∣ (D.1 : ℤ) + D.2 * c.1 ∧
      ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs := by
    intro c hc D hD
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hD
    obtain ⟨a, b, c', d, -⟩ := memOK_spec (hmem c hc m hm)
    exact ⟨a, d, b, c'⟩
  have hfst : ∀ c ∈ cl, ∀ c' ∈ cl, c.1 = c'.1 → c = c' :=
    fun c hc c' hc' he => List.inj_on_of_nodup_map hord.nodup hc hc' he
  have hMnd : Mem.Nodup := by
    rw [hMem, List.nodup_flatMap]
    refine ⟨hcnd, ?_⟩
    have hp' : cl.Pairwise (fun a b => a.1 < b.1) := List.pairwise_map.mp hord
    refine hp'.imp_of_mem (fun {a b} ha hb hab => ?_)
    intro D hDa hDb
    obtain ⟨-, d1, -, n1⟩ := hdirs a ha D hDa
    obtain ⟨-, d2, -, -⟩ := hdirs b hb D hDb
    have := class_unique hq hp n1 (hcl a ha).1 (hcl b hb).1 d1 d2
    omega
  -- every classed direction is a member
  have hcover : classedF p ⊆ Mem.toFinset := by
    have hsub : Mem.toFinset ⊆ classedF p := by
      intro D hD
      rw [List.mem_toFinset] at hD
      obtain ⟨c, hc, hDc⟩ := hinMem D hD
      obtain ⟨a, -, b, c'⟩ := hdirs c hc D hDc
      exact Finset.mem_filter.mpr ⟨a, b, c'⟩
    have hcard : (classedF p).card ≤ Mem.toFinset.card := by
      rw [List.toFinset_card_of_nodup hMnd, hMem, List.length_flatMap]
      have : (cl.map fun c => (c.2.map dirOfM).length).sum = (cl.flatMap Prod.snd).length := by
        rw [List.length_flatMap]; simp
      rw [this, hlen]; exact card_classedF_le p
    rw [Finset.eq_of_subset_of_card_le hsub hcard]
  -- the class of v
  set S := (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) with hS
  have hSc : ∀ D ∈ S, ∃ c ∈ cl, c.1 = v ∧ D ∈ c.2.map dirOfM := by
    intro D hD
    rw [hS, Finset.mem_filter] at hD
    have hcl' := classed_of_mem hq hp hcop hD.1 hD.2
    have hDM : D ∈ Mem := by
      have := hcover (Finset.mem_filter.mpr ⟨hD.1, hcl'⟩); simpa using this
    obtain ⟨c, hc, hDc⟩ := hinMem D hDM
    obtain ⟨-, d1, -, -⟩ := hdirs c hc D hDc
    exact ⟨c, hc, class_unique hq hp hcl'.2 (hcl c hc).1 hv d1 hD.2, hDc⟩
  obtain ⟨D0, hD0⟩ : S.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨c, hc, hcv, -⟩ := hSc D0 hD0
  refine ⟨c, hc, hcv, hcnd c hc, ?_⟩
  ext D
  constructor
  · intro hD
    obtain ⟨c', hc', hcv', hDc'⟩ := hSc D hD
    rw [hfst c hc c' hc' (by rw [hcv, hcv'])]
    exact List.mem_toFinset.mpr hDc'
  · intro hD
    rw [List.mem_toFinset] at hD
    obtain ⟨a, d, -, -⟩ := hdirs c hc D hD
    rw [hS, Finset.mem_filter]; rw [hcv] at d; exact ⟨a, d⟩

theorem sum_idxs (c : List ℕ) (hnd : (c.map dirOfM).Nodup) (f : ℕ → ℚ) :
    ∑ D ∈ (c.map dirOfM).toFinset, f (pidxD D) = ((idxs c).map f).sum := by
  rw [List.sum_toFinset _ hnd, List.map_map, idxs_eq, List.map_map]
  congr 1; apply List.map_congr_left; intro m _; simp [pidxD_dirOfM]

/-- `certQ` gives, for every unit `v`, a class of at most one member or an emitted run with the same slope sum -/
theorem certQ_sound {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {cl : List (ℕ × List ℕ)} {clsq : List ℕ}
    (h : certQ q p cl clsq = true) (v : ℕ) (hv : v < q) (hcop : Nat.Coprime v q) :
    ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card ≤ 1 ∨
      ∃ c ∈ cl, 2 ≤ c.2.length ∧ (q < 3 ∨ 2 * c.1 ≤ q) ∧
        ∀ f : ℕ → ℚ, ∑ D ∈ (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), f (pidxD D) =
          ((idxs c.2).map f).sum := by
  by_cases h1 : ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card ≤ 1
  · exact Or.inl h1
  right
  have h2 : 2 ≤ ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card := by omega
  by_cases hm : q < 3 ∨ 2 * v ≤ q
  · obtain ⟨c, hc, hcv, hnd, hS⟩ := certQ_core hq hp h hv hcop h2
    refine ⟨c, hc, ?_, by rw [hcv]; exact hm, fun f => by rw [hS]; exact sum_idxs c.2 hnd f⟩
    have := hS ▸ h2
    rw [List.toFinset_card_of_nodup hnd, List.length_map] at this; exact this
  · -- the mirror class q − v
    push Not at hm
    have hv1 : 1 ≤ v := by omega
    have hv' : q - v < q := by omega
    have hcop' : Nat.Coprime (q - v) q := by
      exact (Nat.coprime_self_sub_left (show v ≤ q by omega)).mpr hcop
    let neg : ℕ × ℤ → ℕ × ℤ := fun D => (D.1, -D.2)
    have hneg_inj : Function.Injective neg := fun a b h => by
      simp only [neg, Prod.mk.injEq, neg_inj] at h; exact Prod.ext h.1 h.2
    have himg : ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ))) =
        ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).image neg := by
      ext D
      simp only [Finset.mem_filter, Finset.mem_image, neg]
      constructor
      · rintro ⟨hD, hd⟩
        refine ⟨(D.1, -D.2), ⟨?_, ?_⟩, by simp⟩
        · rw [mem_boxDirs] at hD ⊢; simpa using hD
        · have : (D.1 : ℤ) + -D.2 * v = ((D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ)) - D.2 * q := by
            push_cast [show v ≤ q by omega]; ring
          simp only; rw [this]; exact dvd_sub hd (dvd_mul_left _ _)
      · rintro ⟨E, ⟨hE, hd⟩, rfl⟩
        refine ⟨?_, ?_⟩
        · rw [mem_boxDirs] at hE ⊢; simpa using hE
        · have : (E.1 : ℤ) + -E.2 * ((q - v : ℕ) : ℤ) = ((E.1 : ℤ) + E.2 * v) - E.2 * q := by
            push_cast [show v ≤ q by omega]; ring
          simp only; rw [this]; exact dvd_sub hd (dvd_mul_left _ _)
    have h2' : 2 ≤ ((boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ))).card := by
      rw [himg, Finset.card_image_of_injective _ hneg_inj]; exact h2
    obtain ⟨c, hc, hcv, hnd, hS⟩ := certQ_core hq hp h hv' hcop' h2'
    refine ⟨c, hc, ?_, Or.inr (by rw [hcv]; omega), fun f => ?_⟩
    · have := hS ▸ h2'
      rw [List.toFinset_card_of_nodup hnd, List.length_map] at this; exact this
    · rw [← sum_idxs c.2 hnd f, ← hS, himg, Finset.sum_image (fun a _ b _ h => hneg_inj h)]
      exact Finset.sum_congr rfl (fun x _ => by simp [pidxD, neg])

end F12S.R6.C69

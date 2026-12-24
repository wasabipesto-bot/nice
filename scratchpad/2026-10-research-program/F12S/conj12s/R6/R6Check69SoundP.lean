import R6Check69P
import R6EncSound
import R6LedgerDefs
import R6Data69

/-!
# Round 6: soundness of `ppOK` and the kernel run on `pp69` (`R6Check69SoundP`), builder B

`pp_sound pp (h : ppOK pp = true)`: every entry `(q, p, lp)` has `p = Nat.minFac q` and `log₂ p ≤ lp/256`; the first
components have no duplicates and are exactly the members of `(Icc 2 Qmax).filter (IsPrimePow ∧ ¬ 5 ∣ ·)`.
`pp_sum`: a sum over that finset is the list sum over `pp`. `pp69_ok : ppOK C69.pp69 = true` (`decide +kernel`).
-/

set_option linter.unusedVariables false

namespace F12S.R6.PP

open Real Finset F12S F12S.R6 F12S.R6.Enc

/-! ## Trial division -/

theorem no_div_of_sq {q d : ℕ} (hq : 2 ≤ q) (hnd : ∀ e, 2 ≤ e → e < d → ¬ e ∣ q) (hlt : q < d * d) :
    ∀ e, 2 ≤ e → e < q → ¬ e ∣ q := by
  rintro e he1 he2 ⟨f, hf⟩
  have hf2 : 2 ≤ f := by
    rcases Nat.lt_or_ge f 2 with h | h
    · interval_cases f <;> simp at hf <;> omega
    · exact h
  have hed : d ≤ e := by
    by_contra h; exact hnd e he1 (by omega) ⟨f, hf⟩
  have hfd : d ≤ f := by
    by_contra h; exact hnd f hf2 (by omega) ⟨e, by rw [hf]; ring⟩
  have : d * d ≤ e * f := Nat.mul_le_mul hed hfd
  omega

theorem mfAux_spec (q : ℕ) (hq : 2 ≤ q) : ∀ f d, 2 ≤ d → q + 1 ≤ d + f →
    (∀ e, 2 ≤ e → e < d → ¬ e ∣ q) →
    mfAux q f d ∣ q ∧ 2 ≤ mfAux q f d ∧ ∀ e, 2 ≤ e → e < mfAux q f d → ¬ e ∣ q := by
  intro f
  induction f with
  | zero =>
    intro d hd hf hnd
    simp only [mfAux]
    exact ⟨dvd_refl q, hq, fun e he1 he2 => hnd e he1 (by omega)⟩
  | succ f ih =>
    intro d hd hf hnd
    simp only [mfAux, eM, eA, eMd]
    cases hb : Nat.blt q (d * d)
    · have hge : ¬ q < d * d := by
        intro h; have := Nat.blt_eq.mpr h; rw [hb] at this; exact Bool.false_ne_true this
      simp only [cond_false]
      cases hm : Nat.beq (q % d) 0
      · have hmod : q % d ≠ 0 := by
          intro h; have := Nat.beq_eq.mpr h; rw [hm] at this; exact Bool.false_ne_true this
        simp only [cond_false]
        apply ih (d + 1) (by omega) (by omega)
        intro e he1 he2 hdv
        rcases Nat.lt_or_ge e d with h | h
        · exact hnd e he1 h hdv
        · have : e = d := by omega
          rw [this] at hdv; exact hmod (Nat.mod_eq_zero_of_dvd hdv)
      · have hmod : q % d = 0 := Nat.beq_eq.mp hm
        simp only [cond_true]
        exact ⟨Nat.dvd_of_mod_eq_zero hmod, hd, hnd⟩
    · have hlt : q < d * d := Nat.blt_eq.mp hb
      simp only [cond_true]
      exact ⟨dvd_refl q, hq, no_div_of_sq hq hnd hlt⟩

theorem mf_eq (q : ℕ) (hq : 2 ≤ q) : mf q = q.minFac := by
  obtain ⟨h1, h2, h3⟩ := mfAux_spec q hq q 2 le_rfl (by omega) (fun e he1 he2 => by omega)
  have hmin : q.minFac.Prime := Nat.minFac_prime (by omega)
  have hle : q.minFac ≤ mfAux q q 2 := Nat.minFac_le_of_dvd h2 h1
  unfold mf
  by_contra hne
  exact h3 q.minFac hmin.two_le (lt_of_le_of_ne hle (Ne.symm hne)) (Nat.minFac_dvd q)

/-! ## Stripping a prime -/

theorem stripAux_spec (p : ℕ) (hp : 2 ≤ p) : ∀ f q, 1 ≤ q → q ≤ f →
    (stripAux p f q = 1 ↔ ∃ k, q = p ^ k) := by
  intro f
  induction f with
  | zero => intro q h1 h2; omega
  | succ f ih =>
    intro q h1 h2
    simp only [stripAux, eDv, eMd]
    cases hm : Nat.beq (q % p) 0
    · have hmod : q % p ≠ 0 := by
        intro h; have := Nat.beq_eq.mpr h; rw [hm] at this; exact Bool.false_ne_true this
      simp only [cond_false]
      constructor
      · intro h; exact ⟨0, by simp [h]⟩
      · rintro ⟨k, rfl⟩
        rcases k with _ | k
        · simp
        · exfalso; apply hmod; rw [pow_succ]; simp
    · have hmod : q % p = 0 := Nat.beq_eq.mp hm
      simp only [cond_true]
      obtain ⟨q', rfl⟩ := Nat.dvd_of_mod_eq_zero hmod
      have hq' : 1 ≤ q' := by
        rcases Nat.eq_zero_or_pos q' with h | h
        · subst h; simp at h1
        · exact h
      have hdiv : p * q' / p = q' := Nat.mul_div_cancel_left _ (by omega)
      rw [hdiv, ih q' hq' (by nlinarith)]
      constructor
      · rintro ⟨k, rfl⟩; exact ⟨k + 1, by ring⟩
      · rintro ⟨k, hk⟩
        rcases k with _ | k
        · simp at hk; nlinarith
        · refine ⟨k, ?_⟩
          rw [pow_succ] at hk
          have : p * q' = p * p ^ k := by rw [hk]; ring
          exact Nat.eq_of_mul_eq_mul_left (by omega) this

theorem isPP5_iff (q : ℕ) (hq : 2 ≤ q) : isPP5 q = true ↔ IsPrimePow q ∧ ¬ 5 ∣ q := by
  have hp : q.minFac.Prime := Nat.minFac_prime (by omega)
  unfold isPP5 strip
  rw [mf_eq q hq]
  simp only [Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, eMd]
  rw [stripAux_spec q.minFac hp.two_le q q (by omega) le_rfl]
  have h5 : 0 < q % 5 ↔ ¬ 5 ∣ q := by omega
  rw [h5]
  apply and_congr_left'
  rw [isPrimePow_nat_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨q.minFac, k, hp, ?_, hk.symm⟩
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; simp at hk; omega
    · exact h
  · rintro ⟨p', k, hp', hk, rfl⟩
    rw [Nat.Prime.pow_minFac hp' (by omega)]
    exact ⟨k, rfl⟩

theorem mem_specPP (q : ℕ) : q ∈ specPP ↔ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) := by
  unfold specPP
  rw [List.mem_filter, List.mem_range'_1, Finset.mem_filter, Finset.mem_Icc]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h1, by unfold Qmax; omega⟩, (isPP5_iff q h1).mp h3⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h1, by unfold Qmax at h2; omega⟩, (isPP5_iff q h1).mpr h3⟩

theorem specPP_nodup : specPP.Nodup := (List.nodup_range').filter _

/-! ## Soundness of `ppOK` -/

/-- **Soundness of `ppOK`.** -/
theorem pp_sound (pp : List (ℕ × ℕ × ℕ)) (h : ppOK pp = true) :
    (∀ e ∈ pp, e.2.1 = e.1.minFac ∧ Real.logb 2 (e.2.1 : ℝ) ≤ (e.2.2 : ℝ) / 256) ∧
    (pp.map Prod.fst).Nodup ∧
    ∀ q, q ∈ pp.map Prod.fst ↔ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) := by
  unfold ppOK at h
  simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true, Nat.beq_eq] at h
  obtain ⟨hl, he⟩ := h
  refine ⟨?_, by rw [hl]; exact specPP_nodup, fun q => by rw [hl]; exact mem_specPP q⟩
  intro e hmem
  obtain ⟨hp, hlog⟩ := he e hmem
  have hq : e.1 ∈ specPP := by rw [← hl]; exact List.mem_map.mpr ⟨e, hmem, rfl⟩
  have h2 : 2 ≤ e.1 := by
    unfold specPP at hq; rw [List.mem_filter, List.mem_range'_1] at hq; omega
  have hpe : e.2.1 = e.1.minFac := by rw [hp, mf_eq e.1 h2]
  refine ⟨hpe, ?_⟩
  have hpos : 0 < e.2.1 := by rw [hpe]; exact Nat.minFac_pos _
  have := logUpOK_sound 256 e.2.1 1 e.2.2 (by norm_num) hpos (by norm_num) hlog
  simpa using this

/-- a sum over the prime powers `q ≤ Qmax`, `5 ∤ q`, is the list sum over `pp` -/
theorem pp_sum (pp : List (ℕ × ℕ × ℕ)) (h : ppOK pp = true) (f : ℕ → ℝ) :
    ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), f q = ((pp.map Prod.fst).map f).sum := by
  obtain ⟨-, hnd, hmem⟩ := pp_sound pp h
  have hfs : (pp.map Prod.fst).toFinset = (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) := by
    ext q; rw [List.mem_toFinset]; exact hmem q
  rw [← hfs, List.sum_toFinset f hnd]

/-- the kernel run on the generated list -/
theorem pp69_ok : ppOK C69.pp69 = true := by decide +kernel

end F12S.R6.PP

namespace F12S.R6.C69

open Finset F12S F12S.R6

/-- the shared prime-power facts (builder D's goals section, text fixed by D) -/
structure PPFacts (pp : List (ℕ × ℕ × ℕ)) : Prop where
  nodup : (pp.map (·.1)).Nodup
  mem : ∀ q : ℕ, q ∈ pp.map (·.1) ↔ (q ∈ Finset.Icc 2 Qmax ∧ IsPrimePow q ∧ ¬ 5 ∣ q)
  minFac : ∀ e ∈ pp, e.2.1 = Nat.minFac e.1
  log : ∀ e ∈ pp, Real.logb 2 (e.2.1 : ℝ) ≤ (e.2.2 : ℝ) / 256

theorem ppFacts_of_ok (pp : List (ℕ × ℕ × ℕ)) (h : PP.ppOK pp = true) : PPFacts pp := by
  obtain ⟨h1, h2, h3⟩ := PP.pp_sound pp h
  exact ⟨h2, fun q => by rw [h3 q, Finset.mem_filter], fun e he => (h1 e he).1, fun e he => (h1 e he).2⟩

theorem pp69_facts : PPFacts pp69 := ppFacts_of_ok pp69 PP.pp69_ok

end F12S.R6.C69

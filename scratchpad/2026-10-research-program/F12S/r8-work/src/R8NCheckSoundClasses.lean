import R8NCheckSoundDirs
import R6Check69SoundP
import R6Check69SoundG

/-!
# Round 8, track N, leg N5: soundness of the NB checker, part `classes` (builder H)

Round 6's N4 soundness (builder C: `R6Check69SoundN4a`, `N4b`, `N4`; builder B: `R6Check69SoundP`) ported to box 64
and prime powers to 8192: the shared class certificate `ClsCertN tab ppN clsN` (checked once by the kernel, in
pieces), the prime-power facts `PPFactsN` (from `ppOKN`), the index table `tab` (`pidxCheckN tab = true`), and the
row's walk `classesOKN cls r = true` give `(decN pp r).classes`.
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Finset

set_option maxRecDepth 100000

/-- the prime-power facts for `QNB = 8192` -/
structure PPFactsN (pp : List (ℕ × ℕ × ℕ)) : Prop where
  nodup : (pp.map (·.1)).Nodup
  mem : ∀ q : ℕ, q ∈ pp.map (·.1) ↔ (q ∈ Finset.Icc 2 QNB ∧ IsPrimePow q ∧ ¬ 5 ∣ q)
  minFac : ∀ e ∈ pp, e.2.1 = Nat.minFac e.1
  log : ∀ e ∈ pp, Real.logb 2 (e.2.1 : ℝ) ≤ (e.2.2 : ℝ) / 256

/-- the shared certificate: one per prime power of `pp`, aligned with `cls` -/
def ClsCertN (tab : List (List ℕ)) (pp : List (ℕ × ℕ × ℕ)) (cls : List (List ℕ)) : Prop :=
  cls.length = pp.length ∧ ∀ (i : ℕ) (e : ℕ × ℕ × ℕ), pp[i]? = some e →
    ∃ cl : List (ℕ × List ℕ), certQN tab e.1 e.2.1 cl (nthL cls i) = true

variable {tab : List (List ℕ)} (htab : pidxCheckN tab = true) (hlenP : (primAllN 64).length ≤ 4095)

/-- the signed direction of a member code -/
def dirOfMN (m : ℕ) : ℕ × ℤ := (mLN m, if mSN m = 0 then (mNN m : ℤ) else -(mNN m : ℤ))

/-- the index (in `primAllN 64`) of a signed direction -/
def pidxDN (tab : List (List ℕ)) (D : ℕ × ℤ) : ℕ := pidxN tab D.1 D.2.natAbs

theorem pidxD_dirOfMN (m : ℕ) : pidxDN tab (dirOfMN m) = pidxN tab (mLN m) (mNN m) := by
  unfold pidxDN dirOfMN; split_ifs <;> simp

/-! ## The table `pidxTab` -/

include htab in
theorem pidx_okN {L N : ℕ} (hL : 1 ≤ L) (hL' : L ≤ 64) (hN : 1 ≤ N) (hN' : N ≤ 64) (hg : Nat.gcd L N = 1) :
    (primAllN 64)[pidxN tab L N]? = some (L, N) := by
  have h := htab
  unfold pidxCheckN at h
  rw [List.all_eq_true] at h
  have h1 := h (L - 1) (List.mem_range.mpr (by omega))
  rw [List.all_eq_true] at h1
  have h2 := h1 (N - 1) (List.mem_range.mpr (by omega))
  rw [show L - 1 + 1 = L by omega, show N - 1 + 1 = N by omega] at h2
  have hg' : Nat.beq (Nat.gcd L N) 1 = true := by rw [hg]; rfl
  rw [hg'] at h2
  simpa using h2

/-! ## Member codes -/

theorem mL_eqN (m : ℕ) : mLN m = m / 128 + 1 := rfl
theorem mN_eqN (m : ℕ) : mNN m = m / 2 % 64 + 1 := rfl
theorem mS_eqN (m : ℕ) : mSN m = m % 2 := rfl

theorem memOK_specN {q p v m : ℕ} (h : memOKN q p v m = true) :
    dirOfMN m ∈ boxDirs INB ∧ ¬ p ∣ (dirOfMN m).1 ∧ ¬ p ∣ (dirOfMN m).2.natAbs ∧
      (q : ℤ) ∣ ((dirOfMN m).1 : ℤ) + (dirOfMN m).2 * v ∧ 1 ≤ mLN m ∧ mLN m ≤ 64 ∧ 1 ≤ mNN m ∧ mNN m ≤ 64 ∧
      Nat.gcd (mLN m) (mNN m) = 1 ∧ m < 8192 := by
  unfold memOKN at h
  simp only [Bool.and_eq_true, Nat.blt_eq, Bool.not_eq_true', Nat.beq_eq, eA, eM, eMd] at h
  obtain ⟨⟨⟨hm, hg⟩, h1, h2⟩, hdiv⟩ := h
  have hb : ∀ a b : ℕ, (Nat.beq a b = false) ↔ a ≠ b := fun a b => by
    rw [← Bool.not_eq_true, Nat.beq_eq]
  rw [hb] at h1 h2
  have hL1 : 1 ≤ mLN m := by rw [mL_eqN]; omega
  have hL2 : mLN m ≤ 64 := by rw [mL_eqN]; omega
  have hN1 : 1 ≤ mNN m := by rw [mN_eqN]; omega
  have hN2 : mNN m ≤ 64 := by rw [mN_eqN]; omega
  have hp1 : ¬ p ∣ mLN m := fun hd => h1 (Nat.eq_zero_of_dvd_of_lt (by omega) (by omega) |> fun _ =>
    Nat.mod_eq_zero_of_dvd hd)
  have hp2 : ¬ p ∣ mNN m := fun hd => h2 (Nat.mod_eq_zero_of_dvd hd)
  have hnat : (dirOfMN m).2.natAbs = mNN m := by unfold dirOfMN; split_ifs <;> simp
  refine ⟨?_, hp1, by rw [hnat]; exact hp2, ?_, hL1, hL2, hN1, hN2, hg, hm⟩
  · rw [mem_boxDirsN, hnat, show (dirOfMN m).1 = mLN m from rfl]
    refine ⟨(mem_primAllN 64 le_rfl _ _).2 ⟨by omega, hL2, hN1, hN2, hg⟩, ?_⟩
    unfold dirOfMN; split_ifs <;> simp <;> omega
  · unfold dirOfMN
    by_cases hs : mSN m = 0
    · have hs' : Nat.beq (mSN m) 0 = true := by rw [hs]; rfl
      rw [hs', cond_true, Nat.beq_eq] at hdiv
      simp only [hs, if_true]
      have := Nat.dvd_of_mod_eq_zero hdiv
      exact_mod_cast this
    · have hs' : Nat.beq (mSN m) 0 = false := (hb _ _).2 hs
      rw [hs', cond_false, Nat.beq_eq] at hdiv
      simp only [hs, if_false]
      have := Nat.ModEq.dvd hdiv.symm
      rw [show ((mLN m : ℕ) : ℤ) + -(mNN m : ℤ) * v = (mLN m : ℤ) - ((mNN m * v : ℕ) : ℤ) by push_cast; ring]
      exact this

/-- a valid code is determined by its direction -/
theorem dirOfM_injN {m m' : ℕ} (hm : m < 8192) (hm' : m' < 8192) (h : dirOfMN m = dirOfMN m') : m = m' := by
  have h1 : mLN m = mLN m' := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [dirOfMN] at h2
  rw [mL_eqN, mL_eqN] at h1
  have e1 := mN_eqN m
  have e2 := mN_eqN m'
  by_cases a : mSN m = 0 <;> by_cases b : mSN m' = 0 <;> simp only [a, b, if_true, if_false] at h2 <;>
    rw [mS_eqN] at a b <;> omega

/-! ## Members and classes -/

theorem memsOK_specN {q p v : ℕ} : ∀ {prev : ℕ} {ms : List ℕ}, memsOKN q p v prev ms = true →
    (∀ m ∈ ms, memOKN q p v m = true ∧ prev ≤ m) ∧ ms.Pairwise (· < ·)
  | prev, [], _ => by simp
  | prev, m :: l, h => by
    simp only [memsOKN, Bool.and_eq_true, Nat.ble_eq, eA] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    obtain ⟨ih1, ih2⟩ := memsOK_specN h3
    refine ⟨fun x hx => ?_, List.Pairwise.cons (fun x hx => ?_) ih2⟩
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨h2, h1⟩
      · exact ⟨(ih1 x hx).1, by have := (ih1 x hx).2; omega⟩
    · have := (ih1 x hx).2; omega

theorem classesOK_specN {q p : ℕ} : ∀ {prev : ℕ} {cl : List (ℕ × List ℕ)}, classesCN q p prev cl = true →
    (∀ c ∈ cl, c.1 < q ∧ prev ≤ c.1 ∧ memsOKN q p c.1 0 c.2 = true) ∧ (cl.map Prod.fst).Pairwise (· < ·)
  | prev, [], _ => by simp
  | prev, c :: l, h => by
    simp only [classesCN, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, eA] at h
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
    obtain ⟨ih1, ih2⟩ := classesOK_specN h4
    refine ⟨fun x hx => ?_, ?_⟩
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨h2, h1, h3⟩
      · obtain ⟨a, b, c'⟩ := ih1 x hx; exact ⟨a, by omega, c'⟩
    · simp only [List.map_cons, List.pairwise_cons, List.mem_map]
      refine ⟨fun a ⟨y, hy, hya⟩ => ?_, ih2⟩
      have := (ih1 y hy).2.1; rw [← hya]; omega

theorem lenAll_eqN (cl : List (ℕ × List ℕ)) : lenAllN cl = (cl.flatMap Prod.snd).length := by
  induction cl with
  | nil => rfl
  | cons c l ih => simp [lenAllN, ih, lenN_eq]

theorem beqL_eqN : ∀ {a b : List ℕ}, beqLN a b = true → a = b
  | [], [], _ => rfl
  | x :: l, y :: m, h => by
    simp only [beqLN, Bool.and_eq_true, beq_iff_eq] at h
    rw [Nat.beq_eq] at h
    rw [h.1, beqL_eqN h.2]
  | [], _ :: _, h => by simp [beqLN] at h
  | _ :: _, [], h => by simp [beqLN] at h

/-! ## `grpWalk` over the emitted runs -/

theorem getC_sum_walkN (pk Hq : ℕ) : ∀ (acc : ℕ) (xs rest : List ℕ), (∀ x ∈ xs, x ≠ 4095) →
    grpWalk pk Hq acc (xs ++ 4095 :: rest) = true →
    acc + (xs.map (getC pk)).sum ≤ Hq ∧ grpWalk pk Hq 0 rest = true
  | acc, [], rest, _, h => by
    simp only [List.nil_append, grpWalk, show Nat.beq 4095 4095 = true from rfl, cond_true, Bool.and_eq_true,
      Nat.ble_eq] at h
    simpa using h
  | acc, x :: xs, rest, hx, h => by
    have hx0 : x ≠ 4095 := hx x (by simp)
    have hb : Nat.beq x 4095 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact hx0
    simp only [List.cons_append, grpWalk, hb, cond_false, forceN_eq] at h
    obtain ⟨h1, h2⟩ := getC_sum_walkN pk Hq (acc + getC pk x) xs rest (fun y hy => hx y (by simp [hy])) h
    refine ⟨?_, h2⟩
    simp only [List.map_cons, List.sum_cons]; omega

theorem idxs_eqN (l : List ℕ) : idxsN tab l = l.map (fun m => pidxN tab (mLN m) (mNN m)) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [idxsN, ih]

include htab hlenP in
theorem pidx_neN (m : ℕ) (hL : 1 ≤ mLN m) (hL' : mLN m ≤ 64) (hN : 1 ≤ mNN m) (hN' : mNN m ≤ 64)
    (hg : Nat.gcd (mLN m) (mNN m) = 1) : pidxN tab (mLN m) (mNN m) ≠ 4095 := by
  intro h
  have := pidx_okN htab hL hL' hN hN' hg
  rw [h] at this
  have hlen : (primAllN 64).length ≤ 4095 := hlenP
  rw [List.getElem?_eq_none hlen] at this
  simp at this

include htab hlenP in
/-- every emitted run (a class with two or more members, `q < 3` or `2v ≤ q`) has its slope sum within `H_q` -/
theorem emit_walkN (q p pk Hq : ℕ) : ∀ (cl : List (ℕ × List ℕ)),
    (∀ c ∈ cl, memsOKN q p c.1 0 c.2 = true) → grpWalk pk Hq 0 (emitRunsN tab q cl) = true →
    ∀ c ∈ cl, 2 ≤ c.2.length → (q < 3 ∨ 2 * c.1 ≤ q) → ((idxsN tab c.2).map (getC pk)).sum ≤ Hq
  | [], _, _, c, hc, _, _ => by simp at hc
  | c0 :: l, hok, hw, c, hc, h2, hq => by
    have hne : ∀ c' ∈ c0 :: l, ∀ x ∈ idxsN tab c'.2, x ≠ 4095 := by
      intro c' hc' x hx
      rw [idxs_eqN, List.mem_map] at hx
      obtain ⟨m, hm, rfl⟩ := hx
      obtain ⟨-, -, -, -, a1, a2, a3, a4, a5, -⟩ := memOK_specN ((memsOK_specN (hok c' hc')).1 m hm).1
      exact pidx_neN htab hlenP m a1 a2 a3 a4 a5
    simp only [emitRunsN] at hw
    by_cases hcond : (Nat.ble 2 (lenN c0.2) && (Nat.blt q 3 || Nat.ble (Nat.mul 2 c0.1) q)) = true
    · rw [hcond, cond_true] at hw
      obtain ⟨h1, h2'⟩ := getC_sum_walkN pk Hq 0 (idxsN tab c0.2) (emitRunsN tab q l) (hne c0 (by simp)) hw
      rcases List.mem_cons.mp hc with rfl | hc
      · omega
      · exact emit_walkN q p pk Hq l (fun c' h => hok c' (by simp [h])) h2' c hc h2 hq
    · rw [Bool.not_eq_true] at hcond
      rw [hcond, cond_false] at hw
      rcases List.mem_cons.mp hc with rfl | hc
      · exfalso
        apply Bool.false_ne_true
        rw [← hcond]
        simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq, Nat.blt_eq, lenN_eq, eM]
        omega
      · exact emit_walkN q p pk Hq l (fun c' h => hok c' (by simp [h])) hw c hc h2 hq

/-- the Bool facts of one certificate -/
theorem certQ_specN {q p : ℕ} {cl : List (ℕ × List ℕ)} {clsq : List ℕ} (h : certQN tab q p cl clsq = true) :
    (∀ c ∈ cl, c.1 < q ∧ memsOKN q p c.1 0 c.2 = true) ∧ (cl.map Prod.fst).Pairwise (· < ·) ∧
      (cl.flatMap Prod.snd).length = nClassedN p ∧ emitRunsN tab q cl = clsq := by
  unfold certQN at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  obtain ⟨a, b⟩ := classesOK_specN h1
  refine ⟨fun c hc => ⟨(a c hc).1, (a c hc).2.2⟩, b, ?_, beqL_eqN h3⟩
  rw [← lenAll_eqN]; exact Nat.eq_of_beq_eq_true h2

/-! ## Prime powers -/

theorem pp_primeN {q : ℕ} (hq : IsPrimePow q) : (Nat.minFac q).Prime ∧ ∃ k, 0 < k ∧ (Nat.minFac q) ^ k = q := by
  obtain ⟨r, k, hr, hk, hrk⟩ := (isPrimePow_nat_iff q).mp hq
  have h1 : q ≠ 1 := by rw [← hrk]; exact (Nat.one_lt_pow hk.ne' hr.one_lt).ne'
  have hmf := Nat.minFac_prime h1
  have : Nat.minFac q = r := by
    have hd : Nat.minFac q ∣ r ^ k := hrk ▸ Nat.minFac_dvd q
    exact (Nat.prime_dvd_prime_iff_eq hmf hr).mp (hmf.dvd_of_dvd_pow hd)
  rw [this]; exact ⟨hr, k, hk, hrk⟩

theorem coprime_of_not_dvdN {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {n : ℤ} (hn : ¬ (p : ℤ) ∣ n) :
    IsCoprime n (q : ℤ) := by
  obtain ⟨hpr, k, hk, hpk⟩ := pp_primeN hq
  rw [← hp] at hpr hpk
  have h1 : IsCoprime (p : ℤ) n :=
    (Nat.prime_iff_prime_int.mp hpr).irreducible.coprime_iff_not_dvd.mpr hn
  rw [← hpk]; push_cast
  exact h1.symm.pow_right

/-! ## Classes -/

/-- the classed box directions -/
def classedFN (p : ℕ) : Finset (ℕ × ℤ) := (boxDirs INB).filter (fun D => ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs)

/-- the list behind `nClassedN` -/
def classedLN (p : ℕ) (l : List (ℕ × ℕ)) : List (ℕ × ℤ) :=
  (l.filter (fun e => decide (¬ p ∣ e.1 ∧ ¬ p ∣ e.2))).flatMap (fun e => [(e.1, (e.2 : ℤ)), (e.1, -(e.2 : ℤ))])

theorem nClassedAux_eqN (p : ℕ) (l : List (ℕ × ℕ)) : nClassedAuxN p l = (classedLN p l).length := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    simp only [nClassedAuxN, classedLN, List.filter_cons] at ih ⊢
    have key : (!Nat.beq (Nat.mod e.1 p) 0 && !Nat.beq (Nat.mod e.2 p) 0) = decide (¬ p ∣ e.1 ∧ ¬ p ∣ e.2) := by
      simp only [Nat.dvd_iff_mod_eq_zero, eMd]
      cases h1 : Nat.beq (e.1 % p) 0 <;> cases h2 : Nat.beq (e.2 % p) 0 <;>
        simp_all [Nat.beq_eq_true_eq, ← Bool.not_eq_true, Nat.beq_eq]
    rw [key]
    by_cases hc : (¬ p ∣ e.1 ∧ ¬ p ∣ e.2)
    · simp only [hc, decide_true, cond_true, if_true, List.flatMap_cons, List.length_append, ih]
      simp; omega
    · simp only [hc, decide_false, cond_false]
      simp only [Bool.false_eq_true, if_false]
      exact ih

theorem classedF_subN (p : ℕ) : classedFN p ⊆ (classedLN p (primAllN 64)).toFinset := by
  intro D hD
  unfold classedFN at hD
  rw [Finset.mem_filter, mem_boxDirsN] at hD
  obtain ⟨⟨hprim, hn0⟩, h1, h2⟩ := hD
  rw [List.mem_toFinset]
  unfold classedLN
  rw [List.mem_flatMap]
  refine ⟨(D.1, D.2.natAbs), List.mem_filter.mpr ⟨hprim, by simp [h1, h2]⟩, ?_⟩
  obtain ⟨L, n⟩ := D
  rcases Int.natAbs_eq n with h | h <;> simp only at h ⊢ <;> rw [h] <;> simp

theorem card_classedF_leN (p : ℕ) : (classedFN p).card ≤ nClassedN p := by
  unfold nClassedN; rw [nClassedAux_eqN]
  exact (Finset.card_le_card (classedF_subN p)).trans (List.toFinset_card_le _)

/-- a direction in a class of a unit `v` is classed -/
theorem classed_of_memN {q p v : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) (hv : Nat.Coprime v q)
    {D : ℕ × ℤ} (hD : D ∈ boxDirs INB) (hdv : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) :
    ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs := by
  obtain ⟨hpr, k, hk, hpk⟩ := pp_primeN hq
  rw [← hp] at hpr hpk
  have hpq : (p : ℤ) ∣ (q : ℤ) := by rw [← hpk]; push_cast; exact dvd_pow_self _ hk.ne'
  have hpd := hpq.trans hdv
  rw [mem_boxDirsN, mem_primAllN 64 le_rfl] at hD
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
theorem class_uniqueN {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {D : ℕ × ℤ}
    (hn : ¬ p ∣ D.2.natAbs) {v v' : ℕ} (hv : v < q) (hv' : v' < q)
    (h1 : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) (h2 : (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v') : v = v' := by
  have hn' : ¬ (p : ℤ) ∣ D.2 := fun h => hn (Int.natAbs_dvd_natAbs.mpr h |>.trans (by simp))
  have hc := coprime_of_not_dvdN hq hp hn'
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
theorem certQ_coreN {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {cl : List (ℕ × List ℕ)} {clsq : List ℕ}
    (h : certQN tab q p cl clsq = true) {v : ℕ} (hv : v < q) (hcop : Nat.Coprime v q)
    (h2 : 2 ≤ ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card) :
    ∃ c ∈ cl, c.1 = v ∧ (c.2.map dirOfMN).Nodup ∧
      (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) = (c.2.map dirOfMN).toFinset := by
  obtain ⟨hcl, hord, hlen, -⟩ := certQ_specN h
  -- members of a class
  have hmem : ∀ c ∈ cl, ∀ m ∈ c.2, memOKN q p c.1 m = true := fun c hc m hm =>
    ((memsOK_specN (hcl c hc).2).1 m hm).1
  have hcnd : ∀ c ∈ cl, (c.2.map dirOfMN).Nodup := by
    intro c hc
    refine List.Nodup.map_on (fun m hm m' hm' hmm => ?_) ((memsOK_specN (hcl c hc).2).2.nodup)
    exact dirOfM_injN (memOK_specN (hmem c hc m hm)).2.2.2.2.2.2.2.2.2
      (memOK_specN (hmem c hc m' hm')).2.2.2.2.2.2.2.2.2 hmm
  set Mem := cl.flatMap (fun c => c.2.map dirOfMN) with hMem
  have hinMem : ∀ D ∈ Mem, ∃ c ∈ cl, D ∈ c.2.map dirOfMN := fun D hD => List.mem_flatMap.mp hD
  have hdirs : ∀ c ∈ cl, ∀ D ∈ c.2.map dirOfMN, D ∈ boxDirs INB ∧ (q : ℤ) ∣ (D.1 : ℤ) + D.2 * c.1 ∧
      ¬ p ∣ D.1 ∧ ¬ p ∣ D.2.natAbs := by
    intro c hc D hD
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hD
    obtain ⟨a, b, c', d, -⟩ := memOK_specN (hmem c hc m hm)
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
    have := class_uniqueN hq hp n1 (hcl a ha).1 (hcl b hb).1 d1 d2
    omega
  -- every classed direction is a member
  have hcover : classedFN p ⊆ Mem.toFinset := by
    have hsub : Mem.toFinset ⊆ classedFN p := by
      intro D hD
      rw [List.mem_toFinset] at hD
      obtain ⟨c, hc, hDc⟩ := hinMem D hD
      obtain ⟨a, -, b, c'⟩ := hdirs c hc D hDc
      exact Finset.mem_filter.mpr ⟨a, b, c'⟩
    have hcard : (classedFN p).card ≤ Mem.toFinset.card := by
      rw [List.toFinset_card_of_nodup hMnd, hMem, List.length_flatMap]
      have : (cl.map fun c => (c.2.map dirOfMN).length).sum = (cl.flatMap Prod.snd).length := by
        rw [List.length_flatMap]; simp
      rw [this, hlen]; exact card_classedF_leN p
    rw [Finset.eq_of_subset_of_card_le hsub hcard]
  -- the class of v
  set S := (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) with hS
  have hSc : ∀ D ∈ S, ∃ c ∈ cl, c.1 = v ∧ D ∈ c.2.map dirOfMN := by
    intro D hD
    rw [hS, Finset.mem_filter] at hD
    have hcl' := classed_of_memN hq hp hcop hD.1 hD.2
    have hDM : D ∈ Mem := by
      have := hcover (Finset.mem_filter.mpr ⟨hD.1, hcl'⟩); simpa using this
    obtain ⟨c, hc, hDc⟩ := hinMem D hDM
    obtain ⟨-, d1, -, -⟩ := hdirs c hc D hDc
    exact ⟨c, hc, class_uniqueN hq hp hcl'.2 (hcl c hc).1 hv d1 hD.2, hDc⟩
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

theorem sum_idxsN (c : List ℕ) (hnd : (c.map dirOfMN).Nodup) (f : ℕ → ℚ) :
    ∑ D ∈ (c.map dirOfMN).toFinset, f (pidxDN tab D) = ((idxsN tab c).map f).sum := by
  rw [List.sum_toFinset _ hnd, List.map_map, idxs_eqN, List.map_map]
  congr 1; apply List.map_congr_left; intro m _; simp [pidxD_dirOfMN]

/-- `certQN tab` gives, for every unit `v`, a class of at most one member or an emitted run with the same slope sum -/
theorem certQ_soundN {q p : ℕ} (hq : IsPrimePow q) (hp : p = Nat.minFac q) {cl : List (ℕ × List ℕ)} {clsq : List ℕ}
    (h : certQN tab q p cl clsq = true) (v : ℕ) (hv : v < q) (hcop : Nat.Coprime v q) :
    ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card ≤ 1 ∨
      ∃ c ∈ cl, 2 ≤ c.2.length ∧ (q < 3 ∨ 2 * c.1 ≤ q) ∧
        ∀ f : ℕ → ℚ, ∑ D ∈ (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), f (pidxDN tab D) =
          ((idxsN tab c.2).map f).sum := by
  by_cases h1 : ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card ≤ 1
  · exact Or.inl h1
  right
  have h2 : 2 ≤ ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).card := by omega
  by_cases hm : q < 3 ∨ 2 * v ≤ q
  · obtain ⟨c, hc, hcv, hnd, hS⟩ := certQ_coreN hq hp h hv hcop h2
    refine ⟨c, hc, ?_, by rw [hcv]; exact hm, fun f => by rw [hS]; exact sum_idxsN c.2 hnd f⟩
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
    have himg : ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ))) =
        ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).image neg := by
      ext D
      simp only [Finset.mem_filter, Finset.mem_image, neg]
      constructor
      · rintro ⟨hD, hd⟩
        refine ⟨(D.1, -D.2), ⟨?_, ?_⟩, by simp⟩
        · rw [mem_boxDirsN] at hD ⊢; simpa using hD
        · have : (D.1 : ℤ) + -D.2 * v = ((D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ)) - D.2 * q := by
            push_cast [show v ≤ q by omega]; ring
          simp only; rw [this]; exact dvd_sub hd (dvd_mul_left _ _)
      · rintro ⟨E, ⟨hE, hd⟩, rfl⟩
        refine ⟨?_, ?_⟩
        · rw [mem_boxDirsN] at hE ⊢; simpa using hE
        · have : (E.1 : ℤ) + -E.2 * ((q - v : ℕ) : ℤ) = ((E.1 : ℤ) + E.2 * v) - E.2 * q := by
            push_cast [show v ≤ q by omega]; ring
          simp only; rw [this]; exact dvd_sub hd (dvd_mul_left _ _)
    have h2' : 2 ≤ ((boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * ((q - v : ℕ) : ℤ))).card := by
      rw [himg, Finset.card_image_of_injective _ hneg_inj]; exact h2
    obtain ⟨c, hc, hcv, hnd, hS⟩ := certQ_coreN hq hp h hv' hcop' h2'
    refine ⟨c, hc, ?_, Or.inr (by rw [hcv]; omega), fun f => ?_⟩
    · have := hS ▸ h2'
      rw [List.toFinset_card_of_nodup hnd, List.length_map] at this; exact this
    · rw [← sum_idxsN c.2 hnd f, ← hS, himg, Finset.sum_image (fun a _ b _ h => hneg_inj h)]
      exact Finset.sum_congr rfl (fun x _ => by simp [pidxDN, neg])

theorem Hq_decodeN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hnd : (pp.map (·.1)).Nodup) (i : ℕ) (e : ℕ × ℕ × ℕ) (h : ℕ)
    (he : pp[i]? = some e) (hh : r.H[i]? = some h) : RowNB.Hq (decN pp r) e.1 = (h : ℚ) / Dq := by
  have hm := decH_mem pp r.H i e h he hh
  have hnd' := decH_nodup pp r.H hnd
  have hf : (decH pp r.H).find? (fun x => decide (x.1 = e.1)) = some (e.1, (h : ℚ) / Dq) := by
    apply find_unique _ _ _ hm (by simp)
    intro y hy hy1
    simp only [decide_eq_true_eq] at hy1
    exact List.inj_on_of_nodup_map hnd' hy hm hy1
  show (((decH pp r.H).find? (fun x => decide (x.1 = e.1))).map (fun x => x.2)).getD 0 = _
  rw [hf]; rfl


theorem n4Aux_getN (pk th : ℕ) : ∀ (Hs : List ℕ) (cs : List (List ℕ)), n4Aux pk th Hs cs = true →
    Hs.length = cs.length ∧ ∀ (i h : ℕ), Hs[i]? = some h → th ≤ h ∧ grpWalk pk h 0 (nthL cs i) = true
  | [], [], _ => ⟨rfl, fun i h hh => by simp at hh⟩
  | [], _ :: _, hn => by simp [n4Aux] at hn
  | _ :: _, [], hn => by simp [n4Aux] at hn
  | H :: hs, g :: gs, hn => by
    simp only [n4Aux, Bool.and_eq_true, Nat.ble_eq] at hn
    obtain ⟨⟨h1, h2⟩, h3⟩ := hn
    obtain ⟨ih1, ih2⟩ := n4Aux_getN pk th hs gs h3
    refine ⟨by simp [ih1], fun i h hh => ?_⟩
    cases i with
    | zero => simp at hh; subst hh; exact ⟨h1, h2⟩
    | succ i => exact ih2 i h (by simpa using hh)

theorem keysLN_getN : ∀ (l : List Dir69) (j : ℕ) (e : Dir69), l[j]? = some e → (keysLN l)[j]? = some (e.L, e.N)
  | [], _, _, h => by simp at h
  | a :: l, 0, e, h => by simp at h; subst h; rfl
  | a :: l, j + 1, e, h => by simp only [keysLN, List.getElem?_cons_succ] at h ⊢; exact keysLN_getN l j e h

include htab in
/-- the decoded slope of a box direction is the slope at its index in `primAllN 64` -/
theorem Cd_eqN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hd : dirsEq r.dirs (primAllN 64) = true)
    (D : ℕ × ℤ) (hD : D ∈ boxDirs INB) : RowNB.Cd (decN pp r) D = (getC r.Cpk (pidxDN tab D) : ℚ) / Dq := by
  obtain ⟨j, e, hj, hL, hN, hL1, hL2, hN1, hN2, -, hCd, -⟩ := find_decN pp r hd D hD
  rw [hCd]
  have hk := dirsEq_keys _ _ hd
  have h1 : (primAllN 64)[j]? = some (e.L, e.N) := by rw [← hk]; exact keysLN_getN _ j e hj
  have hg : Nat.gcd e.L e.N = 1 := by
    rw [mem_boxDirsN, mem_primAllN 64 le_rfl] at hD
    rw [hL, hN]; exact hD.1.2.2.2.2
  have h2 := pidx_okN htab hL1 hL2 hN1 hN2 hg
  have hjlt : j < (primAllN 64).length := (List.getElem?_eq_some_iff.mp h1).1
  have hji : j = pidxN tab e.L e.N := (List.getElem?_inj hjlt (primAllN_nodup 64 le_rfl)).mp (by rw [h1, h2])
  unfold pidxDN; rw [hji, hL, hN]

theorem sum_map_divDN (l : List ℕ) (g : ℕ → ℕ) :
    (l.map (fun j => (g j : ℚ) / Dq)).sum = (((l.map g).sum : ℕ) : ℚ) / Dq := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, add_div]

include htab hlenP in
theorem classes_soundN (pp : List (ℕ × ℕ × ℕ)) (cls : List (List ℕ)) (r : RowNc)
    (hpp : PPFactsN pp) (hcert : ClsCertN tab pp cls)
    (hd : dirsEq r.dirs (primAllN 64) = true)
    (hC : ∀ D ∈ boxDirs INB, RowNB.Cd (decN pp r) D ≤ (decN pp r).θ)
    (h4 : classesOKN cls r = true) : (decN pp r).classes := by
  intro q hq hpq h5 v hv hcop
  rw [Finset.mem_range] at hv
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((hpp.mem q).mpr ⟨hq, hpq, h5⟩)
  obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp he
  obtain ⟨cl, hcq⟩ := hcert.2 i e hi
  have hmf := hpp.minFac e he
  obtain ⟨hlen, hget⟩ := n4Aux_getN r.Cpk r.th r.H cls h4
  have hiH : i < r.H.length := by
    rw [hlen, hcert.1]; exact (List.getElem?_eq_some_iff.mp hi).1
  obtain ⟨h, hh⟩ : ∃ h, r.H[i]? = some h := ⟨r.H[i], List.getElem?_eq_getElem hiH⟩
  obtain ⟨hth, hw⟩ := hget i h hh
  rw [Hq_decodeN pp r hpp.nodup i e h hi hh]
  rw [Finset.sum_congr rfl (fun D hD => Cd_eqN htab pp r hd D (Finset.mem_filter.mp hD).1)]
  have hDq := Dq_pos
  rcases certQ_soundN hpq hmf hcq v hv hcop with h1 | ⟨c, hc, h2, hcond, hsum⟩
  · rcases ((boxDirs INB).filter (fun D => (e.1 : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).eq_empty_or_nonempty with hS | ⟨x, hx⟩
    · rw [hS, Finset.sum_empty]; positivity
    · have hSx : (boxDirs INB).filter (fun D => (e.1 : ℤ) ∣ (D.1 : ℤ) + D.2 * v) = {x} :=
        Finset.eq_singleton_iff_unique_mem.mpr ⟨hx, fun y hy => Finset.card_le_one.mp h1 y hy x hx⟩
      rw [hSx, Finset.sum_singleton]
      have hxb := (Finset.mem_filter.mp hx).1
      rw [← Cd_eqN htab pp r hd x hxb]
      refine (hC x hxb).trans ?_
      show (r.th : ℚ) / Dq ≤ (h : ℚ) / Dq
      exact div_le_div_of_nonneg_right (by exact_mod_cast hth) hDq.le
  · rw [hsum (fun j => (getC r.Cpk j : ℚ) / Dq), sum_map_divDN]
    obtain ⟨hcl, -, -, hem⟩ := certQ_specN hcq
    have hok := emit_walkN htab hlenP e.1 e.2.1 r.Cpk h cl (fun c hc => (hcl c hc).2) (by rw [hem]; exact hw) c hc h2 hcond
    exact div_le_div_of_nonneg_right (by exact_mod_cast hok) hDq.le

end F12S.R8.NC

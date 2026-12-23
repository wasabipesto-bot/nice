import R6Check69SoundB
import R6Check69N4T

/-!
# Round 6, leg 10, N4 half (builder C): soundness, part a — what the Bool checks of `R6Check69N4` give

Member codes decode to box directions in their class; the classes are strictly ordered; the emitted runs are the
classes with two or more members; `grpWalk` bounds the sum of every run; `pidx` is the index in `primAll 32`.
No `sorry`.
-/

namespace F12S.R6.C69

open F12S.R6 Finset

/-- the signed direction of a member code -/
def dirOfM (m : ℕ) : ℕ × ℤ := (mL m, if mS m = 0 then (mN m : ℤ) else -(mN m : ℤ))

/-- the index (in `primAll 32`) of a signed direction -/
def pidxD (D : ℕ × ℤ) : ℕ := pidx D.1 D.2.natAbs

theorem pidxD_dirOfM (m : ℕ) : pidxD (dirOfM m) = pidx (mL m) (mN m) := by
  unfold pidxD dirOfM; split_ifs <;> simp

/-! ## The table `pidxTab` -/

theorem pidx_ok {L N : ℕ} (hL : 1 ≤ L) (hL' : L ≤ 32) (hN : 1 ≤ N) (hN' : N ≤ 32) (hg : Nat.gcd L N = 1) :
    (primAll 32)[pidx L N]? = some (L, N) := by
  have h := pidxCheck_true
  unfold pidxCheck at h
  rw [List.all_eq_true] at h
  have h1 := h (L - 1) (List.mem_range.mpr (by omega))
  rw [List.all_eq_true] at h1
  have h2 := h1 (N - 1) (List.mem_range.mpr (by omega))
  rw [show L - 1 + 1 = L by omega, show N - 1 + 1 = N by omega] at h2
  have hg' : Nat.beq (Nat.gcd L N) 1 = true := by rw [hg]; rfl
  rw [hg'] at h2
  simpa using h2

/-! ## Member codes -/

theorem nadd (a b : ℕ) : Nat.add a b = a + b := rfl
theorem nmul (a b : ℕ) : Nat.mul a b = a * b := rfl
theorem nmod (a b : ℕ) : Nat.mod a b = a % b := rfl
theorem ndiv (a b : ℕ) : Nat.div a b = a / b := rfl
theorem mL_eq (m : ℕ) : mL m = m / 64 + 1 := rfl
theorem mN_eq (m : ℕ) : mN m = m / 2 % 32 + 1 := rfl
theorem mS_eq (m : ℕ) : mS m = m % 2 := rfl

theorem memOK_spec {q p v m : ℕ} (h : memOK q p v m = true) :
    dirOfM m ∈ boxDirs I₀ ∧ ¬ p ∣ (dirOfM m).1 ∧ ¬ p ∣ (dirOfM m).2.natAbs ∧
      (q : ℤ) ∣ ((dirOfM m).1 : ℤ) + (dirOfM m).2 * v ∧ 1 ≤ mL m ∧ mL m ≤ 32 ∧ 1 ≤ mN m ∧ mN m ≤ 32 ∧
      Nat.gcd (mL m) (mN m) = 1 ∧ m < 2048 := by
  unfold memOK at h
  simp only [Bool.and_eq_true, Nat.blt_eq, Bool.not_eq_true', Nat.beq_eq, nadd, nmul, nmod] at h
  obtain ⟨⟨⟨hm, hg⟩, h1, h2⟩, hdiv⟩ := h
  have hb : ∀ a b : ℕ, (Nat.beq a b = false) ↔ a ≠ b := fun a b => by
    rw [← Bool.not_eq_true, Nat.beq_eq]
  rw [hb] at h1 h2
  have hL1 : 1 ≤ mL m := by rw [mL_eq]; omega
  have hL2 : mL m ≤ 32 := by rw [mL_eq]; omega
  have hN1 : 1 ≤ mN m := by rw [mN_eq]; omega
  have hN2 : mN m ≤ 32 := by rw [mN_eq]; omega
  have hp1 : ¬ p ∣ mL m := fun hd => h1 (Nat.eq_zero_of_dvd_of_lt (by omega) (by omega) |> fun _ =>
    Nat.mod_eq_zero_of_dvd hd)
  have hp2 : ¬ p ∣ mN m := fun hd => h2 (Nat.mod_eq_zero_of_dvd hd)
  have hnat : (dirOfM m).2.natAbs = mN m := by unfold dirOfM; split_ifs <;> simp
  refine ⟨?_, hp1, by rw [hnat]; exact hp2, ?_, hL1, hL2, hN1, hN2, hg, hm⟩
  · rw [mem_boxDirs, hnat, show (dirOfM m).1 = mL m from rfl]
    refine ⟨(mem_primAll 32 le_rfl _ _).2 ⟨by omega, hL2, hN1, hN2, hg⟩, ?_⟩
    unfold dirOfM; split_ifs <;> simp <;> omega
  · unfold dirOfM
    by_cases hs : mS m = 0
    · have hs' : Nat.beq (mS m) 0 = true := by rw [hs]; rfl
      rw [hs', cond_true, Nat.beq_eq] at hdiv
      simp only [hs, if_true]
      have := Nat.dvd_of_mod_eq_zero hdiv
      exact_mod_cast this
    · have hs' : Nat.beq (mS m) 0 = false := (hb _ _).2 hs
      rw [hs', cond_false, Nat.beq_eq] at hdiv
      simp only [hs, if_false]
      have := Nat.ModEq.dvd hdiv.symm
      rw [show ((mL m : ℕ) : ℤ) + -(mN m : ℤ) * v = (mL m : ℤ) - ((mN m * v : ℕ) : ℤ) by push_cast; ring]
      exact this

/-- a valid code is determined by its direction -/
theorem dirOfM_inj {m m' : ℕ} (hm : m < 2048) (hm' : m' < 2048) (h : dirOfM m = dirOfM m') : m = m' := by
  have h1 : mL m = mL m' := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [dirOfM] at h2
  rw [mL_eq, mL_eq] at h1
  have e1 := mN_eq m
  have e2 := mN_eq m'
  by_cases a : mS m = 0 <;> by_cases b : mS m' = 0 <;> simp only [a, b, if_true, if_false] at h2 <;>
    rw [mS_eq] at a b <;> omega

/-! ## Members and classes -/

theorem memsOK_spec {q p v : ℕ} : ∀ {prev : ℕ} {ms : List ℕ}, memsOK q p v prev ms = true →
    (∀ m ∈ ms, memOK q p v m = true ∧ prev ≤ m) ∧ ms.Pairwise (· < ·)
  | prev, [], _ => by simp
  | prev, m :: l, h => by
    simp only [memsOK, Bool.and_eq_true, Nat.ble_eq, nadd] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    obtain ⟨ih1, ih2⟩ := memsOK_spec h3
    refine ⟨fun x hx => ?_, List.Pairwise.cons (fun x hx => ?_) ih2⟩
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨h2, h1⟩
      · exact ⟨(ih1 x hx).1, by have := (ih1 x hx).2; omega⟩
    · have := (ih1 x hx).2; omega

theorem classesOK_spec {q p : ℕ} : ∀ {prev : ℕ} {cl : List (ℕ × List ℕ)}, classesOK q p prev cl = true →
    (∀ c ∈ cl, c.1 < q ∧ prev ≤ c.1 ∧ memsOK q p c.1 0 c.2 = true) ∧ (cl.map Prod.fst).Pairwise (· < ·)
  | prev, [], _ => by simp
  | prev, c :: l, h => by
    simp only [classesOK, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, nadd] at h
    obtain ⟨⟨h1, h2⟩, h3, h4⟩ := h
    obtain ⟨ih1, ih2⟩ := classesOK_spec h4
    refine ⟨fun x hx => ?_, ?_⟩
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨h2, h1, h3⟩
      · obtain ⟨a, b, c'⟩ := ih1 x hx; exact ⟨a, by omega, c'⟩
    · simp only [List.map_cons, List.pairwise_cons, List.mem_map]
      refine ⟨fun a ⟨y, hy, hya⟩ => ?_, ih2⟩
      have := (ih1 y hy).2.1; rw [← hya]; omega

theorem lenN_eq {α : Type} (l : List α) : lenN l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lenN, ih, Nat.add_comm]

theorem lenAll_eq (cl : List (ℕ × List ℕ)) : lenAll cl = (cl.flatMap Prod.snd).length := by
  induction cl with
  | nil => rfl
  | cons c l ih => simp [lenAll, ih, lenN_eq]

theorem beqL_eq : ∀ {a b : List ℕ}, beqL a b = true → a = b
  | [], [], _ => rfl
  | x :: l, y :: m, h => by
    simp only [beqL, Bool.and_eq_true, beq_iff_eq] at h
    rw [Nat.beq_eq] at h
    rw [h.1, beqL_eq h.2]
  | [], _ :: _, h => by simp [beqL] at h
  | _ :: _, [], h => by simp [beqL] at h

/-! ## `grpWalk` over the emitted runs -/

theorem getC_sum_walk (pk Hq : ℕ) : ∀ (acc : ℕ) (xs rest : List ℕ), (∀ x ∈ xs, x ≠ 4095) →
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
    obtain ⟨h1, h2⟩ := getC_sum_walk pk Hq (acc + getC pk x) xs rest (fun y hy => hx y (by simp [hy])) h
    refine ⟨?_, h2⟩
    simp only [List.map_cons, List.sum_cons]; omega

theorem idxs_eq (l : List ℕ) : idxs l = l.map (fun m => pidx (mL m) (mN m)) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [idxs, ih]

theorem pidx_ne (m : ℕ) (hL : 1 ≤ mL m) (hL' : mL m ≤ 32) (hN : 1 ≤ mN m) (hN' : mN m ≤ 32)
    (hg : Nat.gcd (mL m) (mN m) = 1) : pidx (mL m) (mN m) ≠ 4095 := by
  intro h
  have := pidx_ok hL hL' hN hN' hg
  rw [h] at this
  have hlen : (primAll 32).length ≤ 4095 := primAll_length
  rw [List.getElem?_eq_none hlen] at this
  simp at this

/-- every emitted run (a class with two or more members, `q < 3` or `2v ≤ q`) has its slope sum within `H_q` -/
theorem emit_walk (q p pk Hq : ℕ) : ∀ (cl : List (ℕ × List ℕ)),
    (∀ c ∈ cl, memsOK q p c.1 0 c.2 = true) → grpWalk pk Hq 0 (emitRuns q cl) = true →
    ∀ c ∈ cl, 2 ≤ c.2.length → (q < 3 ∨ 2 * c.1 ≤ q) → ((idxs c.2).map (getC pk)).sum ≤ Hq
  | [], _, _, c, hc, _, _ => by simp at hc
  | c0 :: l, hok, hw, c, hc, h2, hq => by
    have hne : ∀ c' ∈ c0 :: l, ∀ x ∈ idxs c'.2, x ≠ 4095 := by
      intro c' hc' x hx
      rw [idxs_eq, List.mem_map] at hx
      obtain ⟨m, hm, rfl⟩ := hx
      obtain ⟨-, -, -, -, a1, a2, a3, a4, a5, -⟩ := memOK_spec ((memsOK_spec (hok c' hc')).1 m hm).1
      exact pidx_ne m a1 a2 a3 a4 a5
    simp only [emitRuns] at hw
    by_cases hcond : (Nat.ble 2 (lenN c0.2) && (Nat.blt q 3 || Nat.ble (Nat.mul 2 c0.1) q)) = true
    · rw [hcond, cond_true] at hw
      obtain ⟨h1, h2'⟩ := getC_sum_walk pk Hq 0 (idxs c0.2) (emitRuns q l) (hne c0 (by simp)) hw
      rcases List.mem_cons.mp hc with rfl | hc
      · omega
      · exact emit_walk q p pk Hq l (fun c' h => hok c' (by simp [h])) h2' c hc h2 hq
    · rw [Bool.not_eq_true] at hcond
      rw [hcond, cond_false] at hw
      rcases List.mem_cons.mp hc with rfl | hc
      · exfalso
        apply Bool.false_ne_true
        rw [← hcond]
        simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq, Nat.blt_eq, lenN_eq, nmul]
        omega
      · exact emit_walk q p pk Hq l (fun c' h => hok c' (by simp [h])) hw c hc h2 hq

/-- the Bool facts of one certificate -/
theorem certQ_spec {q p : ℕ} {cl : List (ℕ × List ℕ)} {clsq : List ℕ} (h : certQ q p cl clsq = true) :
    (∀ c ∈ cl, c.1 < q ∧ memsOK q p c.1 0 c.2 = true) ∧ (cl.map Prod.fst).Pairwise (· < ·) ∧
      (cl.flatMap Prod.snd).length = nClassed p ∧ emitRuns q cl = clsq := by
  unfold certQ at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  obtain ⟨a, b⟩ := classesOK_spec h1
  refine ⟨fun c hc => ⟨(a c hc).1, (a c hc).2.2⟩, b, ?_, beqL_eq h3⟩
  rw [← lenAll_eq]; exact Nat.eq_of_beq_eq_true h2

end F12S.R6.C69

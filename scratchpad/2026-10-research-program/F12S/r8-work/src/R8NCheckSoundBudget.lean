import R8NCheckSoundClasses
import R8NCheckSoundChords
import R6Check69SoundI
import R6Check69SoundT2
import R6Row
import R8NYwDefs

/-!
# Round 8, track N, leg N5: soundness of the NB checker, part `budget` (builder H)

`budget_soundN`: `budgetOKN sq pp t6 r = true` gives `(decN pp r).budget`, with the round-6 table `t6` of the
row's address weight (`tabOK sq t6`), the prime-power facts, the side facts and certificates, and, as EXPLICIT
hypotheses, builder B's leg N5b statements (`NOTES-B.md`, "Track N, N5b, FOR BUILDER H", fixed 20:36 UTC), written
here as the propositions `OutNB`, `AxisLeG`, `AxisYNB`, `TabUp64`, `TabBm64`, `TabBms64` (types copied from there).
Also `ppFactsN_of_ok` (`ppOKN` ⇒ `PPFactsN`, port of round 6's `pp_sound`).
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

/-! ## Builder B's statements (N5b), as hypotheses -/

/-- `((qv c : ℚ) : ℝ)` -/
noncomputable def rq (c : NQ) : ℝ := ((qv c : ℚ) : ℝ)

/-- B's `out_NB` -/
def OutNB : Prop :=
  ∀ {x : ℤ → ℝ}, EvenW x → ∀ {Z₀ : ℕ}, 0 < Z₀ → ∀ {A1 V3 UX HX UP BX BXS : ℝ},
    (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) ≤ A1 → ((64 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ V3 →
    ∑' j : ℤ, (if j = 0 then 0 else x j) ≤ UX →
    ∑' j : ℤ, (if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j) ≤ HX →
    2 * ∑' j : ℕ, x ((64 : ℤ) + 1 + j) ≤ UP → blockMaxSum x 64 ≤ BX →
    blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) 64 ≤ BXS →
    ∀ {Z : ℕ} {R : ℤ}, Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outExG x (Ycoef aNB) Z₀ 64 Z R ≤
        (2 * A1 * (2 * BX * rq NYw.KY + 2 * BXS * rq NYw.VY) + V3 * UP * rq NYw.VY) +
        (2 * A1 * (2 * rq NYw.BY * HX + 2 * rq NYw.BYS * UX) + V3 * rq NYw.VP * UX)

/-- B's `axis_le_G` (the type of `NOTES-H.md`) -/
def AxisLeG : Prop :=
  ∀ {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ), EvenW x → EvenW y → Z₀ ≤ Z → 0 < Z₀ → IsCoprime R (Z : ℤ) → ∀ s : ℝ,
    axisExG x y s Z R ≤ y 0 * ∑' j : ℤ, (if j = 0 then 0 else x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) +
      x 0 * ∑' i : ℤ, (if i = 0 then 0 else y i * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s))

/-- B's `axisY_NB` -/
def AxisYNB : Prop :=
  ∀ {Z₀ N0 : ℕ}, 0 < Z₀ → ∀ {s q : ℝ}, 0 ≤ s → (N0 : ℝ) ≤ s ^ 2 * Z₀ → 0 ≤ q →
    1 ≤ q ^ 2 * (((N0 : ℝ) + 1) * Z₀) →
    ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)) ≤ 6 * rq NYw.YE * q

/-- B's `tab_up64`, `tab_bm64`, `tab_bms64` -/
def TabUp64 : Prop :=
  ∀ {sq : List ℕ} {t : Tab69}, TailTab sq t → 0 < t.hn → 0 < t.hd →
    2 * ∑' j : ℕ, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((64 : ℤ) + 1 + j)| ≤ rq (NYw.up64U t)
def TabBm64 : Prop :=
  ∀ {sq : List ℕ} {t : Tab69}, TailTab sq t → 0 < t.hn → 0 < t.hd →
    blockMaxSum (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) 64 ≤ rq (NYw.bm64U t)
def TabBms64 : Prop :=
  ∀ {sq : List ℕ} {t : Tab69}, TailTab sq t → sqOK sq = true → 0 < t.hn → 0 < t.hd →
    blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) 64 ≤
      rq (NYw.bms64U t)

/-! ## Prime powers to 8192 (round 6's `pp_sound`, builder B) -/

theorem mem_specPPN (q : ℕ) : q ∈ specPPN ↔ q ∈ (Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) := by
  unfold specPPN
  rw [List.mem_filter, List.mem_range'_1, Finset.mem_filter, Finset.mem_Icc]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h1, by unfold QNB; omega⟩, (PP.isPP5_iff q h1).mp h3⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨⟨h1, by unfold QNB at h2; omega⟩, (PP.isPP5_iff q h1).mpr h3⟩

theorem ppFactsN_of_ok (pp : List (ℕ × ℕ × ℕ)) (h : ppOKN pp = true) : PPFactsN pp := by
  unfold ppOKN at h
  simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true, Nat.beq_eq] at h
  obtain ⟨hl, he⟩ := h
  refine ⟨by rw [hl]; exact (List.nodup_range').filter _, fun q => ?_, fun e hmem => ?_, fun e hmem => ?_⟩
  · rw [hl, mem_specPPN, Finset.mem_filter]
  · obtain ⟨hp, -⟩ := he e hmem
    have hq : e.1 ∈ specPPN := by rw [← hl]; exact List.mem_map.mpr ⟨e, hmem, rfl⟩
    have h2 : 2 ≤ e.1 := by unfold specPPN at hq; rw [List.mem_filter, List.mem_range'_1] at hq; omega
    rw [hp, PP.mf_eq e.1 h2]
  · obtain ⟨hp, hlog⟩ := he e hmem
    have hq : e.1 ∈ specPPN := by rw [← hl]; exact List.mem_map.mpr ⟨e, hmem, rfl⟩
    have h2 : 2 ≤ e.1 := by unfold specPPN at hq; rw [List.mem_filter, List.mem_range'_1] at hq; omega
    have hpos : 0 < e.2.1 := by rw [hp, PP.mf_eq e.1 h2]; exact Nat.minFac_pos _
    have := logUpOK_sound 256 e.2.1 1 e.2.2 (by norm_num) hpos (by norm_num) hlog
    simpa using this

/-! ## The joint (round 6's `SoundK`, builder D, for `decN` and box 64) -/

-- the decoded `B` of both signs of an encoded direction
set_option maxRecDepth 100000 in
theorem Bd_of_memN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hd : dirsEq r.dirs (primAllN 64) = true) (e : Dir69)
    (he : e ∈ r.dirs) (n : ℤ) (hn : n = e.N ∨ n = -(e.N : ℤ)) :
    RowNB.Bd (decN pp r) (e.L, n) = (e.B : ℚ) / Dq := by
  have hk := dirsEq_keys _ _ hd
  have hkm : (e.L, e.N) ∈ primAllN 64 := by
    rw [← hk, keysLN_eq]; exact List.mem_map.2 ⟨e, he, rfl⟩
  have hnat : n.natAbs = e.N := by rcases hn with rfl | rfl <;> simp
  have hD : ((e.L, n) : ℕ × ℤ) ∈ boxDirs INB := by
    rw [mem_boxDirsN]
    have hpm := (mem_primAllN 64 le_rfl e.L e.N).1 hkm
    refine ⟨by simp only; rw [hnat]; exact hkm, ?_⟩
    simp only; intro h0; rw [h0] at hnat; simp at hnat; omega
  obtain ⟨j, e', hj, hL, hN, -, -, -, -, hB, -, -, -⟩ := find_decN pp r hd (e.L, n) hD
  have he' : e' ∈ r.dirs := List.mem_of_getElem? hj
  have hnd : (r.dirs.map (fun e => (e.L, e.N))).Nodup := by
    rw [← keysLN_eq, hk]; exact primAllN_nodup 64 le_rfl
  have hee : e' = e := List.inj_on_of_nodup_map hnd he' he (by simp only at hL hN ⊢; rw [hL, hN, hnat])
  rw [hB, hee]

set_option maxRecDepth 100000 in
theorem sumBd_eqN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hd : dirsEq r.dirs (primAllN 64) = true) :
    ∑ D ∈ boxDirs INB, ((RowNB.Bd (decN pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ) := by
  have hk := dirsEq_keys _ _ hd
  have hnd : (r.dirs.map (fun e => (e.L, e.N))).Nodup := by
    rw [← keysLN_eq, hk]; exact primAllN_nodup 64 le_rfl
  set g : ℕ × ℤ → ℝ := fun D => ((RowNB.Bd (decN pp r) D : ℚ) : ℝ) with hg
  have himg : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) →
      ((r.dirs.map (fun e => (e.L, e.N))).toFinset.image (fun x : ℕ × ℕ => (x.1, σ * (x.2 : ℤ)))) =
        (boxDirs INB).filter (fun D => 0 < σ * D.2) := by
    intro σ hσ
    ext ⟨L, n⟩
    simp only [Finset.mem_image, List.mem_toFinset, Finset.mem_filter, mem_boxDirsN, ← keysLN_eq, hk]
    constructor
    · rintro ⟨⟨a, b⟩, hm, hab⟩
      simp only [Prod.mk.injEq] at hab
      obtain ⟨rfl, rfl⟩ := hab
      have := (mem_primAllN 64 le_rfl a b).1 hm
      refine ⟨⟨?_, ?_⟩, ?_⟩
      · rcases hσ with rfl | rfl <;> simpa using hm
      · rcases hσ with rfl | rfl <;> simp <;> omega
      · rcases hσ with rfl | rfl <;> simp <;> omega
    · rintro ⟨⟨hm, hn0⟩, hpos⟩
      refine ⟨(L, n.natAbs), hm, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      rcases hσ with rfl | rfl
      · simp at hpos ⊢; omega
      · simp at hpos ⊢
        have : |n| = -n := abs_of_neg (by omega)
        omega
  have hinj : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) → Set.InjOn (fun x : ℕ × ℕ => (x.1, σ * (x.2 : ℤ)))
      ((r.dirs.map (fun e => (e.L, e.N))).toFinset : Set (ℕ × ℕ)) := by
    intro σ hσ x _ y _ hxy
    simp only [Prod.mk.injEq] at hxy
    obtain ⟨h1, h2⟩ := hxy
    have h3 : (x.2 : ℤ) = y.2 := by rcases hσ with rfl | rfl <;> linarith
    exact Prod.ext h1 (by exact_mod_cast h3)
  have hside : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) →
      ∑ D ∈ (boxDirs INB).filter (fun D => 0 < σ * D.2), g D = ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ) := by
    intro σ hσ
    rw [← himg σ hσ, Finset.sum_image (hinj σ hσ), List.sum_toFinset _ hnd, List.map_map, sumB_eq_map,
      ← sum_map_div]
    congr 1
    apply List.map_congr_left
    intro e he
    simp only [Function.comp_apply, hg]
    rw [Bd_of_memN pp r hd e he _ (by rcases hσ with rfl | rfl <;> simp), cast_qD]
  have hsplit := Finset.sum_filter_add_sum_filter_not (boxDirs INB) (fun D => 0 < (1 : ℤ) * D.2) g
  have hneg : (boxDirs INB).filter (fun D => ¬ (0 < (1 : ℤ) * D.2)) =
      (boxDirs INB).filter (fun D => 0 < (-1 : ℤ) * D.2) := by
    apply Finset.filter_congr
    intro D hD
    have := ((mem_boxDirsN D).1 hD).2
    constructor <;> intro h <;> simp at h ⊢ <;> omega
  rw [hneg, hside 1 (Or.inl rfl), hside (-1) (Or.inr rfl)] at hsplit
  show ∑ D ∈ boxDirs INB, g D = _
  rw [← hsplit]; ring

theorem bill_leN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hpp : PPFactsN pp) (hlen : r.H.length = pp.length) :
    ∑ q ∈ (Finset.Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((RowNB.Hq (decN pp r) q : ℚ) : ℝ) - ((decN pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256) := by
  have hset : (Finset.Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) = (pp.map (·.1)).toFinset := by
    ext q; rw [Finset.mem_filter, List.mem_toFinset, hpp.mem q]
  rw [hset, List.sum_toFinset _ hpp.nodup, List.map_map]
  apply billAux_ge r.th _ pp r.H hlen
  intro i e h he hh
  have hq := Hq_decodeN pp r hpp.nodup i e h he hh
  have hmem : e ∈ pp := List.mem_of_getElem? he
  have hmf := hpp.minFac e hmem
  have hlog := hpp.log e hmem
  simp only [Function.comp_apply]
  rw [hq, ← hmf, cast_qD, show (((decN pp r).θ : ℚ) : ℝ) = (r.th : ℝ) / (D : ℕ) from cast_qD r.th]
  have Dp := Dr_pos
  have hm : max 0 ((h : ℝ) / (D : ℕ) - (r.th : ℝ) / (D : ℕ)) = (((h - r.th : ℕ)) : ℝ) / (D : ℕ) := by
    rw [cast_tsub_eq_max, ← sub_div, ← max_div_div_right Dp.le, zero_div]
  rw [hm]
  have h0 : (0 : ℝ) ≤ (((h - r.th : ℕ)) : ℝ) / (D : ℕ) := by positivity
  calc (((h - r.th : ℕ)) : ℝ) / (D : ℕ) * Real.logb 2 (e.2.1 : ℝ)
      ≤ (((h - r.th : ℕ)) : ℝ) / (D : ℕ) * ((e.2.2 : ℝ) / 256) := mul_le_mul_of_nonneg_left hlog h0
    _ = (((h - r.th) * e.2.2 : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256) := by push_cast; field_simp

theorem joint_soundN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hpp : PPFactsN pp) (hlen : r.H.length = pp.length)
    (hd : dirsEq r.dirs (primAllN 64) = true) (hlZ : Real.logb 2 (Z0N r : ℝ) ≤ (r.lZ : ℝ) / 256) :
    ∑ D ∈ boxDirs INB, ((RowNB.Bd (decN pp r) D : ℚ) : ℝ) +
      (((decN pp r).θ : ℚ) : ℝ) * Real.logb 2 ((decN pp r).Z₀ : ℝ) +
      ∑ q ∈ (Finset.Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((RowNB.Hq (decN pp r) q : ℚ) : ℝ) - ((decN pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      rq (jointUN pp r) := by
  have hbill := bill_leN pp r hpp hlen
  have hB := sumBd_eqN pp r hd
  have Dp := Dr_pos
  have hZd : ((decN pp r).Z₀ : ℝ) = (Z0N r : ℝ) := by rw [← Z0N_eqN]
  unfold rq jointUN
  rw [qvR_add (qadd_pos (by norm_num [D]) (by simp only [eM]; norm_num [D])) (by simp only [eM]; norm_num [D]),
    qvR_add (by norm_num [D]) (by simp only [eM]; norm_num [D]), qvR_pair, qvR_pair, qvR_pair, hB, hZd]
  have hth : (((decN pp r).θ : ℚ) : ℝ) = (r.th : ℝ) / (D : ℕ) := cast_qD r.th
  rw [hth]
  have h1 : (r.th : ℝ) / (D : ℕ) * Real.logb 2 (Z0N r : ℝ) ≤ (r.th : ℝ) / (D : ℕ) * ((r.lZ : ℝ) / 256) :=
    mul_le_mul_of_nonneg_left hlZ (by positivity)
  simp only [eM]; push_cast
  have e1 : (r.th : ℝ) / (D : ℕ) * ((r.lZ : ℝ) / 256) = (r.th : ℝ) * r.lZ / ((D : ℕ) * 256) := by field_simp
  rw [hth] at hbill
  linarith

/-! ## loss -/

theorem aq_val : rq aq = aNB := by
  unfold rq aq qv; rw [aNB_eq]; push_cast; rfl

theorem y0q_val : rq y0q = 2 * aNB / 3 := by
  unfold rq y0q qv; rw [aNB_eq]; simp only [eM]; push_cast; unfold aNum aDen; ring

theorem loss_soundN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hwd : 0 < r.wd) (h : lossOKN r = true) :
    (((decN pp r).w : ℚ) : ℝ) * ((2 * aNB / 3 - aNB ^ 2 / (decN pp r).g) *
        (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 +
      2 * ((decN pp r).g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) ≤ (((r.lossUb : ℚ) / Dq : ℚ) : ℝ) := by
  unfold lossOKN at h
  simp only [Bool.and_eq_true, Nat.blt_eq] at h
  obtain ⟨⟨hg, hag⟩, hle⟩ := h
  have pa : 0 < aq.2 := by unfold aq aDen; norm_num
  have py : 0 < y0q.2 := by unfold y0q aDen; simp only [eM]; norm_num
  have pg : 0 < (1, r.g).2 := hg
  have paag : 0 < (qmul (qmul aq aq) (1, r.g)).2 := qmul_pos (qmul_pos pa pa) pg
  have hag' := (qle_iff paag py).1 hag
  have pM : 0 < (MN, Nat.mul 600 T0N).2 := by unfold T0N; simp only [eM]; norm_num
  have p4 : 0 < (Nat.mul 2 (Nat.pow r.g 3), Nat.mul 3 262144).2 := by simp only [eM]; norm_num
  have ppi : 0 < (Nat.pow piDen 4, Nat.pow piLoN 4).2 := by simp only [eP]; norm_num [piLoN]
  have paa : 0 < (Nat.mul aDen aDen, Nat.mul aNum aNum).2 := by simp only [eM]; norm_num [aNum]
  have pw : 0 < (wqN r).2 := hwd
  have pL : 0 < (lossV r).2 := by
    unfold lossV
    exact qmul_pos pw (qadd_pos (qmul_pos (qsub_pos py paag) (qmul_pos pM pM)) (qmul_pos p4 (qmul_pos ppi paa)))
  have hle' := (qle_iff pL (by norm_num [D])).1 hle
  have hleR : rq (lossV r) ≤ rq (r.lossUb, D) := by unfold rq; exact_mod_cast hle'
  unfold lossV at hleR
  unfold rq at hleR
  rw [qvR_mul, qvR_add (qmul_pos (qsub_pos py paag) (qmul_pos pM pM)) (qmul_pos p4 (qmul_pos ppi paa)),
    qvR_mul, qvR_sub py paag, qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_mul] at hleR
  have ha := aq_val
  have hy := y0q_val
  unfold rq at ha hy
  rw [ha, hy] at hleR
  have hagR : ((qv (qmul (qmul aq aq) (1, r.g)) : ℚ) : ℝ) ≤ ((qv y0q : ℚ) : ℝ) := by exact_mod_cast hag'
  rw [qvR_mul, qvR_mul, ha, hy] at hagR
  simp only [qvR_pair] at hleR hagR
  have hgR : (0 : ℝ) < r.g := by exact_mod_cast hg
  have hw : (((decN pp r).w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := cast_q _ _
  have hgd : ((decN pp r).g : ℝ) = (r.g : ℝ) := rfl
  rw [hw, hgd, cast_qD]
  rw [max_eq_right (by nlinarith)] at hleR
  have hpi := inv_pi_pow_le 4
  have hapos := aNB_pos
  have hw0 : (0 : ℝ) ≤ (r.wn : ℝ) / r.wd := by positivity
  have e1 : (((1 : ℕ) : ℝ) / (r.g : ℕ)) = 1 / (r.g : ℝ) := by push_cast; ring
  have key : 2 * (r.g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3) ≤
      ((Nat.mul 2 (Nat.pow r.g 3) : ℕ) : ℝ) / ((Nat.mul 3 262144 : ℕ) : ℝ) *
        (((Nat.pow piDen 4 : ℕ) : ℝ) / ((Nat.pow piLoN 4 : ℕ) : ℝ) *
          (((Nat.mul aDen aDen : ℕ) : ℝ) / ((Nat.mul aNum aNum : ℕ) : ℝ))) := by
    simp only [eM, eP]; push_cast
    have ha2 : (1 : ℝ) / aNB ^ 2 = ((aDen : ℕ) : ℝ) * (aDen : ℕ) / (((aNum : ℕ) : ℝ) * (aNum : ℕ)) := by
      rw [aNB_eq]; field_simp
    have e : 2 * (r.g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3) =
        2 * (r.g : ℝ) ^ 3 / (3 * 262144) * ((1 / π ^ 4) * (1 / aNB ^ 2)) := by field_simp; ring
    rw [e, ha2]
    have h4 : (1 / π ^ 4) ≤ ((piDen : ℕ) : ℝ) ^ 4 / ((piLoN : ℕ) : ℝ) ^ 4 := by rw [← div_pow]; exact hpi
    have hpos : 0 ≤ ((aDen : ℕ) : ℝ) * (aDen : ℕ) / (((aNum : ℕ) : ℝ) * (aNum : ℕ)) := by positivity
    have hg0 : 0 ≤ 2 * (r.g : ℝ) ^ 3 / (3 * 262144) := by positivity
    calc 2 * (r.g : ℝ) ^ 3 / (3 * 262144) * ((1 / π ^ 4) * (((aDen : ℕ) : ℝ) * (aDen : ℕ) / (((aNum : ℕ) : ℝ) * (aNum : ℕ))))
        ≤ 2 * (r.g : ℝ) ^ 3 / (3 * 262144) * ((((piDen : ℕ) : ℝ) ^ 4 / ((piLoN : ℕ) : ℝ) ^ 4) *
            (((aDen : ℕ) : ℝ) * (aDen : ℕ) / (((aNum : ℕ) : ℝ) * (aNum : ℕ)))) := by gcongr
      _ = _ := by ring
  have eM2 : (16000000 : ℝ) / (600 * (16000000 / 20 - 3)) = ((MN : ℕ) : ℝ) / ((Nat.mul 600 T0N : ℕ) : ℝ) := by
    unfold MN T0N; simp only [eM]; push_cast; norm_num
  rw [eM2]
  have e2 : aNB ^ 2 / (r.g : ℝ) = aNB * aNB * (((1 : ℕ) : ℝ) / (r.g : ℕ)) := by push_cast; ring
  rw [e2]
  calc (r.wn : ℝ) / r.wd * ((2 * aNB / 3 - aNB * aNB * (((1 : ℕ) : ℝ) / (r.g : ℕ))) *
        (((MN : ℕ) : ℝ) / ((Nat.mul 600 T0N : ℕ) : ℝ)) ^ 2 + 2 * (r.g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3))
      ≤ (r.wn : ℝ) / r.wd * ((2 * aNB / 3 - aNB * aNB * (((1 : ℕ) : ℝ) / (r.g : ℕ))) *
        ((((MN : ℕ) : ℝ) / ((Nat.mul 600 T0N : ℕ) : ℝ)) * (((MN : ℕ) : ℝ) / ((Nat.mul 600 T0N : ℕ) : ℝ))) +
          ((Nat.mul 2 (Nat.pow r.g 3) : ℕ) : ℝ) / ((Nat.mul 3 262144 : ℕ) : ℝ) *
          (((Nat.pow piDen 4 : ℕ) : ℝ) / ((Nat.pow piLoN 4 : ℕ) : ℝ) *
            (((Nat.mul aDen aDen : ℕ) : ℝ) / ((Nat.mul aNum aNum : ℕ) : ℝ)))) := by
        apply mul_le_mul_of_nonneg_left _ hw0
        rw [sq]; linarith
    _ ≤ (r.lossUb : ℝ) / (D : ℕ) := by
        convert hleR using 2

/-! ## tail -/

theorem pos_KY : 0 < NYw.KY.2 := by unfold NYw.KY NYw.YE; simp only [eM]; norm_num [piLoN]
theorem pos_VY : 0 < NYw.VY.2 := by unfold NYw.VY; norm_num
theorem pos_BY : 0 < NYw.BY.2 := by unfold NYw.BY NYw.YE; simp only [eM]; norm_num [piLoN]
theorem pos_BYS : 0 < NYw.BYS.2 := by unfold NYw.BYS NYw.YE; simp only [eM]; norm_num [piLoN, D]
theorem pos_VP : 0 < NYw.VP.2 := by unfold NYw.VP NYw.YE; simp only [eM]; norm_num [piLoN]
theorem pos_YE : 0 < NYw.YE.2 := by unfold NYw.YE; simp only [eM]; norm_num [piLoN]
theorem pos_momU (t : Tab69) (hhn : 0 < t.hn) : 0 < (momU t).2 :=
  qadd_pos (by simp only [eM]; norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity))
theorem pos_up64U (t : Tab69) (hhn : 0 < t.hn) : 0 < (NYw.up64U t).2 :=
  qadd_pos (by norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity))
theorem pos_bm64U (t : Tab69) (hhn : 0 < t.hn) : 0 < (NYw.bm64U t).2 :=
  qadd_pos (by norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity))
theorem pos_bms64U (t : Tab69) (hhn : 0 < t.hn) : 0 < (NYw.bms64U t).2 :=
  qadd_pos (by simp only [eM]; norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity))

theorem tailUN_val (t6 : Tab69) (r : RowNc) (hhn : 0 < t6.hn) :
    rq (tailUN t6 r) =
      (2 * ((r.A1 : ℝ) / (D : ℕ)) * (2 * rq (NYw.bm64U t6) * rq NYw.KY + 2 * rq (NYw.bms64U t6) * rq NYw.VY) +
          (r.V3 : ℝ) / (D : ℕ) * rq (NYw.up64U t6) * rq NYw.VY) +
      (2 * ((r.A1 : ℝ) / (D : ℕ)) * (2 * rq NYw.BY * rq (momU t6) + 2 * rq NYw.BYS * rq (massU t6)) +
          (r.V3 : ℝ) / (D : ℕ) * rq NYw.VP * rq (massU t6)) := by
  have p1 : 0 < (2, 1).2 := one_pos
  have pD : 0 < (r.A1, D).2 := by norm_num [D]
  have pV : 0 < (r.V3, D).2 := by norm_num [D]
  have pU := massU_pos t6 hhn
  have pH := pos_momU t6 hhn
  have pbm := pos_bm64U t6 hhn
  have pbms := pos_bms64U t6 hhn
  have pup := pos_up64U t6 hhn
  have pKY := pos_KY
  have pVY := pos_VY
  have pBY := pos_BY
  have pBYS := pos_BYS
  have pVP := pos_VP
  unfold tailUN
  simp only [forceQ_eq]
  unfold rq
  rw [qvR_add (qadd_pos (qmul_pos (qmul_pos p1 pD) (qadd_pos (qmul_pos (qmul_pos p1 pbm) pKY) (qmul_pos (qmul_pos p1 pbms) pVY)))
      (qmul_pos (qmul_pos pV pup) pVY))
    (qadd_pos (qmul_pos (qmul_pos p1 pD) (qadd_pos (qmul_pos (qmul_pos p1 pBY) pH) (qmul_pos (qmul_pos p1 pBYS) pU)))
      (qmul_pos (qmul_pos pV pVP) pU))]
  rw [qvR_add (qmul_pos (qmul_pos p1 pD) (qadd_pos (qmul_pos (qmul_pos p1 pbm) pKY) (qmul_pos (qmul_pos p1 pbms) pVY)))
      (qmul_pos (qmul_pos pV pup) pVY),
    qvR_add (qmul_pos (qmul_pos p1 pD) (qadd_pos (qmul_pos (qmul_pos p1 pBY) pH) (qmul_pos (qmul_pos p1 pBYS) pU)))
      (qmul_pos (qmul_pos pV pVP) pU)]
  rw [qvR_mul, qvR_mul, qvR_add (qmul_pos (qmul_pos p1 pbm) pKY) (qmul_pos (qmul_pos p1 pbms) pVY),
    qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_mul,
    qvR_add (qmul_pos (qmul_pos p1 pBY) pH) (qmul_pos (qmul_pos p1 pBYS) pU), qvR_mul, qvR_mul, qvR_mul, qvR_mul,
    qvR_mul, qvR_mul]
  simp only [qvR_pair]
  push_cast
  ring

/-- the x weight of the row, as a table weight -/
theorem tab6_eq (t6 : Tab69) (r : RowNc) (hm : tab6Match t6 r = true) :
    t6.wn = r.wn ∧ t6.wd = r.wd ∧ t6.hn = r.hn ∧ t6.hd = r.hd := by
  unfold tab6Match at hm
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm
  exact ⟨hm.1.1, hm.1.2, hm.2.1, hm.2.2⟩

theorem tail_soundN (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (hsq : sqOK sq = true) (t6 : Tab69) (r : RowNc)
    (ft : TailTab sq t6) (hm : tab6Match t6 r = true) (hhn : 0 < r.hn) (hhd : 0 < r.hd)
    (hZ : 0 < Z0N r) (hc : CertN r) (htl : qle (tailUN t6 r) (r.tailUb, D) = true)
    (hout : OutNB) (hup : TabUp64) (hbm : TabBm64) (hbms : TabBms64) :
    ∀ {Z : ℕ} {R : ℤ}, (decN pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outExG (decN pp r).xw (decN pp r).yw (decN pp r).Z₀ INB Z R ≤ (((r.tailUb : ℚ) / Dq : ℚ) : ℝ) := by
  intro Z R hZZ hR
  obtain ⟨e1, e2, e3, e4⟩ := tab6_eq t6 r hm
  have hhn6 : 0 < t6.hn := by rw [e1.symm ▸ e3]; exact hhn
  have hhd6 : 0 < t6.hd := by rw [e4]; exact hhd
  rw [xw_decN, yw_decN, ← Z0N_eqN] at *
  have hx : EvenW (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) :=
    xw_evenW (by have : (0 : ℝ) < r.hn := by exact_mod_cast hhn
                 have : (0 : ℝ) < r.hd := by exact_mod_cast hhd
                 positivity)
  have hU := tab_mass ft hhn6 hhd6
  have hH := tab_mom ft hsq hhn6 hhd6
  have hP := hup ft hhn6 hhd6
  have hB := hbm ft hhn6 hhd6
  have hBS := hbms ft hsq hhn6 hhd6
  rw [e1, e2, e3, e4] at hU hH hP hB hBS
  have h := hout hx hZ hc.A1 hc.V3 hU hH hP hB hBS hZZ hR
  refine h.trans ?_
  have hv := tailUN_val t6 r hhn6
  have pT : 0 < (tailUN t6 r).2 := by
    have := tailUN_val t6 r hhn6
    unfold tailUN; simp only [forceQ_eq]
    have pD : 0 < (r.A1, D).2 := by norm_num [D]
    have pV : 0 < (r.V3, D).2 := by norm_num [D]
    have pU := massU_pos t6 hhn6
    have pH := pos_momU t6 hhn6
    exact qadd_pos (qadd_pos (qmul_pos (qmul_pos one_pos pD) (qadd_pos (qmul_pos (qmul_pos one_pos (pos_bm64U t6 hhn6))
      pos_KY) (qmul_pos (qmul_pos one_pos (pos_bms64U t6 hhn6)) pos_VY))) (qmul_pos (qmul_pos pV (pos_up64U t6 hhn6)) pos_VY))
      (qadd_pos (qmul_pos (qmul_pos one_pos pD) (qadd_pos (qmul_pos (qmul_pos one_pos pos_BY) pH)
        (qmul_pos (qmul_pos one_pos pos_BYS) pU))) (qmul_pos (qmul_pos pV pos_VP) pU))
  have hle := (qle_iff pT (by norm_num [D])).1 htl
  have hleR : rq (tailUN t6 r) ≤ rq (r.tailUb, D) := by unfold rq; exact_mod_cast hle
  rw [hv] at hleR
  unfold rq at hleR ⊢
  rw [qvR_pair] at hleR
  rw [cast_qD]
  unfold INB
  exact le_of_eq_of_le rfl hleR

/-! ## axis -/

theorem axXN_ge (sq : List ℕ) (hsq : sqOK sq = true) (t : Tab69) (ft : TabFacts t) (hhn : 0 < t.hn) (hhd : 0 < t.hd)
    (iZ : ℕ) (Z₀ : ℝ) (hZ : 0 < Z₀) (hiZ : 1 / Real.sqrt Z₀ ≤ (iZ : ℝ) / (D : ℕ)) (sDv : ℕ) :
    2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((j : ℕ) : ℤ)| *
          max 0 (Real.sqrt ((j : ℝ) / Z₀) - (sDv : ℝ) / ((D : ℕ) : ℝ) ^ 2) +
        4 / (π ^ 2 * ((t.hn : ℝ) / t.hd) * Real.sqrt ((4096 : ℕ) : ℝ)) / Real.sqrt Z₀ ≤
      rq (axXN sq t iZ sDv) := by
  -- round 6's `axU` with `r.iZ` replaced by `iZ`: build a Row69 carrying `iZ` and reuse `axU_ge`
  let r6 : Row69 := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, iZ, 0, 0, 0, [], 0, [], []⟩
  have h := axU_ge sq hsq t ft hhn hhd r6 Z₀ hZ hiZ sDv
  have e : axXN sq t iZ sDv = axU sq t r6 sDv := rfl
  unfold rq; rw [e]; exact h

theorem axis_soundN (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (hsq : sqOK sq = true) (t6 : Tab69) (r : RowNc)
    (ft : TabFacts t6) (hm : tab6Match t6 r = true) (hwd : 0 < r.wd) (hhn : 0 < r.hn) (hhd : 0 < r.hd)
    (hbS : r.b0 < r.S) (hZ : 0 < Z0N r) (hc : CertN r) (hcert : axYcertN r (Z0N r) = true)
    (hax : qle (axisVN sq t6 r) (r.axisUb, D) = true) (hAx : AxisLeG) (hAy : AxisYNB) :
    ∀ {Z : ℕ} {R : ℤ}, (decN pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      axisExG (decN pp r).xw (decN pp r).yw ((decN pp r).S - (decN pp r).b₀) Z R ≤
        (((r.axisUb : ℚ) / Dq : ℚ) : ℝ) := by
  intro Z R hZZ hR
  obtain ⟨e1, e2, e3, e4⟩ := tab6_eq t6 r hm
  have hhn6 : 0 < t6.hn := by rw [e3]; exact hhn
  have hhd6 : 0 < t6.hd := by rw [e4]; exact hhd
  rw [xw_decN, yw_decN, ← Z0N_eqN] at *
  have hh : (0 : ℝ) < (r.hn : ℝ) / r.hd := by
    have : (0 : ℝ) < r.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < r.hd := by exact_mod_cast hhd
    positivity
  have hx : EvenW (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) := xw_evenW hh
  have hy : EvenW (Ycoef aNB) := yw_evenW aNB_pos aNB_lt
  have hZR : (0 : ℝ) < (Z0N r : ℝ) := by exact_mod_cast hZ
  set s : ℝ := (((decN pp r).S : ℚ) : ℝ) - (((decN pp r).b₀ : ℚ) : ℝ) with hs
  have hsD : ((sDN r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = s := by
    rw [sDN_eq r hbS, hs]; show _ = ((((r.S : ℚ) / Dq : ℚ)) : ℝ) - ((((r.b0 : ℚ) / Dq : ℚ)) : ℝ); push_cast; ring
  have hs0 : 0 ≤ s := by rw [← hsD]; positivity
  have h1 := hAx _ _ hx hy hZZ hZ hR s
  refine h1.trans ?_
  -- the x side
  have hX1 := axis_tail_le (w := (r.wn : ℝ) / r.wd) hh 4096 (by norm_num) hZR hs0
  have hX2 := axXN_ge sq hsq t6 ft hhn6 hhd6 r.iZ _ hZR hc.iZ (sDN r)
  rw [e1, e2, e3, e4, hsD] at hX2
  -- the y side
  unfold axYcertN at hcert
  simp only [Bool.and_eq_true, Nat.ble_eq] at hcert
  obtain ⟨c1, c2⟩ := hcert
  have Dp := Dr_pos
  have hq0 : (0 : ℝ) ≤ (r.qA : ℝ) / (D : ℕ) := by positivity
  have hN0 : (r.N0 : ℝ) ≤ s ^ 2 * (Z0N r : ℝ) := by
    rw [← hsD]
    have k := (Nat.cast_le (α := ℝ)).2 c1
    simp only [eM, eS] at k
    unfold sDN; simp only [eM, eS]
    rw [Nat.cast_mul, Nat.cast_sub hbS.le]
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, Nat.cast_sub hbS.le] at k
    rw [show (((r.S : ℝ) - r.b0) * (D : ℕ) / ((D : ℕ) : ℝ) ^ 2) ^ 2 * (Z0N r : ℝ) =
        (((r.S : ℝ) - r.b0) * ((r.S : ℝ) - r.b0) * (Z0N r : ℝ)) / (((D : ℕ) : ℝ) * (D : ℕ)) by field_simp; ring]
    rw [le_div_iff₀ (by positivity)]; linarith
  have hq1 : 1 ≤ ((r.qA : ℝ) / (D : ℕ)) ^ 2 * (((r.N0 : ℝ) + 1) * (Z0N r : ℝ)) := by
    have k := (Nat.cast_le (α := ℝ)).2 c2
    simp only [eM, eA] at k; push_cast at k
    rw [div_pow, show ((r.qA : ℝ) ^ 2 / ((D : ℕ) : ℝ) ^ 2) * (((r.N0 : ℝ) + 1) * (Z0N r : ℝ)) =
        ((r.qA : ℝ) * r.qA * ((r.N0 + 1) * (Z0N r : ℝ))) / (((D : ℕ) : ℝ) * (D : ℕ)) by ring,
      le_div_iff₀ (by positivity)]
    linarith
  have hY := hAy hZ hs0 hN0 hq0 hq1
  -- the values at 0
  have hx0 : |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) 0| = (r.wn : ℝ) / r.wd := by
    simp only [coef, if_true]; exact abs_of_nonneg (by positivity)
  have hy0 : Ycoef aNB 0 = 2 * aNB / 3 := by unfold Ycoef; simp
  simp only [hx0, hy0]
  -- the check
  have pX : 0 < (axXN sq t6 r.iZ (sDN r)).2 := by
    unfold axXN; rw [forceN_eq]
    exact qadd_pos (by simp only [eP]; norm_num [D])
      (qmul_pos (qmul_pos ipi2_pos (by simp only [eM]; positivity)) (by norm_num [D]))
  have pw : 0 < (wqN r).2 := hwd
  have py : 0 < y0q.2 := by unfold y0q aDen; simp only [eM]; norm_num
  have pYq : 0 < (qmul (6, 1) (qmul NYw.YE (r.qA, D))).2 := qmul_pos one_pos (qmul_pos pos_YE (by norm_num [D]))
  have pA : 0 < (axisVN sq t6 r).2 := by
    unfold axisVN; rw [forceN_eq]; exact qadd_pos (qmul_pos py pX) (qmul_pos pw pYq)
  have hle := (qle_iff pA (by norm_num [D])).1 hax
  have hleR : rq (axisVN sq t6 r) ≤ rq (r.axisUb, D) := by unfold rq; exact_mod_cast hle
  unfold axisVN at hleR; rw [forceN_eq] at hleR
  unfold rq at hleR
  rw [qvR_add (qmul_pos py pX) (qmul_pos pw pYq), qvR_mul, qvR_mul, qvR_mul, qvR_mul, qvR_pair, qvR_pair,
    qvR_pair] at hleR
  have hy0v := y0q_val
  unfold rq at hy0v
  rw [hy0v] at hleR
  have hXv : ∑' j : ℤ, (if j = 0 then 0 else |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) j| *
      max 0 (Real.sqrt (|(j : ℝ)| / (Z0N r : ℝ)) - s)) ≤ ((qv (axXN sq t6 r.iZ (sDN r)) : ℚ) : ℝ) := by
    have := hX2; unfold rq at this; linarith
  have hapos := aNB_pos
  have hw0 : (0 : ℝ) ≤ (r.wn : ℝ) / r.wd := by positivity
  rw [cast_qD]
  have e6 : (((6 : ℕ) : ℝ) / ((1 : ℕ) : ℝ)) = 6 := by norm_num
  rw [e6] at hleR
  unfold rq at hY
  have hYYE : 6 * ((qv NYw.YE : ℚ) : ℝ) * ((r.qA : ℝ) / (D : ℕ)) = 6 * (((qv NYw.YE : ℚ) : ℝ) * ((r.qA : ℝ) / (D : ℕ))) := by
    ring
  rw [hYYE] at hY
  have h2a : (0 : ℝ) ≤ 2 * aNB / 3 := by positivity
  calc 2 * aNB / 3 * ∑' j : ℤ, (if j = 0 then 0 else |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) j| *
          max 0 (Real.sqrt (|(j : ℝ)| / (Z0N r : ℝ)) - s)) +
        (r.wn : ℝ) / r.wd * ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i * max 0 (Real.sqrt (|(i : ℝ)| / (Z0N r : ℝ)) - s))
      ≤ 2 * aNB / 3 * ((qv (axXN sq t6 r.iZ (sDN r)) : ℚ) : ℝ) +
        (r.wn : ℝ) / r.wd * (6 * (((qv NYw.YE : ℚ) : ℝ) * ((r.qA : ℝ) / (D : ℕ)))) := by
        gcongr
    _ ≤ (r.axisUb : ℝ) / (D : ℕ) := hleR

/-! ## The budget -/

theorem base_leN (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (t6 : Tab69) (r : RowNc) (ft : TailTab sq t6)
    (hm : tab6Match t6 r = true) (hhn : 0 < r.hn) (hhd : 0 < r.hd) (hwd : 0 < r.wd) :
    (decN pp r).base ≤ ((r.S : ℝ) / (D : ℕ)) * max 0 ((r.wn : ℝ) / r.wd + rq (massU t6) - (r.wn : ℝ) / r.wd * rq y0q) := by
  obtain ⟨e1, e2, e3, e4⟩ := tab6_eq t6 r hm
  have hhn6 : 0 < t6.hn := by rw [e3]; exact hhn
  have hhd6 : 0 < t6.hd := by rw [e4]; exact hhd
  have hU := tab_mass ft hhn6 hhd6
  rw [e1, e2, e3, e4] at hU
  unfold RowNB.base
  rw [xw_decN, yw_decN, (Ycoef_hasSum aNB_pos aNB_lt).tsum_eq]
  have hy0 : Ycoef aNB 0 = 2 * aNB / 3 := by unfold Ycoef; simp
  rw [hy0, y0q_val]
  have hS : (((decN pp r).S : ℚ) : ℝ) = (r.S : ℝ) / (D : ℕ) := cast_qD r.S
  have hw : (((decN pp r).w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := cast_q _ _
  rw [hS, hw]
  have Dp := Dr_pos
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine le_trans ?_ (le_max_right _ _)
  unfold rq at hU ⊢
  linarith

theorem budget_soundN (pp : List (ℕ × ℕ × ℕ)) (hpp : PPFactsN pp) (sq : List ℕ) (hsq : sqOK sq = true)
    (t6 : Tab69) (ht6 : tabOK sq t6 = true) (r : RowNc)
    (hwd : 0 < r.wd) (hhd : 0 < r.hd) (hhn : 0 < r.hn) (hbS : r.b0 < r.S) (hZbig : 8192 < Z0N r) (hc : CertN r)
    (hd : dirsEq r.dirs (primAllN 64) = true) (hlen : r.H.length = pp.length)
    (h5 : budgetOKN sq pp t6 r = true)
    (hout : OutNB) (hup : TabUp64) (hbm : TabBm64) (hbms : TabBms64) (hAx : AxisLeG) (hAy : AxisYNB) :
    (decN pp r).budget := by
  have hm0 := h5
  unfold budgetOKN at hm0
  simp only [forceQ_eq, Bool.and_eq_true] at hm0
  obtain ⟨⟨⟨hm, hloss⟩, htl, hcert, hax⟩, hfin⟩ := hm0
  rw [forceN_eq] at hcert
  -- the table facts
  have hhn6 : 0 < t6.hn := by rw [(tab6_eq t6 r hm).2.2.1]; exact hhn
  have hhd6 : 0 < t6.hd := by rw [(tab6_eq t6 r hm).2.2.2]; exact hhd
  have hwd6 : 0 < t6.wd := by rw [(tab6_eq t6 r hm).2.1]; exact hwd
  have ft : TabFacts t6 := tabOK_sound sq t6 hwd6 hhn6 hhd6 ht6
  have ft2 : TailTab sq t6 := tailTab_of_facts sq t6 ft (tabOK_sound2 sq t6 ht6) hsq
  have hZ : 0 < Z0N r := by omega
  refine ⟨((r.lossUb : ℚ) / Dq), ((r.axisUb : ℚ) / Dq), ((r.tailUb : ℚ) / Dq), rfl,
    loss_soundN pp r hwd hloss, tail_soundN pp sq hsq t6 r ft2 hm hhn hhd hZ hc htl hout hup hbm hbms,
    axis_soundN pp sq hsq t6 r ft hm hwd hhn hhd hbS hZ hc hcert hax hAx hAy, ?_⟩
  -- the final inequality
  have hbase := base_leN pp sq t6 r ft2 hm hhn hhd hwd
  have hjt := joint_soundN pp r hpp hlen hd hc.lZ
  have pw : 0 < (wqN r).2 := hwd
  have py : 0 < y0q.2 := by unfold y0q aDen; simp only [eM]; norm_num
  have pU := massU_pos t6 hhn6
  have pD : 0 < (r.S, D).2 := by norm_num [D]
  have pbase : 0 < (qmul (r.S, D) (qsub (qadd (wqN r) (massU t6)) (qmul (wqN r) y0q))).2 :=
    qmul_pos pD (qsub_pos (qadd_pos pw pU) (qmul_pos pw py))
  have pjt : 0 < (jointUN pp r).2 :=
    qadd_pos (qadd_pos (by norm_num [D]) (by simp only [eM]; norm_num [D])) (by simp only [eM]; norm_num [D])
  have ptm : 0 < (Nat.add (Nat.add (Nat.add r.lossUb r.axisUb) r.tailUb) r.mu, D).2 := by norm_num [D]
  have pa : 0 < aq.2 := by unfold aq aDen; norm_num
  have pg : 0 < (1, r.g).2 := by
    have := (lossOKN r); unfold lossOKN at hloss; simp only [Bool.and_eq_true, Nat.blt_eq] at hloss
    exact hloss.1.1
  have pR : 0 < (qmul (wqN r) (qmul (qmul aq aq) (1, r.g))).2 := qmul_pos pw (qmul_pos (qmul_pos pa pa) pg)
  have hle := (qle_iff (qadd_pos (qadd_pos pbase pjt) ptm) pR).1 hfin
  have hleR : rq (qadd (qadd (qmul (r.S, D) (qsub (qadd (wqN r) (massU t6)) (qmul (wqN r) y0q))) (jointUN pp r))
      (Nat.add (Nat.add (Nat.add r.lossUb r.axisUb) r.tailUb) r.mu, D)) ≤
      rq (qmul (wqN r) (qmul (qmul aq aq) (1, r.g))) := by unfold rq; exact_mod_cast hle
  unfold rq at hleR hbase hjt
  rw [qvR_add (qadd_pos pbase pjt) ptm, qvR_add pbase pjt, qvR_mul, qvR_sub (qadd_pos pw pU) (qmul_pos pw py),
    qvR_add pw pU, qvR_mul, qvR_mul, qvR_mul, qvR_mul] at hleR
  have ha := aq_val
  unfold rq at ha
  rw [ha] at hleR
  simp only [wqN, qvR_pair] at hleR
  have hS : (((decN pp r).S : ℚ) : ℝ) = (r.S : ℝ) / (D : ℕ) := cast_qD r.S
  have hw : (((decN pp r).w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := cast_q _ _
  have hmu : (((decN pp r).mu : ℚ) : ℝ) = (r.mu : ℝ) / (D : ℕ) := cast_qD r.mu
  have hgg : ((decN pp r).g : ℝ) = (r.g : ℝ) := rfl
  rw [hw, hmu, hgg, cast_qD, cast_qD, cast_qD]
  have e3 : (((Nat.add (Nat.add (Nat.add r.lossUb r.axisUb) r.tailUb) r.mu : ℕ)) : ℝ) / (D : ℕ) =
      (r.lossUb : ℝ) / (D : ℕ) + (r.axisUb : ℝ) / (D : ℕ) + (r.tailUb : ℝ) / (D : ℕ) + (r.mu : ℝ) / (D : ℕ) := by
    simp only [eA]; push_cast; ring
  rw [e3] at hleR
  have e4 : (r.wn : ℝ) / r.wd * (aNB * aNB * (((1 : ℕ) : ℝ) / (r.g : ℕ))) = (r.wn : ℝ) / r.wd * aNB ^ 2 / r.g := by
    push_cast; ring
  rw [e4] at hleR
  have hy0 := y0q_val
  unfold rq at hy0
  rw [hy0] at hbase
  linarith

end F12S.R8.NC

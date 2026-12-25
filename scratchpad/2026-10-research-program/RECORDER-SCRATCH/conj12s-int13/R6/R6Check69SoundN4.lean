import R6Check69N4C
import R6Check69SoundN4b
import R6Check69SoundG
import R6Check69SoundP

/-!
# Round 6, leg 10, N4 half (builder C): N4 (`Row.classes`) of a checked row

`classes_sound` (statement fixed in builder D's goals section): from `n4OK cls r = true`, the shared certificate
`ClsCert pp cls` (`cls69_cert` for the data of round 6) and the prime-power facts `PPFacts pp`, the conjunct
`classes` of `decode pp r`. Nothing depends on `M`. No `sorry`.
-/

namespace F12S.R6.C69

open F12S.R6 Finset

theorem n4Aux_get (pk th : ℕ) : ∀ (Hs : List ℕ) (cs : List (List ℕ)), n4Aux pk th Hs cs = true →
    Hs.length = cs.length ∧ ∀ (i h : ℕ), Hs[i]? = some h → th ≤ h ∧ grpWalk pk h 0 (nthL cs i) = true
  | [], [], _ => ⟨rfl, fun i h hh => by simp at hh⟩
  | [], _ :: _, hn => by simp [n4Aux] at hn
  | _ :: _, [], hn => by simp [n4Aux] at hn
  | H :: hs, g :: gs, hn => by
    simp only [n4Aux, Bool.and_eq_true, Nat.ble_eq] at hn
    obtain ⟨⟨h1, h2⟩, h3⟩ := hn
    obtain ⟨ih1, ih2⟩ := n4Aux_get pk th hs gs h3
    refine ⟨by simp [ih1], fun i h hh => ?_⟩
    cases i with
    | zero => simp at hh; subst hh; exact ⟨h1, h2⟩
    | succ i => exact ih2 i h (by simpa using hh)

theorem keysLN_get : ∀ (l : List Dir69) (j : ℕ) (e : Dir69), l[j]? = some e → (keysLN l)[j]? = some (e.L, e.N)
  | [], _, _, h => by simp at h
  | a :: l, 0, e, h => by simp at h; subst h; rfl
  | a :: l, j + 1, e, h => by simp only [keysLN, List.getElem?_cons_succ] at h ⊢; exact keysLN_get l j e h

/-- the decoded slope of a box direction is the slope at its index in `primAll 32` -/
theorem Cd_eq (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true)
    (D : ℕ × ℤ) (hD : D ∈ boxDirs I₀) : Row.Cd (decode pp r) D = (getC r.Cpk (pidxD D) : ℚ) / Dq := by
  obtain ⟨j, e, hj, hL, hN, hL1, hL2, hN1, hN2, -, hCd, -⟩ := find_dec pp r hd D hD
  rw [hCd]
  have hk := dirsEq_keys _ _ hd
  have h1 : (primAll 32)[j]? = some (e.L, e.N) := by rw [← hk]; exact keysLN_get _ j e hj
  have hg : Nat.gcd e.L e.N = 1 := by
    rw [mem_boxDirs, mem_primAll 32 le_rfl] at hD
    rw [hL, hN]; exact hD.1.2.2.2.2
  have h2 := pidx_ok hL1 hL2 hN1 hN2 hg
  have hjlt : j < (primAll 32).length := (List.getElem?_eq_some_iff.mp h1).1
  have hji : j = pidx e.L e.N := (List.getElem?_inj hjlt (primAll_nodup 32 le_rfl)).mp (by rw [h1, h2])
  unfold pidxD; rw [hji, hL, hN]

theorem sum_map_divD (l : List ℕ) (g : ℕ → ℕ) :
    (l.map (fun j => (g j : ℚ) / Dq)).sum = (((l.map g).sum : ℕ) : ℚ) / Dq := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, add_div]

theorem classes_sound (pp : List (ℕ × ℕ × ℕ)) (cls : List (List ℕ)) (r : Row69)
    (hpp : PPFacts pp) (hcert : ClsCert pp cls)
    (hd : dirsEq r.dirs (primAll 32) = true)
    (hC : ∀ D ∈ boxDirs I₀, Row.Cd (decode pp r) D ≤ (decode pp r).θ)
    (h4 : n4OK cls r = true) : (decode pp r).classes := by
  intro q hq hpq h5 v hv hcop
  rw [Finset.mem_range] at hv
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((hpp.mem q).mpr ⟨hq, hpq, h5⟩)
  obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp he
  obtain ⟨cl, hcq⟩ := hcert.2 i e hi
  have hmf := hpp.minFac e he
  obtain ⟨hlen, hget⟩ := n4Aux_get r.Cpk r.th r.H cls h4
  have hiH : i < r.H.length := by
    rw [hlen, hcert.1]; exact (List.getElem?_eq_some_iff.mp hi).1
  obtain ⟨h, hh⟩ : ∃ h, r.H[i]? = some h := ⟨r.H[i], List.getElem?_eq_getElem hiH⟩
  obtain ⟨hth, hw⟩ := hget i h hh
  rw [Hq_decode pp r hpp.nodup i e h hi hh]
  rw [Finset.sum_congr rfl (fun D hD => Cd_eq pp r hd D (Finset.mem_filter.mp hD).1)]
  have hDq := Dq_pos
  rcases certQ_sound hpq hmf hcq v hv hcop with h1 | ⟨c, hc, h2, hcond, hsum⟩
  · rcases ((boxDirs I₀).filter (fun D => (e.1 : ℤ) ∣ (D.1 : ℤ) + D.2 * v)).eq_empty_or_nonempty with hS | ⟨x, hx⟩
    · rw [hS, Finset.sum_empty]; positivity
    · have hSx : (boxDirs I₀).filter (fun D => (e.1 : ℤ) ∣ (D.1 : ℤ) + D.2 * v) = {x} :=
        Finset.eq_singleton_iff_unique_mem.mpr ⟨hx, fun y hy => Finset.card_le_one.mp h1 y hy x hx⟩
      rw [hSx, Finset.sum_singleton]
      have hxb := (Finset.mem_filter.mp hx).1
      rw [← Cd_eq pp r hd x hxb]
      refine (hC x hxb).trans ?_
      show (r.th : ℚ) / Dq ≤ (h : ℚ) / Dq
      exact div_le_div_of_nonneg_right (by exact_mod_cast hth) hDq.le
  · rw [hsum (fun j => (getC r.Cpk j : ℚ) / Dq), sum_map_divD]
    obtain ⟨hcl, -, -, hem⟩ := certQ_spec hcq
    have hok := emit_walk e.1 e.2.1 r.Cpk h cl (fun c hc => (hcl c hc).2) (by rw [hem]; exact hw) c hc h2 hcond
    exact div_le_div_of_nonneg_right (by exact_mod_cast hok) hDq.le

/-- the same, with the round-6 data -/
theorem classes_sound69 (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true)
    (hC : ∀ D ∈ boxDirs I₀, Row.Cd (decode pp69 r) D ≤ (decode pp69 r).θ)
    (h4 : n4OK cls69 r = true) : (decode pp69 r).classes :=
  classes_sound pp69 cls69 r pp69_facts cls69_cert hd hC h4

end F12S.R6.C69

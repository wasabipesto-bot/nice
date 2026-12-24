import R11C4a
import R11C1Count
import R11C2Over
import R11C3Arc

/-!
# Round 11, leg L23 (C4 `count_hit`), builder 4: part b, the count for given widths

`l23_main`: for a cube end of `2y` (`2y³ = 4Ph + v₀`, `h` odd) and a square end of `2·ys`, and widths
`H, S, R, J, V` (with or without the perturbation) that satisfy (i) the separation `|r·ys²|_P ≥ V` for
`1 ≤ |r| ≤ J`, (ii) the count closure "C1's main term with C2's bound exceeds C1's error", (iii) the room of the
square window for `2S − 1` addresses, and (iv) the room of the arc for `2R − 1` residues after the choice of
`k₀`, `C₀` (`l23_k0`), the two windows share a digit value (EB §§3 to 5). The proof: C1 `count2P` with C2
`overlap9` makes the weighted count positive; a term of positive weight is a congruence `Q(n) ≡ c₁ + p·ys²`
inside the supports; C3 `arc_hit` turns it into a digit collision.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

lemma l23_triW_nonneg (T : ℕ) (c x : ℤ) : 0 ≤ triW T c x := le_max_left _ _

lemma l23_triW_pos {T : ℕ} {c x : ℤ} (h : 0 < triW T c x) : |x - c| < (T : ℤ) := by
  unfold triW at h
  rcases lt_max_iff.mp h with h | h
  · exact absurd h (lt_irrefl _)
  · have h' : ((|x - c| : ℤ) : ℝ) < ((T : ℤ) : ℝ) := by
      rw [Int.cast_abs]; push_cast at h ⊢; linarith
    exact_mod_cast h'

lemma l23_triPer_nonneg (N R : ℕ) (z₀ z : ℤ) : 0 ≤ triPer N R z₀ z := by
  unfold triPer
  refine Finset.sum_nonneg (fun z' _ => ?_)
  split_ifs
  · exact l23_triW_nonneg _ _ _
  · exact le_rfl

lemma l23_triPer_pos {N R : ℕ} {z₀ z : ℤ} (h : 0 < triPer N R z₀ z) :
    ∃ z' : ℤ, |z' - z₀| < (R : ℤ) ∧ (z' - z) % (N : ℤ) = 0 := by
  by_contra hne
  push_neg at hne
  have : triPer N R z₀ z ≤ 0 := by
    unfold triPer
    refine Finset.sum_nonpos (fun z' _ => ?_)
    split_ifs with hc
    · by_contra hpos
      push_neg at hpos
      exact hne z' (l23_triW_pos hpos) hc
    · exact le_rfl
  linarith

lemma l23_triA_nonneg (H : ℕ) (pert : Bool) (n : ℤ) : 0 ≤ triA H pert n := by
  cases pert
  · simp only [triA, Bool.false_eq_true, ↓reduceIte]
    exact l23_triW_nonneg _ _ _
  · rw [triA, if_pos rfl]
    have h1 : triW (H / 2) 0 n ≤ triW H 0 n := by
      unfold triW
      apply max_le_max le_rfl
      have : ((H / 2 : ℕ) : ℝ) ≤ H := by exact_mod_cast Nat.div_le_self H 2
      linarith
    have h2 := l23_triW_nonneg (H / 2) 0 n
    linarith

lemma l23_triA_pos {H : ℕ} {pert : Bool} {n : ℤ} (h : 0 < triA H pert n) : |n| < (H : ℤ) := by
  have h' : 0 < triW H 0 n := by
    cases pert
    · simpa only [triA, Bool.false_eq_true, ↓reduceIte] using h
    · rw [triA, if_pos rfl] at h
      have := l23_triW_nonneg (H / 2) 0 n
      linarith
  have := l23_triW_pos h'
  simpa using this

lemma l23_pos3 {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (h : 0 < a * b * c) :
    0 < a ∧ 0 < b ∧ 0 < c := by
  refine ⟨lt_of_le_of_ne ha ?_, lt_of_le_of_ne hb ?_, lt_of_le_of_ne hc ?_⟩
  · intro h0; rw [← h0] at h; simp at h
  · intro h0; rw [← h0] at h; simp at h
  · intro h0; rw [← h0] at h; simp at h

lemma l23_pos_term {ι κ : Type*} (s : Finset ι) (t : Finset κ) (f : ι → κ → ℝ)
    (h : 0 < ∑ i ∈ s, ∑ j ∈ t, f i j) : ∃ i ∈ s, ∃ j ∈ t, 0 < f i j := by
  by_contra hne
  push_neg at hne
  have : ∑ i ∈ s, ∑ j ∈ t, f i j ≤ 0 :=
    Finset.sum_nonpos (fun i hi => Finset.sum_nonpos (fun j hj => hne i hi j hj))
  linarith

lemma l23_W_pos {W X Lov err a : ℝ} (hc : |W - a * X| ≤ err) (ho : Lov ≤ X) (ha : 0 ≤ a)
    (hcl : err < a * Lov) : 0 < W := by
  have h1 := (abs_le.mp hc).1
  have h2 := mul_le_mul_of_nonneg_left ho ha
  linarith

/-- the lift of a residue into `[σ, σ + N)` -/
lemma l23_lift {N σ z' Q : ℤ} (hN : 0 < N) (hσ0 : 0 ≤ σ) (hσN : σ < N) (hz1 : σ ≤ z') (hz2 : z' < σ + N)
    (hd : (z' - Q) % N = 0) : Q % N + (if σ ≤ Q % N then 0 else N) = z' := by
  have he : z' % N = Q % N := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hd
  by_cases hlt : z' < N
  · have h1 : z' % N = z' := Int.emod_eq_of_lt (by omega) hlt
    rw [← he, h1, if_pos hz1]
    ring
  · push_neg at hlt
    have h1 : z' % N = z' - N := by
      have e : z' = (z' - N) + N * 1 := by ring
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by omega)]
      ring
    rw [← he, h1, if_neg (by omega)]
    ring

set_option maxHeartbeats 1000000 in
theorem l23_main {P y ys Es : ℕ} {h v₀ εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hys : Odd ys) (hPy : ¬ (P : ℤ) ∣ (y : ℤ)) (hPys : ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2)
    (hrel : 2 * (y : ℤ) ^ 3 = 4 * P * h + v₀) (hh : Odd h) (hv0 : v₀ ≠ 0)
    (hεs : εs = 1 ∨ εs = -1)
    {H S R J V : ℕ} (pert : Bool) (hH1 : 1 ≤ H) (hHP : H ≤ P) (hHe : Even H)
    (hpert : pert = true → 4 ∣ H ∧ 9 * H ≤ 2 * P) (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R)
    (hRP : R ≤ P) (hJ1 : 1 ≤ J) (hJ : 1000 * J ≤ 2 * P) (hV1 : 1 ≤ V) (hV : 1000 * V ≤ 2 * P)
    (hsep : ∀ r n : ℤ, r ≠ 0 → |r| ≤ J → (V : ℤ) ≤ |r * (ys : ℤ) ^ 2 - n * P|)
    (hclose : (if pert then (849 / 1000 : ℝ) else 1) * √(P : ℝ) * H * S * R <
      (if pert then (7 / 8 : ℝ) else 1) * ((H : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ)) *
        ((S : ℝ) ^ 2 * (R : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ) -
          (R : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
          (S : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2)))
    (hsq : 2 * (S : ℤ) + 3 ≤ Es)
    (hLk : 0 ≤ hi - lo - 4 * ((H : ℤ) - 1) - 1)
    (hroom : max (32 * (P : ℤ) * |v₀| * ((H : ℤ) - 1))
        (max (2 * |4 * (P : ℤ) * v₀|) (16 * (P : ℤ) ^ 2 - |4 * (P : ℤ) * v₀| * (hi - lo - 4 * ((H : ℤ) - 1) - 1)) +
          8 * P * |v₀| + 16 * P * |v₀| * ((H : ℤ) - 1)) ≤ 8 * P * (2 * P - 8 - 2 * R)) :
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi := by
  intro hCW
  have hPpos : 0 < P := hP.pos
  have hP' : (0 : ℤ) < P := by exact_mod_cast hPpos
  have hP2' : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  have hPne2 : P ≠ 2 := by omega
  obtain ⟨hρ0, hρ4, hσ1, hσP, -, hhit⟩ := arc_hit hPpos hys hεs
  -- the choice of `k₀` and `C₀`
  obtain ⟨k₀, C₀, hk1, hk2, hδ₀⟩ := l23_k0 (P := (P : ℤ)) (Y := (y : ℤ) ^ 3)
    (κ₁ := (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (arcRho P ys εs + 1) + 4 * (P : ℤ) * arcSig P ys εs)
    (K1 := lo + 2 * ((H : ℤ) - 1)) (Lk := hi - lo - 4 * ((H : ℤ) - 1) - 1) hP' hrel hh hv0 hLk
  set ρ := arcRho P ys εs with hρdef
  set σ := arcSig P ys εs with hσdef
  set c₁ := arcC P ys εs with hc₁def
  set Y : ℤ := (y : ℤ) ^ 3 with hYdef
  set δ₀ : ℤ := 8 * (P : ℤ) * Y * k₀ + Y - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
    32 * (P : ℤ) ^ 2 * C₀ with hδ₀def
  replace hδ₀ : 2 * |δ₀| ≤ max (2 * |4 * (P : ℤ) * v₀|) (16 * (P : ℤ) ^ 2 - |4 * (P : ℤ) * v₀| *
      (hi - lo - 4 * ((H : ℤ) - 1) - 1)) + 8 * P * |v₀| := by
    have e : δ₀ = 8 * (P : ℤ) * Y * k₀ + (Y - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ) -
        32 * (P : ℤ) ^ 2 * C₀ := by rw [hδ₀def]; ring
    rw [e]
    exact hδ₀
  set w : ℤ := 8 * (P : ℤ) * |v₀| * ((H : ℤ) - 1) with hwdef
  have hw0 : 0 ≤ w := by
    have : (0 : ℤ) ≤ (H : ℤ) - 1 := by omega
    positivity
  have habs4 : |4 * (P : ℤ) * v₀| = 4 * (P : ℤ) * |v₀| := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℤ) < 4 * P)]
  -- the room of the arc
  set x1 : ℤ := max 0 (δ₀ + w) with hx1
  set x2 : ℤ := max 0 (w - δ₀) with hx2
  have hroom1 := le_trans (le_max_left _ _) hroom
  have hroom2 := le_trans (le_max_right _ _) hroom
  have hx12 : 2 * (x1 + x2) ≤ 8 * (P : ℤ) * (2 * P - 8 - 2 * R) := by
    have hδabs := abs_le.mp (le_refl |δ₀|)
    have hA1 : x1 + x2 ≤ max (2 * w) (|δ₀| + w) := by
      rcases le_total 0 (δ₀ + w) with h1 | h1 <;> rcases le_total 0 (w - δ₀) with h2 | h2
      · rw [hx1, hx2, max_eq_right h1, max_eq_right h2]
        exact le_max_of_le_left (by linarith)
      · rw [hx1, hx2, max_eq_right h1, max_eq_left h2]
        exact le_max_of_le_right (by linarith [le_abs_self δ₀])
      · rw [hx1, hx2, max_eq_left h1, max_eq_right h2]
        exact le_max_of_le_right (by linarith [neg_abs_le δ₀])
      · rw [hx1, hx2, max_eq_left h1, max_eq_left h2]
        exact le_max_of_le_left (by linarith)
    rcases le_total (2 * w) (|δ₀| + w) with hm | hm
    · rw [max_eq_right hm] at hA1
      have : 2 * |δ₀| ≤ max (2 * |4 * (P : ℤ) * v₀|) (16 * (P : ℤ) ^ 2 - |4 * (P : ℤ) * v₀| *
          (hi - lo - 4 * ((H : ℤ) - 1) - 1)) + 8 * P * |v₀| := hδ₀
      have e : 16 * (P : ℤ) * |v₀| * ((H : ℤ) - 1) = 2 * w := by rw [hwdef]; ring
      rw [e] at hroom2
      linarith
    · rw [max_eq_left hm] at hA1
      have e : 32 * (P : ℤ) * |v₀| * ((H : ℤ) - 1) = 4 * w := by rw [hwdef]; ring
      rw [e] at hroom1
      linarith
  have hδsmall : |δ₀| + w ≤ 8 * (P : ℤ) ^ 2 := by
    have : 2 * |δ₀| ≤ max (2 * |4 * (P : ℤ) * v₀|) (16 * (P : ℤ) ^ 2 - |4 * (P : ℤ) * v₀| *
        (hi - lo - 4 * ((H : ℤ) - 1) - 1)) + 8 * P * |v₀| := hδ₀
    have e : 16 * (P : ℤ) * |v₀| * ((H : ℤ) - 1) = 2 * w := by rw [hwdef]; ring
    rw [e] at hroom2
    have hPR : (0 : ℤ) ≤ (P : ℤ) * R := by positivity
    linarith
  -- the ceilings
  set c1 : ℤ := (x1 + 4 * P - 1) / (4 * P) with hc1
  set c2 : ℤ := (x2 + 4 * P - 1) / (4 * P) with hc2
  have hx10 : 0 ≤ x1 := le_max_left _ _
  have hx20 : 0 ≤ x2 := le_max_left _ _
  have hq1 := Int.emod_add_mul_ediv (x1 + 4 * P - 1) (4 * P)
  have hq2 := Int.emod_add_mul_ediv (x2 + 4 * P - 1) (4 * P)
  have hm1 : 0 ≤ (x1 + 4 * P - 1) % (4 * P) := Int.emod_nonneg _ (by omega)
  have hm1' : (x1 + 4 * P - 1) % (4 * P) < 4 * P := Int.emod_lt_of_pos _ (by omega)
  have hm2 : 0 ≤ (x2 + 4 * P - 1) % (4 * P) := Int.emod_nonneg _ (by omega)
  have hm2' : (x2 + 4 * P - 1) % (4 * P) < 4 * P := Int.emod_lt_of_pos _ (by omega)
  have hc1a : x1 ≤ 4 * P * c1 := by linarith
  have hc1b : 4 * P * c1 ≤ x1 + 4 * P - 1 := by linarith
  have hc2a : x2 ≤ 4 * P * c2 := by linarith
  have hc2b : 4 * P * c2 ≤ x2 + 4 * P - 1 := by linarith
  have hc10 : 0 ≤ c1 := by
    by_contra hneg; push_neg at hneg
    have : 4 * (P : ℤ) * c1 < 0 := mul_neg_of_pos_of_neg (by omega) hneg
    linarith
  have hc20 : 0 ≤ c2 := by
    by_contra hneg; push_neg at hneg
    have : 4 * (P : ℤ) * c2 < 0 := mul_neg_of_pos_of_neg (by omega) hneg
    linarith
  have hc12 : c1 + c2 ≤ 2 * P - 7 - 2 * R := by
    have h4 : 4 * (P : ℤ) * (c1 + c2) < 4 * P * (2 * P - 6 - 2 * R) := by linarith
    have := lt_of_mul_lt_mul_left h4 (by omega)
    omega
  -- the centres
  set p₀ : ℤ := As + S - 1 with hp₀
  set z₀ : ℤ := σ + 4 + c2 + R - 1 with hz₀
  -- C1 and C2
  have hA : ¬ (P : ℤ) ∣ 4 * Y := by
    intro hd
    have hPr : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
    rcases hPr.dvd_or_dvd hd with h4 | h4
    · have := Int.le_of_dvd (by norm_num) h4
      omega
    · exact hPy (hPr.dvd_of_dvd_pow h4)
  have hAB : Odd (4 * Y + (4 * Y * k₀ - 2 * Y + h)) := by
    obtain ⟨t, ht⟩ := hh
    exact ⟨2 * Y + 2 * Y * k₀ - Y + t, by rw [ht]; ring⟩
  have hys2 : Odd ((ys : ℤ) ^ 2) := (Int.odd_coe_nat ys |>.mpr hys).pow
  have hc := count2P hP hPne2 (A := 4 * Y) (B := 4 * Y * k₀ - 2 * Y + h) (Cc := Y * k₀ * (k₀ - 1) + C₀)
    (s := (ys : ℤ) ^ 2) (c := c₁) hA hAB hPys hys2 hH1 hHP hHe hS1 hSP hR1 hRP pert hpert p₀ z₀
  have ho := overlap9 hP hPne2 (c := c₁) hPys hys2 hS1 hSP hR1 hRP hJ1 hJ hV1 hV hsep p₀ z₀
  dsimp only at hc ho
  have hκ0 : 0 ≤ (if pert then (7 / 8 : ℝ) else 1) * ((H : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ)) := by
    split_ifs <;> positivity
  obtain ⟨n, hn, p, hp, hpos⟩ := l23_pos_term _ _ _ (l23_W_pos hc ho hκ0 hclose)
  split_ifs at hpos with hcond
  swap
  · exact absurd hpos (lt_irrefl _)
  obtain ⟨hpa, hpb, hpc⟩ := l23_pos3 (l23_triA_nonneg _ _ _) (l23_triW_nonneg _ _ _)
    (l23_triPer_nonneg _ _ _ _) hpos
  have hnH := l23_triA_pos hpa
  have hpS := l23_triW_pos hpb
  obtain ⟨z', hz'R, hz'd⟩ := l23_triPer_pos hpc
  -- the polynomial of C1 is the phase polynomial of C3
  have hQ : 4 * Y * n ^ 2 + (4 * Y * k₀ - 2 * Y + h) * n + (Y * k₀ * (k₀ - 1) + C₀) =
      Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀ := by ring
  rw [hQ] at hz'd hcond
  have hN : ((2 * P : ℕ) : ℤ) = 2 * (P : ℤ) := by push_cast; ring
  rw [hN] at hz'd hcond
  -- the lift of the residue is `z'`
  have hzlo : σ + 4 + c2 ≤ z' := by
    have := abs_lt.mp hz'R
    omega
  have hzhi : z' ≤ σ + 4 + c2 + 2 * R - 2 := by
    have := abs_lt.mp hz'R
    omega
  have hlift := l23_lift (N := 2 * (P : ℤ)) (σ := σ) (z' := z')
    (Q := Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) (by omega) (by omega) (by omega)
    (by omega) (by omega) hz'd
  -- the drift `δ(n) = δ₀ + 8P·v₀·n`
  have hnabs : |n| ≤ (H : ℤ) - 1 := by omega
  have hdrift : |8 * (P : ℤ) * v₀ * n| ≤ w := by
    rw [hwdef, abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℤ) < 8 * P)]
    exact mul_le_mul_of_nonneg_left hnabs (by positivity)
  have hdr := abs_le.mp hdrift
  have hδb := abs_le.mp (le_refl |δ₀|)
  have hzt1 : 4 * (P : ℤ) * (4 + c2) ≤ 4 * P * (z' - σ) :=
    mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hzt2 : 4 * (P : ℤ) * (z' - σ) ≤ 4 * P * (2 + c2 + 2 * R) :=
    mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hc12' : 4 * (P : ℤ) * (c1 + c2) ≤ 4 * P * (2 * P - 7 - 2 * R) :=
    mul_le_mul_of_nonneg_left hc12 (by omega)
  have hres := hhit y h v₀ k₀ C₀ n p hrel
    (show |δ₀ + 8 * (P : ℤ) * v₀ * n| ≤ 16 * (P : ℤ) ^ 2 by
      have hP2nn : (0 : ℤ) ≤ (P : ℤ) ^ 2 := by positivity
      rw [abs_le]; constructor <;> linarith [abs_nonneg δ₀, le_abs_self δ₀, neg_abs_le δ₀])
    (show 16 * (P : ℤ) ≤ 4 * (P : ℤ) * ((Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) % (2 * (P : ℤ)) +
        (if σ ≤ (Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) % (2 * (P : ℤ)) then 0 else 2 * (P : ℤ))
        - σ) + (δ₀ + 8 * (P : ℤ) * v₀ * n) by
      rw [hlift]
      have : w - δ₀ ≤ x2 := le_max_right _ _
      linarith)
    (show 4 * (P : ℤ) * ((Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) % (2 * (P : ℤ)) +
        (if σ ≤ (Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) % (2 * (P : ℤ)) then 0 else 2 * (P : ℤ))
        - σ) + (δ₀ + 8 * (P : ℤ) * v₀ * n) ≤ 8 * (P : ℤ) ^ 2 - 16 * (P : ℤ) by
      rw [hlift]
      have : δ₀ + w ≤ x1 := le_max_right _ _
      linarith)
    (show (Y * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀ - c₁ - p * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = 0
      from hcond)
  -- the collision lies in both windows
  have hpw := abs_lt.mp hpS
  have hnb := abs_le.mp hnabs
  apply hCW p (k₀ + 2 * n) (by omega) (by omega) (by omega) (by omega)
  exact hres

end F12S.R11

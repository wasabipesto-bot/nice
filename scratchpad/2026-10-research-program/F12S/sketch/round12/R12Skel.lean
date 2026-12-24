import R12Final

/-!
# Round 12 design sketch, part 5: the assembly of five consumer legs from the other frozen statements (`R12Skel`)

SKETCH FILE, an interface check and nothing else (`F12S/DESIGN-ROUND12.md` Part 4). Each `_skel` theorem has the
type of a frozen statement and is derived here from the frozen statements its leg consumes: every application
type-checks, so those statements fit together.

* `end_tested_skel` (F1b) from G0 `phase_Fq`, G1 `seg_high`, G2 `seg_low`;
* `pairs_skel` (C7) from C5 `odd_rel`, R1 `refl_int`, R2 `refl_half`, C6 `five`, N1b `tab_complete`;
* `count_end_skel` (K5) from K5a `count_setup`, K2 `quad2`, K4 `sep_noncube`, K3 `mass2`, K1 `count2` and the
  package's `Window.disjoint`;
* `end_row3_skel` (F3) from F1b `end_tested`, C7 `pairs`, K5 `count_end`;
* `interior_skel` (F4) from S1 `seg_x1`, S2 `seg_x7`, C7 `pairs`.

Every `sorry` in THIS file is a sub-goal of the named leg: integer arithmetic (2-parts, residues modulo 3, 4 and
512, sizes at `i ≥ 58`), and in `count_end_skel` one real inequality (the main term exceeds the error, so one
term of the count is positive). They are not frozen statements; the leg proves them inside its own file.
The remaining consumer legs (C0, C4, C4b, C5, C6: sums over frequencies) are checked by reading and by the
script `design12-work/chain.py` (design Part 4).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- F1b `end_tested`, from G0, G1, G2 -/
theorem end_tested_skel {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  have hm2 : 2 ≤ 9 * 2 ^ i := by
    have : 1 ≤ 2 ^ i := Nat.one_le_two_pow
    omega
  -- arithmetic of leg F1b: `E ≥ 8`
  have hE8 : 8 ≤ E39 (9 * 2 ^ i) := by sorry
  have hF : phase (9 * 2 ^ i) x =
      Fq (9 * 2 ^ i) ((x : ℤ) ^ 3) 0 1 ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) :=
    funext (phase_Fq (9 * 2 ^ i) x)
  -- arithmetic of leg F1b: the row (`x³ = d·Z`, `Z` odd, `3 ∤ Z` or `3 | Z`)
  have hrow' : ((d = 1 ∨ d = 8) ∧ ¬ (3 : ℤ) ∣ Zrow d y) ∨ (d = 9 ∧ (3 : ℤ) ∣ Zrow d y) := by sorry
  have hodd : Odd (Zrow d y) := by sorry
  have hX : ((x : ℤ) ^ 3) = (d : ℤ) * Zrow d y := by sorry
  rcases hend with hJ | hK
  · have hS := seg_low hm2 hx1 hxm hJ
    rw [hF] at hS
    exact ⟨-1, 3, -(E39 (9 * 2 ^ i) : ℤ), -1,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inr rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩
  · have hS := seg_high hm2 hx1 hxm hE8 hK
    rw [hF] at hS
    exact ⟨1, 1, 2, (E39 (9 * 2 ^ i) : ℤ) - 5,
      ⟨hi58, rfl, hrow', hodd, hX, hx1, hxm, Or.inl rfl, Or.inl rfl, dvd_zero _, by omega, hS⟩⟩

/-- C7 `pairs`, from C5, R1, R2, C6, N1b -/
theorem pairs_skel {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d := by
  obtain ⟨q, H, t, hq1, hq, ht, hco, hrel⟩ := odd_rel hT
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨h | h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  -- arithmetic of leg C7: `t = 0` would give `2^58 | q·Z` with `Z` odd and `q ≤ 143`
  have ht0 : t ≠ 0 := by sorry
  have h5 := five hT hq1 hq ht0 ht hco hrel
  -- R1: `q ≡ 2 (mod 4)` is impossible
  have hq4 : q % 4 ≠ 2 := by
    intro hq2
    -- arithmetic of leg C7: `q` even; `gcd(H, q) = 1` gives `H` odd; `Z` odd and `4 | m` give `t ≡ 2 (mod 4)`
    have hqe : Even q := by sorry
    have hHo : Odd H := by sorry
    have ht4 : t % 4 = 2 := by sorry
    -- sizes of leg C7: `7.1·9·700·143·81 ≤ 9·2^58` and `m/36 + 4·143·9 + 6 ≤ ⌈.0888m⌉`
    have hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ) := by sorry
    have hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m := by sorry
    exact refl_int hT.i58 hT.hm hd hT.hX hT.eta hT.lin hT.len hT.seg.cinj hqe hHo ht4 hrel hsize hroom
  -- R2: for `d = 8`, odd `q` is impossible
  have hq8 : d = 8 → 2 ∣ q := by
    intro hd8
    by_contra hodd
    obtain ⟨hc1, hη1, hc0⟩ := h8 hd8
    subst hc1 hη1 hc0
    -- arithmetic of leg C7: `q` odd, `Z` odd, `m` even give `t` odd
    have hqo : Odd q := by sorry
    have hto : Odd t := by sorry
    have hX8 : X = 8 * Z := by
      have h := hT.hX
      rw [hd8] at h
      exact_mod_cast h
    exact refl_half hT.i58 hT.hm hX8 hT.len hT.seg.cinj hqo hq hto ht hrel
  have hadm : Adm d q t.natAbs := by
    refine ⟨hq1, hq, ?_, ?_, ?_, ?_, ?_, ?_, hq4, hq8⟩
    · exact Int.natAbs_pos.2 ht0
    · -- `|t| ≤ 700`
      sorry
    · -- arithmetic of leg C7: `gcd(q, t) = gcd(q, m·H) = gcd(q, m) = gcd(q, 1152)` (`q ≤ 143 < 256`)
      sorry
    · -- arithmetic of leg C7: the 2-part of `t` is the 2-part of `q` (`Z` odd, `2^58 | m`)
      sorry
    · -- arithmetic of leg C7: `d = 9`: `3 | Z` and `3 | m`
      sorry
    · -- arithmetic of leg C7: `d ≠ 9`: `3 ∤ Z`, `3 ∤ q`, `3 | m`
      sorry
  exact ⟨q, H, t, hrel, hco, tab_complete hd hadm h5⟩

/-- K5 `count_end`, from K5a, K2, K4, K3, K1 -/
theorem count_end_skel {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) : False := by
  have hrow' := hrow
  obtain ⟨hy, hr⟩ := hrow'
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hr with ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  obtain ⟨ε, A, lo, hi, k₀, p₀, u₀, z₀, U, V, c, hW, hUV, hmatch⟩ :=
    count_setup hi58 hrow hx1 hxm hend hrel hco hmem
  -- sizes of leg K5: `P = 2^k ≥ 2^55`, `H₀ = ⌊P/10000⌋`, `S = ⌊.04P⌋`, `R = ⌊.06P⌋`
  have hk20 : 20 ≤ kcnt d i := by sorry
  have hP1 : 1 ≤ 2 ^ kcnt d i := Nat.one_le_two_pow
  have hH1 : 1 ≤ H0c (2 ^ kcnt d i) := by sorry
  have hHP : 1600 * H0c (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by sorry
  have hS1 : 1 ≤ Scn (2 ^ kcnt d i) := by sorry
  have hSP : Scn (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by sorry
  have hR1 : 1 ≤ Rcn (2 ^ kcnt d i) := by sorry
  have hRP : Rcn (2 ^ kcnt d i) ≤ 2 ^ kcnt d i := by sorry
  -- arithmetic of leg K5: `y` odd
  have hs : Odd ((y : ℤ) ^ 2) := by sorry
  have hcop : IsCoprime ((y : ℤ) ^ 2) ((2 ^ kcnt d i : ℕ) : ℤ) := by sorry
  -- (8) from K2, the separation from K4, the mass from K3, the count from K1
  have h8 := quad2 (k := kcnt d i) hH1 hHP (c := c) hUV
  have hsep := sep_noncube hi58 hd hy hrel hmem
  have hM := mass2 hk20 hs hsep u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
  have hcnt := count2 (P := 2 ^ kcnt d i) (H₀ := H0c (2 ^ kcnt d i)) (S := Scn (2 ^ kcnt d i))
    (R := Rcn (2 ^ kcnt d i)) hP1 hH1 hS1 hSP hR1 hRP hcop
    (fun j => U * (j * (j - 1) / 2) + V * j + c) u₀ z₀ ((Scn (2 ^ kcnt d i) : ℤ) + 1)
    (Bq := (H0c (2 ^ kcnt d i) : ℝ) * √((2 ^ kcnt d i : ℕ) : ℝ)) h8
  -- the real inequality of leg K5: by `hcnt` and `hM` the count is positive (`.05·H₀²S²R/P > H₀√P·S·R`), so one
  -- of its terms is: a solution of the congruence inside both triangles
  obtain ⟨j, h, hj, hh, hcong, hpos⟩ : ∃ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) ∧
      |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) ∧
      (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 ∧
      0 < triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) := by sorry
  obtain ⟨h1, h2, h3, h4, heq⟩ := hmatch j h hj hh hcong hpos
  exact hW.disjoint _ _ h3 h4 h1 h2 heq

/-- F3 `end_row3`, from F1b, C7, K5 -/
theorem end_row3_skel {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row39 9 x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    (3 * (y : ℤ) ^ 3) % 512 ∈ Lumen.NineDyadic.ends := by
  obtain ⟨ε, A, lo, hi, hT⟩ := end_tested hi58 hrow hx1 hxm hend
  obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs hT (fun _ => ⟨rfl, rfl, rfl⟩)
  by_cases h5 : (q, t.natAbs) ∈ NonCube 9
  · exact (count_end hi58 hrow hx1 hxm hend hrel hco h5).elim
  · -- arithmetic of leg F3: `(q, |t|) ∈ Tab 9`, `q ≠ 5`, `512 | m`: `3y³ ≡ ±t/q (mod 512)`, the ten residues
    sorry

/-- F4 `interior`, from S1, S2, C7 -/
theorem interior_skel {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors := by
  have hA1 : 1 ≤ 3 * A := by
    obtain ⟨k, hk⟩ := hA
    omega
  -- one segment: `Seg` to `Tested` to C7, then the residue step
  have key : ∀ (Z c₁ : ℤ) (c₀ : ℝ) (lo hi : ℤ), Odd Z → (3 : ℤ) ∣ Z → (27 : ℤ) ∣ c₁ →
      lo + (E39 (9 * 2 ^ i) : ℤ) - 7 ≤ hi →
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1 (Fq (9 * 2 ^ i) (9 * Z) c₁ (-1) c₀) lo hi →
      Z % 512 ∈ Lumen.NineDyadic.interiors := by
    intro Z c₁ c₀ lo hi hZo hZ3 hc hlen hS
    have hT : Tested i (9 * 2 ^ i) 9 (9 * Z) Z (3 * A) 1 1 c₁ (-1) c₀ lo hi :=
      ⟨hi58, rfl, Or.inr ⟨rfl, hZ3⟩, hZo, by norm_num, hA1, hAm, Or.inl rfl, Or.inr rfl,
        (by norm_num : ((9 : ℕ) : ℤ) ∣ 27).trans hc, hlen, hS⟩
    obtain ⟨q, H, t, hrel, hco, hmem⟩ := pairs hT (fun h => absurd h (by decide))
    -- arithmetic of leg F4: `(q, |t|) ∈ Tab 9`, `512 | m`: `Z ≡ ±t/q (mod 512)`, the fourteen residues
    sorry
  obtain ⟨c₁, c₀, hc, hS1⟩ := seg_x1 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨c₇, c₀', hc7, hS7⟩ := seg_x7 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  constructor
  · have hX : (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) = 9 * Lumen.NineDyadic.middle A C := by
      unfold Lumen.NineDyadic.middle; ring
    rw [hX] at hS7
    -- arithmetic of leg F4: `A` odd gives `Z₇` odd; `3 | Z₇`; the segment has `min(u, v) − 4 ≥ E − 6` positions
    exact key _ c₇ c₀' _ _ (by sorry) (by sorry) hc7 (by omega) hS7
  · have hX : (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) = 9 * Lumen.NineDyadic.middle C A := by
      unfold Lumen.NineDyadic.middle; ring
    rw [hX] at hS1
    exact key _ c₁ c₀ _ _ (by sorry) (by sorry) hc (by omega) hS1

/-- the types of the five skeletons are the types of the frozen statements -/
example : @end_tested_skel = @end_tested := rfl
example : @pairs_skel = @pairs := rfl
example : @count_end_skel = @count_end := rfl
example : @end_row3_skel = @end_row3 := rfl
example : @interior_skel = @interior := rfl

end F12S.R12

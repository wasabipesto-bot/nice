import R12V3Lem

/-!
# Round 12, leg L23 (V2 `arc_all`), builder 4: the period six of `arcLen` in `i` (`R12V2Per`)

ND §5, "Table": "This is periodic in i with period six because gl⁴ | 63m, so replacing m by 64m leaves b₀ and z
unchanged modulo gl." With `m = 150994944·T₆` (`= 9·2^i`, `T₆ = 2^(i−24)`) and `q²ρ₄ = 1024`:
`b₀(64m) = b₀(m) + N₁`, `z(64m) = z(m) + N₂`, both `N` integers divisible by `48g`; hence every field of `arcLen`
is unchanged (the fields are named in `R12V3Lem`).
-/

namespace F12S.R12

open Real F12S Lumen.Address

/-- `b₀(64m) − b₀(m) = 63α²m` -/
theorem v2_b0_shift {q h : ℕ} {e ρ4 : ℤ} (hQ : v3_Q q ρ4) (T6 : ℕ) :
    v3_b0 (150994944 * (64 * T6)) q h e =
      v3_b0 (150994944 * T6) q h e + ((64512 * h ^ 2 * |e| ^ 2 * ρ4 * (16 * T6) : ℤ) : ℚ) := by
  unfold v3_Q at hQ
  unfold v3_b0 v3_al
  rcases hQ with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;>
  · have hq : (q : ℚ) = ((q : ℤ) : ℚ) := by norm_cast
    rw [hq, h1]
    push_cast
    ring

/-- `z(64m) − z(m) = 4095α³m²k₀ + 189α²emk₀ + 63α³m` -/
theorem v2_z_shift {q h : ℕ} {e ρ4 κ16 : ℤ} {k₀ : ℕ} (hQ : v3_Q q ρ4) (T6 : ℕ) :
    v3_z (150994944 * (64 * T6)) q h e κ16 k₀ =
      v3_z (150994944 * T6) q h e κ16 k₀ +
        ((4095 * 3 * 2 ^ 20 * q * ρ4 ^ 2 * h ^ 3 * |e| ^ 3 * (16 * T6) ^ 2 * k₀ +
          189 * 1024 * ρ4 * h ^ 2 * |e| ^ 2 * e * (16 * T6) * k₀ +
          21 * h ^ 3 * |e| ^ 3 * q * ρ4 ^ 2 * (16 * T6) : ℤ) : ℚ) := by
  unfold v3_Q at hQ
  unfold v3_z v3_al
  rcases hQ with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;>
  · have hq : (q : ℚ) = ((q : ℤ) : ℚ) := by norm_cast
    rw [hq, h1]
    push_cast
    ring

/-- the period: `arcLen` at `64m` equals `arcLen` at `m` -/
theorem v2_period {q h : ℕ} {e side κ16 ρ4 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hQ : v3_Q q ρ4)
    (he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2) (T6 : ℕ) :
    arcLen (150994944 * (64 * T6)) q h e side κ16 k₀ a₀ c₀ mv =
      arcLen (150994944 * T6) q h e side κ16 k₀ a₀ c₀ mv := by
  set m' := 150994944 * (64 * T6) with hm'
  set m := 150994944 * T6 with hm
  have hq32 : (q : ℤ) ∣ 32 := by
    unfold v3_Q at hQ
    rcases hQ with ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ | ⟨h1, -⟩ <;> rw [h1] <;> norm_num
  obtain ⟨q', hq'⟩ := hq32
  have hge : e ^ 2 = |e| ^ 2 := (sq_abs e).symm
  have he0 : e ^ 2 ≠ 0 := by rcases he with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  set N1 : ℤ := 64512 * h ^ 2 * |e| ^ 2 * ρ4 * (16 * T6) with hN1
  set N2 : ℤ := 4095 * 3 * 2 ^ 20 * q * ρ4 ^ 2 * h ^ 3 * |e| ^ 3 * (16 * T6) ^ 2 * k₀ +
          189 * 1024 * ρ4 * h ^ 2 * |e| ^ 2 * e * (16 * T6) * k₀ +
          21 * h ^ 3 * |e| ^ 3 * q * ρ4 ^ 2 * (16 * T6) with hN2
  have hb := v2_b0_shift (h := h) (e := e) hQ T6
  have hz := v2_z_shift (h := h) (e := e) (κ16 := κ16) (k₀ := k₀) hQ T6
  rw [← hN1] at hb
  rw [← hN2] at hz
  have hfr : Int.fract (v3_b0 m' q h e) = Int.fract (v3_b0 m q h e) := by rw [hb, Int.fract_add_intCast]
  have hfl : ⌊v3_b0 m' q h e⌋ = ⌊v3_b0 m q h e⌋ + N1 := by rw [hb, Int.floor_add_intCast]
  have hfz : Int.fract (v3_z m' q h e κ16 k₀) = Int.fract (v3_z m q h e κ16 k₀) := by
    rw [hz, Int.fract_add_intCast]
  have hflz : ⌊v3_z m' q h e κ16 k₀⌋ = ⌊v3_z m q h e κ16 k₀⌋ + N2 := by rw [hz, Int.floor_add_intCast]
  have hdl : v3_dl m' q h e side κ16 k₀ a₀ c₀ = v3_dl m q h e side κ16 k₀ a₀ c₀ + (N2 - side * N1) := by
    unfold v3_dl v3_off; rw [hflz, hfl]; ring
  obtain ⟨t, ht⟩ : 48 * e ^ 2 ∣ N2 - side * N1 := by
    rw [hge]
    refine ⟨4095 * 2 ^ 16 * q * ρ4 ^ 2 * h ^ 3 * |e| * (16 * T6) ^ 2 * k₀ +
      4032 * ρ4 * h ^ 2 * e * (16 * T6) * k₀ + 7 * h ^ 3 * |e| * q * ρ4 ^ 2 * T6 -
      side * 1344 * h ^ 2 * ρ4 * (16 * T6), ?_⟩
    rw [hN1, hN2]; ring
  have hdvd : e ^ 2 ∣ v3_dl m' q h e side κ16 k₀ a₀ c₀ ↔ e ^ 2 ∣ v3_dl m q h e side κ16 k₀ a₀ c₀ := by
    rw [hdl, ht, show 48 * e ^ 2 * t = e ^ 2 * (48 * t) by ring]
    exact dvd_add_left (dvd_mul_right _ _)
  have hcut : v3_cut m' q h e side = v3_cut m q h e side := by unfold v3_cut; rw [hfr]
  rw [v3_arcLen, v3_arcLen]
  by_cases hd : e ^ 2 ∣ v3_dl m q h e side κ16 k₀ a₀ c₀
  · have hp0 : v3_p0 m' q h e side κ16 k₀ a₀ c₀ = v3_p0 m q h e side κ16 k₀ a₀ c₀ := by
      unfold v3_p0
      rw [hdl, ht, show v3_dl m q h e side κ16 k₀ a₀ c₀ + 48 * e ^ 2 * t =
        v3_dl m q h e side κ16 k₀ a₀ c₀ + e ^ 2 * (48 * t) by ring, Int.add_mul_ediv_left _ _ he0,
        Int.add_mul_emod_self_left]
    have hst : v3_start m' q h e side κ16 k₀ a₀ c₀ = v3_start m q h e side κ16 k₀ a₀ c₀ := by
      unfold v3_start; rw [hp0, hfr]
    rw [if_pos (hdvd.mpr hd), if_pos hd]
    unfold v3_hi v3_lo
    rw [hcut, hfz, hst]
  · rw [if_neg (fun h' => hd (hdvd.mp h')), if_neg hd]

/-! ## The 108 shapes -/

/-- the shapes `(q, h, e)` of `Shape39`, in the order of `design12-work/arc.py` -/
def v2_shapes : List (ℕ × ℕ × ℤ) := [
    (1, 0, 1), (1, 1, 1), (1, 2, 1), (4, 1, 1), (4, 3, 1), (4, 5, 1), (4, 7, 1), (4, 9, 1),
    (4, 11, 1), (1, 1, -1), (1, 2, -1), (1, 3, -1), (4, 1, -1), (4, 3, -1), (4, 5, -1), (4, 7, -1),
    (4, 9, -1), (4, 11, -1), (4, 1, 2), (4, 3, 2), (4, 5, 2), (8, 1, 2), (8, 3, 2), (8, 5, 2),
    (8, 7, 2), (8, 9, 2), (8, 11, 2), (16, 1, 2), (16, 3, 2), (16, 5, 2), (16, 7, 2), (16, 9, 2),
    (16, 11, 2), (16, 13, 2), (16, 15, 2), (16, 17, 2), (16, 19, 2), (16, 21, 2), (16, 23, 2), (32, 1, 2),
    (32, 3, 2), (32, 5, 2), (32, 7, 2), (32, 9, 2), (32, 11, 2), (32, 13, 2), (32, 15, 2), (32, 17, 2),
    (32, 19, 2), (32, 21, 2), (32, 23, 2), (32, 25, 2), (32, 27, 2), (32, 29, 2), (32, 31, 2), (32, 33, 2),
    (32, 35, 2), (32, 37, 2), (32, 39, 2), (32, 41, 2), (32, 43, 2), (32, 45, 2), (32, 47, 2), (4, 1, -2),
    (4, 3, -2), (4, 5, -2), (8, 1, -2), (8, 3, -2), (8, 5, -2), (8, 7, -2), (8, 9, -2), (8, 11, -2),
    (16, 1, -2), (16, 3, -2), (16, 5, -2), (16, 7, -2), (16, 9, -2), (16, 11, -2), (16, 13, -2), (16, 15, -2),
    (16, 17, -2), (16, 19, -2), (16, 21, -2), (16, 23, -2), (32, 1, -2), (32, 3, -2), (32, 5, -2), (32, 7, -2),
    (32, 9, -2), (32, 11, -2), (32, 13, -2), (32, 15, -2), (32, 17, -2), (32, 19, -2), (32, 21, -2), (32, 23, -2),
    (32, 25, -2), (32, 27, -2), (32, 29, -2), (32, 31, -2), (32, 33, -2), (32, 35, -2), (32, 37, -2), (32, 39, -2),
    (32, 41, -2), (32, 43, -2), (32, 45, -2), (32, 47, -2)]

instance v2_decShape (q h : ℕ) (e : ℤ) : Decidable (Shape39 q h e) := by
  unfold Shape39; infer_instance

theorem v2_shape_dec : ∀ q ∈ [1, 4, 8, 16, 32], ∀ h ∈ List.range 97, ∀ e ∈ ([1, -1, 2, -2] : List ℤ),
    Shape39 q h e → (q, h, e) ∈ v2_shapes := by
  decide +kernel

theorem v2_shape_mem {q h : ℕ} {e : ℤ} (hsh : Shape39 q h e) : (q, h, e) ∈ v2_shapes := by
  have hq : q ∈ [1, 4, 8, 16, 32] := by
    obtain ⟨hqe, -⟩ := hsh
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
  have he : e ∈ ([1, -1, 2, -2] : List ℤ) := by
    obtain ⟨hqe, -⟩ := hsh
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have hh : h ∈ List.range 97 := by
    obtain ⟨hqe, hh3, -⟩ := hsh
    rw [List.mem_range]
    have h1 : (1 : ℤ) ≤ |e| := by rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rcases h1 with rfl | rfl <;> norm_num
    have h2 : (q : ℤ) ≤ 32 := by rcases hqe with ⟨-, h2⟩ | ⟨-, h2⟩ <;> omega
    have h3 : (h : ℤ) ≤ 96 := by nlinarith
    omega
  exact v2_shape_dec q hq h hh e he hsh

/-- one table entry gives a certificate -/
theorem v2_pick {L : List (ℕ × ℕ × ℤ × ℤ × ℕ × Bool × Bool × Bool)} {i0 : ℕ} {side : ℤ}
    (hT : ∀ c ∈ L, ArcOK (9 * 2 ^ i0) c.1 c.2.1 c.2.2.1 side c.2.2.2.1 c.2.2.2.2.1 c.2.2.2.2.2.1
      c.2.2.2.2.2.2.1 c.2.2.2.2.2.2.2)
    (hP : L.map (fun c => (c.1, c.2.1, c.2.2.1)) = v2_shapes) {q h : ℕ} {e : ℤ} (hm : (q, h, e) ∈ v2_shapes) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i0) q h e side κ16 k₀ a₀ c₀ mv := by
  rw [← hP] at hm
  obtain ⟨c, hc, hce⟩ := List.mem_map.mp hm
  obtain ⟨cq, ch, ce, cκ, ck, ca, cc, cm⟩ := c
  simp only [Prod.mk.injEq] at hce
  obtain ⟨rfl, rfl, rfl⟩ := hce
  exact ⟨cκ, ck, ca, cc, cm, hT _ hc⟩

/-- `ArcOK` at `9·2^(i+6)` equals `ArcOK` at `9·2^i` (i ≥ 58) -/
theorem v2_step {i q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi : 58 ≤ i) (hsh : Shape39 q h e) :
    ArcOK (9 * 2 ^ (i + 6)) q h e side κ16 k₀ a₀ c₀ mv ↔ ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  obtain ⟨ρ4, hQ⟩ : ∃ ρ4 : ℤ, v3_Q q ρ4 := by
    obtain ⟨hqe, -⟩ := hsh
    have : q = 1 ∨ q = 4 ∨ q = 8 ∨ q = 16 ∨ q = 32 := by rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
    unfold v3_Q
    rcases this with rfl | rfl | rfl | rfl | rfl
    · exact ⟨1024, by norm_num⟩
    · exact ⟨64, by norm_num⟩
    · exact ⟨16, by norm_num⟩
    · exact ⟨4, by norm_num⟩
    · exact ⟨1, by norm_num⟩
  have he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2 := by
    obtain ⟨hqe, -⟩ := hsh
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have h1 : 9 * 2 ^ i = 150994944 * 2 ^ (i - 24) := by
    have : 2 ^ i = 2 ^ 24 * 2 ^ (i - 24) := by rw [← pow_add]; congr 1; omega
    rw [this]; ring
  have h2 : 9 * 2 ^ (i + 6) = 150994944 * (64 * 2 ^ (i - 24)) := by
    rw [pow_add, ← mul_assoc, h1]; ring
  unfold ArcOK
  rw [h1, h2, v2_period hQ he]

end F12S.R12

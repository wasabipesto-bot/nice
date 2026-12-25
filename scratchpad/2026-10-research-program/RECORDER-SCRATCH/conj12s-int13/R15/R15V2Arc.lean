import R12V2Per
import R15V2T58
import R15Defs

/-!
# Round 15, leg V2 (`R15V2Arc`): TD §7.1, "Table": the 32 certificates and their period one

PROVED leg of round 15 (`F12S/DESIGN-ROUND15.md` Part 3; the statement is frozen and untouched). Model modules:
`R12V2Per` (`v2_period`, `v2_step`, `v2_shape_mem`, `v2_pick`, here with the suffix `41`) and `R12V2Arc`; the 32
cases at `i = 58` are the theorems `v2_T58p`, `v2_T58n` of the generated module `R15V2T58` (with `v2_P58p`,
`v2_P58n`, `v2_shape_dec41`); the period is ONE (`ArcOK41` at `3·2^(i+1)` equals `ArcOK41` at `3·2^i`: with
`m = 3·2^24·T`, doubling `m` shifts `b₀` and `z` by integers divisible by `8g`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-! ## The fields of `arcLen41` (round 12's `v3_` fields of `arcLen`, with `α = h|e|/q`, `l = 8`, width `.084`) -/

def v2_al41 (q h : ℕ) (e : ℤ) : ℚ := ((h : ℚ) * ((|e| : ℤ) : ℚ)) / (q : ℚ)

def v2_b041 (m q h : ℕ) (e : ℤ) : ℚ := v2_al41 q h e ^ 2 * (m : ℚ) + 2 * v2_al41 q h e * (e : ℚ)

def v2_off41 (m q h : ℕ) (e side : ℤ) : ℤ :=
  side * (⌊v2_b041 m q h e⌋ - e ^ 2) - (if side < 0 then 1 else 0)

def v2_cut41 (m q h : ℕ) (e side : ℤ) : ℚ :=
  if side < 0 then Int.fract (v2_b041 m q h e) else 1 - Int.fract (v2_b041 m q h e)

def v2_z41 (m q h : ℕ) (e κ16 : ℤ) (k₀ : ℕ) : ℚ :=
  (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
    (v2_al41 q h e ^ 3 * (m : ℚ) ^ 2 + 3 * v2_al41 q h e ^ 2 * (e : ℚ) * (m : ℚ) +
      3 * v2_al41 q h e * ((e ^ 2 : ℤ) : ℚ)) * (k₀ : ℚ) +
    v2_al41 q h e ^ 3 * (m : ℚ) + 3 * v2_al41 q h e ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16

def v2_dl41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  ⌊v2_z41 m q h e κ16 k₀⌋ + (if c₀ then 1 else 0) - v2_off41 m q h e side - (if a₀ then 1 else 0)

def v2_p041 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  (v2_dl41 m q h e side κ16 k₀ a₀ c₀ / e ^ 2) % 8

def v2_start41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℚ :=
  Int.fract (Int.fract (v2_b041 m q h e) * ((v2_p041 m q h e side κ16 k₀ a₀ c₀ : ℚ) - (side : ℚ)) +
    (side : ℚ) * v2_al41 q h e ^ 2)

def v2_lo41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  max (max 0 (if a₀ then v2_cut41 m q h e side else 0))
    (max (if c₀ then 1 - Int.fract (v2_z41 m q h e κ16 k₀) else 0)
      (v2_start41 m q h e side κ16 k₀ a₀ c₀ - (if mv then 1 else 0)))

def v2_hi41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  min (min 1 (if a₀ then 1 else v2_cut41 m q h e side))
    (min (if c₀ then 1 else 1 - Int.fract (v2_z41 m q h e κ16 k₀))
      (v2_start41 m q h e side κ16 k₀ a₀ c₀ + 84 / 1000 * ((e ^ 2 : ℤ) : ℚ) - (if mv then 1 else 0)))

theorem v2_arcLen41 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) :
    arcLen41 m q h e side κ16 k₀ a₀ c₀ mv =
      if e ^ 2 ∣ v2_dl41 m q h e side κ16 k₀ a₀ c₀ then
        v2_hi41 m q h e side κ16 k₀ a₀ c₀ mv - v2_lo41 m q h e side κ16 k₀ a₀ c₀ mv else -1 := rfl

/-- the shapes' constants: `q²ρ = 256` -/
def v2_Q41 (q ρ : ℤ) : Prop :=
  (q = 1 ∧ ρ = 256) ∨ (q = 4 ∧ ρ = 16) ∨ (q = 8 ∧ ρ = 4) ∨ (q = 16 ∧ ρ = 1)

/-! ## The period one (`m = 3·2^24·T`, `T = 2^(i−24)`) -/

/-- `b₀(2m) − b₀(m) = α²m` -/
theorem v2_b0_shift41 {q h : ℕ} {e ρ : ℤ} (hQ : v2_Q41 q ρ) (T : ℕ) :
    v2_b041 (50331648 * (2 * T)) q h e =
      v2_b041 (50331648 * T) q h e + ((196608 * h ^ 2 * |e| ^ 2 * ρ * T : ℤ) : ℚ) := by
  unfold v2_Q41 at hQ
  unfold v2_b041 v2_al41
  rcases hQ with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;>
  · have hq : (q : ℚ) = ((q : ℤ) : ℚ) := by norm_cast
    rw [hq, h1]
    push_cast
    ring

/-- `z(2m) − z(m) = 3α³m²k₀ + 3α²emk₀ + α³m` -/
theorem v2_z_shift41 {q h : ℕ} {e ρ κ16 : ℤ} {k₀ : ℕ} (hQ : v2_Q41 q ρ) (T : ℕ) :
    v2_z41 (50331648 * (2 * T)) q h e κ16 k₀ =
      v2_z41 (50331648 * T) q h e κ16 k₀ +
        ((3 * 768 * 50331648 * q * ρ ^ 2 * h ^ 3 * |e| ^ 3 * T ^ 2 * k₀ +
          3 * 196608 * ρ * h ^ 2 * |e| ^ 2 * e * T * k₀ +
          768 * h ^ 3 * |e| ^ 3 * q * ρ ^ 2 * T : ℤ) : ℚ) := by
  unfold v2_Q41 at hQ
  unfold v2_z41 v2_al41
  rcases hQ with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;>
  · have hq : (q : ℚ) = ((q : ℤ) : ℚ) := by norm_cast
    rw [hq, h1]
    push_cast
    ring

/-- the period: `arcLen41` at `2m` equals `arcLen41` at `m` -/
theorem v2_period41 {q h : ℕ} {e side κ16 ρ : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hQ : v2_Q41 q ρ)
    (he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2) (T : ℕ) :
    arcLen41 (50331648 * (2 * T)) q h e side κ16 k₀ a₀ c₀ mv =
      arcLen41 (50331648 * T) q h e side κ16 k₀ a₀ c₀ mv := by
  set m' := 50331648 * (2 * T) with hm'
  set m := 50331648 * T with hm
  have hge : e ^ 2 = |e| ^ 2 := (sq_abs e).symm
  have he0 : e ^ 2 ≠ 0 := by rcases he with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  set N1 : ℤ := 196608 * h ^ 2 * |e| ^ 2 * ρ * T with hN1
  set N2 : ℤ := 3 * 768 * 50331648 * q * ρ ^ 2 * h ^ 3 * |e| ^ 3 * T ^ 2 * k₀ +
          3 * 196608 * ρ * h ^ 2 * |e| ^ 2 * e * T * k₀ +
          768 * h ^ 3 * |e| ^ 3 * q * ρ ^ 2 * T with hN2
  have hb := v2_b0_shift41 (h := h) (e := e) hQ T
  have hz := v2_z_shift41 (h := h) (e := e) (κ16 := κ16) (k₀ := k₀) hQ T
  rw [← hN1] at hb
  rw [← hN2] at hz
  have hfr : Int.fract (v2_b041 m' q h e) = Int.fract (v2_b041 m q h e) := by rw [hb, Int.fract_add_intCast]
  have hfl : ⌊v2_b041 m' q h e⌋ = ⌊v2_b041 m q h e⌋ + N1 := by rw [hb, Int.floor_add_intCast]
  have hfz : Int.fract (v2_z41 m' q h e κ16 k₀) = Int.fract (v2_z41 m q h e κ16 k₀) := by
    rw [hz, Int.fract_add_intCast]
  have hflz : ⌊v2_z41 m' q h e κ16 k₀⌋ = ⌊v2_z41 m q h e κ16 k₀⌋ + N2 := by rw [hz, Int.floor_add_intCast]
  have hdl : v2_dl41 m' q h e side κ16 k₀ a₀ c₀ = v2_dl41 m q h e side κ16 k₀ a₀ c₀ + (N2 - side * N1) := by
    unfold v2_dl41 v2_off41; rw [hflz, hfl]; ring
  obtain ⟨t, ht⟩ : 8 * e ^ 2 ∣ N2 - side * N1 := by
    rw [hge]
    refine ⟨14495514624 * q * ρ ^ 2 * h ^ 3 * |e| * T ^ 2 * k₀ +
      73728 * ρ * h ^ 2 * e * T * k₀ + 96 * h ^ 3 * |e| * q * ρ ^ 2 * T -
      side * 24576 * h ^ 2 * ρ * T, ?_⟩
    rw [hN1, hN2]; ring
  have hdvd : e ^ 2 ∣ v2_dl41 m' q h e side κ16 k₀ a₀ c₀ ↔ e ^ 2 ∣ v2_dl41 m q h e side κ16 k₀ a₀ c₀ := by
    rw [hdl, ht, show 8 * e ^ 2 * t = e ^ 2 * (8 * t) by ring]
    exact dvd_add_left (dvd_mul_right _ _)
  have hcut : v2_cut41 m' q h e side = v2_cut41 m q h e side := by unfold v2_cut41; rw [hfr]
  rw [v2_arcLen41, v2_arcLen41]
  by_cases hd : e ^ 2 ∣ v2_dl41 m q h e side κ16 k₀ a₀ c₀
  · have hp0 : v2_p041 m' q h e side κ16 k₀ a₀ c₀ = v2_p041 m q h e side κ16 k₀ a₀ c₀ := by
      unfold v2_p041
      rw [hdl, ht, show v2_dl41 m q h e side κ16 k₀ a₀ c₀ + 8 * e ^ 2 * t =
        v2_dl41 m q h e side κ16 k₀ a₀ c₀ + e ^ 2 * (8 * t) by ring, Int.add_mul_ediv_left _ _ he0,
        Int.add_mul_emod_self_left]
    have hst : v2_start41 m' q h e side κ16 k₀ a₀ c₀ = v2_start41 m q h e side κ16 k₀ a₀ c₀ := by
      unfold v2_start41; rw [hp0, hfr]
    rw [if_pos (hdvd.mpr hd), if_pos hd]
    unfold v2_hi41 v2_lo41
    rw [hcut, hfz, hst]
  · rw [if_neg (fun h' => hd (hdvd.mp h')), if_neg hd]

/-- every shape is in the list `v2_shapes41` -/
theorem v2_shape_mem41 {q h : ℕ} {e : ℤ} (hsh : Shape41 q h e) : (q, h, e) ∈ v2_shapes41 := by
  have hq : q ∈ [1, 4, 8, 16] := by
    obtain ⟨hqe, -⟩ := hsh
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
  have he : e ∈ ([1, -1, 2, -2] : List ℤ) := by
    obtain ⟨hqe, -⟩ := hsh
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have hh : h ∈ List.range 17 := by
    obtain ⟨hqe, hh3, -⟩ := hsh
    rw [List.mem_range]
    have h1 : (1 : ℤ) ≤ |e| := by rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rcases h1 with rfl | rfl <;> norm_num
    have h2 : (q : ℤ) ≤ 16 := by rcases hqe with ⟨-, h2⟩ | ⟨-, h2⟩ <;> omega
    have h3 : (h : ℤ) ≤ 16 := by nlinarith
    omega
  exact v2_shape_dec41 q hq h hh e he hsh

/-- one table entry gives a certificate -/
theorem v2_pick41 {L : List (ℕ × ℕ × ℤ × ℤ × ℕ × Bool × Bool × Bool)} {i0 : ℕ} {side : ℤ}
    (hT : ∀ c ∈ L, ArcOK41 (3 * 2 ^ i0) c.1 c.2.1 c.2.2.1 side c.2.2.2.1 c.2.2.2.2.1 c.2.2.2.2.2.1
      c.2.2.2.2.2.2.1 c.2.2.2.2.2.2.2)
    (hP : L.map (fun c => (c.1, c.2.1, c.2.2.1)) = v2_shapes41) {q h : ℕ} {e : ℤ}
    (hm : (q, h, e) ∈ v2_shapes41) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ i0) q h e side κ16 k₀ a₀ c₀ mv := by
  rw [← hP] at hm
  obtain ⟨c, hc, hce⟩ := List.mem_map.mp hm
  obtain ⟨cq, ch, ce, cκ, ck, ca, cc, cm⟩ := c
  simp only [Prod.mk.injEq] at hce
  obtain ⟨rfl, rfl, rfl⟩ := hce
  exact ⟨cκ, ck, ca, cc, cm, hT _ hc⟩

/-- `ArcOK41` at `3·2^(i+1)` equals `ArcOK41` at `3·2^i` (`i ≥ 58`) -/
theorem v2_step41 {i q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi : 58 ≤ i) (hsh : Shape41 q h e) :
    ArcOK41 (3 * 2 ^ (i + 1)) q h e side κ16 k₀ a₀ c₀ mv ↔ ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  obtain ⟨ρ, hQ⟩ : ∃ ρ : ℤ, v2_Q41 q ρ := by
    obtain ⟨hqe, -⟩ := hsh
    have : q = 1 ∨ q = 4 ∨ q = 8 ∨ q = 16 := by rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
    unfold v2_Q41
    rcases this with rfl | rfl | rfl | rfl
    · exact ⟨256, by norm_num⟩
    · exact ⟨16, by norm_num⟩
    · exact ⟨4, by norm_num⟩
    · exact ⟨1, by norm_num⟩
  have he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2 := by
    obtain ⟨hqe, -⟩ := hsh
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have h1 : 3 * 2 ^ i = 50331648 * 2 ^ (i - 24) := by
    have : 2 ^ i = 2 ^ 24 * 2 ^ (i - 24) := by rw [← pow_add]; congr 1; omega
    rw [this]; ring
  have h2 : 3 * 2 ^ (i + 1) = 50331648 * (2 * 2 ^ (i - 24)) := by
    rw [pow_add, ← mul_assoc, h1]; ring
  unfold ArcOK41
  rw [h1, h2, v2_period41 hQ he]

/-- V2 `arc_all41` (TD §7.1, "Table"): every shape has a certificate on both sides, for every `i ≥ 58` (the
32 cases at `i = 58` by evaluation, and the period one of `ArcOK41` in `i`). Round 12's `arc_all` -/
theorem arc_all41 {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape41 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  have hm := v2_shape_mem41 hsh
  have hbase : ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ 58) q h e side κ16 k₀ a₀ c₀ mv := by
    rcases hside with rfl | rfl
    · exact v2_pick41 v2_T58p v2_P58p hm
    · exact v2_pick41 v2_T58n v2_P58n hm
  have key : ∀ t : ℕ,
      ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ (58 + t)) q h e side κ16 k₀ a₀ c₀ mv := by
    intro t
    induction t with
    | zero => exact hbase
    | succ t ih =>
      obtain ⟨κ, k, a, c, v, hh⟩ := ih
      refine ⟨κ, k, a, c, v, ?_⟩
      rw [show 58 + (t + 1) = (58 + t) + 1 by ring]
      exact (v2_step41 (by omega) hsh).mpr hh
  have h := key (i - 58)
  rw [show 58 + (i - 58) = i by omega] at h
  exact h

end F12S.R15

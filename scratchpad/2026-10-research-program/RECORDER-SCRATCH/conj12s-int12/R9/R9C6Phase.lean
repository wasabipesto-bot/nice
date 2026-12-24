import R9C6Phase18
import R9C5Tent
import R9B2SplitA

/-!
# Round 9, leg L11: C6 `phase_main` (TL §3 whole) (`R9C6Phase`)

`phase_main_H hC5 hK …` is the frozen `phase_main` (`sketch/round9/R9Layer.lean`) with two explicit hypotheses
(rule 3): `hC5 : l11_C5Type` (C5 `tent_shift`, `R9C5Tent`) and `hK` (B1 `series_U2`, third conjunct,
`R9B2Split`). Route: A1 `masterTL` at `(wR, hR)`, `a = aTL`; its `R′ ≡ R (mod m)`; origin aliases and line modes by
`l11_charge` (TL (8)–(10)) and C5 against layer I's `inner62`; off-line modes by Lemma C, the axes and (6);
every `√r/T` into `√M(w + u)/T₀`; the tails `k > 32`, `|j| > R₀`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

set_option maxHeartbeats 2000000 in
/-- C6 `phase_main` against the explicit hypotheses C5 (`hC5`) and B1's `K` bound (`hK`) -/
theorem phase_main_H (hC5 : l11_C5Type)
    (hK : (∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) ≤ LayerI.C62.KU)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) (hS : ¬ Small4 m x) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
    (hLN : (L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)) :
    let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
      KR ≤ LayerI.C62.KU ∧
      LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR := by
  intro r u₀
  have hm0 : 0 < m := by omega
  have hL2 : L ≤ 2 := by rcases hLN with ⟨h, _⟩ | ⟨h, _⟩ <;> omega
  have hN9 : n.natAbs ≤ 9 := by rcases hLN with ⟨_, h⟩ | ⟨_, h⟩ <;> omega
  have hh : (0 : ℝ) < LayerI.C62.hR := by unfold LayerI.C62.hR; norm_num
  have hhw : LayerI.C62.hR ≤ LayerI.C62.wR := by unfold LayerI.C62.hR LayerI.C62.wR; norm_num
  have hw0 : (0 : ℝ) ≤ LayerI.C62.wR := by linarith
  have harc : LayerI.C62.wR + LayerI.C62.hR < 1 / 10 - 5 / 16000000 := by
    unfold LayerI.C62.hR LayerI.C62.wR; norm_num
  have ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - aTL := by
    unfold aTL
    have hmr : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
    rw [show (1 : ℝ) / 2 - (1 / 2 - 1 / 1000000000) = 1 / 1000000000 by norm_num]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith)
  obtain ⟨R', hR', k₀, hA1⟩ := masterTL hm hx1 hxm hco hL l11_aTL_pos ha2 hh hhw harc
  have hRR := l11_R_unique hco hR hR'
  have hr' : rN m R' L n = r := l11_rN_congr hRR L n
  have hu' := l11_u0_congr hm0 hRR L n
  set w := LayerI.C62.wR with hwdef
  set h := LayerI.C62.hR with hhdef
  set u := ∑' j : ℤ, if j = 0 then 0 else |coef w h j| with hudef
  set D1 := ∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * |coef w h j| with hD1def
  set K := ∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i with hKdef
  have hY0 := Ycoef_nonneg l11_aTL_pos (by unfold aTL; norm_num : aTL ≤ 1 / 2)
  have hu0 : 0 ≤ u := tsum_nonneg (fun j => by split_ifs; exact le_rfl; exact abs_nonneg _)
  have hD10 : 0 ≤ D1 := tsum_nonneg (fun j => by split_ifs; exact le_rfl; positivity)
  have hK0 : 0 ≤ K := tsum_nonneg (fun i => by
    split_ifs; exact le_rfl; exact mul_nonneg (Real.sqrt_nonneg _) (hY0 _))
  have huU : u ≤ LayerI.C62.uU := (F12S.R8.S.u_le_uU (a := w) hh).trans (le_of_eq rfl)
  have hDU : D1 ≤ LayerI.C62.D1U := (F12S.R8.S.u1_le_u1U (a := w) hh).trans (le_of_eq rfl)
  refine ⟨u, D1, K, hu0, huU, hD10, hDU, hK0, hK, ?_⟩
  -- everything in terms of `R′`
  have hu'' : ((((L : ℤ) + n * R') / Int.gcd (m : ℤ) ((L : ℤ) + n * R')) % (rN m R' L n : ℤ)).toNat = u₀ := hu'
  rw [← hr', ← hu'']
  set r' := rN m R' L n with hr'def
  set u₀' : ℕ := ((((L : ℤ) + n * R') / Int.gcd (m : ℤ) ((L : ℤ) + n * R')) % (r' : ℤ)).toNat with hu₀'
  set N := n.natAbs with hNdef
  set T := Tw m with hTdef
  set sq : ℝ := √(m : ℝ) / T with hsq
  set tailJ : ℝ := 2 / (3 * π ^ 4 * LayerI.C62.aR ^ 2 * ((LayerI.C62.Rr L : ℝ) - 32 * L - 1) ^ 3) with htailJ
  set S : ℕ → ℝ := fun k => ∑ i ∈ range (2 * LayerI.C62.Rr L + 1), LayerI.C62.inner62 L N r' u₀' k i with hSdef
  set G : ℕ → ℝ := fun k => ∑' j, l11_G m L N r' u₀' k j with hGdef
  have hJ : ∀ k, k ≤ 32 → G k ≤ S k + tailJ := fun k hk =>
    (l11_jsum hC5 hm L N r' u₀' k hk hL1 hL2 (l11_rN_pos hm0 R' L n)).2
  -- A1, with its two sums bounded
  have hA1' : w * aTL ^ 2 ≤
      (∑' s : ℤ, if s = 0 then 0 else
        w * Hs aTL s * Hs aTL (-s) * fejQ T (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) +
      ∑' ij : ℤ × ℤ, (if ij = 0 then 0 else ∑' s, l11_term m x R' k₀ w h ij s) := hA1
  have hO := l11_origin hm hco hS hR' hL1 hL2 hn hcop hN9 hC5 k₀ hw0
  have hS1 := l11_S1_bound hm hco hS hR' hL1 hL2 hn hcop hN9 hC5 k₀ hh hhw
  have hser := (l11_main_series (m := m) R' hL1 hn (w := w) hh).2
  have hmain : ∀ j ∈ range 32, l11_main m R' L n w h ((j : ℤ) + 1) =
      |coef w h (((j : ℤ) + 1) * n)| * G (j + 1) := by
    intro j hj
    rw [mem_range] at hj
    unfold l11_main
    have hne : (j : ℤ) + 1 ≠ 0 := by omega
    have hab : ((j : ℤ) + 1).natAbs = j + 1 := by omega
    rw [if_neg hne, hab, if_pos (by omega)]
    push_cast
    rfl
  rw [sum_congr rfl hmain] at hser
  -- the line sum against S
  have hline : ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| * G (j + 1) ≤
      ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| * S (j + 1) +
        (∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)|) * tailJ := by
    rw [sum_mul, ← sum_add_distrib]
    apply sum_le_sum
    intro j hj
    rw [mem_range] at hj
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left (hJ (j + 1) (by omega)) (abs_nonneg _)
  have hlw := l11_line_weights' (w := w) hh hn
  rw [← mul_sum] at hlw
  have htailJ0 : 0 ≤ tailJ := by
    rw [htailJ]
    have : (32 * L + 32 : ℝ) ≤ LayerI.C62.Rr L := by
      unfold LayerI.C62.Rr; push_cast
      exact_mod_cast (le_max_right 64 (32 * L + 32))
    have : 0 < (LayerI.C62.Rr L : ℝ) - 32 * L - 1 := by linarith
    positivity
  have hG0 := hJ 0 (by norm_num)
  -- the off-line sum, the √ bucket, the constants
  have hbS := (l11_b_hasSum (w := w) (x := fun j => |coef w h j|) (Y := Ycoef aTL)
    √((r' * max L N : ℕ) : ℝ) hw0 (xw_evenW hh) (yw_evenW l11_aTL_pos (by unfold aTL; norm_num))).tsum_eq
  beta_reduce at hbS
  rw [hbS] at hS1
  have hsqM := l11_sq_le hm
  have hMR : ((LayerI.C62.M : ℕ) : ℝ) = 1000000000 := by unfold LayerI.C62.M; norm_num
  have hY0e := l11_Y0_eq
  have hve := l11_v_eq
  -- the goal
  unfold LayerI.C62.lhs62 LayerI.C62.Cc LayerI.C62.Dc LayerI.C62.tail62
  rw [sum_range_succ']
  have hwt0 : LayerI.C62.wt 0 N = w := by rw [hwdef]; unfold LayerI.C62.wt; simp
  rw [hwt0]
  have hwts : ∀ j : ℕ, LayerI.C62.wt (j + 1) N = 2 * |coef w h (((j : ℤ) + 1) * n)| := fun j => l11_wt_succ hn j
  simp only [hwts]
  rw [l11_aR_eq, ← hY0e, ← hve, hMR]
  have hsum2 : ∑ j ∈ range 32, 2 * |coef w h (((j : ℤ) + 1) * n)| * S (j + 1) =
      2 * ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| * S (j + 1) := by
    rw [mul_sum]; apply sum_congr rfl; intro j _; ring
  have hS' : ∀ j, (∑ i ∈ range (2 * LayerI.C62.Rr L + 1), LayerI.C62.inner62 L N r' u₀' (j + 1) i) = S (j + 1) :=
    fun j => rfl
  simp only [hS'] at *
  rw [hsum2]
  have hsqB : sq * (w + u) ≤ √(1000000000 : ℝ) / LayerI.C62.T0 * (w + u) := by
    rw [hMR] at hsqM
    exact mul_le_mul_of_nonneg_right hsqM (by linarith)
  have hYc : 0 ≤ Ycoef aTL 0 := hY0 0
  have hsq0 : 0 ≤ sq := by positivity
  have hwY : 0 ≤ w * Ycoef aTL 0 * sq := by positivity
  have e2048 : 2 * (LayerI.C62.YR / (π * (N : ℝ) * (L : ℝ) ^ 2) / 2048) =
      LayerI.C62.YR / (π * (N : ℝ) * (L : ℝ) ^ 2 * 32 ^ 2) := by
    field_simp; ring
  rw [e2048] at hser
  try rw [← hwdef]
  try simp only [← hudef, ← hD1def, ← hKdef] at hS1
  set v := ∑' i : ℤ, if i = 0 then 0 else Ycoef aTL i with hvdef
  set Y0 := Ycoef aTL 0 with hY0def
  set D := √((r' * max L N : ℕ) : ℝ) with hDdef
  set C := ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| with hCdef
  set A := ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| * G (j + 1) with hAdef
  set B := ∑ j ∈ range 32, |coef w h (((j : ℤ) + 1) * n)| * S (j + 1) with hBdef
  set S0e := ∑' s : ℤ, (if s = 0 then 0 else
      w * Hs aTL s * Hs aTL (-s) * fejQ T (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) with hS0e
  set S1e := ∑' ij : ℤ × ℤ, (if ij = 0 then 0 else ∑' s, l11_term m x R' k₀ w h ij s) with hS1e
  set YRt := LayerI.C62.YR / (π * (N : ℝ) * (L : ℝ) ^ 2 * 32 ^ 2) with hYRt
  have hO' : S0e ≤ w * G 0 + w * Y0 * sq := by
    have h1 : S0e ≤ w * (G 0 + Y0 * sq) := hO
    linarith [mul_add w (G 0) (Y0 * sq), mul_assoc w Y0 sq]
  have hS1' : S1e ≤ ∑' k : ℤ, l11_main m R' L n w h k +
      ((K * w + Y0 * D1) / √(1000000000 : ℝ) + (K * u + D1 * v) / √(1000000000 : ℝ) * D) +
      (sq * (w + u) - w * Y0 * sq) := by
    have h1 := hS1
    have e1 : ((K * w + Y0 * D1) + D * (K * u + v * D1)) / √(1000000000 : ℝ) =
        (K * w + Y0 * D1) / √(1000000000 : ℝ) + (K * u + D1 * v) / √(1000000000 : ℝ) * D := by ring
    have e2 : sq * ((w + u) - w * Y0) = sq * (w + u) - w * Y0 * sq := by ring
    rw [e1, e2] at h1
    exact h1
  have p1 : w * G 0 ≤ w * S 0 + w * tailJ := by
    have := mul_le_mul_of_nonneg_left hG0 hw0; rw [mul_add] at this; exact this
  have p2 : 2 * (C * tailJ) ≤ u * tailJ := by
    calc 2 * (C * tailJ) = (2 * C) * tailJ := by ring
      _ ≤ u * tailJ := mul_le_mul_of_nonneg_right hlw htailJ0
  have htJ : (w + u) * 2 / (3 * π ^ 4 * aTL ^ 2 * ((LayerI.C62.Rr L : ℝ) - 32 * L - 1) ^ 3) =
      w * tailJ + u * tailJ := by rw [htailJ, l11_aR_eq]; ring
  have ha2' : √(1000000000 : ℝ) * (w + u) / LayerI.C62.T0 = √(1000000000 : ℝ) / LayerI.C62.T0 * (w + u) := by ring
  have hA1'' : w * aTL ^ 2 ≤ S0e + S1e := hA1'
  have hser' : ∑' k : ℤ, l11_main m R' L n w h k ≤ 2 * A + YRt := hser
  have hline' : A ≤ B + C * tailJ := hline
  have hS0g : (∑ i ∈ range (2 * LayerI.C62.Rr L + 1), LayerI.C62.inner62 L N r' u₀' 0 i) = S 0 := rfl
  rw [hS0g, htJ, ha2']
  linarith

/-- C6 `phase_main` (TL §3 whole): for a long unit digit outside TL §4's families, with the line of B4 and
`(L, N) ∈ {(1, 1…9), (2, 1)}`, the layer-I case `(L, N, r, u₀)` FAILS for admissible series values, i.e.
`w·a² ≤ lhs62` (`u₀ = ((L + nR)/gcd(m, L + nR)) mod r`) -/
theorem phase_main {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) (hS : ¬ Small4 m x) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
    (hLN : (L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)) :
    let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
      KR ≤ LayerI.C62.KU ∧
      LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR :=
  phase_main_H (fun hm t => tent_shift hm t) series_U2.2.2.1 hm hx1 hxm hco hL hS hR hL1 hn hcop hsm hLN

end F12S.R9

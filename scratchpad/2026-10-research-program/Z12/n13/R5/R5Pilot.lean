import SparseAll
import LowExterior
import Fam.Active
import Family
import Transfer

/-!
# N13-R5 pilot (ours)

The two adapters of the R5 design, compiled against the tree's build (read-only) and the
contributed `linear-guard` modules `Guard`, `Clearing`, `Components`, `Transfer`, `Family`
(unmodified, compiled elsewhere, read-only):

1. wiring (1), the clearing: Lumen's `Cleared` gives the package's `Cleared`; the field `bridge`
   of `Sites Φ` for every family whose least whole component grows (`bridge_field_grow`);
2. wiring (2), the transfer: `high_first` replaced by Lumen's `weighted` (`high_first_drift`),
   and the package's per-step rate at depth d supplied with 1/N(d) = `loss d` for every base
   all of whose whole components are at least 2^1024 (`transferRateAt_const`, `loss_eq`).
-/
noncomputable section

namespace Niceness.SparseWork
open Finset Real Audit Audit.Joint

/-- Lumen's reduced representative is a point of the package's coprime spectrum. -/
theorem cleared_of_lumen {p : Params} {b a : ℕ}
    (h : Lumen.LinearGuard.Cleared b a (height p b)) : Cleared p b a := by
  intro q hq hqH r
  obtain ⟨j, t, z, hjt, htH, hc, hb, e⟩ := Lumen.LinearGuard.spectrum h hq hqH r
  refine ⟨freq (j, t), Finset.mem_image.mpr ⟨(j, t), ?_, rfl⟩, z, ?_⟩
  · simp only [fractions, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    exact ⟨⟨by omega, by omega⟩, hjt, hc, hb⟩
  · rw [e]; rfl

/-- The contribution's local guard and height are the package's. -/
theorem lumen_guard (p : Params) (b : ℕ) : Lumen.LinearGuard.guard p.η b = guard p b := rfl

theorem lumen_height (p : Params) (b : ℕ) : Lumen.LinearGuard.height p.C₀ b = height p b := rfl

/-- The constant alternative: every component at least e^(4C₀/η) clears every cut of the window. -/
theorem clearedCuts_const {p : Params} {b : ℕ} (hC : p.C₀ = rate) (h0 : 0 < p.η)
    (hη : p.η ≤ 1/20) (hb : b ≠ 0) (hs : 20 ≤ p.η*b)
    (hK : ∀ q : ℕ, q.Prime → q ∣ b →
      Real.exp (4*p.C₀/p.η) ≤ ((q^b.factorization q : ℕ) : ℝ)) :
    ClearedCuts p b := by
  intro w hw
  have hC0 : (0:ℝ) ≤ p.C₀ := by rw [hC]; unfold rate; norm_num
  apply cleared_of_lumen
  rw [← lumen_height, ← lumen_guard]
  exact Lumen.LinearGuard.clear hb (fun q hq hqb =>
    Lumen.LinearGuard.constant hC0 h0 hη hs (by rw [lumen_guard]; exact hw) (hK q hq hqb))

/-- Wiring (1): the field `bridge` of `Sites Φ` for a family whose least whole component grows. -/
theorem bridge_field_grow {Φ : BaseFamily}
    (hg : ∀ K : ℕ, ∃ N : ℕ, ∀ b ∈ Φ, N ≤ b → ∀ q ∈ b.primeFactors, K ≤ q ^ b.factorization q) :
    ∀ p : Params, p.C₀ = rate → 0 < p.η → p.η ≤ 1/20 → BridgeInput Φ p (density p) := by
  refine bridge_field_of (fun p hC h0 hη => ?_)
  have hC0 : (0:ℝ) ≤ p.C₀ := by rw [hC]; unfold rate; norm_num
  have hgr : Lumen.LinearGuard.grows (fun b => b ∈ Φ) := by
    intro K
    obtain ⟨N, hN⟩ := hg K
    exact ⟨N + 1, fun b hb hf q hq hqb =>
      hN b hf (by omega) q (Nat.mem_primeFactors.mpr ⟨hq, hqb, by omega⟩)⟩
  obtain ⟨N, hN⟩ := Lumen.LinearGuard.inputs (fun b => b ∈ Φ) hgr hC0 h0 hη
  exact ⟨N, fun b hf hb w hw => cleared_of_lumen ((hN b hb hf).2.1 w hw)⟩

end Niceness.SparseWork

namespace Niceness.Audit.Low
open Finset Completion C3 Exterior
variable {b : ℕ}

/-- Wiring (2): `high_first` replaced by Lumen's weighted drift; the per-step bound `loss (i+1)`
is a hypothesis on every subinventory. -/
theorem high_first_drift {b g : ℕ} {ν : Fin b → ℕ} (hν : D ν ≤ 4) (hsize : size ν = b)
    (hb : 0 < b)
    (hstep : ∀ μ : Fin b → ℕ, D μ ≤ 4 → size μ ≤ b → ∀ i, 1152 ≤ i →
      b + 4*(i+1) ≤ 2*size μ →
      |normalized μ (i+1) - normalized μ i| ≤ Lumen.LinearGuard.loss (i+1))
    (hcut : 1152 ≤ g) (hr : 8*g ≤ b) {a : ℝ} (hh : high ν g ≤ 2*a) :
    |mixed ν g g - mixed ν g 1152| ≤ 2*a/1000 := by
  rw [expose_high hb, expose_high hb]
  have hw0 : ∀ n ∈ A b, 0 ≤ weight ν (heads b g n) / mass (size ν) b (2*g) := by
    intro n _; unfold weight mass; positivity
  have hmass : ∑ n ∈ A b, weight ν (heads b g n) / mass (size ν) b (2*g) ≤ 2*a := by
    rw [← sum_div]; exact hh
  refine Lumen.LinearGuard.weighted (A b) (fun n => weight ν (heads b g n) / mass (size ν) b (2*g))
    (fun n d => normalized (ν - counts b (heads b g n)) d) hcut hw0 hmass ?_
  intro n _ hpos i hi hid
  have hpos' : 0 < weight ν (heads b g n) / mass (size ν) b (2*g) := hpos
  have hz : weight ν (heads b g n) ≠ 0 := by
    intro h; rw [h, zero_div] at hpos'; exact lt_irrefl _ hpos'
  have hwv : ∀ i ∈ heads b g n, i < b := paired_valid hb _ _
  have hμ : size (ν - counts b (heads b g n)) = b - 2*g := by
    rw [size_sub hwv (fits hz), hsize, heads, pair_len]
  have hD : D (ν - counts b (heads b g n)) ≤ 4 :=
    (D_mono (tsub_le_self : ν - counts b (heads b g n) ≤ ν)).trans hν
  exact hstep _ hD (by omega) i hi (by omega)

/-- The per-step rate at depth d whose reciprocal is Lumen's `loss d`. -/
def lossRate (d : ℕ) : ℕ := 2^(50*(d/6-1) - (4*d+7))

theorem loss_eq {d : ℕ} (hd : 1152 ≤ d) : Lumen.LinearGuard.loss d = 1/(lossRate d : ℝ) := by
  unfold Lumen.LinearGuard.loss lossRate
  push_cast
  rw [div_eq_div_iff (by positivity) (by positivity), one_mul, ← pow_add]
  congr 1
  omega

/-- `TransferRate` with a rate depending on the depth r+k+1 of the block. -/
def TransferRateAt (b : ℕ) (N : ℕ → ℕ) : Prop :=
  ∀ u k r : ℕ, 12 ≤ u → 80*u ≤ r → r+16*u ≤ 192*u → k+1 = 16*u →
    ∃ S, S ≤ b^u ∧ ActiveCount (b^(k+1)) (b^k) S ∧ 111*20^(4*(r+k+1))*N (r+k+1)^2 ≤ S

/-- Every base ≥ 2^120000 all of whose whole components are at least 2^1024 has the
depth rate `lossRate`; the saving is min((2^1024)^(8u−1), b^u) by `Fam.comp_activeCount`. -/
theorem transferRateAt_const {b s : ℕ}
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b) : TransferRateAt b lossRate := by
  have hb : 0 < b := lt_of_lt_of_le (by positivity) hsb
  intro u k r hu hr hr' hk
  refine ⟨min ((2^1024)^(8*u-1)) (b^u), min_le_right _ _, ?_, ?_⟩
  · apply Fam.comp_activeCount hb (by omega)
    intro q hq
    obtain ⟨hqp, hqb, hb0⟩ := Nat.mem_primeFactors.mp hq
    have he1 : 1 ≤ b.factorization q := hqp.factorization_pos_of_dvd hb0 hqb
    refine (min_le_left _ _).trans ?_
    have hexp : b.factorization q * (8*u-1) ≤ (b.factorization q * k - 1) / 2 := by
      rw [Nat.le_div_iff_mul_le (by norm_num)]
      generalize hv : b.factorization q * (8*u-1) = v
      have hek : b.factorization q * k = 2*v + b.factorization q := by
        rw [← hv, show k = 2*(8*u-1) + 1 by omega]; ring
      omega
    calc (2^1024)^(8*u-1) ≤ (q ^ b.factorization q)^(8*u-1) := Nat.pow_le_pow_left (hc q hq) _
      _ = q^(b.factorization q * (8*u-1)) := by rw [← pow_mul]
      _ ≤ q^((b.factorization q * k - 1)/2) := Nat.pow_le_pow_right hqp.pos hexp
  · generalize hd : r+k+1 = d
    have h1 : 111 ≤ 2^7 := by norm_num
    have h2 : 20^(4*d) ≤ 2^(18*d) := by
      rw [pow_mul, pow_mul]; exact Nat.pow_le_pow_left (by norm_num) d
    have h3 : lossRate d ^ 2 = 2^((50*(d/6-1) - (4*d+7))*2) := by
      unfold lossRate; rw [← pow_mul]
    have hl : 111*20^(4*d)*lossRate d^2 ≤ 2^(7 + 18*d + (50*(d/6-1) - (4*d+7))*2) := by
      rw [h3, pow_add, pow_add]
      exact Nat.mul_le_mul (Nat.mul_le_mul h1 h2) le_rfl
    apply le_min
    · calc 111*20^(4*d)*lossRate d^2 ≤ 2^(7 + 18*d + (50*(d/6-1) - (4*d+7))*2) := hl
        _ ≤ 2^(1024*(8*u-1)) := Nat.pow_le_pow_right (by norm_num) (by omega)
        _ = (2^1024)^(8*u-1) := by rw [pow_mul]
    · calc 111*20^(4*d)*lossRate d^2 ≤ 2^(7 + 18*d + (50*(d/6-1) - (4*d+7))*2) := hl
        _ ≤ 2^(120000*u) := Nat.pow_le_pow_right (by norm_num) (by omega)
        _ = (2^120000)^u := by rw [pow_mul]
        _ ≤ (2^s)^u := Nat.pow_le_pow_left (Nat.pow_le_pow_right (by norm_num) hs) u
        _ ≤ b^u := Nat.pow_le_pow_left hsb u

/-- `block_step_of` with the rate condition at this one block only (the same proof). -/
theorem block_step_pt {ν : Fin b → ℕ} (hν : D ν ≤ 4)
    {N r k u : ℕ} (hb2 : 2 ≤ b) (hN : 0 < N)
    (hR : ∃ S, S ≤ b^u ∧ ActiveCount (b^(k+1)) (b^k) S ∧ 111*20^(4*(r+k+1))*N^2 ≤ S)
    (hu : 12 ≤ u) (hr : 80*u ≤ r) (hr' : r+16*u ≤ 192*u) (hk : k+1=16*u)
    (room : b + 4*(r+k+1) ≤ 2*size ν) :
    |normalized ν (r+k+1) - normalized ν (r+k)| ≤ 1/(N:ℝ) := by
  have hb : 0 < b := by omega
  obtain ⟨S, hSX, hc, hs⟩ := hR
  let d := r+k+1
  let δ := (1/(N:ℝ))/(16*16^d)
  have hh (P : Finset (Tokens ν)) :
      |(∑ n ∈ range (b^d), error b r k (signedTest ν P) (signedTest ν Pᶜ) n) /
        (b:ℝ)^d| ≤ δ := by
    rw [abs_div, abs_of_pos (by positivity : 0 < (b:ℝ)^d)]
    exact (le_div_iff₀ (by positivity)).mpr (by
      rw [mul_comm]
      exact block_mix_of hb2 hN hSX hc hs hu hr hr' hk (signed_bounded hν P) (signed_bounded hν Pᶜ))
  let S := fun P : Finset (Tokens ν) => (∑ n ∈ range (b^d),
    error b r k (signedTest ν P) (signedTest ν Pᶜ) n) / (b:ℝ)^d
  have hsum : |∑ P, S P| ≤ (Fintype.card (Finset (Tokens ν)) : ℝ) * δ := by
    refine (abs_sum_le_sum_abs _ _).trans ?_
    simpa only [sum_const,card_univ,nsmul_eq_mul] using
      (sum_le_sum (s := univ) (fun P _ => hh P))
  have hscale : 0 < scale ν d := by unfold scale; positivity
  have hraw : |mean ν d - mean ν (r+k) * mass (size ν-2*(r+k)) b 2| ≤ (4:ℝ)^d * 16 * δ := by
    apply (mul_le_mul_iff_right₀ hscale).mp
    unfold S d at hsum
    rw [error_sum hb,abs_mul,abs_of_pos hscale] at hsum
    refine hsum.trans_eq ?_
    unfold scale
    field_simp
  have hlen : 2*(r+k)+2 = 2*d := by omega
  have h := ratio_step (s := size ν) (k := 2*(r+k)) (t := 2)
    (p := mean ν d) (q := mean ν (r+k)) (δ := δ) hb (by omega)
    (by rw [hlen,pow_mul]; norm_num; exact hraw)
  rw [hlen,pow_mul,show (4:ℝ)^2 = 16 by norm_num] at h
  exact h.trans_eq (mul_div_cancel₀ _ (by positivity))

/-- `adjacent_of` under the depth rate: bound 1/N(j+1). -/
theorem adjacent_at {ν : Fin b → ℕ} (hν : D ν ≤ 4)
    {N : ℕ → ℕ} {j : ℕ} (hb2 : 2 ≤ b) (hN : ∀ d, 0 < N d) (hR : TransferRateAt b N)
    (hj : 1152 ≤ j+1)
    (room : b + 4*(j+1) ≤ 2*size ν) :
    |normalized ν (j+1) - normalized ν j| ≤ 1/(N (j+1):ℝ) := by
  let u := (j+1)/96
  let k := 16*u-1
  let r := j-k
  have h₀ : 12 ≤ u := by unfold u; omega
  have h₁ : r+k=j := by unfold r k u; omega
  have h₂ : k+1=16*u := by unfold k; omega
  have h₃ : 80*u ≤ r := by unfold r k u; omega
  have h₄ : r+16*u ≤ 192*u := by unfold r k u; omega
  rw [← h₁] at room ⊢
  exact block_step_pt hν hb2 (hN _) (hR u k r h₀ h₃ h₄ h₂) h₀ h₃ h₄ h₂ room

/-- The hypothesis `hstep` of `high_first_drift` for every base ≥ 2^120000 all of whose whole
components are at least 2^1024. -/
theorem drift_step_const {b s : ℕ}
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b) :
    ∀ μ : Fin b → ℕ, D μ ≤ 4 → size μ ≤ b → ∀ i, 1152 ≤ i →
      b + 4*(i+1) ≤ 2*size μ →
      |normalized μ (i+1) - normalized μ i| ≤ Lumen.LinearGuard.loss (i+1) := by
  have hb : 1 < b := lt_of_lt_of_le (Nat.one_lt_two_pow (by omega)) hsb
  intro μ hμ _ i hi room
  rw [loss_eq (by omega)]
  exact adjacent_at hμ (by omega) (fun d => by unfold lossRate; positivity)
    (transferRateAt_const hc hs hsb) (by omega) room

/-- Wiring (2) assembled: the drift from depth 1152 to g at such a base, within 2a/1000. -/
theorem high_first_const {b g s : ℕ} {ν : Fin b → ℕ} (hν : D ν ≤ 4) (hsize : size ν = b)
    (hc : ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q)
    (hs : 120000 ≤ s) (hsb : 2^s ≤ b)
    (hcut : 1152 ≤ g) (hr : 8*g ≤ b) {a : ℝ} (hh : high ν g ≤ 2*a) :
    |mixed ν g g - mixed ν g 1152| ≤ 2*a/1000 :=
  high_first_drift hν hsize (lt_of_lt_of_le (by positivity) hsb) (drift_step_const hc hs hsb)
    hcut hr hh

/- The token `<m`: a check file importing only `SparseAll`, `LowExterior`, `Fam.Active`
(`TokTree.lean`) already fails on the text `0<m`, so the contributed imports add nothing here. -/

end Niceness.Audit.Low

#print axioms Niceness.SparseWork.cleared_of_lumen
#print axioms Niceness.SparseWork.clearedCuts_const
#print axioms Niceness.SparseWork.bridge_field_grow
#print axioms Niceness.Audit.Low.high_first_drift
#print axioms Niceness.Audit.Low.loss_eq
#print axioms Niceness.Audit.Low.transferRateAt_const
#print axioms Niceness.Audit.Low.drift_step_const
#print axioms Niceness.Audit.Low.high_first_const

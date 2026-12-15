import F5C.Switch
import F5C.Lifts
import F5C.Solve
import KNice5.Feasible
import NicenessConjectures.Statements

/-!
# Assembly (BLUEPRINT-F5 §4.15, module `Main`; PROOF §9, Theorems C, A)

The order of the choices of PROOF §9, as definitions of `b` alone.  Every size is behind an `irreducible_def`
(F5-D10) so that no elaboration ever unfolds `4^b`-sized numerals.  F5-D8: the length class of the leading
coefficient comes from `knice`'s `class_big` (b ≥ 4096), with the class `w ∈ [30, 30 + 5(m+1)P)`.
-/

namespace Conj5

open Finset

/-- `η = ρ/(24bι)` -/
noncomputable def etaQ (b : ℕ) : ℚ := rho b / (24 * b * iota b)

/-- `M₀`: a crude choice with `m = 2(p−1)M₀ ≥ max(24ιp²/ρ, 3b·C(b+3,3)/η² + 1, 8)` (all three thresholds) -/
noncomputable irreducible_def M0 (b : ℕ) : ℕ :=
  ⌈24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b + 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 + 8⌉₊ + 1

/-- `m` -/
noncomputable def mm (b : ℕ) : ℕ := 2 * (b - 2) * M0 b

/-- the design strings -/
noncomputable def strs (b : ℕ) : Strs := designStrs b (M0 b)

/-- `H_c^{(r)}` (computed with `L = 0`) -/
noncomputable def HcOf (b r : ℕ) : ℕ :=
  (((r : ℤ) - ∑ i ∈ range (mm b), ((macroOf b (strs b) (fun _ => 0) 0).C i
      + ∑ j : Fin b, (macroOf b (strs b) (fun _ => 0) 0).Dm i j)) % ((b : ℤ) - 1)).toNat

/-- the lifts for residue `r` (Lemma 7.4; a choice) -/
noncomputable def liftsOf (b r : ℕ) : ℕ → ℕ :=
  Classical.epsilon (fun L : ℕ → ℕ => (∀ i, L i < 4 * (b - 1)) ∧
    LiftOk 0 b (mm b) (macroOf b (strs b) L (HcOf b r)) (etaQ b))

/-- the chosen lifts satisfy `(Lift_η)` (spec of the choice `liftsOf`, leg STRINGS), under the size conditions
on `m = mm b` and `η = etaQ b` that `M0` is built to meet -/
theorem liftsOf_spec {b : ℕ} (hb : 20 ≤ b) (r : ℕ) (h8 : 8 ≤ mm b) (hη : 0 < etaQ b)
    (hmη : 3 * b * ((b + 3).choose 3 : ℚ) < etaQ b ^ 2 * mm b) :
    (∀ i, liftsOf b r i < 4 * (b - 1)) ∧
      LiftOk 0 b (mm b) (macroOf b (strs b) (liftsOf b r) (HcOf b r)) (etaQ b) :=
  Classical.epsilon_spec (lifts_exist (ns := 0) (M₀ := M0 b) hb rfl h8 (HcOf b r) (etaQ b) hη hmη)

/-- the macro data `𝔪_r` -/
noncomputable def Mr (b r : ℕ) : Macro b := macroOf b (strs b) (liftsOf b r) (HcOf b r)

/-- `B_*` over all residues (a sum, F5-D9) -/
noncomputable def Bst (b : ℕ) : ℚ := ∑ r ∈ range (b - 1), Bstar b (PP b) (betaF (m := mm b) (Mr b r))

/-- `J = (p+1)(p+2) B_*` -/
noncomputable def JJ (b : ℕ) : ℕ := b * (b + 1) * ⌈Bst b⌉₊ + 1

/-- the number of switches `n_s = 2pJ` -/
noncomputable def nsw (b : ℕ) : ℕ := 2 * (b - 1) * JJ b

/-- the type of switch `ν`: `2J` switches of each type `c ∈ [1, p]` -/
noncomputable def ctypeOf (b : ℕ) (ν : Fin (nsw b)) : ℕ := (ν : ℕ) / (2 * JJ b) + 1

/-- the reference setting: in each type, `J` separated (`true`) and `J` aligned -/
noncomputable def etaRef (b : ℕ) (ν : Fin (nsw b)) : Bool := decide ((ν : ℕ) % (2 * JJ b) < JJ b)

/-- `j_max`: every leading coefficient used is `< b^{jmax}` -/
noncomputable def jmaxOf (b : ℕ) : ℕ := 30 + 5 * (mm b + 1) * PP b

/-- the high part with leading coefficient `A` -/
noncomputable def highOf (b A : ℕ) : High (nsw b) := ⟨ctypeOf b, A⟩

/-- `T_r`, `Θ_r` -/
noncomputable def Tr (b r : ℕ) : ℕ := TT (mm b) (Mr b r) (jmaxOf b) (nsw b)
noncomputable def Thr (b r : ℕ) : ℕ := Theta (mm b) (Mr b r) (jmaxOf b) (nsw b)

/-- the offset vector `E` of Lemma 7.2 for `(r, A)` in the reference setting (a choice) -/
noncomputable def Eof (b r A : ℕ) : ℕ → ℚ :=
  Classical.epsilon (fun E : ℕ → ℚ => ∀ V x, Chamber b (PP b) (Thr b r) V x → (∀ j < b, 0 < x j) →
    ∀ c, (KNice5.cnt b (nR (mm b) (Mr b r) (jmaxOf b) (highOf b A) (etaRef b) V x) c : ℚ)
      = V * Fcnt (nsw b) b (mm b) (Mr b r) (fun j => (x j : ℚ) / V) c + E c)

/-- the bound `V₀(r, A)` of Lemma 7.6 -/
noncomputable def V0of (b r A : ℕ) : ℚ :=
  8 * iota b * (2 * ∑ c ∈ range b, |Eof b r A c| + PP b * ∑ c ∈ range b, |betaF (m := mm b) (Mr b r) (b - 1) c|)
      / (mm b * rho b)
    + 4 * PP b / rho b + 2 * Thr b r / eps0 b

/-- `V₀` over all residues and all leading coefficients `A < b^{jmax}` (a sum, crude) -/
noncomputable irreducible_def V0 (b : ℕ) : ℕ :=
  ⌈∑ r ∈ range (b - 1), ∑ A ∈ range (b ^ jmaxOf b), |V0of b r A|⌉₊

/-- **`K(b)`** -/
noncomputable irreducible_def KK (b : ℕ) : ℕ :=
  5 * (mm b + 1) * (V0 b + PP b) + 5 * ∑ r ∈ range (b - 1), Tr b r + 5 * jmaxOf b + 5

/-! ### Auxiliary (leg SOLVE+MAIN, runner CM): spec lemmas of the choices, a chamber point, the new setting -/

/-- the sizes `M₀`, `m`, `η` meet the three thresholds of PROOF §9 step 2 -/
theorem M0_ge {b : ℕ} (hb : 20 ≤ b) (hic : IC b) :
    1 ≤ M0 b ∧ 8 ≤ mm b ∧ 24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b ≤ mm b ∧
      3 * b * ((b + 3).choose 3 : ℚ) < etaQ b ^ 2 * mm b ∧ 0 < etaQ b := by
  obtain ⟨hι, -⟩ := iota_pos hb hic
  have hρ := slv_rho_pos b
  have hη : 0 < etaQ b := by unfold etaQ; positivity
  set X := 24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b + 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 + 8 with hX
  have hX1 : 0 ≤ 24 * iota b * ((b : ℚ) - 1) ^ 2 / rho b := by positivity
  have hX2 : 0 ≤ 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 := by positivity
  have hM : M0 b = ⌈X⌉₊ + 1 := by rw [M0_def]
  have hceil : X ≤ (⌈X⌉₊ : ℚ) := Nat.le_ceil X
  have hmM : (M0 b : ℚ) ≤ mm b := by
    unfold mm; push_cast
    have : (1 : ℚ) ≤ 2 * ((b - 2 : ℕ) : ℚ) := by
      have : (18 : ℕ) ≤ b - 2 := by omega
      have : (18 : ℚ) ≤ ((b - 2 : ℕ) : ℚ) := by exact_mod_cast this
      linarith
    have h0 : (0 : ℚ) ≤ M0 b := Nat.cast_nonneg _
    nlinarith
  have hXM : X < mm b := by
    have : (M0 b : ℚ) = ⌈X⌉₊ + 1 := by rw [hM]; push_cast; ring
    linarith
  refine ⟨by rw [hM]; omega, ?_, by linarith, ?_, hη⟩
  · have : (8 : ℚ) < mm b := by linarith
    exact_mod_cast this.le
  · have h1 : 3 * b * ((b + 3).choose 3 : ℚ) / etaQ b ^ 2 < mm b := by linarith
    rw [div_lt_iff₀ (by positivity)] at h1
    linarith

/-- `V₀` and `K(b)` dominate what Lemma 7.6 and PROOF §9 need for one residue and one leading coefficient -/
theorem KK_ge {b r A : ℕ} (hr : r < b - 1) (hA : A < b ^ jmaxOf b) :
    V0of b r A ≤ V0 b ∧ 5 * (mm b + 1) * (V0 b + PP b) + 5 * Tr b r + 5 * jmaxOf b + 5 ≤ KK b := by
  constructor
  · rw [V0_def]
    refine (le_abs_self _).trans (le_trans ?_ (Nat.le_ceil _))
    have h1 : |V0of b r A| ≤ ∑ A' ∈ range (b ^ jmaxOf b), |V0of b r A'| :=
      single_le_sum (f := fun A' => |V0of b r A'|) (fun _ _ => abs_nonneg _) (mem_range.2 hA)
    exact h1.trans (single_le_sum (f := fun r' => ∑ A' ∈ range (b ^ jmaxOf b), |V0of b r' A'|)
      (fun _ _ => sum_nonneg fun _ _ => abs_nonneg _) (mem_range.2 hr))
  · rw [KK_def]
    have : Tr b r ≤ ∑ r' ∈ range (b - 1), Tr b r' :=
      single_le_sum (f := fun r' => Tr b r') (fun _ _ => Nat.zero_le _) (mem_range.2 hr)
    omega

/-- the chosen offset vector satisfies the exact affine formula whenever some vector does -/
theorem Eof_spec {b r A : ℕ}
    (h : ∃ E : ℕ → ℚ, ∀ V x, Chamber b (PP b) (Thr b r) V x → (∀ j < b, 0 < x j) →
      ∀ c, (KNice5.cnt b (nR (mm b) (Mr b r) (jmaxOf b) (highOf b A) (etaRef b) V x) c : ℚ)
        = V * Fcnt (nsw b) b (mm b) (Mr b r) (fun j => (x j : ℚ) / V) c + E c) :
    ∀ V x, Chamber b (PP b) (Thr b r) V x → (∀ j < b, 0 < x j) →
      ∀ c, (KNice5.cnt b (nR (mm b) (Mr b r) (jmaxOf b) (highOf b A) (etaRef b) V x) c : ℚ)
        = V * Fcnt (nsw b) b (mm b) (Mr b r) (fun j => (x j : ℚ) / V) c + Eof b r A c := by
  unfold Eof; exact Classical.epsilon_spec h

/-- a point of the chamber for every admissible `V` (nominal offsets rounded to multiples of `P`) -/
lemma main_chamber {b P Θ V : ℕ} (hb : 20 ≤ b) (hP : 1 ≤ P) (hPV : P ∣ V) (hV2 : 4 * (P : ℚ) ≤ rho b * V)
    (hV3 : 2 * (Θ : ℚ) ≤ eps0 b * V) : ∃ x : ℕ → ℕ, Chamber b P Θ V x ∧ ∀ j < b, 0 < x j := by
  have hρ := slv_rho_pos b
  have hρs : rho b ≤ 1 / 100 := by
    rw [des_rho]; have := des_eps0_le (b := b) (by omega); have := des_zz_upper hb
    have := des_t0_ge (b := b) (b - 1); unfold zz at *; linarith
  have hP' : (1 : ℚ) ≤ P := by exact_mod_cast hP
  have hVpos : (0 : ℚ) < V := by
    by_contra h; push_neg at h; nlinarith [mul_nonneg hρ.le (show (0 : ℚ) ≤ -V by linarith)]
  have hround : ∀ j, ∃ n : ℕ, 1 ≤ n ∧ |(n : ℚ) - V * t0 b j / P| ≤ 1 / 2 := by
    intro j
    refine slv_round _ ?_
    rw [le_div_iff₀ (by linarith)]
    have h1 := des_t0_ge (b := b) j
    have e1 : V * (3 / 20 : ℚ) ≤ V * t0 b j := mul_le_mul_of_nonneg_left h1 hVpos.le
    have e2 := mul_le_mul_of_nonneg_right hρs hVpos.le
    linarith
  choose N hN1 hN using hround
  refine ⟨fun j => P * N j, ⟨by exact_mod_cast hVpos, hPV, fun j => dvd_mul_right _ _, fun j => ?_, hV3⟩,
    fun j _ => Nat.mul_pos (by omega) (hN1 j)⟩
  simp only
  have : ((P * N j : ℕ) : ℚ) / V - t0 b j = P * ((N j : ℚ) - V * t0 b j / P) / V := by
    push_cast; field_simp
  rw [this, abs_div, abs_mul, abs_of_pos (by linarith), abs_of_pos hVpos, div_le_iff₀ hVpos]
  have := mul_le_mul_of_nonneg_left (hN j) (by linarith : (0 : ℚ) ≤ P)
  linarith

/-- a sum over `range (p·N)` by blocks of `N` -/
lemma main_sum_blocks (N : ℕ) (f : ℕ → ℤ) : ∀ p, ∑ ν ∈ range (p * N), f ν
    = ∑ c ∈ range p, ∑ q ∈ range N, f (c * N + q)
  | 0 => by simp
  | p + 1 => by rw [Nat.succ_mul, sum_range_add, main_sum_blocks N f p, sum_range_succ]

/-- the new setting: in type `c`, `a⁺_c` of the separated switches become aligned and `a⁻_c` of the aligned
ones become separated -/
noncomputable def etaNew (b : ℕ) (a : ℕ → ℤ) (ν : Fin (nsw b)) : Bool :=
  decide ((max (a ((ν : ℕ) / (2 * JJ b) + 1)) 0).toNat ≤ (ν : ℕ) % (2 * JJ b) ∧
    (ν : ℕ) % (2 * JJ b) < JJ b + (max (-a ((ν : ℕ) / (2 * JJ b) + 1)) 0).toNat)

lemma main_count_lt (N α : ℕ) (hα : α ≤ N) (g : ℤ) :
    ∑ q ∈ range N, (if q < α then g else 0) = α * g := by
  rw [← sum_filter, sum_const, nsmul_eq_mul]
  congr 1
  rw [show (range N).filter (fun q => q < α) = range α by ext q; simp; omega, card_range]

lemma main_count_band (N J β : ℕ) (hβ : J + β ≤ N) (g : ℤ) :
    ∑ q ∈ range N, (if J ≤ q ∧ q < J + β then g else 0) = β * g := by
  rw [← sum_filter, sum_const, nsmul_eq_mul]
  congr 1
  rw [show (range N).filter (fun q => J ≤ q ∧ q < J + β) = Ico J (J + β) by ext q; simp; omega,
    Nat.card_Ico, Nat.add_sub_cancel_left]

/-- **the change of setting realises any small combination of the `d_c`** -/
lemma main_switch {b : ℕ} (hb : 7 ≤ b) (a : ℕ → ℤ) (ha : ∀ c ∈ Icc 1 (b - 1), |a c| < JJ b) (x : ℕ) :
    ∑ ν ∈ univ.filter (fun ν => etaRef b ν = true ∧ etaNew b a ν = false), dvec b (ctypeOf b ν) x
      - ∑ ν ∈ univ.filter (fun ν => etaRef b ν = false ∧ etaNew b a ν = true), dvec b (ctypeOf b ν) x
      = ∑ c ∈ Icc 1 (b - 1), a c * dvec b c x := by
  set J := JJ b with hJ
  have hJ1 : 1 ≤ J := by rw [hJ]; unfold JJ; omega
  set p := b - 1 with hp
  have hns : nsw b = p * (2 * J) := by unfold nsw; rw [← hJ]; ring
  set ap : ℕ → ℕ := fun c => (max (a c) 0).toNat with hap
  set am : ℕ → ℕ := fun c => (max (-a c) 0).toNat with ham
  have hbd : ∀ c ∈ Icc 1 p, ap c < J ∧ am c < J ∧ ((ap c : ℤ) - am c = a c) := by
    intro c hc
    have h := ha c hc
    rw [abs_lt] at h
    simp only [hap, ham]
    refine ⟨by omega, by omega, by omega⟩
  -- both sums as sums over `range (p·2J)` of functions of `ν`
  have hconv : ∀ (P' : ℕ → Prop) [DecidablePred P'],
      ∑ ν ∈ univ.filter (fun ν : Fin (nsw b) => P' ν), dvec b (ctypeOf b ν) x
        = ∑ n ∈ range (p * (2 * J)), (if P' n then dvec b (n / (2 * J) + 1) x else 0) := by
    intro P' _
    rw [sum_filter, ← hns, ← Fin.sum_univ_eq_sum_range (fun n => if P' n then dvec b (n / (2 * J) + 1) x else 0)]
    rfl
  have h1 := hconv (fun n => decide (n % (2 * J) < J) = true ∧
      decide ((max (a (n / (2 * J) + 1)) 0).toNat ≤ n % (2 * J) ∧
        n % (2 * J) < J + (max (-a (n / (2 * J) + 1)) 0).toNat) = false)
  have h2 := hconv (fun n => decide (n % (2 * J) < J) = false ∧
      decide ((max (a (n / (2 * J) + 1)) 0).toNat ≤ n % (2 * J) ∧
        n % (2 * J) < J + (max (-a (n / (2 * J) + 1)) 0).toNat) = true)
  have e1 : ∑ ν ∈ univ.filter (fun ν => etaRef b ν = true ∧ etaNew b a ν = false), dvec b (ctypeOf b ν) x
      = ∑ ν ∈ univ.filter (fun ν : Fin (nsw b) => decide ((ν : ℕ) % (2 * J) < J) = true ∧
        decide ((max (a ((ν : ℕ) / (2 * J) + 1)) 0).toNat ≤ (ν : ℕ) % (2 * J) ∧
        (ν : ℕ) % (2 * J) < J + (max (-a ((ν : ℕ) / (2 * J) + 1)) 0).toNat) = false), dvec b (ctypeOf b ν) x := rfl
  have e2 : ∑ ν ∈ univ.filter (fun ν => etaRef b ν = false ∧ etaNew b a ν = true), dvec b (ctypeOf b ν) x
      = ∑ ν ∈ univ.filter (fun ν : Fin (nsw b) => decide ((ν : ℕ) % (2 * J) < J) = false ∧
        decide ((max (a ((ν : ℕ) / (2 * J) + 1)) 0).toNat ≤ (ν : ℕ) % (2 * J) ∧
        (ν : ℕ) % (2 * J) < J + (max (-a ((ν : ℕ) / (2 * J) + 1)) 0).toNat) = true), dvec b (ctypeOf b ν) x := rfl
  rw [e1, e2, h1, h2, main_sum_blocks, main_sum_blocks, ← sum_sub_distrib]
  -- reindex the types `c + 1 ∈ [1, p]`
  rw [show Icc 1 (b - 1) = Ico 1 (p + 1) by ext c; simp; omega, sum_Ico_eq_sum_range,
    show p + 1 - 1 = p by omega]
  refine sum_congr rfl fun c hc => ?_
  rw [mem_range] at hc
  have hdiv : ∀ q < 2 * J, (c * (2 * J) + q) / (2 * J) = c ∧ (c * (2 * J) + q) % (2 * J) = q := by
    intro q hq
    constructor
    · rw [add_comm, Nat.add_mul_div_right _ _ (by omega), Nat.div_eq_of_lt hq, zero_add]
    · rw [add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hq]
  obtain ⟨b1, b2, b3⟩ := hbd (c + 1) (by rw [mem_Icc]; omega)
  have s1 : ∑ q ∈ range (2 * J), (if decide ((c * (2 * J) + q) % (2 * J) < J) = true ∧
      decide ((max (a ((c * (2 * J) + q) / (2 * J) + 1)) 0).toNat ≤ (c * (2 * J) + q) % (2 * J) ∧
        (c * (2 * J) + q) % (2 * J) < J + (max (-a ((c * (2 * J) + q) / (2 * J) + 1)) 0).toNat) = false
      then dvec b ((c * (2 * J) + q) / (2 * J) + 1) x else 0)
      = ∑ q ∈ range (2 * J), (if q < ap (c + 1) then dvec b (c + 1) x else 0) := by
    refine sum_congr rfl fun q hq => ?_
    rw [mem_range] at hq
    obtain ⟨d1, d2⟩ := hdiv q hq
    rw [d1, d2]
    simp only [hap] at b1 ⊢
    by_cases hq1 : q < (max (a (c + 1)) 0).toNat
    · rw [if_pos hq1, if_pos (by simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega)]
    · rw [if_neg hq1, if_neg (by simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega)]
  have s2 : ∑ q ∈ range (2 * J), (if decide ((c * (2 * J) + q) % (2 * J) < J) = false ∧
      decide ((max (a ((c * (2 * J) + q) / (2 * J) + 1)) 0).toNat ≤ (c * (2 * J) + q) % (2 * J) ∧
        (c * (2 * J) + q) % (2 * J) < J + (max (-a ((c * (2 * J) + q) / (2 * J) + 1)) 0).toNat) = true
      then dvec b ((c * (2 * J) + q) / (2 * J) + 1) x else 0)
      = ∑ q ∈ range (2 * J), (if J ≤ q ∧ q < J + am (c + 1) then dvec b (c + 1) x else 0) := by
    refine sum_congr rfl fun q hq => ?_
    rw [mem_range] at hq
    obtain ⟨d1, d2⟩ := hdiv q hq
    rw [d1, d2]
    simp only [ham] at b2 ⊢
    simp only [hap] at b1
    by_cases hq1 : J ≤ q ∧ q < J + (max (-a (c + 1)) 0).toNat
    · rw [if_pos hq1, if_pos (by simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega)]
    · rw [if_neg hq1, if_neg (by simp only [decide_eq_true_eq, decide_eq_false_iff_not]; omega)]
  rw [s1, s2, main_count_lt _ _ (by omega), main_count_band _ _ _ (by omega), ← sub_mul, b3, add_comm 1 c]

lemma main_toNat_emod (z : ℤ) {b : ℕ} (hb : 2 ≤ b) : (z % ((b : ℤ) - 1)).toNat < b - 1 := by
  have hp : (0 : ℤ) < (b : ℤ) - 1 := by omega
  have h1 := Int.emod_nonneg z hp.ne'
  have h2 := Int.emod_lt_of_pos z hp
  omega


-- F5C: `theoremC`, `theoremA`, `conj5_holds` (b ≥ 4096) of `conj5f` are removed here; the theorems for
-- `b ≥ 20` are in `F5C.Final`.

end Conj5

import Conj5.Cosets

/-!
# The formal root (BLUEPRINT-F5 §4.4, module `Formal`; PROOF Definitions 3.0, 6.1 (shape only))

F5-D3: the root `n = R + C + H·B^{m+1}` is the evaluation of a multivariate polynomial `npoly` with rational
coefficients in the variables

* `Y` (value `B = b^V`), `Z j` (value `b^{x_j}`, `j : Fin b`, so `q = b` offsets),
* one variable per *label* of the high part: `lo ν`, `hi ν` (lower and upper copy of `s_ν`), `U ν`, `Vv ν`,
  `Ww ν` (`u_ν, v_ν, w_ν`), and `T`,

so that every monomial of `npoly ^ j` *is* a site (a macro site `Y^a Z^S` times a pattern `(E, l)` of the
high part, PROOF §6 "Patterns"), its coefficient is `MvPolynomial.coeff`, and its position is the linear
form `mpos`.  `MvPolynomial.eval` is a ring hom, so `eval (npoly ^ j) = n ^ j` costs nothing; the expansion
bookkeeping of PROOF §§3, 6 becomes support lemmas.
-/

namespace Conj5

open Finset MvPolynomial

/-- the variables of the formal root (`q` offsets, `ns` switches) -/
inductive Var (q ns : ℕ) where
  | Y : Var q ns
  | Z : Fin q → Var q ns
  | lo : Fin ns → Var q ns
  | hi : Fin ns → Var q ns
  | U : Fin ns → Var q ns
  | Vv : Fin ns → Var q ns
  | Ww : Fin ns → Var q ns
  | T : Var q ns
  deriving DecidableEq

/-- the exponents of the labels of the high part -/
structure HighExp (ns : ℕ) where
  elo : Fin ns → ℕ
  ehi : Fin ns → ℕ
  eU : Fin ns → ℕ
  eV : Fin ns → ℕ
  eW : Fin ns → ℕ
  eT : ℕ

variable {q ns : ℕ}

/-- the position (exponent of `b`) of a variable -/
def vpos (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : Var q ns → ℕ
  | .Y => V
  | .Z j => x j
  | .lo ν => E.elo ν
  | .hi ν => E.ehi ν
  | .U ν => E.eU ν
  | .Vv ν => E.eV ν
  | .Ww ν => E.eW ν
  | .T => E.eT

/-- the position of a monomial -/
def mpos (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var q ns →₀ ℕ) : ℕ :=
  s.sum (fun v e => e * vpos V x E v)

/-- evaluation at `b` -/
noncomputable def evalB (b V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : MvPolynomial (Var q ns) ℚ →+* ℚ :=
  MvPolynomial.eval (fun v => (b : ℚ) ^ vpos V x E v)

theorem evalB_monomial (b V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var q ns →₀ ℕ) (a : ℚ) :
    evalB b V x E (monomial s a) = a * (b : ℚ) ^ mpos V x E s := by
  unfold evalB mpos
  rw [MvPolynomial.eval_monomial]
  congr 1
  unfold Finsupp.prod Finsupp.sum
  rw [← Finset.prod_pow_eq_pow_sum]
  refine Finset.prod_congr rfl (fun v _ => ?_)
  dsimp only
  rw [← pow_mul, mul_comm]

theorem mpos_add (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s s' : Var q ns →₀ ℕ) :
    mpos V x E (s + s') = mpos V x E s + mpos V x E s' := by
  unfold mpos
  rw [Finsupp.sum_add_index'] <;> intros <;> ring

/-! ### Macro data and the polynomials -/

/-- macro data (PROOF §9 "macro data"): `C_i`, `D_{ij}`, `H_c` -/
structure Macro (b : ℕ) where
  C : ℕ → ℤ
  Dm : ℕ → Fin b → ℤ
  Hc : ℕ

/-- types of the switches and the leading coefficient -/
structure High (ns : ℕ) where
  ctype : Fin ns → ℕ
  Atop : ℕ

/-- `R = (B − 1)(1 + B^m)/d` -/
noncomputable def Rpoly (b m : ℕ) : MvPolynomial (Var b ns) ℚ :=
  C ((dd b : ℚ)⁻¹) * (X .Y ^ (m + 1) + X .Y - X .Y ^ m - 1)

/-- `C = Σ_{i<m} (C_i + Σ_j D_{ij} b^{x_j}) B^i` -/
noncomputable def Cpoly (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  ∑ i ∈ range m, (C (M.C i : ℚ) * X .Y ^ i + ∑ j : Fin b, C (M.Dm i j : ℚ) * X .Y ^ i * X (.Z j))

/-- `H⁺` of Definition 6.1 (labels only; the exponents are in `HighExp`) -/
noncomputable def Hplus (b : ℕ) (H : High ns) : MvPolynomial (Var b ns) ℚ :=
  ∑ ν : Fin ns, (C (L0 b : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν) + X (.Vv ν))
      + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν))
    + C (H.Atop : ℚ) * X .T

/-- the macro root `n₀ = R + C + H_c B^{m+1}` -/
noncomputable def n0poly (b m : ℕ) (M : Macro b) : MvPolynomial (Var b ns) ℚ :=
  Rpoly b m + Cpoly b m M + C (M.Hc : ℚ) * X .Y ^ (m + 1)

/-- the root `n = n₀ + H⁺ B^{m+1}` -/
noncomputable def npoly (b m : ℕ) (M : Macro b) (H : High ns) : MvPolynomial (Var b ns) ℚ :=
  n0poly b m M + Hplus b H * X .Y ^ (m + 1)

/-- the integer root (Definition 3.0) -/
noncomputable def nRoot (b m V : ℕ) (x : ℕ → ℕ) (M : Macro b) (H : High ns) (E : HighExp ns) : ℕ :=
  (⌊evalB b V x E (npoly b m M H)⌋).toNat

/-! ### Macro monomials and the label degree -/

/-- a macro monomial `Y^a Π Z_{f i}` (`f i = none`: no offset) -/
noncomputable def macroMono {j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) : Var q ns →₀ ℕ :=
  Finsupp.single .Y a + ∑ i, (match f i with
    | none => 0
    | some l => Finsupp.single (.Z l) 1)

/-- all macro monomials of `n^j` (zero coefficients allowed, F5-D1): columns `a < j(m+1)` with up to `j`
offsets, and the top macro site `Y^{j(m+1)}` alone (a monomial `Y^{j(m+1)} Z^S`, `S ≠ ∅`, would lie above the
top site of `n^j`; it never occurs in `npoly ^ j`) -/
noncomputable def macroSet (q ns m j : ℕ) : Finset (Var q ns →₀ ℕ) :=
  ((range (j * (m + 1))) ×ˢ (univ : Finset (Fin j → Option (Fin q)))).image
    (fun af => macroMono af.1 af.2) ∪ {Finsupp.single .Y (j * (m + 1))}

/-- the Z-degree and the label degree of a monomial (linear in the monomial) -/
def zdeg (s : Var q ns →₀ ℕ) : ℕ := ∑ j : Fin q, s (.Z j)

def ldeg (s : Var q ns →₀ ℕ) : ℕ :=
  ∑ ν : Fin ns, (s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν)) + s .T

theorem zdeg_add (s t : Var q ns →₀ ℕ) : zdeg (s + t) = zdeg s + zdeg t := by
  simp [zdeg, Finset.sum_add_distrib]

theorem ldeg_add (s t : Var q ns →₀ ℕ) : ldeg (s + t) = ldeg s + ldeg t := by
  have h : ∀ ν : Fin ns, (s + t) (.lo ν) + (s + t) (.hi ν) + (s + t) (.U ν) + (s + t) (.Vv ν) + (s + t) (.Ww ν)
      = (s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν))
        + (t (.lo ν) + t (.hi ν) + t (.U ν) + t (.Vv ν) + t (.Ww ν)) := by
    intro ν; simp only [Finsupp.add_apply]; ring
  unfold ldeg
  rw [Finset.sum_congr rfl (fun ν _ => h ν), Finset.sum_add_distrib, Finsupp.add_apply]
  ring

/-- the macro variables `Y`, `Z j` -/
def isMacroVar : Var q ns → Bool
  | .Y => true
  | .Z _ => true
  | _ => false

/-- the macro part `Y^a Z^S` of a monomial -/
noncomputable def macroPart (s : Var q ns →₀ ℕ) : Var q ns →₀ ℕ :=
  s.filter (fun v => isMacroVar v = true)

/-- the label part (the pattern) of a monomial -/
noncomputable def labelPart (s : Var q ns →₀ ℕ) : Var q ns →₀ ℕ := s - macroPart s

/-! ### Auxiliary lemmas (leg FORMAL, runner EAF): supports of `npoly ^ j` -/

namespace Fm

open scoped Pointwise

section allS

variable {σ : Type*} [DecidableEq σ]

/-- every monomial of `p` satisfies `Q` -/
def AllS (Q : (σ →₀ ℕ) → Prop) (p : MvPolynomial σ ℚ) : Prop := ∀ s ∈ p.support, Q s

theorem AllS.add {Q : (σ →₀ ℕ) → Prop} {p q : MvPolynomial σ ℚ} (hp : AllS Q p) (hq : AllS Q q) :
    AllS Q (p + q) := by
  intro s hs
  rcases Finset.mem_union.1 (support_add hs) with h | h
  exacts [hp s h, hq s h]

theorem AllS.sub {Q : (σ →₀ ℕ) → Prop} {p q : MvPolynomial σ ℚ} (hp : AllS Q p) (hq : AllS Q q) :
    AllS Q (p - q) := by
  intro s hs
  rcases Finset.mem_union.1 (support_sub σ p q hs) with h | h
  exacts [hp s h, hq s h]

theorem AllS.sum {ι : Type*} {Q : (σ →₀ ℕ) → Prop} (t : Finset ι) {f : ι → MvPolynomial σ ℚ}
    (h : ∀ i ∈ t, AllS Q (f i)) : AllS Q (∑ i ∈ t, f i) := by
  intro s hs
  obtain ⟨i, hi, hs'⟩ := Finset.mem_biUnion.1 (support_sum hs)
  exact h i hi s hs'

theorem AllS.mul {Q Q' Q'' : (σ →₀ ℕ) → Prop} {p q : MvPolynomial σ ℚ} (hp : AllS Q p) (hq : AllS Q' q)
    (h : ∀ u v, Q u → Q' v → Q'' (u + v)) : AllS Q'' (p * q) := by
  intro s hs
  obtain ⟨u, hu, v, hv, rfl⟩ := Finset.mem_add.1 (support_mul p q hs)
  exact h u v (hp u hu) (hq v hv)

theorem AllS.C_mul {Q : (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} (a : ℚ) (hp : AllS Q p) :
    AllS Q (C a * p) := by
  intro s hs
  rw [mem_support_iff, coeff_C_mul] at hs
  exact hp s (mem_support_iff.2 (right_ne_zero_of_mul hs))

theorem AllS.of_eq_monomial {Q : (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} {u : σ →₀ ℕ} {a : ℚ}
    (hp : p = monomial u a) (hu : Q u) : AllS Q p := by
  intro s hs
  rw [hp] at hs
  rw [Finset.mem_singleton.1 (support_monomial_subset hs)]; exact hu

theorem AllS.mono {Q Q' : (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} (hp : AllS Q p)
    (h : ∀ u, Q u → Q' u) : AllS Q' p := fun s hs => h s (hp s hs)

theorem AllS.pow {Q : ℕ → (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} (hp : AllS (Q 1) p) (h0 : Q 0 0)
    (hadd : ∀ k u v, Q 1 u → Q k v → Q (k + 1) (u + v)) (j : ℕ) : AllS (Q j) (p ^ j) := by
  induction j with
  | zero => exact AllS.of_eq_monomial (by rw [pow_zero, ← C_1, C_apply]) h0
  | succ k ih => rw [pow_succ']; exact AllS.mul hp ih (hadd k)

theorem coeff_eq_zero_of_allS {Q : (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} (hp : AllS Q p)
    {s : σ →₀ ℕ} (hs : ¬ Q s) : p.coeff s = 0 := by
  by_contra h
  exact hs (hp s (mem_support_iff.2 h))

end allS

variable {q ns : ℕ}

@[simp] theorem zdeg_zero : zdeg (0 : Var q ns →₀ ℕ) = 0 := by simp [zdeg]
@[simp] theorem ldeg_zero : ldeg (0 : Var q ns →₀ ℕ) = 0 := by simp [ldeg]

@[simp] theorem zdeg_single_Y (k : ℕ) : zdeg (Finsupp.single (Var.Y : Var q ns) k) = 0 := by
  simp [zdeg, Finsupp.single_apply]
@[simp] theorem ldeg_single_Y (k : ℕ) : ldeg (Finsupp.single (Var.Y : Var q ns) k) = 0 := by
  simp [ldeg, Finsupp.single_apply]
@[simp] theorem zdeg_single_Z (j : Fin q) (k : ℕ) : zdeg (Finsupp.single (Var.Z j : Var q ns) k) = k := by
  simp [zdeg, Finsupp.single_apply]
@[simp] theorem ldeg_single_Z (j : Fin q) (k : ℕ) : ldeg (Finsupp.single (Var.Z j : Var q ns) k) = 0 := by
  simp [ldeg, Finsupp.single_apply]

/-- a label variable -/
def IsLab : Var q ns → Prop
  | .Y => False
  | .Z _ => False
  | _ => True

theorem zdeg_single_lab {v : Var q ns} (hv : IsLab v) (k : ℕ) : zdeg (Finsupp.single v k) = 0 := by
  cases v <;> simp_all [IsLab, zdeg, Finsupp.single_apply]

theorem ldeg_single_lab {v : Var q ns} (hv : IsLab v) (k : ℕ) : ldeg (Finsupp.single v k) = k := by
  cases v <;> simp_all [IsLab, ldeg, Finsupp.single_apply]

theorem single_lab_Y {v : Var q ns} (hv : IsLab v) (k : ℕ) : (Finsupp.single v k) .Y = 0 := by
  cases v <;> simp_all [IsLab, Finsupp.single_apply]

/-- the support invariant of `npoly ^ k` -/
def SuppOk (m k : ℕ) (s : Var q ns →₀ ℕ) : Prop :=
  zdeg s + ldeg s ≤ k ∧ s .Y + 2 * zdeg s ≤ k * (m + 1) ∧ (m + 1) * ldeg s ≤ s .Y

theorem suppOk_add {m k : ℕ} {u v : Var q ns →₀ ℕ} (hu : SuppOk m 1 u) (hv : SuppOk m k v) :
    SuppOk m (k + 1) (u + v) := by
  obtain ⟨hu1, hu2, hu3⟩ := hu
  obtain ⟨hv1, hv2, hv3⟩ := hv
  refine ⟨?_, ?_, ?_⟩ <;> simp only [zdeg_add, ldeg_add, Finsupp.add_apply, Nat.succ_mul, mul_add] at * <;> omega

theorem suppOk_mono {m : ℕ} {a : ℕ} (ha : a ≤ m + 1) : SuppOk (q := q) (ns := ns) m 1 (Finsupp.single .Y a) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega

theorem allS_n0 {b m : ℕ} (M : Macro b) :
    AllS (fun s => SuppOk m 1 s ∧ ldeg s = 0) (n0poly (ns := ns) b m M) := by
  have hY : ∀ a ≤ m + 1, ∀ c : ℚ, AllS (fun s => SuppOk (q := b) (ns := ns) m 1 s ∧ ldeg s = 0)
      (C c * X .Y ^ a) := by
    intro a ha c
    exact AllS.of_eq_monomial (by rw [X_pow_eq_monomial, C_mul_monomial, mul_one])
      ⟨suppOk_mono ha, by simp⟩
  unfold n0poly Rpoly Cpoly
  refine (AllS.add (AllS.C_mul _ ?_) ?_).add (hY _ le_rfl _)
  · refine ((AllS.add ?_ ?_).sub ?_).sub ?_
    · simpa using hY (m + 1) le_rfl 1
    · simpa using hY 1 (by omega) 1
    · simpa using hY m (by omega) 1
    · simpa using hY 0 (by omega) 1
  · refine AllS.sum _ (fun i hi => ?_)
    have hi' := Finset.mem_range.1 hi
    refine (hY i (by omega) _).add (AllS.sum _ (fun l _ => ?_))
    refine AllS.of_eq_monomial (u := Finsupp.single .Y i + Finsupp.single (.Z l) 1) (a := (M.Dm i l : ℚ))
      (by rw [X_pow_eq_monomial, X, C_mul_monomial, monomial_mul, mul_one, mul_one]) ⟨?_, by simp [ldeg_add]⟩
    refine ⟨?_, ?_, ?_⟩ <;> simp [zdeg_add, ldeg_add] <;> omega

/-- the label part `H⁺ Y^{m+1}` of the root -/
theorem allS_hp {b : ℕ} (m : ℕ) (H : High ns) :
    AllS (fun s => zdeg s = 0 ∧ ldeg s = 1 ∧ s .Y = m + 1) (Hplus b H * X .Y ^ (m + 1)) := by
  have hlab : ∀ (v : Var b ns), IsLab v → ∀ c : ℚ, AllS (fun s => zdeg s = 0 ∧ ldeg s = 1 ∧ s .Y = m + 1)
      (C c * X v * X .Y ^ (m + 1)) := by
    intro v hv c
    refine AllS.of_eq_monomial (u := Finsupp.single v 1 + Finsupp.single .Y (m + 1)) (a := c)
      (by rw [X_pow_eq_monomial, X, C_mul_monomial, monomial_mul, mul_one, mul_one]) ?_
    refine ⟨?_, ?_, ?_⟩ <;>
      simp [zdeg_add, ldeg_add, zdeg_single_lab hv, ldeg_single_lab hv, single_lab_Y hv]
  unfold Hplus
  rw [add_mul, Finset.sum_mul]
  refine AllS.add (AllS.sum _ (fun ν _ => ?_)) (hlab .T trivial _)
  simp only [mul_add, add_mul]
  refine AllS.add (AllS.add (AllS.add (AllS.add ?_ ?_) ?_) ?_) ?_ <;>
    exact hlab _ (by trivial) _

theorem npoly_eq {b m : ℕ} (M : Macro b) (H : High ns) :
    npoly b m M H = n0poly b m M + Hplus b H * X .Y ^ (m + 1) := rfl

theorem allS_npoly {b m : ℕ} (M : Macro b) (H : High ns) : AllS (SuppOk m 1) (npoly b m M H) := by
  rw [npoly_eq]
  refine AllS.add ((allS_n0 M).mono fun u hu => hu.1) ((allS_hp m H).mono fun u ⟨h1, h2, h3⟩ => ?_)
  refine ⟨?_, ?_, ?_⟩ <;> simp only [h1, h2, h3] <;> omega

theorem allS_npoly_pow {b m : ℕ} (M : Macro b) (H : High ns) (j : ℕ) :
    AllS (SuppOk m j) (npoly b m M H ^ j) :=
  AllS.pow (Q := fun k => SuppOk m k) (allS_npoly M H) (by simp [SuppOk])
    (fun _ _ _ hu hv => suppOk_add hu hv) j

theorem allS_n0_pow {b m : ℕ} (M : Macro b) (j : ℕ) :
    AllS (fun s => ldeg s = 0) (n0poly (ns := ns) b m M ^ j) :=
  AllS.pow (Q := fun _ s => ldeg s = 0) ((allS_n0 M).mono fun _ h => h.2) (by simp)
    (fun _ _ _ hu hv => by rw [ldeg_add, hu, hv]) j

/-- `npoly ^ j − n₀ ^ j` has only monomials with a label -/
theorem allS_npoly_pow_sub {b m : ℕ} (M : Macro b) (H : High ns) (j : ℕ) :
    AllS (fun s => 1 ≤ ldeg s) (npoly b m M H ^ j - n0poly b m M ^ j) := by
  induction j with
  | zero => intro s hs; simp at hs
  | succ k ih =>
    have e : npoly b m M H ^ (k + 1) - n0poly b m M ^ (k + 1)
        = npoly b m M H * (npoly b m M H ^ k - n0poly b m M ^ k)
          + (Hplus b H * X .Y ^ (m + 1)) * n0poly b m M ^ k := by
      rw [npoly_eq]; ring
    rw [e]
    refine AllS.add (AllS.mul (Q := fun _ => True) (fun _ _ => trivial) ih ?_)
      (AllS.mul (allS_hp m H) (allS_n0_pow M k) ?_)
    · intro u v _ hv; rw [ldeg_add]; omega
    · intro u v hu hv; rw [ldeg_add]; omega

/-! ### Integer polynomials -/

/-- `p` has integer coefficients -/
def IsIntP {σ : Type*} (p : MvPolynomial σ ℚ) : Prop := ∃ r : MvPolynomial σ ℤ, map (Int.castRingHom ℚ) r = p

section intP

variable {σ : Type*}

theorem IsIntP.add {p p' : MvPolynomial σ ℚ} (h : IsIntP p) (h' : IsIntP p') : IsIntP (p + p') := by
  obtain ⟨r, rfl⟩ := h; obtain ⟨r', rfl⟩ := h'; exact ⟨r + r', map_add _ _ _⟩
theorem IsIntP.sub {p p' : MvPolynomial σ ℚ} (h : IsIntP p) (h' : IsIntP p') : IsIntP (p - p') := by
  obtain ⟨r, rfl⟩ := h; obtain ⟨r', rfl⟩ := h'; exact ⟨r - r', map_sub _ _ _⟩
theorem IsIntP.mul {p p' : MvPolynomial σ ℚ} (h : IsIntP p) (h' : IsIntP p') : IsIntP (p * p') := by
  obtain ⟨r, rfl⟩ := h; obtain ⟨r', rfl⟩ := h'; exact ⟨r * r', map_mul _ _ _⟩
theorem IsIntP.pow {p : MvPolynomial σ ℚ} (h : IsIntP p) (k : ℕ) : IsIntP (p ^ k) := by
  obtain ⟨r, rfl⟩ := h; exact ⟨r ^ k, map_pow _ _ _⟩
theorem IsIntP.sum {ι : Type*} (t : Finset ι) {f : ι → MvPolynomial σ ℚ} (h : ∀ i ∈ t, IsIntP (f i)) :
    IsIntP (∑ i ∈ t, f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a t ha ih =>
    rw [Finset.sum_insert ha]
    exact (h a (Finset.mem_insert_self _ _)).add (ih fun i hi => h i (Finset.mem_insert_of_mem hi))
theorem IsIntP.var (v : σ) : IsIntP (MvPolynomial.X v : MvPolynomial σ ℚ) := ⟨MvPolynomial.X v, map_X _ _⟩
theorem IsIntP.C_int (z : ℤ) : IsIntP (C (z : ℚ) : MvPolynomial σ ℚ) := ⟨C z, by simp⟩
theorem IsIntP.C_nat (z : ℕ) : IsIntP (C (z : ℚ) : MvPolynomial σ ℚ) := ⟨C (z : ℤ), by simp⟩
theorem IsIntP.one : IsIntP (1 : MvPolynomial σ ℚ) := ⟨1, map_one _⟩
theorem IsIntP.coeff {p : MvPolynomial σ ℚ} (h : IsIntP p) (s : σ →₀ ℕ) : ∃ z : ℤ, p.coeff s = z := by
  obtain ⟨r, rfl⟩ := h; exact ⟨r.coeff s, by simp [coeff_map]⟩

end intP

theorem isIntP_d_n0 {b m : ℕ} (hb : 3 ≤ b) (M : Macro b) :
    IsIntP (C (dd b : ℚ) * n0poly (ns := ns) b m M) := by
  have hd : (dd b : ℚ) ≠ 0 := by have := dd_pos hb; positivity
  have e : C (dd b : ℚ) * n0poly (ns := ns) b m M = (X .Y ^ (m + 1) + X .Y - X .Y ^ m - 1)
      + C (dd b : ℚ) * (Cpoly b m M + C (M.Hc : ℚ) * X .Y ^ (m + 1)) := by
    unfold n0poly Rpoly
    rw [mul_add, mul_add, ← mul_assoc, ← C_mul, mul_inv_cancel₀ hd, C_1, one_mul]; ring
  rw [e]
  refine ((((IsIntP.var _).pow _).add (IsIntP.var _)).sub ((IsIntP.var _).pow _)).sub IsIntP.one |>.add ?_
  refine (IsIntP.C_nat _).mul (IsIntP.add ?_ ((IsIntP.C_nat _).mul ((IsIntP.var _).pow _)))
  unfold Cpoly
  refine IsIntP.sum _ fun i _ => ((IsIntP.C_int _).mul ((IsIntP.var _).pow _)).add
    (IsIntP.sum _ fun l _ => ((IsIntP.C_int _).mul ((IsIntP.var _).pow _)).mul (IsIntP.var _))

/-- `H⁺ = d² H'` with `H'` integral -/
theorem hplus_dvd {b : ℕ} (hb : 7 ≤ b) (H : High ns) (hA : dd b ^ 2 ∣ H.Atop) :
    ∃ H' : MvPolynomial (Var b ns) ℚ, IsIntP H' ∧ Hplus b H = C ((dd b : ℚ) ^ 2) * H' := by
  obtain ⟨L', hL'⟩ := (L0_props hb).1
  obtain ⟨A', hA'⟩ := hA
  refine ⟨∑ ν : Fin ns, (C (L' : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν) + X (.Vv ν))
      + C ((L' * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν)) + C (A' : ℚ) * X .T, ?_, ?_⟩
  · refine (IsIntP.sum _ fun ν _ => ((IsIntP.C_nat _).mul ?_).add ((IsIntP.C_nat _).mul (IsIntP.var _))).add
      ((IsIntP.C_nat _).mul (IsIntP.var _))
    exact (((IsIntP.var _).add (IsIntP.var _)).add (IsIntP.var _)).add (IsIntP.var _)
  · unfold Hplus
    rw [hL', hA', mul_add, Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl fun ν _ => ?_
      simp only [Nat.cast_mul, Nat.cast_pow, C_mul, C_pow]; ring
    · simp only [Nat.cast_mul, Nat.cast_pow, C_mul, C_pow]; ring

end Fm


/-- PROOF §3/§6 (support): every monomial of `npoly ^ j` has `zdeg + ldeg ≤ j`, `Y`-degree `≤ j(m+1)` and
`≥ (m+1)·ldeg` -/
theorem support_npoly_pow {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : s ∈ (npoly b m M H ^ j).support) :
    zdeg s + ldeg s ≤ j ∧ s .Y ≤ j * (m + 1) ∧ (m + 1) * ldeg s ≤ s .Y := by
  obtain ⟨h1, h2, h3⟩ := Fm.allS_npoly_pow M H j s hs
  exact ⟨h1, by omega, h3⟩

/-- Lemma 3.1: `d^j ·` a coefficient of `n^j` is an integer, and the coefficients with a label are integers -/
theorem coeff_npoly_pow_int {b m j : ℕ} (hb : 7 ≤ b) (hj : j ≤ 3) (M : Macro b) (H : High ns)
    (hA : dd b ^ 2 ∣ H.Atop) (s : Var b ns →₀ ℕ) :
    (∃ z : ℤ, (dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s = z) ∧
      (1 ≤ ldeg s → ∃ z : ℤ, (npoly b m M H ^ j).coeff s = z) := by
  have hd : (dd b : ℚ) ≠ 0 := by have := dd_pos (b := b) (by omega); positivity
  have hN := Fm.isIntP_d_n0 (ns := ns) (m := m) (by omega) M
  obtain ⟨H', hH', hHe⟩ := Fm.hplus_dvd hb H hA
  have hc := Fm.IsIntP.C_nat (σ := Var b ns) (dd b)
  have hB : Fm.IsIntP (Hplus b H * X .Y ^ (m + 1) * C (dd b : ℚ)) := by
    rw [hHe, show C ((dd b : ℚ) ^ 2) * H' * X .Y ^ (m + 1) * C (dd b : ℚ)
      = C (dd b : ℚ) ^ 3 * (H' * X .Y ^ (m + 1)) by rw [C_pow]; ring]
    exact (hc.pow 3).mul (hH'.mul ((Fm.IsIntP.var _).pow _))
  refine ⟨?_, fun hl => ?_⟩
  · have e : (dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s = ((C (dd b : ℚ) * npoly b m M H) ^ j).coeff s := by
      rw [mul_pow, ← C_pow, coeff_C_mul]
    rw [e]
    refine Fm.IsIntP.coeff (Fm.IsIntP.pow ?_ _) s
    rw [Fm.npoly_eq, mul_add]
    refine hN.add ?_
    rw [show C (dd b : ℚ) * (Hplus b H * X .Y ^ (m + 1)) = Hplus b H * X .Y ^ (m + 1) * C (dd b : ℚ) by ring]
    exact hB
  · have h0 : (n0poly b m M ^ j).coeff s = 0 :=
      Fm.coeff_eq_zero_of_allS (Fm.allS_n0_pow M j) (s := s) (by omega)
    have e : (npoly b m M H ^ j).coeff s = (npoly b m M H ^ j - n0poly b m M ^ j).coeff s := by
      rw [coeff_sub, h0, sub_zero]
    rw [e]
    refine Fm.IsIntP.coeff ?_ s
    set N := C (dd b : ℚ) * n0poly (ns := ns) b m M
    set B' := Hplus b H * X .Y ^ (m + 1) * C (dd b : ℚ)
    have hinv : C ((dd b : ℚ)⁻¹) * C (dd b : ℚ) = (1 : MvPolynomial (Var b ns) ℚ) := by
      rw [← C_mul, inv_mul_cancel₀ hd, C_1]
    have hn0 : n0poly (ns := ns) b m M = C ((dd b : ℚ)⁻¹) * N := by
      simp only [N]; linear_combination (-(n0poly (ns := ns) b m M)) * hinv
    have hB0 : Hplus b H * X .Y ^ (m + 1) = C ((dd b : ℚ)⁻¹) * B' := by
      simp only [B']; linear_combination (-(Hplus b H * X .Y ^ (m + 1))) * hinv
    obtain ⟨H'', hH'', hB'⟩ : ∃ H'' : MvPolynomial (Var b ns) ℚ, Fm.IsIntP H'' ∧ B' = C ((dd b : ℚ) ^ 3) * H'' := by
      refine ⟨H' * X .Y ^ (m + 1), hH'.mul ((Fm.IsIntP.var _).pow _), ?_⟩
      simp only [B', hHe, C_pow]; ring
    rw [Fm.npoly_eq, hn0, hB0, hB']
    set c := C (dd b : ℚ)
    set ee := C ((dd b : ℚ)⁻¹)
    rw [show C ((dd b : ℚ) ^ 3) = c ^ 3 by rw [C_pow]]
    interval_cases j
    · simp; exact ⟨0, by simp⟩
    · rw [show (ee * N + ee * (c ^ 3 * H'')) ^ 1 - (ee * N) ^ 1 = c ^ 2 * H'' by
        linear_combination c ^ 2 * H'' * hinv]
      exact (hc.pow 2).mul hH''
    · rw [show (ee * N + ee * (c ^ 3 * H'')) ^ 2 - (ee * N) ^ 2 = 2 * c * N * H'' + c ^ 4 * H'' ^ 2 by
        linear_combination (2 * N * H'' * c + c ^ 4 * H'' ^ 2) * (ee * c + 1) * hinv]
      have h2 := (Fm.IsIntP.one (σ := Var b ns)).add Fm.IsIntP.one
      rw [one_add_one_eq_two] at h2
      exact (((h2.mul hc).mul hN).mul hH'').add ((hc.pow 4).mul (hH''.pow 2))
    · rw [show (ee * N + ee * (c ^ 3 * H'')) ^ 3 - (ee * N) ^ 3
          = 3 * N ^ 2 * H'' + 3 * c ^ 3 * N * H'' ^ 2 + c ^ 6 * H'' ^ 3 by
        linear_combination (3 * N ^ 2 * H'' + 3 * c ^ 3 * N * H'' ^ 2 + c ^ 6 * H'' ^ 3)
          * ((ee * c) ^ 2 + ee * c + 1) * hinv]
      have h3 := ((Fm.IsIntP.one (σ := Var b ns)).add Fm.IsIntP.one).add Fm.IsIntP.one
      rw [one_add_one_eq_two, two_add_one_eq_three] at h3
      exact (((h3.mul (hN.pow 2)).mul hH'').add (((h3.mul (hc.pow 3)).mul hN).mul (hH''.pow 2))).add
        ((hc.pow 6).mul (hH''.pow 3))

/-- the coefficients with label degree `0` are those of `n₀^j` -/
theorem coeff_npoly_pow_macro {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : ldeg s = 0) : (npoly b m M H ^ j).coeff s = (n0poly b m M ^ j).coeff s := by
  have h := Fm.coeff_eq_zero_of_allS (Fm.allS_npoly_pow_sub (m := m) M H j) (s := s) (by omega)
  rw [coeff_sub, sub_eq_zero] at h
  exact h

/-- the evaluation is the integer root -/
theorem evalB_npoly {b m V : ℕ} {x : ℕ → ℕ} (M : Macro b) (H : High ns) (E : HighExp ns)
    (hint : ∃ z : ℤ, evalB b V x E (npoly b m M H) = z) (hpos : 0 < evalB b V x E (npoly b m M H)) :
    evalB b V x E (npoly b m M H) = nRoot b m V x M H E := by
  obtain ⟨z, hz⟩ := hint
  unfold nRoot
  rw [hz] at hpos ⊢
  rw [Int.floor_intCast]
  have hz0 : 0 ≤ z := by exact_mod_cast hpos.le
  rw [show ((z.toNat : ℕ) : ℚ) = ((z.toNat : ℤ) : ℚ) by norm_cast, Int.toNat_of_nonneg hz0]

end Conj5

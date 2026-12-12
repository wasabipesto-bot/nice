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

/-- PROOF §3/§6 (support): every monomial of `npoly ^ j` has `zdeg + ldeg ≤ j`, `Y`-degree `≤ j(m+1)` and
`≥ (m+1)·ldeg` -/
theorem support_npoly_pow {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : s ∈ (npoly b m M H ^ j).support) :
    zdeg s + ldeg s ≤ j ∧ s .Y ≤ j * (m + 1) ∧ (m + 1) * ldeg s ≤ s .Y := by
  sorry

/-- Lemma 3.1: `d^j ·` a coefficient of `n^j` is an integer, and the coefficients with a label are integers -/
theorem coeff_npoly_pow_int {b m j : ℕ} (hb : 7 ≤ b) (hj : j ≤ 3) (M : Macro b) (H : High ns)
    (hA : dd b ^ 2 ∣ H.Atop) (s : Var b ns →₀ ℕ) :
    (∃ z : ℤ, (dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s = z) ∧
      (1 ≤ ldeg s → ∃ z : ℤ, (npoly b m M H ^ j).coeff s = z) := by
  sorry

/-- the coefficients with label degree `0` are those of `n₀^j` -/
theorem coeff_npoly_pow_macro {b m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : ldeg s = 0) : (npoly b m M H ^ j).coeff s = (n0poly b m M ^ j).coeff s := by
  sorry

/-- the evaluation is the integer root -/
theorem evalB_npoly {b m V : ℕ} {x : ℕ → ℕ} (M : Macro b) (H : High ns) (E : HighExp ns)
    (hint : ∃ z : ℤ, evalB b V x E (npoly b m M H) = z) (hpos : 0 < evalB b V x E (npoly b m M H)) :
    evalB b V x E (npoly b m M H) = nRoot b m V x M H E := by
  sorry

end Conj5

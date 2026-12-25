import F12S.Remaining11
import R14Check
import R15F9Field

namespace F12S.R14.Aud

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

theorem t41_ge {m : ℕ} (hm : 300000 ≤ m) : (4199 / 100000 : ℝ) * (m : ℝ) ≤ (T41 m : ℝ) := by
  sorry

theorem ubound_r14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst14 d ≤ k) (hk' : k ≤ klst14 d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ < uk14 k := by
  sorry

theorem sub_r14 {i m d : ℕ} {Z : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 16)
    (hout : ¬ (m / (Kg14 d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by
  sorry

theorem cost14 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) {m T : ℝ} (hm : 3 * 2 ^ 23 ≤ m)
    (hT : 4199 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk14 (klst14 d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by
  sorry

theorem claim14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  sorry

theorem freq14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst14 d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ := by
  sorry

theorem theta14 {U θ T M R γ : ℝ} (hγ : 442 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 384) (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 23 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4199 / 100000) * (M * θ)) ^ 2 ≤ R * √R := by
  sorry

theorem inv_odd14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧ (m : ℤ) ∣ (Ng14 d j : ℤ) * Z - t := by
  sorry

theorem inv_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst14 d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev14 d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven14 d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

theorem refl_int41 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 3 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 3) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint14 d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint14 d) + 4 * q * Dint14 d + 6 ≤ E41 m) : False := by
  sorry

theorem three_centres14 {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i)
    (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m) : False := by
  sorry

theorem two_centres14 {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i)
    (hX : X = 3 * Z) (hZ : Odd Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 2 * (m / 24) + 4 * q + 6 ≤ E41 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 192 * ((m : ℤ) + 1) * |t| := by
  sorry

theorem end_rows41 {i x : ℕ} (hi23 : 23 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ d y, Row41 d x y := by
  sorry

theorem end_tested14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst14 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

theorem nec_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev14 d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven14 d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 3 ∧ i ≤ 24 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 444000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  sorry

theorem ends_sound14 {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E41 m)
    (hEE : E41 m ≤ E41' m) (h : R14K.endsOK i m x = true) :
    (¬ KGe (m + 1) x (E41 m) ∨ (Ret14 i x 1 ∧ ¬ KGe (m + 1) x (E41' m))) ∧
      (¬ JGe (m + 1) x (E41 m) ∨ (Ret14 i x 0 ∧ ¬ JGe (m + 1) x (E41' m))) := by
  sorry

theorem ret_prod14 {i a c : ℕ} (ha : Ret14 i a 1) (hc : Ret14 i c 0) : a = c := by
  sorry

theorem chkCT_sound14 {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R14K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 3 * 2 ^ i)
    (hcong : c * y ^ 3 % (3 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    R14K.endsOK i (3 * 2 ^ i) (h * y) = true := by
  sorry

theorem chkT_sound14 {i h c B fuel τ₀ : ℕ} (hchk : R14K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R14K.chkCT i h c ((3 * 2 ^ i + τ - B) % (3 * 2 ^ i)) = true := by
  sorry

theorem chkJ_sound14 {i h fuel j₀ : ℕ} (hchk : R14K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R14K.chkT i 3 (9 * j) 31 63 0 else R14K.chkT i h (j / Nat.gcd j 3) 83 167 0) = true := by
  sorry

theorem chkU_sound14 {i fuel u₀ : ℕ} (hchk : R14K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true := by
  sorry

theorem fin_of_runs14 {i : ℕ} (hi23 : 23 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 1 (j / Nat.gcd j 3) 83 167 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 47 → R14K.chkT i 2 (j / Nat.gcd j 3) 83 167 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 3 (9 * j) 31 63 0 = true)
    (h6 : i ≤ 24 → ∀ u, u < 74000 →
      R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i) (hn : Nec14 i d (Zrow41 d y)) :
    R14K.endsOK i (3 * 2 ^ i) x = true := by
  sorry

theorem fin14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hi57 : i ≤ 57) (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i)
    (hn : Nec14 i d (Zrow41 d y)) : R14K.endsOK i (3 * 2 ^ i) x = true := by
  sorry

/-- the frozen texts of the top (`R14Defs.lean`), restated -/
def Field41t : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)
def Half41at : Prop := ∀ i, 23 ≤ i → i ≤ 57 → NoTwoRun (3 * 2 ^ i + 1)
def Half41bt : Prop := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)

end F12S.R14.Aud

open Lean Elab Command Meta

partial def audDiff14 (a b : Expr) : MetaM (Option (Expr × Expr)) := do
  if a == b then return none
  match a, b with
  | .app f x, .app g y => do
      match ← audDiff14 f g with
      | some r => return some r
      | none => audDiff14 x y
  | .forallE _ t c _, .forallE _ u d _ => do
      match ← audDiff14 t u with
      | some r => return some r
      | none => audDiff14 c d
  | .lam _ t c _, .lam _ u d _ => do
      match ← audDiff14 t u with
      | some r => return some r
      | none => audDiff14 c d
  | _, _ => return some (a, b)

/-- every instance argument of `HPow.hPow` in an expression -/
partial def powGo (e : Expr) (acc : Array Expr) : Array Expr :=
  let acc := if e.isAppOfArity ``HPow.hPow 6 then (if acc.contains (e.getArg! 3) then acc else acc.push (e.getArg! 3)) else acc
  match e with
  | .app f x => powGo x (powGo f acc)
  | .forallE _ t b _ => powGo b (powGo t acc)
  | .lam _ t b _ => powGo b (powGo t acc)
  | .letE _ t v b _ => powGo b (powGo v (powGo t acc))
  | .mdata _ b => powGo b acc
  | .proj _ _ b => powGo b acc
  | _ => acc

def powInsts (e : Expr) : Array Expr := powGo e #[]

run_cmd liftTermElabM do
  let env ← getEnv
  let mut nAlpha : Nat := 0
  let mut nStrict : Nat := 0
  for n in [`t41_ge, `ubound_r14, `sub_r14, `cost14, `claim14, `freq14, `theta14, `inv_odd14, `inv_even14, `refl_int41, `three_centres14, `two_centres14, `end_rows41, `end_tested14, `nec_even14, `ends_sound14, `ret_prod14, `chkCT_sound14, `chkT_sound14, `chkJ_sound14, `chkU_sound14, `fin_of_runs14, `fin14] do
    let a := (env.find? (`F12S.R14.Aud ++ n)).get!
    let b := (env.find? (`F12S.R14 ++ n)).get!
    let de ← withTransparency .all <| isDefEq a.type b.type
    if a.type == b.type then nAlpha := nAlpha + 1
    if a.type.equal b.type then nStrict := nStrict + 1
    let d ← audDiff14 a.type b.type
    let dm := match d with | some (x, y) => m!"first difference: frozen {x} | compiled {y}" | none => m!"no structural difference"
    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams} defeq {de}; {dm}; pow instances {powInsts b.type}"
  logInfo m!"STATEMENTS 23: alpha {nAlpha} strict {nStrict}"
  for n in [`F12S.R14.s0_E14, (Name.mkStr `F12S.R14 "s0_E14'"), `F12S.R14.s0_exc14, `F12S.R14.s0_sqOK_nil, `F12S.R14.s0_sqOK_cons, `F12S.R14.s0_endsOK14, `F12S.R14.s0_lifts14_zero, `F12S.R14.s0_lifts14_succ, `F12S.R14.s0_chkCT14, `F12S.R14.s0_chkT14_zero, `F12S.R14.s0_chkT14_succ, `F12S.R14.s0_chkJ14_zero, `F12S.R14.s0_chkJ14_succ, `F12S.R14.s0_chkU14_zero, `F12S.R14.s0_chkU14_succ, `F12S.R14.inv14, `F12S.R14.nec14, `F12S.R14.ends41, `F12S.R14.c12_41a_R14, `F12S.R14.len41, `F12S.R14.m_big14] do
    let b := (env.find? n).get!
    logInfo m!"POW {n}: {powInsts b.type}"
  let fld := (env.find? `F12S.Remaining11.c12_41).get!.type
  let d := (env.find? `F12S.R14.Field41).get!.value!
  let dt := (env.find? `F12S.R14.Aud.Field41t).get!.value!
  match fld with
  | .forallE _ _ body _ => logInfo m!"FIELD R11 closed {!body.hasLooseBVars} vs Field41 alpha {body == d} strict {body.equal d}; Field41 vs frozen text alpha {d == dt} strict {d.equal dt}"
  | _ => logInfo m!"FIELD unexpected"
  for (n, t) in [(`F12S.R14.Half41a, `F12S.R14.Aud.Half41at), (`F12S.R14.Half41b, `F12S.R14.Aud.Half41bt)] do
    let a := (env.find? n).get!.value!
    let b := (env.find? t).get!.value!
    logInfo m!"HALF {n}: vs frozen text alpha {a == b} strict {a.equal b}"
  let t1 := (env.find? `F12S.R14.c12_41a_R14).get!.type
  let t2 := (env.find? `F12S.R14.c12_41_R15).get!.type
  let t3 := (env.find? `F12S.R14.c12_41b_R15).get!.type
  logInfo m!"TOP c12_41a_R14 : Half41a {t1 == .const `F12S.R14.Half41a []}; c12_41_R15 : Field41 {t2 == .const `F12S.R14.Field41 []}; c12_41b_R15 : Half41b {t3 == .const `F12S.R14.Half41b []}"

example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41
example : ∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41_R15
example : ∀ i, 23 ≤ i → i ≤ 57 → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41a_R14

#print axioms F12S.R14.t41_ge
#print axioms F12S.R14.ubound_r14
#print axioms F12S.R14.sub_r14
#print axioms F12S.R14.cost14
#print axioms F12S.R14.claim14
#print axioms F12S.R14.freq14
#print axioms F12S.R14.theta14
#print axioms F12S.R14.inv_odd14
#print axioms F12S.R14.inv_even14
#print axioms F12S.R14.refl_int41
#print axioms F12S.R14.three_centres14
#print axioms F12S.R14.two_centres14
#print axioms F12S.R14.end_rows41
#print axioms F12S.R14.end_tested14
#print axioms F12S.R14.nec_even14
#print axioms F12S.R14.ends_sound14
#print axioms F12S.R14.ret_prod14
#print axioms F12S.R14.chkCT_sound14
#print axioms F12S.R14.chkT_sound14
#print axioms F12S.R14.chkJ_sound14
#print axioms F12S.R14.chkU_sound14
#print axioms F12S.R14.fin_of_runs14
#print axioms F12S.R14.fin14
#print axioms F12S.R14.c12_41a_R14
#print axioms F12S.R14.c12_41_R15
#print axioms F12S.R14.c12_41_of_halves
#print axioms F12S.R14.c12_41b_R15

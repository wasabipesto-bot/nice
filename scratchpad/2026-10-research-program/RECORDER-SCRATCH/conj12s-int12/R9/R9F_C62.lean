/-!
# Round 9, leg L6: the phase-case checker of `c12_62`, Mathlib-free (`R9F_C62`, builder K)

A verbatim copy of the Nat part of layer I's checker (`sketch/layerI/LayerSin.lean` `LN`…`sinU`, `Base.lean`
`cdiv`…`hatQ`, `C62Check.lean` whole), every name with the prefix `l6_`, so that the generated case files import no
Mathlib. `R9F_C62Link` proves `l6_check62 = LayerI.C62.check62` (definitional) and hands each accepted case to layer
I's proved `case62_of_check`.

The shared sums `uN`, `D1N`, `KN` are evaluated once here (`l6_uN_eq`, `l6_D1N_eq`, `l6_KN_eq`, kernel) and the
factored checker `l6_checkF` uses their literals; `l6_checkF_eq` shows it equals `l6_check62`.
-/

namespace F12S.R9

/-! ## `LayerSin` (Nat part) -/

def l6_LN : Nat := 314159265358979323846
def l6_HN : Nat := 314159265358979323847
def l6_PD : Nat := 100000000000000000000

def l6_F17 : Nat := 355687428096000
def l6_cf : Nat → Nat
  | 0 => 355687428096000 | 1 => 59281238016000 | 2 => 2964061900800 | 3 => 70572902400
  | 4 => 980179200 | 5 => 8910720 | 6 => 57120 | 7 => 272 | _ => 1

def l6_tm (X Q i : Nat) : Nat := Nat.mul (Nat.mul (Nat.pow X (2*i+1)) (Nat.pow Q (16-2*i))) (l6_cf i)

def l6_sinPos (A Q : Nat) : Nat :=
  Nat.add (Nat.add (Nat.add (Nat.add (l6_tm A Q 0) (l6_tm A Q 2)) (l6_tm A Q 4)) (l6_tm A Q 6)) (l6_tm A Q 8)
def l6_sinNeg (B Q : Nat) : Nat :=
  Nat.add (Nat.add (Nat.add (l6_tm B Q 1) (l6_tm B Q 3)) (l6_tm B Q 5)) (l6_tm B Q 7)

def l6_sinU (n q : Nat) : Nat × Nat :=
  let ρ := Nat.mod n q
  let s := min ρ (Nat.sub q ρ)
  let Q := Nat.mul l6_PD q
  (Nat.sub (l6_sinPos (Nat.mul l6_HN s) Q) (l6_sinNeg (Nat.mul l6_LN s) Q), Nat.mul (Nat.pow Q 17) l6_F17)

/-! ## `Base` (Nat part) -/

def l6_cdiv (a b : Nat) : Nat := (a + b - 1) / b

def l6_sumTo (f : Nat → Nat) : Nat → Nat → Nat
  | 0, acc => acc
  | n+1, acc => l6_sumTo f n (acc + f n)

def l6_nsqrtGo (n : Nat) : Nat → Nat → Nat
  | 0, x => x
  | f+1, x => if (x + n / x) / 2 < x then l6_nsqrtGo n f ((x + n / x) / 2) else x
def l6_nsqrt (n : Nat) : Nat := l6_nsqrtGo n 64 (2 ^ (Nat.log2 n / 2 + 1))
def l6_sqrtLo (n : Nat) : Nat := if l6_nsqrt n * l6_nsqrt n ≤ n then max 1 (l6_nsqrt n) else 1
def l6_sqrtUp (n : Nat) : Nat :=
  if n ≤ l6_nsqrt n * l6_nsqrt n then l6_nsqrt n
  else if n ≤ (l6_nsqrt n + 1) * (l6_nsqrt n + 1) then l6_nsqrt n + 1 else n

def l6_hatQ (p d : Nat) : Nat × Nat :=
  if p = 0 then (1, 2) else
  ((2 * (l6_sinU p (2*d)).1 * (l6_sinU p (2*d)).1 * d * d * l6_PD * l6_PD),
   ((l6_sinU p (2*d)).2 * (l6_sinU p (2*d)).2 * l6_LN * l6_LN * p * p))

/-! ## `C62Check` -/

def l6_M : Nat := 1000000000
def l6_S : Nat := 1000000000000
def l6_S4 : Nat := l6_S * l6_S * l6_S * l6_S

def l6_Rr (L : Nat) : Nat := max 64 (32 * L + 32)

def l6_xQ (n : Nat) : Nat × Nat :=
  ((l6_sinU (8499 * n) 100000).1 * (l6_sinU (15009 * n) 1000000).1 * l6_PD * l6_PD * 1000000,
   (l6_sinU (8499 * n) 100000).2 * (l6_sinU (15009 * n) 1000000).2 * l6_LN * l6_LN * 15009 * n * n)

def l6_wQ (k N : Nat) : Nat × Nat := if k = 0 then (8499, 100000) else (2 * (l6_xQ (k * N)).1, (l6_xQ (k * N)).2)

def l6_excB (L N H : Nat) : Bool :=
  (L == 1 && N == 1 && 24 < H) || (L == 1 && N == 4 && 8 < H) || (L == 1 && N == 9)

def l6_qQ (L N r p d : Nat) : Nat × Nat :=
  if p = 0 ∨ l6_excB L N (Nat.lcm r ((2 - d % 2) * p)) = true
      ∨ ¬ (r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 < l6_M) then (1, 1)
  else if (l6_M - 60) * (l6_M - 60) * (l6_M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3)
      ≤ 100 * l6_M * l6_M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3 then (1, 1)
  else (100 * l6_M * l6_M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3,
        (l6_M - 60) * (l6_M - 60) * (l6_M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3))

def l6_absP (i R d v : Nat) : Nat :=
  if R ≤ i then (i - R) * d + v else if v ≤ (R - i) * d then (R - i) * d - v else v - (R - i) * d
def l6_absQ (c i d v : Nat) : Nat :=
  if i ≤ c then (if v ≤ (c - i) * d then (c - i) * d - v else v - (c - i) * d) else (i - c) * d + v

def l6_termN (L N r u k i : Nat) : Nat :=
  if k = 0 ∧ i = l6_Rr L then 0 else
  let g := Nat.gcd k r
  let d := r / g
  let v := (k * u % r) / g
  let p1 := l6_absP i (l6_Rr L) d v
  let p2 := l6_absQ (k * L + l6_Rr L) i d v
  let h1 := l6_hatQ p1 d
  let h2 := l6_hatQ p2 d
  let q := l6_qQ L N r p1 d
  let s := l6_sqrtLo (d * l6_S * l6_S)
  let w := l6_wQ k N
  l6_cdiv (w.1 * (h1.1 * h2.1 * (100 * l6_M) + (100 + 53 * k * L) * h1.2 * h2.2) * q.1 * l6_S * l6_S4)
       (w.2 * h1.2 * h2.2 * (100 * l6_M) * q.2 * s)

def l6_sumN (L N r u : Nat) : Nat :=
  l6_sumTo (fun k => l6_sumTo (fun i => l6_termN L N r u k i) (2 * l6_Rr L + 1) 0) 33 0

def l6_uN : Nat := l6_sumTo (fun n => l6_cdiv (2 * (l6_xQ (n+1)).1 * l6_S4) (l6_xQ (n+1)).2) 4096 0
    + l6_cdiv (2 * l6_PD * l6_PD * 1000000 * l6_S4) (l6_LN * l6_LN * 15009 * 4096)
def l6_D1N : Nat := l6_sumTo (fun n => l6_cdiv (2 * (l6_xQ (n+1)).1 * l6_sqrtUp ((n+1) * l6_S * l6_S) * l6_S4)
    ((l6_xQ (n+1)).2 * l6_S)) 4096 0
    + l6_cdiv (4 * l6_PD * l6_PD * 1000000 * l6_S4) (l6_LN * l6_LN * 15009 * 64)
def l6_KsN : Nat := l6_sumTo (fun j => l6_cdiv (l6_S4 * l6_S) ((j+1) * l6_sqrtLo ((j+1) * l6_S * l6_S))) 64 0
def l6_KN : Nat := l6_cdiv (2 * (2 * l6_PD * l6_PD * l6_M * l6_M) * (4 * l6_KsN + l6_S4))
    (4 * (l6_LN * l6_LN * (l6_M - 2) * (l6_M - 2)))
def l6_sL : Nat := l6_sqrtLo (l6_M * l6_S * l6_S)
def l6_sU : Nat := l6_sqrtUp (l6_M * l6_S * l6_S)
def l6_CN : Nat := l6_cdiv ((l6_KN * 8499 * 3 * l6_M + (l6_M - 2) * 100000 * l6_D1N) * l6_S)
    (3 * 100000 * l6_M * l6_sL)
    + l6_cdiv (l6_sU * (8499 * l6_S4 + 100000 * l6_uN) * 20) (l6_S * 100000 * (l6_M - 60))
def l6_DN (L N r : Nat) : Nat :=
  l6_cdiv ((3 * l6_M * l6_KN * l6_uN + (2 * l6_M + 2) * l6_D1N * l6_S4) * l6_sqrtUp (r * max L N * l6_S * l6_S))
    (3 * l6_M * l6_S4 * l6_sL)
def l6_TN (L N : Nat) : Nat :=
  l6_cdiv (2 * l6_PD ^ 3 * l6_M * l6_M * l6_S4) (l6_LN ^ 3 * (l6_M - 2) * (l6_M - 2) * N * L * L * 1024)
  + l6_cdiv ((8499 * l6_S4 + 100000 * l6_uN) * 8 * l6_M * l6_M * l6_PD ^ 4)
      (100000 * 3 * l6_LN ^ 4 * (l6_M - 2) * (l6_M - 2) * (l6_Rr L - 32 * L - 1) ^ 3)

def l6_totalN (L N r u : Nat) : Nat := l6_CN + l6_DN L N r + l6_TN L N + l6_sumN L N r u

def l6_check62 (L N r u : Nat) : Bool :=
  decide (l6_totalN L N r u * (100000 * 4 * l6_M * l6_M) < 8499 * (l6_M - 2) * (l6_M - 2) * l6_S4)

/-! ## The shared sums, evaluated once (layer I's "factored" variant) -/

def l6_uNv : Nat := 1609142712705709862091058282212280819174837978828
def l6_D1Nv : Nat := 5902544224984048657841109027944451336693257850169
def l6_KNv : Nat := 1059150093914274960315879277582728362917444411595

theorem l6_uN_eq : l6_uN = l6_uNv := by decide +kernel
theorem l6_D1N_eq : l6_D1N = l6_D1Nv := by decide +kernel
theorem l6_KN_eq : l6_KN = l6_KNv := by decide +kernel

def l6_CNF : Nat := l6_cdiv ((l6_KNv * 8499 * 3 * l6_M + (l6_M - 2) * 100000 * l6_D1Nv) * l6_S)
    (3 * 100000 * l6_M * l6_sL)
    + l6_cdiv (l6_sU * (8499 * l6_S4 + 100000 * l6_uNv) * 20) (l6_S * 100000 * (l6_M - 60))
def l6_DNF (L N r : Nat) : Nat :=
  l6_cdiv ((3 * l6_M * l6_KNv * l6_uNv + (2 * l6_M + 2) * l6_D1Nv * l6_S4) *
      l6_sqrtUp (r * max L N * l6_S * l6_S))
    (3 * l6_M * l6_S4 * l6_sL)
def l6_TNF (L N : Nat) : Nat :=
  l6_cdiv (2 * l6_PD ^ 3 * l6_M * l6_M * l6_S4) (l6_LN ^ 3 * (l6_M - 2) * (l6_M - 2) * N * L * L * 1024)
  + l6_cdiv ((8499 * l6_S4 + 100000 * l6_uNv) * 8 * l6_M * l6_M * l6_PD ^ 4)
      (100000 * 3 * l6_LN ^ 4 * (l6_M - 2) * (l6_M - 2) * (l6_Rr L - 32 * L - 1) ^ 3)
def l6_totalF (L N r u : Nat) : Nat := l6_CNF + l6_DNF L N r + l6_TNF L N + l6_sumN L N r u

/-- the factored checker (what the case files evaluate) -/
def l6_checkF (L N r u : Nat) : Bool :=
  decide (l6_totalF L N r u * (100000 * 4 * l6_M * l6_M) < 8499 * (l6_M - 2) * (l6_M - 2) * l6_S4)

theorem l6_checkF_eq (L N r u : Nat) : l6_checkF L N r u = l6_check62 L N r u := by
  unfold l6_checkF l6_check62 l6_totalF l6_totalN l6_CNF l6_CN l6_DNF l6_DN l6_TNF l6_TN
  rw [l6_uN_eq, l6_D1N_eq, l6_KN_eq]

/-- one case, with the side conditions of `Ledger62.cases_ok` -/
def l6_okF (c : Nat × Nat × Nat × Nat) : Bool :=
  decide (1 ≤ c.1) && decide (1 ≤ c.2.1) && decide (1 ≤ c.2.2.1) && l6_checkF c.1 c.2.1 c.2.2.1 c.2.2.2

def l6_allF (cs : List (Nat × Nat × Nat × Nat)) : Bool := cs.all l6_okF

theorem l6_allF_append (a b : List (Nat × Nat × Nat × Nat)) :
    l6_allF (a ++ b) = (l6_allF a && l6_allF b) := by
  unfold l6_allF; exact List.all_append

end F12S.R9

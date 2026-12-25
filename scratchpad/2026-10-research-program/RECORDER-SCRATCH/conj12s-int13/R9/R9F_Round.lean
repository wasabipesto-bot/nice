import R8SCheck

/-!
# Round 9, leg L9: the Mathlib-free checker of TL §2's direction rounds (`R9F_Round`), builder M

A round `Round62` (`R9Defs`) is encoded as `l9_Rd` (`D²`, `μ = mn/md`, a certificate `t ≥ √D²·D`, the directions
as `(L, N, cap, rmax)`); `l9_roundOK b d` checks the numeric content of `Round62.OK` against the shared data
`b : l9_Base` (checked once by `l9_baseOK`):
* the trapezoid table of `(w, h) = (7/100, 29999/1000000)` (`Tab55` of round 8, `tab55OK`), the square roots
  `sq` (`sq55OK`), the 32 columns `cols[N−1][k−1] ≥ D·|coef(kN)|` (`k ≤ 128`), checked against `coefU`;
* root certificates `sLo ≤ √M·D ≤ sHi`, `q4 ≥ M^(−1/4)·D`, `v6 ≥ (32³/(4M²))^(1/6)·D`;
* literal upper values `C2 ≥ C`, `W5 ≥ (5)`, `G ≥ (Ku + D₁(1 − Y₀))/√M` at the series' upper values (round 8's
  `normU`, `normU1`, layer I's `KN/S4`, block maxima for `b₀`, `b₁`), compared exactly (`qle`);
then per round: `μ > 0`, `μ + C + W ≤ w(2a² − Y₀)` (`W = (5)`, or `(t/D)·G` when `D² > 0`), the far directions,
and for every coprime `(L, N) ≤ 32` the exact range `(cap, rmax]` with `√gcd(k, r)` and the `√k` bound at
`max(cap, rmax) + 1`, each as `4S² < μ²r` (no root of `r` needed). `gcd(k, 0) = k` gives the `√k` sum.
Soundness: `R9F_RoundSound.lean`. Helpers carry the prefix `l9_`.
-/

namespace F12S.R9

open F12S.R6.Enc F12S.R8.S.C55

def l9_M : Nat := 1000000000
def l9_S4 : Nat := 1000000000000000000000000000000000000000000000000
/-- layer I's `KN` (`LayerI.C62.KU ≤ KN/S4`) -/
def l9_KNv : Nat := 1059150093914274960315879277582728362917444411595

/-! ## Lists -/

def l9_get : List Nat → Nat → Nat
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: l, n + 1 => l9_get l n

/-- column `N`: `coefU(k·N) ≤ c_k·D` for `k = k0, k0 + 1, …` -/
def l9_colAux (N : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | k, a :: l => and (Nat.ble (coefU 7 100 29999 1000000 (Nat.mul k N)) (Nat.mul a D)) (l9_colAux N (Nat.add k 1) l)

def l9_colsAux : Nat → List (List Nat) → Bool
  | _, [] => true
  | N, c :: cs => and (and (Nat.beq (lenL c) 128) (l9_colAux N 1 c)) (l9_colsAux (Nat.add N 1) cs)

/-! ## Constants -/

def l9_w2 : NQ := (7, 100)
def l9_Y0 : NQ := (999999998, 3000000000)
def l9_omY0 : NQ := (2000000002, 3000000000)
/-- `w(2a² − Y₀) = 7(M − 2)(M − 6)/(600 M²)`, exact -/
def l9_X0 : NQ := (Nat.mul (Nat.mul 7 999999998) 999999994, 600000000000000000000)
/-- `≥ Y = 1/(2π²a²)`: `(1/π²)·2M²/(M − 2)²` -/
def l9_YU : NQ := qm ipi2 (2000000000000000000, Nat.mul 999999998 999999998)
def l9_KB : NQ := (l9_KNv, l9_S4)

def l9_b0B (t : Tab55) : NQ :=
  qa (maxL (takeN 16 t.xs), D)
    (qm (2, 1) (qa (blkMaxSum 32 127 (dropN 16 t.xs), D) (qm ipi2 (Nat.mul t.hd 4112, Nat.mul t.hn 532684800))))

def l9_b1B (sq : List Nat) (t : Tab55) : NQ :=
  qa (maxL (takeN 16 (zipMul t.xs sq)), Nat.mul D D)
    (qm (2, 1) (qa (blkMaxSum 32 127 (dropN 16 (zipMul t.xs sq)), Nat.mul D D)
      (qm ipi2 (Nat.mul t.hd 8192, Nat.mul t.hn 8225280))))

structure l9_Base where
  tab : Tab55
  sq : List Nat
  cols : List (List Nat)
  sLo : Nat
  sHi : Nat
  q4 : Nat
  v6 : Nat
  C2 : NQ
  W5 : NQ
  G : NQ

def l9_C2c (b : l9_Base) (uB D1B : NQ) : NQ :=
  qa (qm (qa (qm l9_KB l9_w2) (qm l9_Y0 D1B)) (D, b.sLo)) (qm (qm (b.sHi, D) (qa l9_w2 uB)) (20, Nat.sub l9_M 60))

def l9_W5c (b : l9_Base) (uB : NQ) : NQ :=
  qa (qm (qm (2, 1) (b.q4, D)) (qa (qm (l9_b0B b.tab) l9_KB) (qm (l9_b1B b.sq b.tab) l9_omY0)))
    (qm (qm (b.v6, D) uB) l9_omY0)

def l9_Gc (b : l9_Base) (uB D1B : NQ) : NQ := qm (qa (qm l9_KB uB) (qm D1B l9_omY0)) (D, b.sLo)

def l9_tabPar (t : Tab55) : Bool :=
  and (and (Nat.beq t.an 7) (Nat.beq t.ad 100)) (and (Nat.beq t.hn 29999) (Nat.beq t.hd 1000000))

def l9_certOK (b : l9_Base) : Bool :=
  and (and (Nat.blt 0 b.sLo) (Nat.ble (Nat.mul b.sLo b.sLo) (Nat.mul l9_M (Nat.mul D D))))
    (and (Nat.ble (Nat.mul l9_M (Nat.mul D D)) (Nat.mul b.sHi b.sHi))
      (and (Nat.ble (Nat.pow D 4) (Nat.mul (Nat.pow b.q4 4) l9_M))
        (Nat.ble (Nat.mul 32768 (Nat.pow D 6)) (Nat.mul (Nat.pow b.v6 6) (Nat.mul 4 (Nat.mul l9_M l9_M))))))

/-- the shared data, checked once -/
def l9_baseOK (b : l9_Base) : Bool :=
  and (and (and (l9_tabPar b.tab) (tab55OK b.tab)) (and (sq55OK b.sq)
      (and (Nat.beq (lenL b.cols) 32) (l9_colsAux 1 b.cols))))
    (and (l9_certOK b)
      (and (and (Nat.blt 0 b.C2.2) (and (Nat.blt 0 b.W5.2) (Nat.blt 0 b.G.2)))
        (fQ (normU b.tab) fun uB => fQ (normU1 b.sq b.tab) fun D1B =>
          and (qle (l9_C2c b uB D1B) b.C2) (and (qle (l9_W5c b uB) b.W5) (qle (l9_Gc b uB D1B) b.G)))))

/-! ## One round -/

structure l9_Rd where
  D2 : Nat
  mn : Nat
  md : Nat
  t : Nat
  dirs : List (Nat × Nat × Nat × Nat)

/-- `(cap, rmax)` of the first listed entry for `(L, N)`, `(0, 0)` if none -/
def l9_find (L N : Nat) : List (Nat × Nat × Nat × Nat) → Nat × Nat
  | [] => (0, 0)
  | e :: l => cond (and (Nat.beq e.1 L) (Nat.beq e.2.1 N)) (e.2.2.1, e.2.2.2) (l9_find L N l)

/-- `Σ_k ⌈sq_{gcd(k,r)}·c_k/k²⌉` from `k = k0` along the column -/
def l9_T (sq : List Nat) (r : Nat) : Nat → List Nat → Nat
  | _, [] => 0
  | k, c :: l => Nat.add (cdiv (Nat.mul (l9_get sq (Nat.sub (Nat.gcd k r) 1)) c) (Nat.mul k k)) (l9_T sq r (Nat.add k 1) l)

/-- `≥ line7 L N g`: `Y·(T/(D²L²) + 4/(3π L² N·1408))` -/
def l9_S (L N T : Nat) : NQ :=
  qm l9_YU (qa (T, Nat.mul (Nat.mul D D) (Nat.mul L L))
    (Nat.mul 4 piDen, Nat.mul (Nat.mul (Nat.mul 3 piLoN) (Nat.mul N 1408)) (Nat.mul L L)))

/-- `4S² < μ²r` -/
def l9_excl (mu S : NQ) (r : Nat) : Bool := qlt (qm (4, 1) (qm S S)) (qm (qm mu mu) (r, 1))

/-- `f (lo + i)` for `i = 1 … n` -/
def l9_rng (f : Nat → Bool) (lo : Nat) : Nat → Bool
  | 0 => true
  | n + 1 => and (f (Nat.add lo (n + 1))) (l9_rng f lo n)

def l9_dirOK (sq col : List Nat) (mu : NQ) (L N cap rmax : Nat) : Bool :=
  and (l9_rng (fun r => l9_excl mu (l9_S L N (l9_T sq r 1 col)) r) cap (Nat.sub rmax cap))
    (l9_excl mu (l9_S L N (l9_T sq 0 1 col)) (Nat.add (Nat.max cap rmax) 1))

/-- `L = 1 … n` for one column `N` -/
def l9_Lloop (sq col : List Nat) (mu : NQ) (dirs : List (Nat × Nat × Nat × Nat)) (N : Nat) : Nat → Bool
  | 0 => true
  | n + 1 => and (cond (Nat.beq (Nat.gcd (n + 1) N) 1)
      (l9_dirOK sq col mu (n + 1) N (l9_find (n + 1) N dirs).1 (l9_find (n + 1) N dirs).2) true)
      (l9_Lloop sq col mu dirs N n)

def l9_Nloop (sq : List Nat) (mu : NQ) (dirs : List (Nat × Nat × Nat × Nat)) : Nat → List (List Nat) → Bool
  | _, [] => true
  | N, col :: cs => and (l9_Lloop sq col mu dirs N 32) (l9_Nloop sq mu dirs (Nat.add N 1) cs)

def l9_far1 : NQ := qm (qm (qm (2, 1) l9_w2) l9_YU) (3, 1089)
def l9_far2 : NQ := qm (qm (qm (2, 1) l9_YU) (7, 5)) (qm ipi2 (1000000, Nat.mul 29999 1089))

/-- the whole check of one round -/
def l9_roundOK (b : l9_Base) (d : l9_Rd) : Bool :=
  and (and (Nat.blt 0 d.mn) (Nat.blt 0 d.md))
    (and (cond (Nat.beq d.D2 0) (qle (qa (d.mn, d.md) (qa b.C2 b.W5)) l9_X0)
        (and (Nat.ble (Nat.mul d.D2 (Nat.mul D D)) (Nat.mul d.t d.t))
          (or (qle (qa (d.mn, d.md) (qa b.C2 (qm (d.t, D) b.G))) l9_X0) (qle (qa (d.mn, d.md) (qa b.C2 b.W5)) l9_X0))))
      (and (and (qlt l9_far1 (d.mn, d.md)) (qlt l9_far2 (d.mn, d.md)))
        (l9_Nloop b.sq (d.mn, d.md) d.dirs 1 b.cols)))

end F12S.R9

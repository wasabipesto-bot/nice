import F6R.Blocks

/-!
# Tests of the statements of `Arith` and `Blocks` on exact data (not part of the library)
Each line prints (name, all instances true, number of instances).
-/

namespace F6R.Test

open Niceness F6R F6A

def rep (name : String) (l : List Bool) : String × Bool × ℕ := (name, l.all id, l.length)

def ks : List ℕ := (List.range 150).map (· + 1)
def kadm : List ℕ := ((List.range 100).map (· + 36)).filter (fun k => k % 4 ≠ 0)

-- generic lemmas
#eval rep "emodN_eq" (((List.range 30).map (· + 1)).flatMap fun p => (List.range 40).flatMap fun P =>
  (List.range 40).map fun N => (emodN p P N : ℤ) == (((P : ℤ) - N) % p))
#eval rep "thirdN_eq" ((((List.range 60).map (· + 1)).filter (fun p => p % 3 ≤ 1)).flatMap fun p =>
  (List.range 50).flatMap fun P => (List.range 50).map fun N => thirdN p P N == F6A.third p ((P : ℤ) - N))
#eval rep "thirdN_eq control (p % 3 = 2 fails somewhere)" ((((List.range 60).map (· + 1)).filter (fun p => p % 3 = 2)).flatMap fun p =>
  (List.range 50).flatMap fun P => (List.range 50).map fun N => thirdN p P N == F6A.third p ((P : ℤ) - N))
#eval rep "ediv_pair" (((List.range 30).map (· + 1)).flatMap fun (p : ℕ) => (List.range 70).flatMap fun (P : ℕ) =>
  (List.range 70).map fun (N : ℕ) =>
    (((P : ℤ) - (N : ℤ)) / (p : ℤ)) == Int.ofNat ((P - N) / p) - Int.ofNat ((N - P + p - 1) / p))
-- parameters, every k = 1..150
#eval rep "pp_mod3_le" (ks.map fun k => decide (pp k % 3 ≤ 1))
#eval rep "mu_eq" (ks.map fun k => mu k == 15 - k % 2 * 10)
#eval rep "gam_eq" (ks.map fun k => gam k == 3 + k % 2 * 6)
#eval rep "jj_eq" ((0 :: ks).map fun k => jj k == 4 * (k / 12) - (2 - k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)))
#eval rep "tnum_eq" ((0 :: ks).map fun k => tnum k == 2 - (k % 4 % 2 - k % 4 % 2 * (k % 4 / 2)) + (k % 4 / 2 - k % 4 % 2 * (k % 4 / 2)))
#eval rep "FF_eq" ((0 :: ks).map fun k => FF k == (pp k - gam k * (2 ^ k / 2 ^ jj k)) / 5)
#eval rep "JJ_eq" ((0 :: ks).map fun k => JJ k == ((pp k + 2 * mm k) % 3 + 1) / 2 + 1)
#eval rep "v0_eq" ((0 :: ks).map fun k => v0 k == v0w k + (3 - v0w k % 3) % 3 * (1 - k % 2))
#eval rep "hh_eq" (ks.map fun k => hh k == thirdN (pp k) (v0 k) 0)
#eval rep "zz_eq" (ks.map fun k => zz k == thirdN (pp k) 0 (v2 k + mm k))
#eval rep "kap0_pair" (ks.map fun k => kap0 k == (kap0P k : ℤ) - kap0N k)
#eval rep "kap0 pair, which signs occur (P>0, N>0)" (ks.map fun k => decide (kap0N k = 0))
#eval rep "kap2_nat" ((0 :: ks).map fun k => kap2 k == (kap2N k : ℤ))
#eval rep "bet_eq" ((0 :: ks).map fun k => bet k == mm k * (mm k - 1) / 2)
#eval rep "aa_eq" (ks.map fun k => aa k == (4 * pp k + 45) / 90
      + (kap0P k % 3 + 3 - (kap0N k + (4 * pp k + 45) / 90) % 3) % 3 * (1 - k % 2))
#eval rep "cc_eq" (ks.map fun k => cc k == (7 * pp k + 45) / 90
      + (1 + 3 - (ss k + kap2N k + (7 * pp k + 45) / 90) % 3) % 3 * (1 - k % 2))
#eval rep "TT0_eq" (ks.map fun k => TT k 0 == thirdN (pp k) (aa k + kap0N k) (kap0P k + 3 * (hh k * hh k)))
#eval rep "TTmid_eq" (ks.flatMap fun k => ([1, 2, 3, ss k / 2, ss k - 1].filter (fun ι => 1 ≤ ι ∧ ι < ss k)).map
  fun ι => TT k ι == thirdN (pp k) 0 (N1 k + (ι - 1) * (3 * DD k ^ 2)))
#eval rep "TTlast_eq" ((ks.filter (fun k => 1 ≤ ss k)).map fun k => TT k (ss k) == thirdN (pp k)
  (1 + 3 * (zz k * zz k)) (ss k + kap2N k + mm k * v2 k + bet k + cc k))
#eval rep "TTlast_eq control (ss = 0 fails somewhere)" ((ks.filter (fun k => ss k = 0)).map fun k =>
  TT k (ss k) == thirdN (pp k) (1 + 3 * (zz k * zz k)) (ss k + kap2N k + mm k * v2 k + bet k + cc k))
-- CSTAR, k ≤ 17
#eval rep "cstar_scan" (((List.range 18).map fun k =>
  ((List.range (cstar k)).all fun c => flagV k c != 0) && flagV k (cstar k) == 0))
-- Horner
#eval rep "hsum_zero" ((ks.filter (· ≤ 40)).map fun k => hsum k 0 == hh k + pp k * TT k 0)
#eval rep "hsum_succ" ([14, 15, 18, 19, 22, 23, 37, 38].flatMap fun k => [0, 1, 2].map fun j =>
  hsum k (j + 1) == hsum k j * 2 ^ (k * mm k) + (HH k (j + 1) + pp k * TT k (j + 1)))
#eval rep "root_eq_hsum" ([14, 15, 18, 19].map fun k => root k ==
  cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) + (2 ^ (k * EE k) - 1) / pp k + hsum k (ss k))
-- sizes, admissible k = 36..135
#eval rep "coef_lt" (kadm.flatMap fun k => [0, 1, 2, ss k / 2, ss k - 1, ss k, ss k + 1].map fun ι =>
  decide (HH k ι + pp k * TT k ι < 2 ^ (2 * k)))
#eval rep "hsum_lt" ([37, 38, 39, 41, 42, 43].flatMap fun k => [0, 1, 2].map fun j =>
  decide (hsum k j < 2 ^ (k * (mm k * j + 2))))
#eval rep "size_facts" (kadm.map fun k => decide (mm k < 2 ^ k ∧ LL k < 2 ^ k ∧ EE k + 3 ≤ LL k ∧ 2 ≤ ss k ∧ 2 ≤ mm k
  ∧ N1 k + ss k * (3 * DD k ^ 2) < 2 ^ (4 * k)))
#eval rep "passes_le (without cstar)" (kadm.map fun k => decide (k ≤ 2 ^ k ∧ jj k ≤ 2 ^ k ∧ tnum k ≤ 2 ^ k ∧ mm k ≤ 2 ^ k
  ∧ LL k - 3 ≤ 2 ^ k ∧ ss k ≤ 2 ^ k))
#eval rep "unit: m (s-1) + 2 < 2^k, 4k ≤ U k, 3k < U k" (kadm.map fun k =>
  decide (mm k * (ss k - 1) + 2 < 2 ^ k ∧ 4 * k ≤ U k ∧ k * mm k * ss k < U k ∧ k * (LL k - 3) < U k))

-- blocks. `execOps` on function memories re-evaluates shared values when it is interpreted (exponential in
-- the block length: a test artifact), so the function-memory tests are small; the same statements are
-- tested for many passes on arrays (`opsA`, which agrees with `RAM.step`: `Tests.lean`).
def mem (l : List (ℕ × ℕ)) : Mem := fun r => ((l.find? (fun rv => rv.1 == r)).map Prod.snd).getD 0

def opA (m : Array ℕ) : Op → Array ℕ
  | .const d v => m.set! d v
  | .add d x y => m.set! d (m[x]! + m[y]!)
  | .sub d x y => m.set! d (m[x]! - m[y]!)
  | .mul d x y => m.set! d (m[x]! * m[y]!)
  | .div d x y => m.set! d (m[x]! / m[y]!)
  | .mod d x y => m.set! d (m[x]! % m[y]!)
def opsA (l : List Op) (m : Array ℕ) : Array ℕ := l.foldl opA m
def iterA (body : List Op) : ℕ → Array ℕ → Array ℕ
  | 0, m => m
  | n + 1, m => iterA body n (opsA body m)
def arr (l : List (ℕ × ℕ)) : Array ℕ := l.foldl (fun a rv => a.set! rv.1 rv.2) (Array.replicate R.top 0)

#eval rep "third_block (function memory)" ([7, 15, 31, 63].flatMap fun p => (List.range 5).flatMap fun P =>
  (List.range 5).map fun N =>
    let m := mem [(R.c3, 3), (R.pp, p), (R.aP, 7 * P), (R.aN, 5 * N), (R.t, 99), (R.u, 98), (R.v, 97)]
    execOps bThird m R.aR == thirdN p (7 * P) (5 * N))
#eval rep "third_block (array)" ([7, 15, 31, 63, 127, 255, 2 ^ 37 - 1, 2 ^ 38 - 1].flatMap fun p =>
  (List.range 40).flatMap fun P => (List.range 40).map fun N =>
    let m := arr [(R.c3, 3), (R.pp, p), (R.aP, 7 * P * p / 11), (R.aN, 5 * N * p / 13), (R.t, 99)]
    let m' := opsA bThird m
    m'[R.aR]! == thirdN p (7 * P * p / 11) (5 * N * p / 13) && m'[R.aP]! == m[R.aP]! && m'[R.pp]! == p)
#eval rep "pow_iter (function memory)" ((List.range 4).flatMap fun j => [(R.p2, R.c2), (R.X, R.b), (R.Rr, R.Bm)].map fun yB =>
    let m := mem [(R.c1, 1), (yB.1, 3), (yB.2, 5), (R.i, 7)]
    iter (bPowBody yB.1 yB.2) j m yB.1 == 3 * 5 ^ j && iter (bPowBody yB.1 yB.2) j m R.i == 7 - j)
#eval rep "pow_iter (array)" ((List.range 40).flatMap fun j => [(R.p2, R.c2), (R.X, R.b), (R.Rr, R.Bm)].map fun yB =>
    let m := arr [(R.c1, 1), (yB.1, 3), (yB.2, 5), (R.i, 17)]
    (iterA (bPowBody yB.1 yB.2) j m)[yB.1]! == 3 * 5 ^ j && (iterA (bPowBody yB.1 yB.2) j m)[R.i]! == 17 - j)
#eval rep "log_iter (function memory)" ((List.range 6).flatMap fun k => (List.range (min k 3 + 1)).map fun j =>
    let m := mem [(R.c1, 1), (R.c2, 2), (R.x, 2 ^ k), (R.flag, 2 ^ k - 1), (R.k, 4)]
    iter bLogBody j m R.x == 2 ^ (k - j) && iter bLogBody j m R.k == 4 + j
      && iter bLogBody j m R.flag == 2 ^ (k - j) - 1)
#eval rep "log_iter (array)" ((List.range 60).flatMap fun k => (List.range (k + 1)).map fun j =>
    let m := iterA bLogBody j (arr [(R.c1, 1), (R.c2, 2), (R.x, 2 ^ k), (R.flag, 2 ^ k - 1), (R.k, 4)])
    m[R.x]! == 2 ^ (k - j) && m[R.k]! == 4 + j && m[R.flag]! == 2 ^ (k - j) - 1)
#eval rep "cstar_iter (function memory)" ((List.range 2).flatMap fun j => [(1000, 16), (40000, 5), (7, 100)].map fun Xb =>
    let m := mem [(R.c1, 1), (R.X, Xb.1), (R.b, Xb.2), (R.flag, (Xb.1 + 1 - 1 ^ 5) * (Xb.2 + 1 - 1))]
    iter bCstarBody j m R.cst == j
      && iter bCstarBody j m R.flag == (Xb.1 + 1 - (j + 1) ^ 5) * (Xb.2 + 1 - (j + 1)))
#eval rep "cstar_iter (array)" ((List.range 60).flatMap fun j => [(1000, 16), (40000, 5), (7, 100), (2 ^ 40, 2 ^ 20)].map fun Xb =>
    let m := iterA bCstarBody j (arr [(R.c1, 1), (R.X, Xb.1), (R.b, Xb.2), (R.flag, (Xb.1 + 1 - 1 ^ 5) * (Xb.2 + 1 - 1))])
    m[R.cst]! == j && m[R.flag]! == (Xb.1 + 1 - (j + 1) ^ 5) * (Xb.2 + 1 - (j + 1)))
-- horner_iter on the real stage-15 memory is covered by `TestsS.lean` (stage 16 = hsum k (ss k - 1)); here
-- the closed form of every pass at k = 14, 15, 18
def stage15 (k : ℕ) : Array ℕ := arr (facts k 15)
#eval rep "horner_iter (array, every pass)" ([14, 15, 18].flatMap fun k => (List.range (ss k)).map fun j =>
    let m := iterA bHornerBody j (stage15 k)
    m[R.S]! == hsum k j && m[R.n1]! == N1 k + j * (3 * DD k ^ 2) && m[R.i]! == ss k - 1 - j)

end F6R.Test

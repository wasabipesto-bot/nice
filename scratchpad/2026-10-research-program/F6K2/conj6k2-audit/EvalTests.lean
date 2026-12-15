import C6K2.G21_n1
/-! conj6k2 audit, extra checks 1 and 3 (auditor's file, not part of the package). Core Lean only.
Part A: `#eval` lines are UNTRUSTED evidence (compiled/interpreted code).
Part B: `example … := by decide +kernel` lines are checked by the kernel. -/

open C6K2

-- the residues and bit lengths of the four roots (compare with the auditor's Python, roots-*.out)
#eval [21, 22, 23, 25].map fun k =>
  let n := if k = 21 then root21 else if k = 22 then root22 else if k = 23 then root23 else root25
  (k, n.log2 + 1, n % 1000000007, n % 1000000009, n % 998244353, n % 2305843009213693951,
   n % 618970019642690137449562111, n % 170141183460469231731687303715884105727)

-- The literal definitions added by `Gen` have no compiled code (they were added with `addDecl` only), so `#eval`
-- reads their values from the environment (`C6K2.Gen.litOf`) and rebuilds the stage list c1_L from the pack
-- literals as `#c6pchunk` does (j = schedJ, mask = P_{s/(k+1)} >>> (s mod (k+1))).
#eval show Lean.CoreM _ from do
  let c1 ← C6K2.Gen.litOf `C6K2.L21.c1
  let d1 ← C6K2.Gen.litOf `C6K2.L21.d1
  let d0 ← C6K2.Gen.litOf `C6K2.L21.d0
  let P0 ← C6K2.Gen.litOf `C6K2.L21.p_P0
  let P1 ← C6K2.Gen.litOf `C6K2.L21.p_P1
  let L := (List.range 41).map fun s => (C6K2.Gen.schedJ 21 s, (if s / 22 = 0 then P0 else P1) >>> (s % 22))
  return [
    ("A1 fin root21 c1 (expect true)", toString (fin 21 838861 1258291 root21 c1)),
    ("A1 changes2 c1 (expect 1622547)", toString (changes2 21 22 c1)),
    ("A1 runL c1_L d1 == c1 (expect true)", toString (runL 21 L d1 == c1)),
    ("A2 sorted2 d1 (expect false)", toString (sorted2 21 22 d1)),
    ("A2 fin root21 d1 (expect false)", toString (fin 21 838861 1258291 root21 d1)),
    ("A4 fin l2+1,l3-1 (expect false)", toString (fin 21 838862 1258290 root21 c1)),
    ("A4 fin l2-1,l3+1 (expect false)", toString (fin 21 838860 1258292 root21 c1)),
    ("A5 runL c1_L d1 == c1 xor 1 (expect false)", toString (runL 21 L d1 == (c1 ^^^ 1))),
    ("A5 runL c1_L (d1 xor 1) == c1 (expect false)", toString (runL 21 L (d1 ^^^ 1) == c1)),
    ("A5 pre (root21+1) == d0 (expect false)", toString (pre 21 838861 (root21 + 1) == d0)),
    ("A5 spreadD (d0 xor 1) == d1 (expect false)", toString (spreadD 21 0 21 (d0 ^^^ 1) == d1)),
    ("A6' n=b^(L-1) through root21's stages (expect false)",
      toString (let n := 1 <<< (21 * 419430); fin 21 838861 1258291 n (runL 21 L (word2 21 838861 n))))]
-- A3. y = 0 (sorted, no change) fails the count
#eval fin 21 838861 1258291 root21 0                -- expect false
-- A6. a non-witness at k = 21: n = b^(L-1), L = 419431 (in I_b, digits 0 and 1 only, D = 2). The sorted field
-- sequence of its word is 0, …, 0, 1, 1 (two ones); any routing's output that passes the order check is this word.
#eval let n := 1 <<< (21 * 419430); let y := (1 <<< (22 * (2^21 - 1))) + (1 <<< (22 * (2^21 - 2)));
  (fin 21 838861 1258291 n y, changes2 21 22 y, sorted2 21 22 y)     -- expect (false, 1, true)
-- A7. small base b = 32 (k = 5), n = 32^6: in I_32 (lengths 13 + 19), D = 2; every stage list of the schedule
-- with all masks set, and with no masks, gives false
#eval let n := 32^6; let w := word2 5 13 n;
  let full := (List.range 9).map fun s => (if s < 5 then 4 - s else s - 4, 2^(6*32) - 1);
  (fin 5 13 19 n (runL 5 full w), fin 5 13 19 n (runL 5 [] w), fin 5 13 19 n 0)   -- expect (false, false, false)

-- B. kernel-checked versions
set_option maxRecDepth 100000
example : root21 >>> 8808034 = 1 := by decide +kernel
example : root21 % 2305843009213693951 = 2107916885277560703 := by decide +kernel
example : root21 % 170141183460469231731687303715884105727 = 28164137968535131665529521373256799506 := by decide +kernel
example : root21 % 1000000007 = 49615689 := by decide +kernel
example : root22 >>> 18454933 = 1 := by decide +kernel
example : root22 % 2305843009213693951 = 2229074539778921179 := by decide +kernel
example : root22 % 170141183460469231731687303715884105727 = 76168986197382177692330376251456871982 := by decide +kernel
example : root22 % 1000000007 = 361960617 := by decide +kernel
example : root23 >>> 38587592 = 1 := by decide +kernel
example : root23 % 2305843009213693951 = 1657360924303176410 := by decide +kernel
example : root23 % 170141183460469231731687303715884105727 = 131366115755109564515250404275512045124 := by decide +kernel
example : root23 % 1000000007 = 184991809 := by decide +kernel
example : root25 >>> 167772154 = 1 := by decide +kernel
example : root25 % 2305843009213693951 = 1004389745159426752 := by decide +kernel
example : root25 % 170141183460469231731687303715884105727 = 113311396635257591587850258669119185829 := by decide +kernel
example : root25 % 1000000007 = 650172254 := by decide +kernel
example : fin 21 838861 1258291 root21 L21.d1 = false := by decide +kernel
example : fin 21 838861 1258291 root21 0 = false := by decide +kernel
example : (runL 21 L21.c1_L L21.d1 == (L21.c1 ^^^ 1)) = false := by decide +kernel
example : fin 21 838861 1258291 (1 <<< (21 * 419430))
    ((1 <<< (22 * (2^21 - 1))) + (1 <<< (22 * (2^21 - 2)))) = false := by decide +kernel
example : fin 5 13 19 (32^6) (runL 5 [] (word2 5 13 (32^6))) = false := by decide +kernel

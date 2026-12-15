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

-- A1. the real certificate output passes; its change count
#eval fin 21 838861 1258291 root21 L21.c1           -- expect true
#eval changes2 21 22 L21.c1                         -- expect 1622547 (= D - 1: 0 is a digit)
#eval sorted2 21 22 L21.c1                          -- expect true
-- A2. the unsorted packed word fails the order check
#eval sorted2 21 22 L21.d1                          -- expect false
#eval fin 21 838861 1258291 root21 L21.d1           -- expect false
-- A3. y = 0 (sorted, no change) fails the count
#eval fin 21 838861 1258291 root21 0                -- expect false
-- A4. wrong lengths fail
#eval fin 21 838862 1258290 root21 L21.c1           -- expect false
#eval fin 21 838860 1258292 root21 L21.c1           -- expect false
-- A5. corrupted checkpoints: the checked equations fail
#eval (runL 21 L21.c1_L L21.d1 == (L21.c1 ^^^ 1))   -- expect false
#eval (runL 21 L21.c1_L (L21.d1 ^^^ 1) == L21.c1)   -- expect false
#eval (pre 21 838861 (root21 + 1) == L21.d0)        -- expect false
#eval (spreadD 21 0 21 (L21.d0 ^^^ 1) == L21.d1)    -- expect false
-- A6. a non-witness at k = 21: n = b^(L-1), L = 419431 (in I_b, digits 0 and 1 only, D = 2). The sorted field
-- sequence of its word is 0, …, 0, 1, 1 (two ones); any routing's output that passes the order check is this word.
#eval let n := 1 <<< (21 * 419430); let y := (1 <<< (22 * (2^21 - 1))) + (1 <<< (22 * (2^21 - 2)));
  (fin 21 838861 1258291 n y, changes2 21 22 y, sorted2 21 22 y)     -- expect (false, 1, true)
-- the same n through the package's own certificate stages (masks for root21, i.e. wrong masks for this n)
#eval let n := 1 <<< (21 * 419430); fin 21 838861 1258291 n (runL 21 L21.c1_L (word2 21 838861 n))  -- expect false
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

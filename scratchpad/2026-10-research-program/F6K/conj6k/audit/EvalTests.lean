import C6K.D17
import C6K.D18
import C6K.D19
import C6K.R13

/-! Auditor's file (not part of the package). UNTRUSTED EVIDENCE ONLY: `#eval` runs compiled/interpreted code,
not the kernel. (1) the Lean roots modulo six primes and their bit lengths, to compare with the auditor's Python;
(2) `ok2` on non-witnesses must be false; (3) the count `changes2` on the sorted words of n17, n18, n19. -/

open C6K

def primes : List Nat := [1000000007, 1000000009, 998244353, 2^61 - 1, 2^89 - 1, 2^127 - 1]

#eval ("n17", Nat.log2 n17 + 1, primes.map (n17 % ·))
#eval ("n18", Nat.log2 n18 + 1, primes.map (n18 % ·))
#eval ("n19", Nat.log2 n19 + 1, primes.map (n19 % ·))
#eval ("n13", Nat.log2 C6K.Regression.n13 + 1, primes.map (C6K.Regression.n13 % ·))

-- non-witnesses
/-- in I_b at b = 2^13 but D = 2 -/
def bad13 : Nat := (2^13)^1638
/-- the C6M family at k = 15 (2^15 - 1 composite): in I_b, D = 18664 < 24576 = 3b/4 -/
def near15 : Nat := 69105250213 * (2^15)^6551 + ((2^15)^6551 - 1) / (2^15 - 1) + 480858997
/-- outside I_b at b = 2^13: n = b^rootBound -/
def out13 : Nat := (2^13)^1639

#eval ("bad13 true lengths", ok2 13 3277 4915 bad13)                -- expect false
#eval ("near15 true lengths", ok2 15 13107 19661 near15)            -- expect false
#eval ("near15 count", changes2 15 16 (sortB 15 16 15 (word2 15 13107 near15)))  -- expect 18663
#eval ("out13 lengths summing to b", ok2 13 3279 4913 out13)       -- expect false
#eval ("out13 true lengths", ok2 13 3279 4918 out13)               -- expect false
#eval ("n13 true", ok2 13 3277 4915 C6K.Regression.n13)             -- expect true (regression root)
#eval ("n13 wrong l2,l3 (+1,-1)", ok2 13 3278 4914 C6K.Regression.n13)   -- expect false
#eval ("n13 wrong l2,l3 (-1,+1)", ok2 13 3276 4916 C6K.Regression.n13)   -- expect false
#eval ("n13 at k = 14", ok2 14 3277 13107 C6K.Regression.n13)       -- expect false
#eval ("n17 wrong l2,l3 (+1,-1)", ok2 17 52430 78642 n17)          -- expect false
#eval ("n17 wrong l2,l3 (-1,+1)", ok2 17 52428 78644 n17)          -- expect false
#eval ("n17 + 1", ok2 17 52429 78643 (n17 + 1))                    -- either; reported
#eval ("n17 true", ok2 17 52429 78643 n17)                         -- expect true
-- the counts (expect 98670, 197698, 394647) and the sortedness flags
#eval ("n17 count/sorted", let y := sortB 17 18 17 (word2 17 52429 n17); (changes2 17 18 y, sorted2 17 18 y))
#eval ("n18 count/sorted", let y := sortB 18 19 18 (word2 18 104858 n18); (changes2 18 19 y, sorted2 18 19 y))
#eval ("n19 count/sorted", let y := sortB 19 20 19 (word2 19 209715 n19); (changes2 19 20 y, sorted2 19 20 y))
-- sorted2 must reject an unsorted word: the unsorted packed word of n17 itself
#eval ("n17 unsorted word, sorted2", sorted2 17 18 (word2 17 52429 n17))   -- expect false

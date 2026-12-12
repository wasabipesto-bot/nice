# X2 sketch: the two ends together (2026-12-12, started 02:32 UTC)

**Setting.** Overlap join: bottom list Y = residues y mod b^s_l whose 2·s_l low output digits are distinct; top
list X = prefixes x (n ∈ [x·b^s_h, (x+1)·b^s_h)) whose certified leading digits are distinct; s_h ≤ s_l, a pair
agrees on digits s_h…s_l−1 and is then a complete n. Pair test = certified masks disjoint.

**The structure to exploit (to be proved exactly, then measured).** Write the pair as n = y + b^s_l·e + b^(p+1)·(…),
e = the k = p+1−s_l digits of x just above the bottom's depth. For k ≤ s_l,

  n^r mod b^(p+1) = y^r mod b^(p+1) + b^s_l · ( r · e · (y^(r−1) mod b^k) mod b^k ),   r = 2, 3,

so every two-ended output digit at positions s_l…p is a function of y and **one bilinear residue**
t_r = r·e·c_r(y) mod b^k (the low view). The high view has the mirror form with the bottom's digits just below
s_h. So the "bilinear structure in (low, high)" of the middle digits is exactly a product of a k-digit piece of
x with a k-digit piece of y, plus terms of one side.

**Candidate batch tests (what X2 asks for).**
1. *Multiplier-sorted query*: for one digit at a time, sort X by c·e_x mod b^k for each multiplier c; each y
   answers its allowed digit values as intervals of t: cost b^k·|X| + |Y|·(intervals) + output, against
   |X||Y| pair tests.
2. *Lazy deepening guided by the other side*: multiplication by a unit is an automorphism of the residue trie,
   so all band digits (n² and n³) are tested by walking, per y, the residue trie of the e-values present among
   the x of y's key, pruning on y's own mask and the new digits; a node test kills every x below it at once.
3. *Fourier batching over one side* (counting via the e-histogram's DFT): needs exact zero counts to certify.

**Success** = on real overlap-join lists at bases 14–24, with the join's shape re-optimised for every
competitor: the pair term (unit operations: pair tests + node tests + list entries) falls by ≥ ×1.3 net, or a
two-ended digit test certifies whole blocks of pairs that the certified masks do not.

**Kill criterion.** If (a) the batch tests are provably the same as deepening one of the two trees (the shape
question the join already optimises), or (b) measured, the best of them gains < ×1.3 over the best-shaped
plain overlap join at every base 14–24 tested, the lens fails.

**Plan.** `structure.py`: exact check of the formula (every pair, bases 10–20). `gain.py`: real lists, all
shapes, counts of pairs / survivors / node tests for the plain join, the deeper join, and schemes 1–2.

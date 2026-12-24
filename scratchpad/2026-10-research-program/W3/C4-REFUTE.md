# C4B: Orthogonal Vectors against conjecture 4 as pinned (the true `JoinPasses`)

Assignment C4B of `W3/BRIEF-C4.md`. Working files: `W3/c4b/`. Labels: [P] proved here, [C] computed (program and
range), [J] judgement, [L] lead from elsewhere, not re-proved.

## State and next step

- (2026-12-24 06:31 UTC) **No reduction of Orthogonal Vectors to the pinned problem was found.** The report says at which condition
  the attempt fails (the window clause, §5 and §6) and with which test (§7), what is proved on the way (§3, §4,
  §5.1, §6.1), and what weaker statement survives (§8). Sections 0 to 3 are written; 4 to 9 are being written in
  this order (each is saved as soon as it is finished).
- Computations so far, all on the M4 in `~/claude/w3-c4b/`, outputs copied to `W3/c4b/`:
  `selftest.py` (PID 7759, started 06:25:20 UTC, ended), `exp_rect.py` for seven bases (PID 7829, started
  06:26:52 UTC, ended), `exp_ov.py` for four bases (PID 7916, started 06:28:59 UTC; three bases done at 06:30 UTC,
  base 102 was still running).
- Next step: §4 to §9; read the last output of PID 7916; the test of Theorem B3 (`b3_test.py`).

## Running processes

- M4, `~/claude/w3-c4b/`: PID 7916 (`sh -c` loop over `exp_ov.py`, started 2026-12-24 06:28:59 UTC, nice 19), base
  102 pending at the time of writing. Nothing on ivory, nothing on eventeo.

## 0. Result in short

1. **[J] The reduction asked for does not exist in the forms tried, and the failing condition is the window clause
   (the third clause of `JoinPasses`).** Clauses 1 and 2 (n ∈ A_b; forced digits duplicate-free) can carry an
   Orthogonal Vectors instance: this is proved for the suffix side (§3), and realised for both sides by search at
   bases 57, 62, 82 with every one of the 1024 pairs checked against the pinned definitions (§7). On every such
   family the window clause then removes the orthogonal pairs at the pseudo-random rate (1 − |F|/b)^s, F the forced
   digits (measured: 12, 13, 5 of 243 orthogonal pairs survive at bases 57, 62, 82; on rectangles on which
   clauses 1 and 2 hold for every pair the rate is 0.161, 0.073, 0.068, 0.028, 0.021, 0.012, 0.008 at bases
   42, 57, 62, 77, 82, 97, 102).
2. **[P] Why no proof can go through a map u ↦ x_u, v ↦ y_v with "passes iff orthogonal":** such a map needs, for
   dimension d, a rectangle of 2^⌊d/2⌋ × 2^⌈d/2⌉ valid entries on which EVERY pair passes `JoinPasses` (§6.1).
   **[J]** In the random-digit model such rectangles have side at most about 1.6·ln b; the two algebraic families
   on which the window is under control (the sparse numbers of C4.1, the smooth prefixes of Lemma W of
   `W3/C4-PROVE.md`) both violate clause 2 or the window clause on every pair, for a stated reason (§5.3).
3. **[P] Replication does not rescue the reduction:** if every encoded pair passes the window with probability at
   most p = e^(−γb) and the encoding needs b ≥ 5d − 3, then repeating prefixes and suffixes gives an algorithm for
   Orthogonal Vectors in dimension c·log₂ N only when c < 2δ·ln 2/(5γ(2 − δ)); with the measured γ ≈ 0.05 this is
   c < 5.5·δ/(2 − δ), a bounded dimension, where the conjecture says nothing (§6.2).
4. **[P] Digit control at the bottom (§3):** for a unit y₀ the pair (digit i of y², digit i of y³) runs, as digit i
   of y varies, over exactly the b points of one line 3y₀(σ − c) ≡ 2(κ − c′) (mod b); so one of the two digits can
   be prescribed (subject to a parity condition when b is even, a condition mod 3 when 3 | b) and never both
   freely. A suffix whose 2s bottom digits are distinct and avoid any set T with
   (gcd(2,b) + gcd(3,b))·(|T| + 2s − 2) + gcd(3y₀ − 2, b) < b is found digit by digit without backtracking.
5. **[P] The pinned Lean text contains nothing that decides the statement cheaply (§2).**
6. **What survives (§8):** under the Orthogonal Vectors conjecture, C4.1 [L] is hardness of the window clause
   without clause 2; hardness of clauses 1 and 2 without the window is NOT proved here (the suffix side is, the
   prefix side is only found by search). Neither is the pinned conjecture. The narrowest open statement is in §8.

## 1. What C4.1 does, where its pairs fail, and what a reduction to the true problem needs

Notation: L = `rootLen b` = ⌊(b+3)/5⌋, s = ⌊L/2⌋, B = b^s, ℓ = L − s (the number of digits of a prefix),
n = xB + y. E(y) = `lowDigits b (y²) s ++ lowDigits b (y³) s`, D(x) = the two `commonTop` lists of
`forcedDigits`, W(x, y) = ⌊n³/b^L⌋ mod B, whose s digits are `joinWindow b x y`. With this notation
`forcedDigits b x y = E(y) ++ D(x)` and `JoinPasses b x y` ⟺ (i) n is in the length interval of A_b,
(ii) (x + y) mod (b − 1) ∈ R_b = {r : r² + r³ ≡ b(b−1)/2 mod b − 1}, (iii) E(y) ++ D(x) has no repeat,
(iv) no digit of W(x, y) is in E(y) ++ D(x). This is Lemma 1.1 of `W3/C4-PROVE.md` [L]; **[C]** my own
transcription `W3/c4b/pinned.py` agrees with the four-condition form on every valid pair of the bases 2 to 13
(3,997 pairs, 45 passing; `selftest.py` T1, output `selftest.out`).

- **C4.1 [L]** (`contrib/lumen/window-ov/`, two referee reports read): b = Θ(d²), prefixes x = B/3 + P + F with
  B | x², suffixes y = c + Y < b^(2d+3), every n in A_b, and W = y² + 3⌊Py²/B⌋ with lowest digit c² + 6c⟨u,v⟩.
  **The step that makes every pair fail `JoinPasses`:** n ≡ c (mod b³) with c² < b, so digits 1 and 2 of n² are
  both 0 and `forcedDigits` has a repeat (clause 2). It is not an accident of the parameters: the window is
  under control there BECAUSE y is short and x is sparse (y² < B, so the window shows y² itself), and a short y
  has y² < B, hence zeros among the s bottom digits of n² as soon as y² < b^(s−2).
- **What a reduction to the pinned problem needs.** The Orthogonal Vectors conjecture (R. Williams 2005; the name
  and this form: Abboud and Vassilevska Williams 2014; V. Vassilevska Williams, "On some fine-grained questions in
  algorithms and complexity", 2018): *for every ε > 0 there is c ≥ 1 such that no randomized algorithm decides,
  for two sets of N vectors in {0,1}^d with d = ⌈c·log₂ N⌉, whether some u in the first and v in the second have
  ⟨u, v⟩ = 0, in time O(N^(2−ε)) on a word RAM with words of O(log N) bits.* To contradict it from `conj4` (some
  δ, program, C, k) one needs, for every c, bases b ≤ poly(d) and maps u ↦ x_u, v ↦ y_v computable in
  N^(1+o(1)) bit operations in total, with valid lists, such that some orthogonal pair exists iff the output is
  nonempty (the program is run with a step budget C·b^k·(2 + M^(2−δ)); a logarithmic-cost program of cost T is
  simulated on the word RAM in T·polylog T). With b = poly(d) = polylog N the factor b^k is N^(o(1)).

## 2. The pinned Lean text: one page of checks [P unless marked]

Read: `Statements.lean` lines 62 to 122, `Basic.lean`, `Machine.lean`, and the prose (README from line 250).

- **Degenerate bases.** s = 0 exactly for 2 ≤ b ≤ 6 (L = 1). Then B = 1, `JoinInput` forces Y ⊆ [0] and
  1 ≤ x < b, `forcedDigits` and `joinWindow` are empty, and `JoinPasses b x 0` ⟺ x ∈ A_b: at most b − 1 pairs,
  a table lookup. s = 1 for 7 ≤ b ≤ 16 (L ∈ {2, 3}): at most b² prefixes and b suffixes. In general, for lists of
  length M ≤ b^K the trivial join costs M²·poly(b) ≤ b^(2K+O(1)); a fixed k absorbs any fixed K, so no finite set
  of bases and no list of polynomial length decides the statement. [C] bases 2 to 13 enumerated in full (T1).
- **Bases with A_b empty.** b ≡ 1 (mod 5) (lengths) and b ≡ 3 (mod 4) (digit sum: n²(n+1) is even, (b−1)/2 is
  odd, b − 1 is even): the output is empty and a program may test b first. Nothing follows.
- **`commonTop` when the two ends have different lengths** returns []: this happens iff a power of b lies in
  ((xB)^j, (xB+B−1)^j] (j = 2 or 3), for at most one prefix per power; the pair then has fewer forced digits. For
  equal lengths the list is the common leading digits, capped at s; it is never the whole number (the ends
  differ). No effect on the statement.
- **Lists of length 0 or 1.** `joinOutput` is [] if either list is empty; the bound is then
  C·b^k·(1 + M^(2−δ)), which a program meets by reading the two lengths. With both lists empty M = 0 and
  (0 : ℝ)^(2−δ) is 0 (or 1 if δ = 2): harmless, the "1 +" is there for this.
- **The exponent.** For M ≥ 1, M^(2−δ) decreases in δ, so `conj4` with δ implies it with every smaller δ′ > 0: a
  refutation may assume δ ≤ 1 and a proof may take δ small. For δ ≥ 1 the bound still exceeds the cost of
  reading the input (M entries of at most ℓ·log₂ b + 1 bits), so no contradiction comes from input size alone.
- **Layout and cost model.** Input b, |X|, X…, |Y|, Y… in cells 0, 1, …; output count in cell 0, pairs in cells
  1 … 2Z; each instruction costs 1 plus the bit lengths it touches; every number of the problem has at most
  3L·log₂ b + 1 = O(b log b) bits, so one test of `JoinPasses` costs poly(b). Writing the output costs Z·poly(b),
  inside the bound. Multiplication at linear cost changes costs by factors poly(b) only. An address computed
  from a set of digits (b bits) costs b per access. I see no artifact of the model that helps either side.
- **Pinned text against the prose.** They agree: lists of distinct entries, each of length at most M (Lean:
  M = max of the two lengths); the three clauses; O(poly(b)·(M^(2−δ) + Z)) "including preprocessing" against
  C·b^k·(1 + M^(2−δ) + Z). The Lean text adds only what the prose leaves implicit: x has exactly L − s digits,
  y < B, zeros count among the bottom digits, and the cap s on each `commonTop`. The prose's formula for the
  window when L = 2s, (3x²y + ⌊3xy²/B + y³/B²⌋) mod B, is Lemma W1 below ([C] T3).
- **Conclusion.** Nothing in the pinned text decides `conj4` cheaply in either direction.

## 3. The bottom digits: what can be prescribed for the square and the cube together

For an integer m ≥ 0 and i ≥ 0 write dig(m, i) = ⌊m/b^i⌋ mod b (the pinned `dig`); it depends only on
m mod b^(i+1).

**Lemma B1 (one digit of y moves both digits along a line) [P].** Let b ≥ 2, i ≥ 1, 0 ≤ Y < b^i, y₀ = Y mod b,
t ∈ {0, …, b − 1} and y = Y + t·b^i. Then

  dig(y², i) ≡ dig(Y², i) + 2·y₀·t  and  dig(y³, i) ≡ dig(Y³, i) + 3·y₀²·t  (mod b).

*Proof.* y² = Y² + 2Yt·b^i + t²·b^(2i) and 2i ≥ i + 1, so y² ≡ Y² + 2Yt·b^i (mod b^(i+1)). Write Y² = q·b^i + r
with 0 ≤ r < b^i; then Y² + 2Yt·b^i = (q + 2Yt)·b^i + r, its digit i is (q + 2Yt) mod b, and q ≡ dig(Y², i),
Y ≡ y₀ (mod b). For the cube, y³ = Y³ + 3Y²t·b^i + 3Yt²·b^(2i) + t³·b^(3i) ≡ Y³ + 3Y²t·b^i (mod b^(i+1)) and the
same computation gives the claim. ∎

**Corollary B2 (exactly what can be prescribed) [P].** In Lemma B1 let gcd(y₀, b) = 1, c = dig(Y², i),
c′ = dig(Y³, i). As t runs over {0, …, b − 1}, the pair (σ, κ) = (dig(y², i), dig(y³, i)) takes b distinct values,
and they are exactly the solutions in (ℤ/b)² of

  3·y₀·(σ − c) ≡ 2·(κ − c′) (mod b).

Hence, at every position i ≥ 1 and whatever the lower digits are:
- (a) the square digit can be given the value σ* iff σ* ≡ c (mod gcd(2, b)); the cube digit is then one of
  gcd(2, b) determined values;
- (b) the cube digit can be given the value κ* iff κ* ≡ c′ (mod gcd(3, b)); the square digit is then one of
  gcd(3, b) determined values;
- (c) both can be prescribed only for the b pairs of the line, out of b².
In bases prime to 6 each of the two digits can be prescribed alone at every position i ≥ 1 (so every residue
q mod B with q ≡ y₀² mod b is y² mod B for exactly one y < B with y ≡ y₀ mod b, and y³ mod B is then determined);
in even bases the parity of each square digit is fixed by the lower digits, and when 3 | b the residue mod 3 of
each cube digit is. At position 0 the two digits are y₀² mod b and y₀³ mod b.

*Proof.* By B1, (σ − c, κ − c′) = (2y₀t, 3y₀²t), which satisfies 3y₀·(2y₀t) = 2·(3y₀²t). Injectivity: if t, t′
give the same pair then 2y₀(t − t′) ≡ 0 and 3y₀²(t − t′) ≡ 0; y₀ is a unit, so 2(t − t′) ≡ 0 ≡ 3(t − t′), and the
difference gives t ≡ t′. The solution set: (σ′, κ′) ↦ 3y₀σ′ − 2κ′ is a homomorphism (ℤ/b)² → ℤ/b; it is onto
because gcd(3y₀, 2, b) = 1 (if b is even the unit y₀ is odd, so gcd(3y₀, 2) = 1; if b is odd, gcd(2, b) = 1); its
kernel has b elements. So the b distinct pairs are all the solutions. (a): σ − c = 2y₀t ranges over the
multiples of gcd(2, b), each for gcd(2y₀, b) = gcd(2, b) values of t. (b) likewise with 3y₀². ∎

**[C]** `selftest.py` T2: Lemma B1 and the line of Corollary B2, for every base 3 ≤ b ≤ 23, i ∈ {1, 2}, every
Y < b^i with gcd(Y mod b, b) = 1 and every t: 2,890 cases (Y, i, b), all hold (`selftest.out`).

**Theorem B3 (suffixes with 2s distinct bottom digits that avoid a given set, digit by digit) [P].** Let b ≥ 2,
s ≥ 1, T ⊆ {0, …, b − 1}, and y₀ with gcd(y₀, b) = 1 such that y₀² mod b and y₀³ mod b are distinct and not in T.
Put g₂ = gcd(2, b), g₃ = gcd(3, b), g = gcd(3y₀ − 2, b), and for 1 ≤ i < s

  a_i = b − (g₂ + g₃)·(|T| + 2i) − g.

Build y = y₀ + y₁b + … + y_(s−1)b^(s−1) by choosing, for i = 1, …, s − 1 in turn, any digit y_i for which
dig(y², i) and dig(y³, i) are distinct, not in T, and different from the 2i digits dig(y², j), dig(y³, j), j < i.
Then at step i at least a_i digits qualify. So if a_(s−1) ≥ 1 the construction never fails, it uses s − 1 steps
of b trials each, E(y) has no repeat and E(y) ∩ T = ∅, and the number of such y is at least ∏_(1≤i<s) a_i.

*Proof.* At step i let F be the union of T and the 2i digits already produced: |F| ≤ |T| + 2i. By B1 the square
digit is c + 2y₀t; t ↦ 2y₀t takes each of its values for exactly gcd(2y₀, b) = g₂ values of t, so at most g₂·|F|
digits t put the square digit in F. Likewise at most g₃·|F| digits t put the cube digit c′ + 3y₀²t in F. The two
digits coincide iff y₀(3y₀ − 2)·t ≡ c − c′ (mod b), which has at most gcd(y₀(3y₀ − 2), b) = g solutions. The
remaining at least a_i digits qualify. Positions 0 … s − 1 of y² and y³ are then 2s distinct digits outside T. ∎

*Example.* b prime to 30 and y₀ = b − 1: the two digits at position 0 are 1 and b − 1, g₂ = g₃ = 1,
g = gcd(5, b) = 1, and a_(s−1) ≥ 1 holds whenever |T| ≤ (b − 1)/2 − 2s + 1; since 2s ≤ (b + 3)/5, every T with
|T| ≤ 3b/10 − 1 that avoids 1 and b − 1 is allowed. So the 2s bottom digits can be kept distinct AND out of any
prescribed 30 % of the alphabet, with at least a_i free choices at each step. **[C]** `b3_test.py` (see §7).

**Remarks.** (1) [P] Since E(y) must have no repeat, a passing suffix is never short: y² mod B ≥ b^(s−2) (two
zeros among the top two of the s digits would be a repeat), so y ≥ b^(s/2 − 1); this is what excludes the suffixes
of C4.1. (2) [J] A PRESCRIBED square digit at a position (a marker for one coordinate of a vector) leaves the cube
digit at that position to Corollary B2: it is the determined value, and it must miss T and the digits used so
far. The count of Theorem B3 does not cover one forced digit; choosing the digit below it suitably does (the
cube digit at position i is, as a function of the digit at position i − 1, a map with boundedly many preimages),
at positions where |T| + 2i is below about b/3. I did not write this out as a proof: in the search of §7 the
markers are placed without any difficulty, and the obstacle to the reduction is not on this side.

## 4. The top digits: the same one-parameter limit, without the exact arithmetic

**Lemma T1 (the digits common to a whole cylinder of prefixes) [P].** Let s ≥ 1, j ∈ {2, 3} and lo ≤ x ≤ hi. Then
`commonTop b ((lo·B)^j) ((hi·B+B−1)^j) s` is an initial segment of `commonTop b ((xB)^j) ((xB+B−1)^j) s`.

*Proof.* Put u = (lo·B)^j, v = (hi·B + B − 1)^j, so u ≤ (xB)^j < (xB + B − 1)^j ≤ v. If u and v have different
lengths the first list is empty. Otherwise let P be their common leading digits (k′ of them) and λ their length.
The integers of length λ whose leading k′ digits are P form an interval that contains u and v, hence the two
middle numbers: these have length λ and leading digits P, so their list of common leading digits begins with P,
and `take s` preserves initial segments. ∎

So D(x) can be searched digit by digit from the top (the search of §7 prunes with Lemma T1). What can be
PRESCRIBED is limited as at the bottom, for the same reason:

- **[P] D(x) has about 2(ℓ − 1) entries and none of them is free of x's low digits.** The two ends of the
  interval of squares differ by less than 2(x + 1)B² < 2b^(ℓ+2s), so (when no carry runs higher) the squares share
  all digits above position ℓ + 2s + 1, that is at least 2L − 2 − (ℓ + 2s + 1) = ℓ − 3 digits of the 2L − 1 or 2L,
  and at most s by the cap; likewise the cubes. [C] On the 280 prefixes built in §7, 12 ≤ … the forced lists had
  between 4s − 4 and 4s digits in all (column forced_min, forced_max of `exp_rect.out`).
- **[J] One parameter, two lists.** The leading digits of x² can be prescribed exactly (take x just above the
  square root of the prescribed number), and then the leading digits of x³ are those of (x²)^(3/2): determined.
  Making one of the two lists SHORT (x just below √(R·b^k) with R of few digits, so that the two ends of the
  interval of squares differ early) fixes x completely from R, and the other list is then the ℓ − 1 leading digits
  of R^(3/2)·b^(3k/2), which are not under control. Both lists short would need √(R·b^k) and ∛(R′·b^(k′)) in one
  interval of length B, that is R³·b^(3k) = R′²·b^(2k′)·(1 + O(b^(−ℓ))); with R, R′ short this forces equality,
  n₀ = r·b^m, which is an end of an interval and not interior to it, and the common digits are then r² followed
  by a run of zeros (a repeat).
- **[J] Closed forms give repeats.** For x near c·b^ℓ/(b − 1) the leading digits of x² are the arithmetic
  progression c², 2c², 3c², … (distinct), but those of x³ are c³·k(k−1)/2 reduced mod b − 1 with carries: a
  quadratic sequence that wraps about s²/(2b) ≈ b/200 times and meets the progression (for instance c³ = c²·c is
  in both). Residue classes do not separate them: a modulus S dividing b − 1 is preserved by the wrapping, but
  the carry ⌊c³k/(b − 1)⌋ runs through every class as soon as c³·s > (b − 1)·S. Denominators (b + 1)^j behave the
  same (alternating polynomial sequences of degree j − 1).
- **[J] Digit-by-digit choice with a proof.** At the top the digit of x² at depth k is known, after k digits of x,
  only up to a carry from below (two or three candidates), and the same for x³; a counting proof in the style
  of Theorem B3 must exclude a digit of x whenever ANY candidate is bad, which costs about 4·|bad| + o(b)
  excluded digits per step against 2·|bad| at the bottom. With the 2(ℓ − 1) ≈ b/5 digits of D(x) alone this is
  just affordable (4·b/5 < b); with a further restriction of D(x) to a zone of the alphabet (needed so that the
  suffixes can avoid the union of the D(x_u), see §5.2) it is not. The search of §7 finds such prefixes at once
  in every base tried; I have no proof that it always does.

**Consequence for the encoding.** A map u ↦ x_u with D(x_u) ∩ {markers} = {a_j : u_j = 1} is PROVED nowhere in
this report; it is realised by search at the bases of §7. Since the reduction fails at the window clause in any
case, I did not push this side further.

## 5. The window: the condition at which the reduction fails

### 5.1 The window and what a change of prefix does to it

**Lemma W1 [P].** Let L = 2s (so ℓ = s), x, y, P ≥ 0 integers, n = xB + y. Then

  W(x, y) = ⌊n³/B²⌋ mod B = (3x²y + ⌊(3xy²B + y³)/B²⌋) mod B,
  W(x + P, y) ≡ W(x, y) + 3·y·P·(2x + P) + ⌊3·P·y²/B⌋ + ε (mod B) with ε ∈ {0, 1}.

*Proof.* n³ = x³B³ + 3x²yB² + 3xy²B + y³, so ⌊n³/B²⌋ = x³B + 3x²y + ⌊(3xy²B + y³)/B²⌋, and b^L = B². For the
second line, 3y(x + P)² − 3yx² = 3yP(2x + P), and with a = 3xy²B + y³ the two floors differ by
⌊a/B² + 3Py²/B⌋ − ⌊a/B²⌋ ∈ ⌊3Py²/B⌋ + {0, 1}. ∎

**[C]** `selftest.py` T3: both lines, with the left sides computed from n³ directly, on 17,987 random triples
(x, y, P) at the bases 17, 22, 27, 32, 37, 47, 57 (those of the list in the script with L even): all hold.
For L odd the window is ⌊n³/(bB²)⌋ mod B and the same computation applies with one more digit; not written out.

**What it says [J].** Two prefixes x and x + P of a list, met with the same suffix y, have windows that differ by
P times 3y(2x + P) modulo B, plus the leading part of P·3y²/B. Clause 2 forces y to be long and dense (Remark 1 of
§3: y ≥ b^(s/2−1), and the s bottom digits of y² distinct), and D(x) forces the leading digits of x² and x³ to be
distinct, so neither factor is sparse: a change of the prefix at digit position j changes every window digit
from position j upwards through the first term and every window digit through the second (the digits of
3P·y² between positions s and 2s). The same holds for a change of the suffix. So on a family built to control
D and E, the windows of different pairs are, as far as I can see and as far as the counts of §7 show, unrelated.

### 5.2 Why the forced digits must live in zones, and what is left for the window [P]

Let u ↦ x_u, v ↦ y_v be such that (x_u, y_v) satisfies clause 2 whenever ⟨u, v⟩ = 0 (u, v ∈ {0,1}^d). The zero
vector is orthogonal to everything, so E(y_0) is disjoint from Z_D = ⋃_u D(x_u) and D(x_0) from Z_E = ⋃_v E(y_v):
the lists D(x_u) share an alphabet of at most b − 2s digits, and all the E(y_v) one of at most b − |D(x_0)|. For
an orthogonal pair the window must then avoid E(y_v) ∪ D(x_u), between 4s − 5 and 4s digits in the families of
§7, that is 35 % to 40 % of the alphabet, with each of its s digits.

### 5.3 The two families on which the window IS under control, and why neither helps

- **Sparse prefixes and short suffixes (C4.1) [L].** B | x² and y < b^(2d+3) give W = y² + 3⌊Py²/B⌋, a window of
  small digits, zeros in most positions. [P] But every suffix with y² < b^(s−2) violates clause 2 (Remark 1 of
  §3), and by the proof in C4.1 the control needs y³ and 3By²(P + F) below B², in particular y < b^(2s/3): the
  window is controlled exactly on suffixes that clause 2 excludes, up to the range b^(s/2−1) ≤ y < b^(2s/3),
  where y² ≥ B no longer holds as a window "showing y²" (the s bottom digits of y² are then all of y² or its
  lower part, and W = y² + … repeats them: clause 3 fails; this is the example of `W3/C4-PROVE.md` §4.2, x = U/3,
  W = y² for y² < B).
- **Smooth prefixes (Lemma W and its corollary in `W3/C4-PROVE.md` §4.2) [L].** If b^h | x (h = ⌈ℓ/2⌉) then
  W(x, y) = ⌊B·frac ψ(x, y)⌋ with ψ = (3xy²B + y³)/b^(L+s). I re-derived this (it is the case B | x² of
  Lemma W1 for L even). ψ is smooth, so on a rectangle that is short in real terms the TOP window digits are the
  same for all pairs; in the cited rectangles the top digit equals a forced digit and every pair fails.
  **[P] It cannot control the whole window on two suffixes at once:** for U/b ≤ x and y ≥ b,
  ψ(x, y + 1) − ψ(x, y) ≥ 3x(2y + 1)B/b^(L+s) ≥ 3(2y + 1)/(b·B) > 6/B, so consecutive suffixes have windows that
  differ, as integers mod B, by more than 6 at fixed x; and for two suffixes y < y′ the difference
  ψ(x, y′) − ψ(x, y) is 3x″(y′² − y²)/(b^g·B) + (y′³ − y³)/b^(L+s) with x = b^h·x″, a quantity whose fractional part
  is the digit string of 3x″(y′² − y²) below position g + s: the middle digits of a product of two numbers that
  clause 2 keeps dense. [J] So the smooth family controls O(1) leading window digits on large rectangles and
  nothing below them; the remaining s − O(1) digits behave as in §7.
- **[J] No third family was found.** What would be needed is a set of prefixes and a set of suffixes, dense in
  the sense of clause 2, for which the digits s … 2s − 1 of 3x²y + (3xy² + y³/B)/B are known for all pairs. The
  first term is a product modulo B of the low digits of x² with y, the second the leading digits of the product
  of x with y²; the forced digits pin down exactly the opposite ends (the top of x², x³; the bottom of y², y³).

## 6. Why the failure is not a matter of technique

### 6.1 A pointwise reduction needs a large rectangle on which every pair passes

**Lemma R [P].** Let d ≥ 2 and let φ, ψ map {0,1}^d to prefixes and suffixes valid for b, with
`JoinPasses b φ(u) ψ(v)` ⟺ ⟨u, v⟩ = 0 for all u, v. Then φ and ψ are injective, and with U₀ the vectors
supported on the first ⌊d/2⌋ coordinates and V₀ those supported on the others, X₀ = φ(U₀), Y₀ = ψ(V₀) are valid
lists of 2^⌊d/2⌋ and 2^⌈d/2⌉ distinct entries such that every pair of X₀ × Y₀ passes `JoinPasses`.

*Proof.* If φ(u) = φ(u′) with u_j ≠ u′_j, the unit vector e_j is orthogonal to exactly one of u, u′, while
(φ(u), ψ(e_j)) = (φ(u′), ψ(e_j)): a contradiction; likewise for ψ. Every u ∈ U₀ is orthogonal to every v ∈ V₀. ∎

The same holds for any reduction in which every orthogonal pair must produce a passing pair (several entries per
vector, or one-sided error): each orthogonal pair of U₀ × V₀ needs a passing pair among its copies.

**[J] In the model in which the windows of distinct pairs are independent and uniform**, the expected number of
R × R rectangles of valid entries on which every pair passes clause 3 is at most b^(L·R)·q^(R²) with
q = (1 − (4s − 5)/b)^s, which is below 1 as soon as R > L·ln b/ln(1/q) ≈ 3.9·ln b (for large b: L ≈ b/5,
ln(1/q) ≈ 0.051·b). A reduction with b ≤ poly(d) needs R = 2^⌊d/2⌋ ≥ 2^(b^c) for some c > 0. So the rectangle of
Lemma R can only come from a family whose windows are very far from independent, that is from algebraic control
of the window, which §5.3 does not find together with clause 2.

### 6.2 Replication cannot pay for the window

**Proposition Q [P] (arithmetic; its hypothesis on p is [C] and [J]).** Suppose a reduction sends each u to r₁
prefixes and each v to r₂ suffixes, that no pair of copies of a non-orthogonal pair passes, and that each pair of
copies of an orthogonal pair passes with probability at most p. If every orthogonal pair is to produce a passing
pair with probability at least 1/2, then r₁·r₂ ≥ 1/(2p), so M = N·max(r₁, r₂) ≥ N·(2p)^(−1/2), and the bound of
`conj4` is at least C·b^k·N^(2−δ)·(2p)^(−(1−δ/2)). With p ≤ e^(−γb), b ≥ 5d − 3 (the 2s ≤ (b+3)/5 entries of a
list D or E must hold d markers) and d = c·log₂ N this is at least

  N^(2 − δ + (5γc/ln 2)·(1 − δ/2) − o(1)),

which is below N² only if c < 2δ·ln 2/(5γ(2 − δ)).

*Proof.* A union bound over the r₁r₂ pairs of copies gives r₁r₂p ≥ 1/2. The rest is substitution:
(2p)^(−(1−δ/2)) ≥ e^(γb(1−δ/2))/2 ≥ e^(γ(5d−3)(1−δ/2))/2 and e^(5γd) = N^(5γc/ln 2). ∎

With the measured rate (§7) γ ≈ 0.05 (the model value is −(1/10)·ln(3/5) = 0.051), the reduction would give a
truly subquadratic algorithm for Orthogonal Vectors only in dimension c·log₂ N with c < 5.5·δ/(2 − δ) ≤ 5.5. The
conjecture quoted in §1 lets c depend on ε and is believed for c → ∞ only; for every fixed c subquadratic
algorithms are known (Abboud, Williams and Yu 2015: N^(2−1/O(log c))). So nothing follows, in agreement with the
director's arithmetic.

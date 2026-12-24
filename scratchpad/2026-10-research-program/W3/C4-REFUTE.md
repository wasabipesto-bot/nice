# C4B: Orthogonal Vectors against conjecture 4 as pinned (the true `JoinPasses`)

Assignment C4B of `W3/BRIEF-C4.md`. Working files: `W3/c4b/`. Labels: [P] proved here, [C] computed (program and
range), [J] judgement, [L] lead from elsewhere, not re-proved.

## State and next step

- (2026-12-24 06:45 UTC) **Finished. No reduction of Orthogonal Vectors to the pinned problem was found.** The report
  says at which condition the attempt fails (the window clause, §5 and §6) and with which test (§7), what is
  proved on the way (§2, §3, Lemma T1, Lemma W1, Lemma R, Propositions Q and Q′), and what weaker statement
  survives (§8). All sections 0 to 9 are written.
- Computations, all on the M4 in this assignment's folder `w3-c4b` of the leased directory (nice 19, one at a
  time), outputs copied to `W3/c4b/`:
  `selftest.py` (PID 7759, started 06:25:20 UTC), `exp_rect.py` for seven bases (PID 7829, started 06:26:52 UTC),
  `exp_ov.py` for four bases (PID 7916, started 06:28:59 UTC), `b3_test.py` (PID 8159, started 06:36:30 UTC).
  All four have ended.
- Next step for a successor: the narrowest open statement (Q) of §8; if the complementary relative of §8 is
  wanted as a theorem, the marker placement of Remark 2 of §3 and a proved construction of prefixes (§4).
- (2026-12-24 07:22 UTC) Refereed (`W3/C4-REFUTE-REFEREE.md`: no [P] statement false, seven defects), all seven
  repaired, editing only, nothing run: D1 and D2 in §2 "The exponent" (δ ≤ 1 for the input-reading remark; the
  constant 2C); D3 in §5.3, smooth prefixes (hypothesis b^h | x for W(x, y+1) ≠ W(x, y)); D4 in Proposition Q
  (copies are distinct entries) with a note after the proof of Q′ (automatic there); D5 in §6.2 "The numbers" and
  the matching sentence of §8 (21.3 to 23.0 and 5.9 to 6.4 for the measured γ; 19.6 and 5.4 are the model's);
  D6 in §0 item 4 (hypotheses on y₀); D7 after (Q) in §8 (the words on polynomial sides dropped, the reach of a
  "no" stated). Added in §8: the paragraph "Where the two sides stop". §9 "Not covered" now names the referee.

## Running processes

None (M4: the four recorded PIDs have ended; nothing was started on ivory beyond the failed 0.04 s start named
in §9, nothing on eventeo).

## 0. Result in short

1. **[J] The reduction asked for does not exist in the forms tried, and the failing condition is the window clause
   (the third clause of `JoinPasses`).** Clauses 1 and 2 (n ∈ A_b; forced digits duplicate-free) can carry an
   Orthogonal Vectors instance: [C] this is realised by search at bases 57, 62, 82, 102 in dimension 5, with
   every one of the 1024 pairs checked against the pinned definitions: clauses 1 and 2 hold exactly on the
   orthogonal pairs (§7). The window clause then removes the orthogonal pairs at the pseudo-random rate
   (1 − |F|/b)^s, F the forced digits: 12, 13, 5, 0 of the 243 orthogonal pairs pass `JoinPasses` at bases 57, 62,
   82, 102; on rectangles on which clauses 1 and 2 hold for every pair the rate is 0.161, 0.073, 0.068, 0.028,
   0.021, 0.012, 0.008 at bases 42, 57, 62, 77, 82, 97, 102.
2. **[P] A map u ↦ x_u, v ↦ y_v with "passes iff orthogonal" needs,** for dimension d, a rectangle of
   2^⌊d/2⌋ × 2^⌈d/2⌉ valid entries on which EVERY pair passes `JoinPasses` (Lemma R, §6.1). **[J]** In the model of
   independent uniform windows such rectangles have side at most about 4·ln b; the two algebraic families on
   which the window is under control (the sparse numbers of C4.1, the smooth prefixes of Lemma W of
   `W3/C4-PROVE.md`) violate clause 2 or the window clause on every pair, or control leading digits only (§5.3).
3. **[P] Replication does not rescue the reduction (Propositions Q, Q′, §6.2):** an encoding through clause 2 has
   b ≥ 1.385·d − 2 (b ≥ 5d − 3 with one marker digit per coordinate); if each copy pair passes the window with
   probability at most e^(−γb), repeating prefixes and suffixes gives a subquadratic algorithm for Orthogonal
   Vectors in dimension c·log₂ N only for c < 2δ·ln 2/(βγ(2 − δ)) with β = 1.385 or 5: with the measured
   γ ≈ 0.047, c < 21·δ/(2 − δ), respectively c < 5.9·δ/(2 − δ). A bounded dimension, where the conjecture says
   nothing. This covers encodings in which non-orthogonal pairs fail at clause 2 (the encoding of the brief),
   not one in which they would fail at the window (scope paragraph of §6.2).
4. **[P] Digit control at the bottom (§3):** for a unit y₀ the pair (digit i of y², digit i of y³) runs, as digit i
   of y varies, over exactly the b points of one line 3y₀(σ − c) ≡ 2(κ − c′) (mod b); so one of the two digits can
   be prescribed (subject to a parity condition when b is even, a condition mod 3 when 3 | b) and never both
   freely. Given a set T of digits and a unit y₀ for which y₀² mod b and y₀³ mod b are distinct and outside T,
   with (gcd(2,b) + gcd(3,b))·(|T| + 2s − 2) + gcd(3y₀ − 2, b) < b, a suffix y ≡ y₀ (mod b) whose 2s bottom digits
   are distinct and avoid T is found digit by digit without backtracking (Theorem B3).
5. **[P] The pinned Lean text contains nothing that decides the statement cheaply (§2).**
6. **What survives (§8):** under the Orthogonal Vectors conjecture, C4.1 [L] is hardness of the window clause
   without clause 2; hardness of clauses 1 and 2 without the window is NOT proved here (on the suffix side the
   avoidance part is proved, Theorem B3; the markers and the whole prefix side are only found by search). Neither
   is the pinned conjecture. The narrowest open statement is in §8.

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
  equal lengths the list is the common leading digits, capped at s; for s ≥ 1 it is never the whole number (the
  ends differ by B − 1 ≥ 1 before the power is taken), for s = 0 it is empty by the cap. No effect on the
  statement.
- **Lists of length 0 or 1.** `joinOutput` is [] if either list is empty; the bound is then
  C·b^k·(1 + M^(2−δ)), which a program meets by reading the two lengths. With both lists empty M = 0 and
  (0 : ℝ)^(2−δ) is 0 (or 1 if δ = 2): harmless, the "1 +" is there for this.
- **The exponent.** For M ≥ 1, M^(2−δ) decreases in δ, so `conj4` with δ and C implies it with every smaller
  δ′ > 0 and the constant 2C (the factor 2 is needed only at M = 0, δ = 2, where Lean's 0^0 = 1 stands against
  0^(2−δ′) = 0): a refutation may assume δ ≤ 1 and a proof may take δ small. For δ ≤ 1 the bound, at least
  C·b^k·M, still exceeds the cost of reading the input (M entries of at most ℓ·log₂ b + 1 bits) for suitable C
  and k, so no contradiction comes from input size alone. For 1 < δ < 2 it can fall below that cost
  (M^(2−δ) < M, and M can reach b^ℓ, which no fixed b^k absorbs); this is immaterial after the reduction to δ ≤ 1.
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

- **The size of D(x).** [P] |D(x)| ≤ 2s by the cap. [J] The two ends of the interval of squares differ by less
  than 2(x + 1)B² < 2b^(ℓ+2s), so unless a carry runs higher they share every digit above position ℓ + 2s + 1,
  about ℓ − 2 of them; likewise the cubes. [C] On the rectangles of §7 (40 prefixes and 40 suffixes at each of
  seven bases) the number of forced digits |E(y)| + |D(x)| of a pair was between 4s − 5 and 4s (columns
  forced_min, forced_max of `exp_rect.out`): D(x) has 2s − 5 to 2s entries, and all digits of x take part.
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
(x, y, P) at the bases 17, 18, 27, 28, 37, 38, 47, 57, 58 (those of the list in the script with L even): all hold.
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
§7, that is 31 % to 39 % of the alphabet, with each of its s digits.

### 5.3 The two families on which the window IS under control, and why neither helps

- **Sparse prefixes and short suffixes (C4.1) [L].** With 3x = B + 3P + 3F, B | x² and y short, C4.1 proves
  W = y² + 3H, H = ⌊Py²/B⌋, under the hypothesis y² + 3H < B (lemma `full` of its `Window.lean`); so y² < B.
  [P] Every suffix with y² < b^(s−2) violates clause 2 (Remark 1 of §3). In the remaining range b^(s−2) ≤ y² < B
  the s bottom digits of n² are the digits of y² itself, and for H = 0 the window is that same list: clause 3
  fails on every pair (this is also the example x = U/3 of `W3/C4-PROVE.md` §4.2). For H ≠ 0 the window is y² plus
  three times the leading part of P·y²: explicit only if P is sparse (a sum of few shifted copies of y²).
  [J] And a prefix sparse enough for that fails clause 2 on its own side: with w nonzero digits, x² has at most
  w(w+1)/2 nonzero digits before carries, against the about ℓ − 2 distinct leading digits that D(x) must show, and
  digits small enough to exclude carries in x³ give too few distinct values (with digits 0 and 1 the
  coefficients of x² are representation counts, at most w, far fewer than ℓ − 2 values once w is near √(2ℓ)).
  I did not turn this last point into a proved statement.
- **Smooth prefixes (Lemma W and its corollary in `W3/C4-PROVE.md` §4.2) [L].** If b^h | x (h = ⌈ℓ/2⌉) then
  W(x, y) = ⌊B·frac ψ(x, y)⌋ with ψ = (3xy²B + y³)/b^(L+s). (For L even this is the case B | x² of Lemma W1,
  which I checked; for L odd I take it from the cited proof.) ψ is smooth, so on a rectangle that is short in
  real terms the LEADING window digits are the same for all pairs; in the cited rectangles the leading digit
  equals a forced digit and every pair fails. [P] The control does not reach the whole window even for two
  neighbouring suffixes: for U/b ≤ x < U (U = b^ℓ) and b ≤ y ≤ B/6 − 2,

    6/B < ψ(x, y + 1) − ψ(x, y) < (6y + 6)/B ≤ 1 − 6/B,

  (the difference is (3x(2y+1)B + 3y² + 3y + 1)/(U·B²); use U/b ≤ x < U, y + 1 ≤ B ≤ U), so B·frac ψ moves by
  more than 6 and less than B − 6 modulo B; hence, for the smooth prefixes b^h | x in this range (where
  W = ⌊B·frac ψ⌋), W(x, y + 1) ≠ W(x, y). The inequality holds for every x in the range; the conclusion about W
  needs b^h | x and is false without it ([L], the referee's count in `W3/c4b-ref/lemmas_check.txt`: equal windows
  in 135 of 80,000 random cases at b = 17, 20, 30, 40 with x arbitrary, in 0 of 5,490 with b^h | x).
  [J] In general, with x = b^h·x″ and
  g = ℓ − h, the fractional part of ψ is, up to the term y³/b^(L+s), the digit string of the integer 3x″·y² below
  position g + s: the window is a stretch of s middle digits of a product of two numbers that clause 2 keeps
  dense. So the smooth family controls O(1) leading window digits on large rectangles and nothing below them;
  the other digits behave as in §7.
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

**Proposition Q [P] (arithmetic; its two hypotheses, on p and on b, are discussed below).** Suppose a reduction
sends each u to r₁ distinct prefixes and each v to r₂ distinct suffixes, that copies of different vectors are
different entries (`JoinInput` demands lists without repeats, so coinciding copies would be merged and M could
be smaller; under the hypotheses of Proposition Q′ below this holds automatically), that no pair of copies of a
non-orthogonal pair passes,
and that each pair of copies of an orthogonal pair passes with probability at most p. If every orthogonal pair is
to produce a passing pair with probability at least 1/2, then r₁·r₂ ≥ 1/(2p), so
M = N·max(r₁, r₂) ≥ N·(2p)^(−1/2), and the bound of `conj4` is at least C·b^k·N^(2−δ)·(2p)^(−(1−δ/2)). If moreover
p ≤ e^(−γb), b ≥ βd − 3 for constants γ, β > 0, and d = c·log₂ N, this is at least

  N^(2 − δ + (βγc/ln 2)·(1 − δ/2) − o(1)),

which is below N² only if c < 2δ·ln 2/(βγ(2 − δ)).

*Proof.* A union bound over the r₁r₂ pairs of copies gives r₁r₂p ≥ 1/2, and max(r₁, r₂) ≥ (r₁r₂)^(1/2). The rest
is substitution: (2p)^(−(1−δ/2)) ≥ e^(γb(1−δ/2))/2 ≥ e^(γ(βd−3)(1−δ/2))/2 and e^(βγd) = N^(βγc/ln 2). ∎

**Proposition Q′ (the base of an encoding through clause 2) [P].** Let b ≥ 7 and let every u ∈ {0,1}^d have
prefixes x_(u,1), …, x_(u,r₁) and every v suffixes y_(v,1), …, y_(v,r₂), valid for b, such that for all copies the
pair (x_(u,i), y_(v,j)) satisfies clause 2 (forced digits duplicate-free) exactly when ⟨u, v⟩ = 0. Then the sets
of digits of the lists D(x_(u,i)) are different for different u, and b ≥ 1.385·d − 2. If the encoding uses one
marker digit per coordinate (D(x_(u,i)) contains a_j iff u_j = 1, with distinct a_1, …, a_d), then b ≥ 5d − 3.

*Proof.* The zero vector is orthogonal to every vector, so each D(x_(u,i)) and each E(y_(v,j)) is duplicate-free,
and clause 2 for a pair says that the two sets of digits are disjoint. If D(x_(u,i)) and D(x_(u′,i′)) had the
same set of digits with u_j ≠ u′_j, the suffix y_(e_j,1) (e_j the unit vector) would satisfy clause 2 with both or
with neither, while e_j is orthogonal to exactly one of u, u′. So there are at least 2^d distinct subsets of the
b digits, each of size at most 2s ≤ m = ⌊(b+3)/5⌋ ≤ b/2. By the entropy bound Σ_(k≤m) C(b, k) ≤ 2^(b·H(m/b))
(H the binary entropy, valid for m ≤ b/2), and by concavity H(m/b) ≤ H(1/5) + H′(1/5)·(3/(5b)) with
H(1/5) < 0.72193 and H′(1/5) = log₂ 4 = 2: 2^d ≤ 2^(0.72193·b + 1.2), that is b ≥ (d − 1.2)/0.72193 > 1.385·d − 2.
With markers, the all-ones vector needs d distinct digits in a duplicate-free list of at most 2s ≤ (b+3)/5
entries: b ≥ 5d − 3. ∎

(The same argument with the prefix x_(e_j,1) shows that the sets of digits of the lists E(y_(v,j)) are different
for different v. So under the hypotheses of Q′ copies of different vectors are different entries, on both sides,
which is the distinctness that Proposition Q assumes.)

**The numbers.** With the measured rate (§7) γ between 0.0435 and 0.047 (the model value for large b is
−(1/10)·ln(3/5) = 0.051), an encoding through clause 2 with replication gives a truly subquadratic algorithm for
Orthogonal Vectors only in dimension c·log₂ N with c < 2δ·ln 2/(βγ(2 − δ)): for β = 1.385 between 21.3 and 23.0
times δ/(2 − δ), for β = 5 (markers) between 5.9 and 6.4 times δ/(2 − δ), over the measured range of γ (with the
model value γ = 0.051: 19.6 and 5.4 times δ/(2 − δ)). The conjecture quoted in §1 lets c depend
on ε and is believed for c → ∞ only; for every fixed c subquadratic algorithms are known (Abboud, Williams and Yu
2015: N^(2−1/O(log c))). So nothing follows, in agreement with the director's arithmetic.

**Scope of Q and Q′ [P for the counting, J for the rest].** They exclude replication only for encodings in which
the non-orthogonal pairs fail AT CLAUSE 2. If the non-orthogonal pairs may fail at the window instead, the only
general bound on the base is 2^d ≤ b^ℓ (the maps are injective, Lemma R), that is d ≤ ((b+8)/10)·log₂ b: then b
may be o(d), e^(γb) is N^(o(1)), and Proposition Q excludes nothing. Such an encoding needs a window that fails
WITH CERTAINTY on every non-orthogonal pair; the one known way to make the window carry the inner product is
C4.1, which fails at clause 2 (§5.3). So replication is excluded for the encoding of the brief (forced-digit
disjointness), not for every conceivable one.

## 7. Computations [C]

All programs are in `W3/c4b/` and import `pinned.py`, my transcription of the pinned definitions (`len`, `dig`,
`lowDigits`, `rootLen`, `rootBound`, `A`, `commonTop`, `forcedDigits`, `joinWindow`, `JoinPasses`, `JoinInput`,
`joinOutput`; `clauses` returns the three clauses of `JoinPasses` separately). All runs were on the M4, exact
integer arithmetic, a few seconds to four minutes each; outputs are next to the programs.

1. **`selftest.py` → `selftest.out`.** T1: `join_passes` against the four conditions of §1 on every valid pair of
   the bases 2 to 13: 3,997 pairs, 45 passing, agreement on all (the same two numbers as in `W3/C4-PROVE.md`,
   from an independent transcription). T2: Lemma B1 and Corollary B2, 2,890 cases (§3). T3: Lemma W1, 17,987
   triples (§5.1).
2. **`b3_test.py` → `b3_test.out` (Theorem B3).** For every base 7 ≤ b ≤ 130, 40 times: a random unit y₀ with
   y₀² ≢ y₀³, a random set T of the largest size the hypothesis a_(s−1) ≥ 1 allows; the construction with a random
   qualifying digit at each step; at each step all b digits are tried and the number that qualify is compared
   with a_i. 4,881 runs, 27,970 steps: the count is never below a_i (equal to it once, so the bound is attained),
   the construction never fails, and every resulting E(y), read with the pinned `lowDigits`, is duplicate-free
   and disjoint from T. The same for 131 ≤ b ≤ 331 with 3 repetitions: 596 runs, 13,090 steps.
3. **`exp_rect.py b 40 40 1` → `exp_rect.out`: rectangles on which clauses 1 and 2 hold for every pair.** The
   alphabet is split at random into halves Z_D, Z_E; 40 prefixes with D(x) duplicate-free inside Z_D (depth-first
   search from the top digit, pruned by Lemma T1) and 40 suffixes with E(y) duplicate-free inside Z_E (digit by
   digit from the bottom), with x ≡ r₁, y ≡ r₂ (mod b − 1), r₁ + r₂ ∈ R_b, and x in the length interval. All
   1,600 pairs are then evaluated with the pinned definitions.

   | b | L | s | pairs | clauses 1 and 2 | all three (`JoinPasses`) | rate | (1 − \|F\|/b)^s, mean | forced digits \|F\| |
   |---|---|---|---|---|---|---|---|---|
   | 42 | 9 | 4 | 1600 | 1600 | 257 | 0.161 | 0.172 | 13 to 16 |
   | 57 | 12 | 6 | 1600 | 1600 | 117 | 0.073 | 0.062 | 19 to 22 |
   | 62 | 13 | 6 | 1600 | 1600 | 108 | 0.068 | 0.062 | 20 to 24 |
   | 77 | 16 | 8 | 1600 | 1600 | 44 | 0.028 | 0.022 | 28 to 30 |
   | 82 | 17 | 8 | 1600 | 1600 | 34 | 0.021 | 0.022 | 30 to 32 |
   | 97 | 20 | 10 | 1600 | 1600 | 19 | 0.012 | 0.008 | 35 to 38 |
   | 102 | 21 | 10 | 1600 | 1600 | 13 | 0.008 | 0.008 | 38 to 40 |

   The window clause passes at the rate of s independent uniform digits avoiding the forced set, within the
   sampling error of these counts (one seed; the 1,600 pairs of a rectangle share prefixes and suffixes, so the
   counts are not 1,600 independent trials). As e^(−γb): γ = 0.0435, 0.047, 0.047 at b = 62, 82, 102; the model
   value for large b is −(1/10)·ln(3/5) = 0.051.
4. **`exp_ov.py b 5 1` → `exp_ov.out`: Orthogonal Vectors encoded through clause 2, dimension 5, by search.** Five
   marker digits a_1 … a_5, two disjoint zones without markers; for each u ∈ {0,1}⁵ a prefix x_u with D(x_u)
   duplicate-free, inside Z_D ∪ markers, containing a_j exactly when u_j = 1, and a suffix y_u with the same
   property for E and Z_E; residues and length interval as in item 3. All 32 × 32 pairs evaluated with the pinned
   definitions.

   | b | s | pairs | orthogonal | pairs where (clauses 1 and 2) ⟺ orthogonal fails | orthogonal pairs that also pass the window | `JoinPasses` in all |
   |---|---|---|---|---|---|---|
   | 57 | 6 | 1024 | 243 | 0 | 12 | 12 |
   | 62 | 6 | 1024 | 243 | 0 | 13 | 13 |
   | 82 | 8 | 1024 | 243 | 0 | 5 | 5 |
   | 102 | 10 | 1024 | 243 | 0 | 0 | 0 |

   So at these bases the encoding through the forced digits exists exactly as the brief suggests (clauses 1 and 2
   hold iff the vectors are orthogonal, on every pair), and `JoinPasses` then holds on 5 %, 5 %, 2 % and 0 % of
   the orthogonal pairs: **this is the test that shows where the reduction fails.** The entries were found by a
   randomised depth-first search; that is not a proof that they exist in every base (§4), and one seed and one
   dimension were run.

## 8. The plain answer, what survives, and the narrowest open statement

**Is there a family of prefixes and suffixes, large enough to carry an Orthogonal Vectors instance, on which the
window condition holds for every pair, or for every orthogonal pair, by a proof?** I found none, and I have no
proof that none exists.

- **The step that fails** is the control of the window digits below the leading O(1) on a family that satisfies
  clause 2. Clause 2 makes every suffix long and its bottom digits distinct ([P], §3) and makes the prefix show
  about 2s distinct leading digits of x² and x³; the window is then s middle digits of the cube, which by
  Lemma W1 [P] move with a change P of the prefix through P·3y(2x + P) mod B and the leading part of P·3y²/B.
  The two known mechanisms of control need what clause 2 forbids (short suffixes and sparse prefixes, C4.1) or
  reach only the leading digits (smooth prefixes, Lemma W), §5.3. On families built for clauses 1 and 2 the
  window passes at the rate (1 − |F|/b)^s ≈ e^(−0.047·b) ([C], §7), a pointwise reduction needs a rectangle of
  side 2^⌊d/2⌋ with rate 1 ([P], Lemma R), and replication on top of an encoding through clause 2 pays only up
  to dimension (21.3 to 23.0)·(δ/(2 − δ))·log₂ N, (5.9 to 6.4)·(δ/(2 − δ))·log₂ N with one marker per coordinate,
  over the measured range of γ ([P], Propositions Q and Q′, with the measured rate as hypothesis).
- **These routes fail, for these reasons** (none of this says that no reduction exists): (1) encoding through
  D(x) ∩ E(y) with the window left to chance: the window rate, §7, and Proposition Q; (2) transplanting C4.1
  (the window carries the inner product): its window identity needs y² < B and a sparse prefix, and then clause 2
  or clause 3 fails on every pair, §5.3; (3) smooth prefixes b^h | x: leading window digits only, §5.3; (4)
  lists that differ in few digits, so that few window digits would vary: by Lemma W1 a change of one digit of the
  prefix or the suffix changes all window digits above it and, through the leading part of P·3y²/B, the others;
  (5) closed forms for the top digits (denominators (b ∓ 1)^j): repeats between the list of x² and that of x³,
  §4; (6) encoding through the residue condition (ii): R_b is a product set over the prime factors of b − 1 (for
  even b and squarefree b − 1 it is {r : r ≡ 0 or −1 mod each prime}), and x ≡ u_j, y ≡ v_j − 1 (mod p_j) would
  make (ii) say exactly ⟨u, v⟩ = 0; but [P] whenever (ii) is the clause that separates orthogonal from
  non-orthogonal pairs, u ↦ x_u mod (b − 1) is injective (the argument of Lemma R with the unit vectors), so
  b − 1 ≥ 2^d ≥ N^c (with d odd primes, b − 1 ≥ 3^d); a single prefix then has at least
  (ℓ − 1)·log₂ b ≥ ((b − 12)/10)·log₂ b > N bits for N ≥ 2^11, so writing the instance already costs more than N²,
  and b^k is not N^(o(1)) for any k ≥ 1.

**What survives, under the Orthogonal Vectors conjecture.**
- [L] C4.1 (refereed twice elsewhere): no poly(b)·(M^(2−δ) + Z) algorithm for the relative with clause 2 replaced
  by one fixed forbidden set in the window. Every pair it builds fails the pinned `JoinPasses`.
- [C], [J], NOT proved: the complementary relative, clauses 1 and 2 without the window ("list the pairs with
  n ∈ A_b and duplicate-free forced digits"), carries Orthogonal Vectors at the bases and the dimension of §7.
  A proof for all dimensions needs the marker placement on the suffix side (Theorem B3 plus Remark 2 of §3; I
  expect it to go through for bases prime to 30) and a proved construction of the prefixes, which I do not have
  (§4). Even if proved it would not be the pinned conjecture: an algorithm for `conj4` need not list those pairs.
- So each of the two pair-dependent clauses has, alone, the shape of a hard join, and what is open is their
  conjunction, which is the pinned problem. Nothing here, and nothing in C4.1, bears on `conj4` itself.

**The narrowest open statement.** *(Q) Are there c > 0 and infinitely many bases b with valid lists X, Y of at
least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`?* If the answer is no, then by
Lemma R no reduction that maps each vector to one entry, with passing equivalent to orthogonality, can have
b ≤ poly(d) (its rectangle has sides 2^⌊d/2⌋ and 2^⌈d/2⌉, which are at least 2^(b^c) for some c > 0 once b is
large), and Orthogonal Vectors cannot be brought against `conj4` in that way at all. A "no" does not exclude
reductions with several copies per vector (they need one passing pair of copies per orthogonal pair, not a
rectangle on which every pair passes); those are covered by Propositions Q and Q′, for encodings through clause 2
only. If the answer is yes through an explicit family, its forced digits are the place to put the markers. In the
independent-window model the side is at most about 4·ln b (§6.1). A proof of "no" would follow from an
equidistribution statement for the s window digits of (xB + y)³ on rectangles, jointly with the forced digits; I
did not attempt it.

**Where the two sides stop [J; the referee's remark, `W3/C4-REFUTE-REFEREE.md` §4].** (Q) is where THIS side, the
refutation, stops. The proving side (`W3/C4-PROVE.md` [L]) stops at a different, algorithmic statement: the
window query WQ of its Theorem K (for one suffix and a mask of digits, list the prefixes of a class whose window
avoids the mask, in |A|^(1−δ₀) + output), and at the inputs with b^(k′/δ) < M < b²·4^b that have many
forced-compatible pairs. The common object is the joint behaviour of the s window digits of (xB + y)³ on
rectangles of prefixes and suffixes: the proving side has rectangles on which every pair FAILS (Lemma W, one
leading digit) and needs a fast listing of the passing pairs; this side needs rectangles on which every pair
PASSES and finds none. An equidistribution theorem on rectangles would answer (Q) with no; it would not by
itself give WQ.

## 9. Weakest step, what was not covered, slips, what runs

- **Weakest step.** Everything labelled [P] is elementary (Lemmas B1, T1, W1, R; Corollary B2; Theorem B3;
  Proposition Q′; Proposition Q is arithmetic on two hypotheses, of which the rate p ≤ e^(−γb) is measured, not
  proved). The conclusion of the report rests on judgement at one point: that no family controls the whole window
  together with clause 2 (§5.3, "no third family was found"). It is supported by the identity of Lemma W1, by the
  two failed mechanisms and by the measured rates, not by a proof. The second weakest: replication is excluded
  only for encodings in which non-orthogonal pairs fail at clause 2 (the scope paragraph of §6.2).
- **Not covered.** Lemma W1 for odd L (the tests of §7 include odd L; the identity is written for even L only).
  A proof of marker placement and of the residue condition x ≡ r₁, y ≡ r₂ (mod b − 1) on the suffix side (both
  are single forced digits in the sense of Remark 2 of §3; in the search they are met by trying). Any proof on
  the prefix side. Dimensions other than 5 and seeds other than 1 in `exp_ov.py`; bases above 102 there. Reductions
  from problems other than Orthogonal Vectors, and randomised reductions other than the replication of
  Proposition Q. An encoding in which non-orthogonal pairs fail at the window and the base is o(d) (§6.2, scope).
  The equidistribution statement behind (Q) of §8. No statement was formalised for the pinned machine; nothing
  was compiled. The [P] items have had one referee (`W3/C4-REFUTE-REFEREE.md`: none false, seven defects, repaired
  as listed in the State section); the [J] parts were not refereed.
- **Slips against the rules.** (1) My first start of `selftest.py` was on ivory with the load read in the same
  command: the load was 3.24, above the limit of 2.5, and the run started anyway; it stopped at an import error
  after 0.04 s. Nothing else was computed on ivory. (2) This report held only its first entry from 04:47 UTC
  until the director's reminder; the reading and the design were not written down as they were finished.
  (3) On the M4 one busy count (before PID 7916) was read in a call that also copied output files, not in a call
  of its own; the count was 1 each time. (4) The M4 runs were shell loops of several Python runs in sequence under
  one recorded PID each; the PIDs of the individual Python runs were not recorded.
- **What runs.** Nothing. Checked at 2026-12-24 06:45 UTC: on the M4 none of the PIDs 7759, 7829, 7916, 8159 exists
  (`ps -p`); on ivory `ps -o pid,ni,etimes,cmd -u $USER` shows no process of this assignment (the user's other
  processes there belong to other sessions and were not touched); nothing was started on eventeo and no keep-up
  file was created there. Files of mine: `W3/C4-REFUTE.md`, `W3/c4b/` (five programs, four outputs), and the
  copies in the folder `w3-c4b` on the M4 (programs, outputs, empty error files). Nothing else was changed. The
  docstring of `selftest.py` says "on ivory"; it was run on the M4 (the file is left as it was run).

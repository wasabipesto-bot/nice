# PR 106 (`prime-residuals`), referee B (from the foundations), 2026-12-19, finished 12:15 UTC

## Verdicts

- **(P) NOT REFUTED.** Re-derived: §2 (one square–cube equality inside the stated windows rules out the long end),
  proved below from the definitions of [C12] and tested from the definitions in every base b ≤ 1,700; §3's
  coverage logic (primes, root lists, lifts) read and confirmed by my own counts, which equal `expected.txt` in
  every "primes" and "positive_roots" entry; exact J and K from the definitions at 1,216 bases of the four families
  (2,284 residual digits): no long end, longest ends 0.0556·m (3P), 0.0832·m (4P), 0.0828·m (8P), 0.0373·m (9P).
  Not done by me: the exhaustion over all 88,334,944 digits (`verify.cpp` was read, not run; that is referee A's
  re-implementation). If A's run gives a witness at both ends for every digit, I see no gap in (P).
- **(H) PROVED AS STATED** as an implication, with inputs 104 §§1–4 (L), (P), C12.37, C12.64–C12.69 (I checked
  their interfaces, not their proofs).

## Recordable statements

(P) For G ∈ {3, 4, 8, 9}, (g, Q, T) = (3, 1, 18), (4, 1, 24), (4, 1, 24), (9, 4, 27) respectively, every prime P
with 16,000,000 < m = GP < 10⁹, and every 1 ≤ x < m with gcd(x², m) = g and Q·x³ ≡ ±T (mod g·m) (no condition on
A): J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. (Exhaustive computation by the contributor; its correctness rests on §2,
proved here and in Lean (`reject`, local), and on a second implementation by referee A.)

(H) If 104 §§1–4 (L) holds, then for every m = b − 1 with 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every digit
1 ≤ x < m with J(x) or K(x) ≥ ⌈m/10⌉ lies in the eleven classes (inputs: C12.64, C12.65, C12.66–C12.69, (L), (P),
C12.37); i.e. the hypothesis of C12.59 in the whole gap.

## (1) §2 from the definitions

**Proof.** Definitions as in XII2 §0. *Low.* J(x) ≥ E means (monotonicity: the property for v implies it for every
v′ ≤ v) that the 2E values (b-adic digits 0 … E − 1 of x²/m² and of −x³/m³) are pairwise distinct; in particular
no square digit equals any cube digit at any of these positions (the same position included). For 2 ≤ p ≤ E − 3
the square digit at p is n + [n ≥ s], n = [(p + 1)s − B − 1]_m (XII5 Lemma 1(a); p ≥ 2 avoids the carry of b | x²,
which reaches only positions 0 and 1). For −E ≤ k ≤ −1 the cube digit at position j = −k − 1 ∈ [0, E − 1] is
⌊b{F(k)/m}⌋ (XII5 Lemma 1(c) = XII2 Lemma N(i)). So y = Z(k) is an equality between two of the 2E values:
contradiction. *High.* E ≥ 8 (here E ≥ 1,600,001), so K ≥ E is not the convention K = 7: the forced digits for
u = K, hence for u = E (subsets), are distinct: square digits z₂+1 … E−3, cube digits z₃+1 … E−4. x ≥ 1 gives
(x/m)² ≥ 1/m² > 1/b² and (x/m)³ > 1/b³, so z₂ ≤ 1, z₃ ≤ 2; square indices 2 … E−3 and cube digit indices
k + 1 ∈ [3, E − 4] (k ∈ [2, E − 5]) are therefore forced. Square digit j ≥ 1 of (x/m)² is n + [n ≥ m − s],
n = [B + (j − 1)s]_m (Lemma 1(b)); cube digit j ≥ 1 of (x/m)³ is ⌊b{F(j − 1)/m}⌋ (Lemma 1(c)). Equality:
contradiction. ∎ "Low p = 2, high k = 2": both inside the windows, and p, k = 2 sit at or after the last possible
leading zero/carry position. The low windows used (p ≤ E − 3) are narrower than allowed (E − 1): harmless.

**Brute force** (`B/small.c`, all digits 1 ≤ x < m of every base 3 ≤ b ≤ 1,700, about 1.44 million digits): digits
from the definitions (b-adic recursion for the low ends; long division for the high ends), J and K exactly as
defined. Results (`B/small_*.out`): the four label formulas of §2 agree with the definitional digits at every
position (0 mismatches); an equality inside the window of E = J (resp. E = K), for every end ≥ 8, never occurs
(0 low, 0 high), hence never for any 8 ≤ E ≤ end; at E = ⌈m/10⌉ the 2,321 long low and 7,232 long high ends
(b ≤ 1,700, mostly the K ≥ 7 convention at small m) never have a witness. Sensitivity: widening any window by one
position (low cube position J, high square K − 2, high cube digit K − 3) produces 31,701 / 45,810 / 54,063 such
equalities in b ≤ 600, so the test does see off-by-one errors. Leading zeros z₂ = 1 (9,476 cases), z₃ = 2
(3,486), the carry b | x² (916) all occurred.

**`reject` (statement audit, not compiled by me):** `sq` is the §2 square label (Euclidean `%`, floor `/`);
`digit m (x^3) k` is ⌊b·raw/(2m³)⌋ mod b = ⌊b{F(k)/m}⌋ (Wall.digit_eq); `forced` is cross-distinctness on exactly
the §2 windows with E = (m + 9)/10 = ⌈m/10⌉; `reject` derives ¬forced from one hit via `cube`. It says nothing about
J or K: the step J/K ≥ E ⇒ `forced` is the written proof above.

## (2) Completeness

- Primes: my sieve (`B/count.c`) gives per G the same first/last P and counts as `expected.txt` (17,585,222;
  13,396,172; 6,961,209; 6,229,673). The bounds are strict on both sides in `visit` (m ≤ M or m ≥ U returns); the
  sieve limit ⌊(10⁹ − 1)/3⌋ covers the largest G = 3 prime 333,333,313.
- Roots: every admissible x is prime to P (T is a unit mod P) and x < GP, so x = r + jP, 0 ≤ j < G, with r = x mod P a
  root of Q r³ ≡ ±T (mod P). The certified list is complete (one root if P ≡ 2 (3); three distinct, or none with
  t^((P−1)/3) ≠ 1, if P ≡ 1 (3)); the negative sign takes P − r; the filters (x odd when g = 4, 3 ∤ x when
  g = 3, 9) are necessary conditions; the full congruence mod g·m and gcd(s, m) = g are then tested exactly. No
  lift is discarded by coprimality. I found no digit the list could miss.
- Independent check: at all 1,216 sampled bases I enumerated ALL 1 ≤ x < m (x³ mod g·m by finite differences, every
  hit rechecked in 128 bits): every x satisfying the relation has gcd exactly g (0 with another gcd), and the
  number of digits is 2 at P ≡ 2 (3), 0 or 6 at P ≡ 1 (3), i.e. 2 × (roots mod P), as the verifier asserts.
- positive_roots = #{P ≡ 2} + 3·#{P ≡ 1 with t a cube}; my totals equal `expected.txt` (17,582,671; 13,395,137;
  6,961,209; 6,228,455). It equals the prime count iff exactly one third of the P ≡ 1 (mod 3) have t a cube: for
  G = 8 (t ≡ 24, i.e. 3 a cube) that holds exactly (1,160,132 of 3,480,396), a coincidence of this range, not
  structure; G = 4 has the same t but another range and differs.

## (4) Exact ends at sample bases (`B/big.c`, `B/r_*.out`, `B/summary.txt`)

Per family 304 primes: the smallest and largest P of the range, the extremes of each residue class mod 3, and for
150 log-spaced targets the next prime ≡ 1 and ≡ 2 (mod 3) (`B/sample.py`, `B/samples150.txt`). J and K exactly
from the definitions (my implementation was first checked against `small.c`: identical J, K checksums over all
digits of b ≤ 500).

| G | bases (P ≡ 1 / 2) | P range | digits | long ends | longest J/m | longest K/m |
|---|---|---|---:|---:|---|---|
| 3 | 152 / 152 | 5,333,347 … 333,333,313 | 514 | 0 | 0.055578 (m = 41,416,503) | 0.055183 (m = 634,531,983) |
| 4 | 152 / 152 | 4,000,037 … 249,999,991 | 610 | 0 | 0.083186 (m = 216,533,924) | 0.082763 (m = 68,026,892) |
| 8 | 152 / 152 | 2,000,003 … 124,999,991 | 568 | 0 | 0.082841 (m = 397,118,936) | 0.082192 (m = 30,582,808) |
| 9 | 152 / 152 | 1,777,781 … 111,111,109 | 592 | 0 | 0.036775 (m = 33,220,359) | 0.037268 (m = 57,656,223) |

The maxima stay below 1/18, 1/12, 1/12, 1/27 of m (the end-length law seen in the pull request 102 controls);
0.1·m is not approached (nearest 0.0832·m). I did not compare with the contributor's witness positions (that
needs their program).

## (5) (H)

104 §1's exceptions are exactly (3,1,6): 3P; (4,1,6): 4P, 8P, 2^i; (9,4,3): 9P. At such a base only that row's
g occurs (9 ∤ 3P; g = 3 impossible at 9P; at 8P, 2 ∥ x gives g = 4, the only g of the row). (P) takes exactly
those g, the same (Q, T), both signs, no coprimality; the relation delivered by C12.69 (Q·X/g = mA + u,
gcd(Q, A) = 1, τ = g·u, |τ| = 18, 24, 27) is a special case. Every 3P, 4P, 8P, 9P in the gap (P prime, necessarily
≥ 1,777,781, so 5 ∤ m and m ≢ 2 (mod 4)) is inside (P)'s strict range; 2^i in the gap means 24 ≤ i ≤ 29, and
C12.37 is recorded for every digit, both ends, every e ≥ 24. Units: C12.64 + C12.65 (m ≥ 16,000,000); x = m and
x = 0 have trivial ends. "Long" is J or K ≥ ⌈m/10⌉ in (P), (L), C12.66–C12.69 alike. No base of the gap and no
digit class falls outside the split. (H) therefore holds as an implication; it does not vouch for (L).

## Not checked

The full exhaustion (88,334,944 digits) and the contributor's witnesses; Lean not compiled (B does not); the
proofs of the inputs of (H); `controls.py` not run.

## Rule notes of my own

One tool call (the first compile-and-test call to the M4) exceeded its 300 s limit and was moved to the background
by the harness, which wrote its small output file under `/tmp` on ivory; the M4 job finished normally. Two
sub-second `python3` text edits of my own source files were run on ivory. All computation ran on the M4 in
`~/claude/contrib-check-pr106-b/`, `nice -n 19`, at most two processes; nothing of mine is left running on ivory
or the M4.

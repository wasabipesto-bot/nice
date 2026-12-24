# Referee report on W3/C4-QW.md (equal windows without the congruence: Corollary P*, Theorem T*, Lemmas A, B, Corollary D)

Brief: `W3/BRIEF-C4QW-REF.md`. Files: `W3/c4qw-ref/`. Started 2026-12-24 21:23 UTC (`date -u`). Final version written 21:31 UTC (`date -u`).

## 1. Verdicts (reading done; tests in §3)

| Statement | Verdict | One line |
|---|---|---|
| §1 implications (C) ⇒ (C\*) ⇒ (W\*), (C) ⇒ (W) ⇒ (W\*); w = ⌊(T + y³/B)/U⌋ mod B | proved as stated | b^L = B·U and n³ = y³ + B·T |
| Corollary P\* | proved as stated | Lemma 1.1 condition by condition; v(y) depends on X (single-entry only once X is fixed), as the report says |
| Theorem T\* | proved as stated (with |X|, |Y| ≥ 2) | the translation uses no range in Theorems C, R; T′'s two range facts (R_x, R_y > 1) are replaced by |X|, |Y| ≥ 2; one wording overreach (defect 1) |
| Lemma A | proved as stated | |δ| < U exactly (strict; max seen 0.9997·U); the gcd identity needs gcd(3y, b) = 1 |
| Lemma B | proved as stated | — |
| Corollary D | proved as stated | needs |Y| ≥ 2 (stated); one-prefix classes give |Y| ≤ B ≤ b^(s+e/3) |
| "(T′_W\*) ⟺ (T′_carry)" | proved, up to the constant max(C, 18.72) | a (W\*) rectangle without a carry triple is exactly a (C\*) rectangle |

## 2. The proofs, step by step

### 2.1 Definitions and Corollary P\*
- w(x, y) = ⌊n³/b^L⌋ mod B with n³ = y³ + B·T and b^L = B·U gives ⌊(T + y³/B)/U⌋ mod B; and ⌊z/U⌋ mod B depends only
  on z mod N = U·B. (C\*) ⇒ (W\*): equal cubes mod b^(L+s) have equal digits L … L + s − 1. ✓
- P\*: Lemma 1.1 of C4.3 (valid ranges) splits a pair's test into (i) length interval, (ii) residue, (iii) D(x), E(y)
  without repeat and disjoint, (iv) no forced digit in the window. Under (W\*) the window of (x, y) is v(y) for every
  x ∈ X, so (iii) ∧ (iv) over all pairs is (a) ∧ (b), and (i), (ii) are (c). Nothing else of Theorem P is used. ✓

### 2.2 Theorem T\*: the translation (the step the brief singles out)
- D = {x − x₀ : x ∈ X ∖ {x₀}}, x₀ = min X: positive integers (|X| ≥ 2 makes D nonempty). Ỹ = {x₀B + y}: positive
  (x₀ ≥ U/b ≥ 1), so Ỹ never contains 0 (the case Y = {0} of T′ cannot arise; it is excluded anyway by |Y| ≥ 2).
  (dB + ỹ)³ = (xB + y)³ ≡ (x₀B + y)³ = ỹ³: D × Ỹ has the congruence. ✓
- Theorem C's statement and proof use only x ≥ 1, y ≥ 0 integers and the valuations (I re-read it for this:
  no range, no bound on v_p, valid for every virtual (b, s, e)); Theorem R uses only X ⊆ ℤ_{>0}, Y ⊆ ℤ_{≥0}
  nonempty. Both apply to D × Ỹ, whose "prefixes" may be < U/b and whose "suffixes" are ≥ B. ✓
- T′'s proof uses ranges in two places only: Step 3 (X in an interval of length < R_x after division by M; Y in
  an interval of length R_y) and R_x, R_y > 1. Here x − x₀ ∈ [0, U − U/b) and ỹ ∈ [x₀B, x₀B + B): intervals of
  length < U and B, so after division by M and G of length < R_x and R_y ✓; x₀ itself gives w = 0, which is the class
  0 of A_p, already counted in "|A_p| ≤ |W| + 1" ✓. R_x, R_y > 1 are replaced by |X| ≥ 2 ⇒ 2R_x ≥ 2 (from
  |X| ≤ max(1, 2R_x)) and the same for Y ✓; Step 5's |X| ≤ 2R_x, |Y| ≤ 2R_y then hold. Step 2 (★) and Step 6 are
  unchanged (they use only Theorem R's two kinds, Step 5, and p ≥ 7 on Λ). If e = 0, Λ = ∅ by Theorem C. ✓
- |Y| ≥ 2 is NECESSARY, not a convenience: with |Y| = 1 the bound fails (X × {0} at b = 13824 is a (C), hence
  (C\*), rectangle with ratio 24.0 > 18.72; my report on `W3/C4-QT.md`, §3). |X| ≥ 2 is needed for D ≠ ∅.
- **Defect 1 (wording).** "It contains Theorem T′" (§0 item 3 and the brief's summary) holds only for T′'s part with
  |X|, |Y| ≥ 2. T′ also covers |X| = 1 and Y with one nonzero suffix, which T\* excludes (and must, by the
  b = 13824 example for |Y| = 1). Repair: "it contains Theorem T′ for rectangles with both sides ≥ 2".
- (C\*) is a property of the rectangle (for each y, one cube class on X); it passes to subrectangles; the relation
  "equal cube for every y ∈ Y" used in Corollary D is an equivalence relation whose classes depend on Y. ✓

### 2.3 Lemma A, Lemma B, Corollary D, the equivalence
- A: two numbers in one block [kU, (k+1)U) mod N differ by δ with |δ| < U; U ≤ N/2 (B ≥ 2), so δ is the representative
  in (−N/2, N/2]; δ ≠ 0 by hypothesis and gcd(·, N) | δ. Sign: either; constant: strict U, attained up to 0.9997·U
  (b = 22). T − T′ = (x − x′)·g, g = 3y² + 3b^s y(x + x′) + b^(2s)(x² + xx′ + x′²) ≡ 3y² mod every p | b (s ≥ 1). ✓
- B: g a unit at every p | b gives v_p(T − T′) = v_p(x − x′); injective mod every p^k, hence mod N by CRT. ✓
- D: each class × Y is (C\*); classes with ≥ 2 prefixes: Theorem T\* (|Y| ≥ 2 given); one-prefix classes: |Y| ≤ B ≤
  b^(s+e/3); sum over m classes. ✓ (It does not use (W\*) at all.)
- Equivalence: under (W\*), "no carry triple" ⟺ every column has one cube class on X ⟺ (C\*); so (T′_W\*) ⇒ (T′_carry)
  trivially and (T′_carry) with constant C ⇒ (T′_W\*) with max(C, 18.72) by Theorem T\*. ✓

## 3. My tests (the M4; programs and outputs in `W3/c4qw-ref/`)

`wstar.c` (my own, from the pinned definitions: window = digits L … L + s − 1 of n³, cube = n³ mod b^(L+s); every valid x
and every y < B tabulated exactly). Part 1: for EVERY suffix set Y with 2 ≤ |Y| ≤ k (k = 3 at s = 1, k = 2 at s = 2) the
(W\*) classes of prefixes (equal window tuples) and inside each the (C\*) classes (equal cube tuples) are formed, and
every class with ≥ 2 prefixes is tested. Part 2 (Lemma A): every y and every pair x ≠ x′ with equal windows.
Part 3 (Lemma B): for every y, whether x ↦ T(x, y) is a permutation of Z/N (N ≤ 2·10⁶). Runs: pinned b = 7 … 16 (k = 3)
and 17 … 24 (k = 2); virtual (s, e) = (1, 1) at b = 14, 26, 35, 49, 63, 91 (k = 3; primes ≡ 1 mod 3: 7, 13, 7, 7, 7, 7·13),
(2, 1) at b = 14, 26 (k = 2), (1, 0) at b = 5, 18, 24, 30, 162, 300 (k = 3).
Results (`runP.out`, `runV.out`, `runQ.out`, `runW.out`):
- **Theorem T\*:** 0 failures on every (C\*) class with ≥ 2 prefixes at every run; largest (C\*) ratio / bound 0.08
  (pinned b = 21). (C\*) classes that are of kind (R-L) AFTER translation (some prime of b fails the family
  inequalities for D × Ỹ: the case the brief asked to see) occur at virtual (1, 1), b = 14 (8 classes), 26 (8),
  35 (1,250), 63 (11,988) and (2, 1), b = 14 (168); all within the bound (largest ratio 0.47, b = 14).
  Mutant "(C\*) ⇒ (C)" (i.e. T\* without the translation, as Theorem T′ alone): fails at every base with (C\*) classes
  (e.g. 47 classes at (1, 1), b = 14; 148,197 at pinned b = 22).
- **Corollary D:** 0 failures; m up to 81 (b = 91, (1, 1)); largest |X||Y|/(18.72·m·b^(s+e/3)) 0.034. Mutant (one-prefix
  classes dropped from the sum): fails on almost every group (every pure-carry rectangle).
- **Lemma A:** every carry pair at every run (e.g. 5.09·10⁷ at pinned b = 22, 1.41·10⁸ at (1, 1), b = 91): |δ| < U, gcd < U
  and the gcd identity for gcd(3y, b) = 1: 0 failures; largest |δ|/U = 0.9999 (the constant U is sharp). Mutant
  |δ| < U/b: fails at every run.
- **Lemma B:** every suffix at every run with N ≤ 2·10⁶: all suffixes prime to 3b give permutations; mutant "every y"
  fails on every other suffix (none of them is a permutation).
- **Corollary P\*** (`pstar.py`, pinned b = 7 … 16): 22,427 (W\*) rectangles with |Y| = 2 that are NOT (W); all 109,592
  pairs (444 passing): full `JoinPasses` against the rule with the common window, and the digit part, 0 mismatches.
  Mutant (window(0, y) in place of the common window): 13,530 mismatches.
- **Against the author's table** (largest (W\*) ratio; mine over |Y| ≤ k, his over all Y): identical wherever his
  best rectangle has |Y| ≤ k: pinned b = 7 (1.1429), 12 (0.5824), 13 (0.7852), 14 (0.8891), 15 (0.4055), 16 (0.5953),
  20 (0.4750), 22 (0.1711); virtual (1, 1) b = 26 (0.5453), 35 (0.3669), 49 (0.5577), 63 (0.4069), 91 (0.3958); (2, 1)
  b = 14 (0.3895). Where his best has larger Y (b = 9: 2 × 5; 17: 2 × 11; 18, 21: × 3 with my k = 2) mine is smaller, as it
  must be. No ratio above 1.15 anywhere.
- **Virtual (1, 0)** (`runW.out`): b = 5: 3 × 3, 1.80; b = 18, 24, 30, 162, 300: (W\*) ratio exactly 1.000 (b = 300:
  100 × 3, a (C\*) class that is NOT (C), against (W)'s 0.990 = 99 × 3), all as in the author's table; T\* 0 failures.

## 4. What the record may state (the sentences I would sign)

- **Corollary P\*.** Theorem P's reduction holds on every rectangle of valid entries on which, for each suffix, the
  window is the same for all prefixes (W\*), with that common window in place of win(y).
- **Theorem T\*.** Every rectangle of valid entries with both sides ≥ 2 on which, for each suffix, the cube
  (xB + y)³ mod b^(L+s) is the same for all prefixes satisfies |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s+e/3) < 18.72·b^(s+e/3)
  (4·3^(2/3)·b^s when e = 0), at every b ≥ 7 and every virtual (b, s, e) with s ≥ 1; it contains Theorem T′ for
  rectangles with both sides ≥ 2. Both sides ≥ 2 are needed (b = 13824, X × {0}).
- **Lemmas A, B, Corollary D** as stated; Corollary D's m is not bounded in the data.
- **Equivalence.** The size bound for all (W\*) rectangles with both sides ≥ 2 holds iff it holds for those containing
  a carry triple (constants max(C, 18.72)); the latter, (T′_carry), is open; (J2) is a judgement from data.

## 5. Defects and remarks

1. **Wording (Theorem T\*, §0 item 3).** "It contains Theorem T′" holds only for rectangles with both sides ≥ 2;
   T′'s cases |X| = 1 and Y with a single nonzero suffix are not covered by T\* (and |Y| ≥ 2 cannot be dropped:
   X × {0} at b = 13824). Repair as in §2.2.
No defect of truth. Remarks: Corollary D does not use (W\*); Lemma A's constant U is sharp (0.9999·U seen); the
equivalence "(T′_W\*) ⟺ (T′_carry)" holds with the constant max(C, 18.72), which the report should say.

## 6. Not covered; slips; what runs

**Not covered.** (T′_carry) and (J2) beyond their labels (not my task). Suffix sets with |Y| ≥ 4 (≥ 3 at s = 2): my
Part 1 is exhaustive only for |Y| ≤ k; maximal (W\*) rectangles with larger Y (the author's b = 9, 17) were not
recomputed. Pinned b = 24 (s = 2) and virtual (2, 1) at b = 26: started and stopped by me unfinished (slip 1); Lemma A
for b = 24 finished (84,562,138 carry pairs, 0 failures). Pinned s ≥ 3. No Lean.

**Slips.** (1) To free slots I stopped my own runs by their recorded PIDs: runP (28172 with its child 28268, pinned
b = 24, Part 1) and runV (28173 with its child 28267, virtual (2, 1) b = 26, Part 1); child PIDs were read with `ps`
by parent, not recorded at start; the (1, 0) part of runV was rerun as runW. (2) My first test loop on the M4 passed
the four parameters as one word (zsh does not split); it produced no output and was rerun under `sh`. (3) `wstar.c`
was extended (the (R-L)-after-translation count) after runP/runV had started with the earlier binary; the file in
`W3/c4qw-ref/` is the extended one and equals `wstar2.c`.

**What runs:** nothing of mine (checked 21:31 UTC on the M4; runQ 28498 and runW 28624 ended with their markers;
nothing on ivory). Outputs copied into `W3/c4qw-ref/`.

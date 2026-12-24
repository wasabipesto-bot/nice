# Referee report on W3/C4-QT.md (congruence rectangles: Theorems C, R, T′, Corollary P″, Part 2)

Brief: `W3/BRIEF-C4QT-REF.md`. Files: `W3/c4qt-ref/` (my programs and their outputs). Started 2026-12-24 20:44 UTC
(`date -u`). No code of the author's was used; my programs are written from the pinned definitions
(`Basic.lean`, `Statements.lean` of `Z12/src-df752ab`) and from the report's §1 definitions of (S)_p and (L)_p.
Work in progress; this file is kept current.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Theorem C | proved as stated | every case checked line by line; 0 mismatches by definition on every pair at b ≤ 26 and at virtual bases incl. 7·13·19, 2·7², 3²·7; locally at a ≤ 5 (ξ = 1 included) |
| Theorem R | proved as stated | the class bound is proved (|V| = 2 forces |W| = 1), and attained; mixed (L)/(S) pairs at one prime are covered |
| Theorem T′ | proved as stated | κ comes from case (ii) only and does not grow with the number of primes ≡ 1 (mod 3); every rounding checked; largest ratio seen 0.40 |
| Corollary P″ | proved as stated; true more generally | Theorem P's proof uses only the window equality, so it holds on every (W)-rectangle |
| Lemma W0, W1, W2, W3 | proved as stated | each tested by definition with a failing mutant |

## 2. The proofs, step by step

### 2.1 Theorem C

Setting: n³ − y³ = z·Q(z, y), z = b^s·x, Q(u, v) = u² + 3uv + 3v², b^(L+s) = ∏ p^(a(3s+e)): (C) is the conjunction of
the local conditions w + v_p(Q) ≥ N, w = v_p(z) = as + ξ, N = a(3s + e). Checked:
- (a) y = 0: v = 2w; the condition 3w ≥ N is 3ξ ≥ ae; (S)_p's other two hold with η = ∞. ✓
- (b) w < η: v(z²) = 2w is the strict minimum (also at p = 3: v(3zy) ≥ 1 + w + η > 2w). ✓
- (c) w > η, p ≠ 3: v(3y²) = 2η strict minimum. (c′) p = 3: 1 + 2η < 2w and < 1 + w + η. ✓
- (d) w = η: Q(z₁, y₁) ≡ z₁² (mod 3), ≡ z₁² + z₁y₁ + y₁² ≡ 1 (mod 2); for p ≥ 5, 4Q = (2z₁ + 3y₁)² + 3y₁², so Q ≡ 0 forces
  (−3/p) = 1, i.e. p ≡ 1 (mod 3). ✓
- p ≠ 3 outside (d) at p ≡ 1: condition = min(3w, w + 2η) ≥ N ⟺ (S1) and (S3) with t = 0; (S2) follows as the mean
  (2w + η = (3w + (w + 2η))/2). ✓ p = 3: v = min(2w, 1 + 2η) in every case; (S2) follows by integrality
  (2w + η ≥ N − 1/2). ✓ So at p = 3 (any v_3(b)), at p = 2 and at p ≡ 2 (mod 3), and at every p when e = 0, the
  congruence at p is exactly (S)_p.
- p ≡ 1 (mod 3), case (d): 3m ≥ N gives the congruence and (S)_p; 3m < N ⟺ e = 1 and 3ξ < a, then N − 3m = a − 3ξ,
  z₁ = c_p·x′ with the report's c_p = (b/p^a)^s (§1; the power s is inside c_p), y₁ = y′, and the congruence is
  Q(c_p x′, y′) ≡ 0 (mod p^(a−3ξ)) = (L)_p. ✓
- "Never both": (L)_p has 3ξ < ae, (S)_p has 3ξ ≥ ae. ✓ Note: the clause 3ξ < a of (L)_p is needed ONLY for
  exclusivity: with it dropped, the "or" is unchanged (pairs with 3ξ ≥ a and η = as + ξ satisfy (S)_p anyway).
- The cube-root form of §0: Q(n₁ − v, v) = n₁² + n₁v + v², so Q ≡ 0 ⟺ ζ = n₁/v satisfies ζ² + ζ + 1 ≡ 0, ζ ≢ 1 (p ≠ 3). ✓
No O(1), no rounding. Verdict: proved as stated.

### 2.2 Theorem R

- (R-S) direction: monotonicity of (S)_p in ξ, η and the minimiser argument (as in Lemma T0). ✓
- An (L)-pair (x₀, y₀) forces, through (S1) failing at x₀ (3ξ₀ < a = ae): every y has (L) with x₀, so y ≠ 0 and
  v_p(y) = as + ξ₀ (i); every x with 3ξ < a has (L) with y₀, so ξ = ξ₀ (and (iv) with every y); every x with 3ξ ≥ a has
  (S)_p with y₀, whose third inequality is ξ ≥ a − 2ξ₀ (ii). Converse: a − 2ξ₀ > ξ₀, 3ξ ≥ 3a − 6ξ₀ > a, the three
  inequalities hold. ✓ Exclusivity by (iii). ✓
- Mixed rectangles: yes, one rectangle holds (L)-pairs (prefixes of valuation ξ₀) and (S)-pairs (valuation ≥ a − 2ξ₀) at
  the same prime; the theorem covers this. Different primes of b may be of different kinds at once (the statement is
  per prime; T′ handles the mixture).
- Classes: for a unit u, Q(u, v) ≡ 0 (mod p^k) has exactly the two solutions v ≡ u/λ₁, u/λ₂ (factors differ by the unit
  (λ₂ − λ₁)v); two classes v₁ ≢ v₂ admit at most one common w, since two would give (λ₁ − λ₂)(λ₁ + λ₂) ≡ 0 with both
  factors units (λ₁ + λ₂ = −3, p ≠ 3). Hence |V| = 2 ⇒ |W| = 1 and (|W| + 1)|V| ≤ 4. **This is proved, not observed**, and
  it is attained (value 4 occurs; §4).
Verdict: proved as stated.

### 2.3 Theorem T′

- Step 1: M | x, G | y (at Λ, Y has no zero and exact valuation). ✓
- Step 2: at Σ as in Proposition T; at Λ, ξ + η = as + 2ξ₀ = a(s + 2/3) − 2k/3 exactly (e = 1 there). Product:
  M·G ≥ b^(s+2e/3)·3^(−2/3)·Q^(−2/3). ✓ (3^(−2/3) from p = 3 only; Λ never contains 3.)
- Step 3: R_x > 1 (M ≤ x < U), R_y > 1 (G ≤ some nonzero y < B); (★) R_xR_y ≤ 3^(2/3)·b^(s+e/3)·Q^(2/3). ✓
- Step 4: w = x/M is ≡ 0 mod q_p when v_p(x) ≥ a − 2ξ₀, and runs over a unit multiple of W otherwise; u = y/G over a
  unit multiple of V; so |A_p| ≤ |W| + 1 ≤ 3, |A_p||V_p| ≤ 4 (Theorem R). ✓
- Step 5: a half-open interval of length ℓ holds ≤ ⌈ℓ/q⌉ ≤ max(1, 2ℓ/q) members of one class mod q; X ↦ w injective
  into an interval of length < R_x; Y ↦ u into [0, R_y). ✓ (Every rounding is here; nothing else is rounded.)
- Step 6: (i) ∏ |A_p||V_p| q_p^(−4/3) ≤ ∏ 4·7^(−4/3) ≤ 1; (ii) ∏ |A_p| q_p^(−1/3) ≤ ∏ max(1, 3q_p^(−1/3)); a factor
  exceeds 1 only for q_p < 27, i.e. q_p ∈ {7, 13, 19} (q_p is a power of a prime ≡ 1 mod 3, and 7² > 27), and the q_p
  belong to DISTINCT primes, so at most one factor for each of 7, 13, 19: κ = 27/1729^(1/3) = 2.24957, independent
  of the number of primes ≡ 1 (mod 3) in b; (iii) only q = 7 gives 2q^(−1/3) > 1, and 2·7^(−1/3) = 1.046 < κ;
  (iv) 4^|Λ| ≤ ∏_Λ p ≤ b ≤ b^(s+e/3). ✓ 4·3^(2/3)·κ = 18.717.
- Hypothesis: weaker than Proposition T's (|X| = 1 allowed; Y may contain 0 beside a nonzero suffix). Below b = 7,
  s = 0 and B = 1, so no nonzero suffix exists and the statement is empty; nothing fails.
Verdict: proved as stated.

### 2.4 Corollary P″

Theorem P's proof uses Lemma 1.1 of C4.3 and "the window of (x, y) is win(y)"; nothing else of a separated family
(the valid ranges are hypotheses of the corollary). (C) gives that equality by the second half of Lemma S's proof. ✓
**The same proof gives more:** Theorem P holds on every rectangle on which (W) (equal windows) holds pair by pair,
since (W) is exactly the window equality; (C) is not needed. Verdict: proved as stated; the record may state the
stronger form (tested in §4).

### 2.5 Part 2

- W0: ⌊n³/b^L⌋ = h + ⌊(ρ + D)/b^L⌋ with D = B·T ≥ 0; (W) ⟺ (ρ + D) mod b^(L+s) < b^L; with τ = T mod b^(2s+e) the value
  Bτ + ρ lies in [0, B·b^(2s+e) + b^L), and the condition is τ < (b^L − ρ)/B or τ ≥ b^(2s+e) − ρ/B, i.e. the stated
  interval of length U. ✓
- W1: τ = b^(2s)·(x³ mod b^e); for e = 1, b^(2s)r < b^(s+1) forces r = 0 (s ≥ 1). ✓
- W2: T ≡ 3x (mod b^(2s+e)) by the two divisibilities; 0 < 3x < 3U ≤ b^(2s+e) (b^s ≥ 7 > 3); (W) at y = 1 ⟺
  3xB < b^L − 1 ⟺ 3xB ≤ b^L − 2. ✓ (C) at (x, 1) fails since b^(2s+e) ∤ 3x. ✓
- W3: J ⊆ (−U, U); K | t₀ ≠ 0, so K ≤ |t₀| < U; the second sentence: U | each of the three terms of T, so U | K. ✓
Verdict: all four proved as stated.

## 3. My tests (all on the M4; programs and outputs in `W3/c4qt-ref/`)

- **`cong.c` / `cong2.c` (definition, every pair).** (C) is evaluated as b^(2s+e) | T(x, y) for EVERY valid x and every
  y < B (finite differences, exact), and compared with ∧_p[(S)_p ∨ (L)_p] as the report writes them; every distinct
  set S_y = {x : (C)} is kept and all maximal rectangles are enumerated by closure of intersections; each is tested
  for separatedness (valuation minima), for Theorem R's structure at every non-separated prime, and against T′.
  `cong2.c` is the same with a faster form of the predicate and without the mutants (for the large runs).
  Runs: pinned b = 7 … 26 (all), virtual (b, s, e) = (18, 1, 1), (54, 1, 1), (35, 1, 1), (35, 2, 1), (91, 1, 1),
  (98, 1, 1), (63, 1, 1), (63, 2, 1), (182, 1, 1), (91, 2, 1) [all with `cong.c`, mutants included], and with `cong2.c`
  (98, 2, 1), (1729 = 7·13·19, 1, 1), pinned (35, 3, 1); virtual (4802 = 2·7⁴, 1, 1), ended 21:05 UTC: every
  one of the 1.107·10¹¹ pairs, 239,617 with (C), 2,400 of them by (L)_7: 0 mismatches, never both; 6 maximal rectangles,
  1 outside every separated family; Theorem R 0 failures; largest ratio with a nonzero suffix 0.044 (3600 × 1).
  Results: Theorem C 0 mismatches and never both, at every run (e.g. 6.17·10⁹ pairs at (91, 2, 1), 5.17·10⁹ at
  (1729, 1, 1), 8.9·10⁹ at (98, 2, 1), and **every one of the 6.25·10¹⁰ pairs at the pinned b = 35**, 16,081 of them by
  (L)_7). **At b = 35, by definition alone:** 38 maximal rectangles, 30 outside every separated family; the largest
  with both sides ≥ 2 is 1666 × 5 (ratio 0.0594) and the largest outside every separated family 3332 × 2 (0.0475),
  exactly the author's row; Theorem R: 0 failures, value 4 on 14 rectangles; at b ≤ 26 my largest rectangles (both sides ≥ 2, and with a nonzero suffix)
  agree with the author's `rect.out` at every base. Theorem R: 0 failures of the structure or of the class bound at every
  non-separated prime of every maximal rectangle; value (|W| + 1)|V| = 4 occurs (6 at (63, 1, 1), 18 at (63, 2, 1),
  19 at (182, 1, 1), 22 at (91, 2, 1), 56 at (1729, 1, 1)). T′: largest ratio with a nonzero suffix 0.40 (182, 1, 1);
  one-entry sides (|X| = 1 with all its suffixes; |Y| = 1 nonzero with all its prefixes) at most 0.40 and 0.06; never
  near 8.33. Mutants of Theorem C (must fail, do): (L) without η = as + ξ (first b = 14, (32, 1)); modulus p^(a−3ξ−1)
  (b = 14, (16, 7)); (L) dropped (b = 14, (32, 7)).
- **`local.c` (one prime, definition, exhaustive over a residue box).** p ∈ {2, 3, 5, 7, 13, 19}, a = 1 … 5, s ∈ {1, 2},
  e ∈ {0, 1}, b = c·p^a with c a unit (p^N < 2⁶²): x = p^ξ x′, y = p^η y′ (and y = 0) for every ξ ≤ a(s + e) + 1,
  η ≤ a(2s + e) + 1 and every unit x′, y′ below min(p^(a+1), 2600) (all residues mod p^a whenever p^a ≤ 2600, e.g. 7⁴,
  13³, 3⁵, 2⁵). Results so far (`local.out`): 0 mismatches and never both in every finished case, among them
  p = 7, a = 4, s = 1, e = 1 (6.9·10⁸ pairs, 1,659,486 by (L)_7, ξ = 0 and ξ = 1) and p = 7, a = 5 (10⁹ pairs, 237,071 by
  (L)_7), p = 13, a = 4, e = 1 (8.1·10⁸ pairs, 960,441 by (L)_13), p = 19, a = 2, p = 3 up to a = 5, p = 2 and 5 up to a = 5. Mutants fail at every case with
  (L)-pairs: without η = as + ξ (e.g. 21.6 million mismatches at p = 7, a = 4), modulus p^(a−3ξ−1) (3.3 million); without
  3ξ < a only "both" appears. Final (`local.out`, ended 21:02 UTC): p = 19 for a ≤ 3 (and a = 4 with e = 0; larger cases skipped
  as p^N ≥ 2⁶²), up to 5.8·10⁸ pairs per case, 0 mismatches, never both, mutants failing wherever (L)-pairs exist.
  Class lemma, exhaustive over units mod p^k for p ∈ {7, 13, 19, 31, 37}, p^k ≤ 4000 (7⁴, 13³, 19², 31², 37²): every
  unit u has exactly two v with Q(u, v) ≡ 0, and two classes v₁ ≠ v₂ share at most one w (exactly one for 6 to 2,058
  pairs per modulus): Theorem R's class bound, and its attainment.
- **`rlocal.py` (Theorem R at one prime, definition).** Vertex sets as above plus, for every y′ and both roots λ, the
  x′ with c^s x′ ≡ λy′ (mod p^a); every maximal rectangle classified: exactly one of (R-S), (R-L), 0 failures at
  (p, a, s, e) = (7, 1, 1, 1), (7, 2, 1, 1), (7, 4, 1, 1), (7, 4, 2, 1), (7, 5, 1, 1), (13, 1, 2, 1), (13, 4, 1, 1),
  (3, 2, 1, 1), (3, 4, 1, 0), (2, 4, 1, 1), (5, 3, 1, 1), (7, 4, 1, 0); (R-L) rectangles with ξ₀ > 0 occur (12, 12, 25, 24
  at a = 4, 4, 5, 4) and pass; 20,000 random subsets per case for the "if and only if": 0 failures. Mutants: (ii) with
  a − 2ξ₀ + 1 fails on every (R-L) rectangle; "(|W| + 1)|V| ≤ 3" fails (6 to 12 rectangles per case).
- **`part2.py`, `p2mut.py`.** W0 exhaustive over every pair at b ∈ [7, 20] (466,734 pairs; window from the pinned
  definition): 0 failures; mutant (right end b^(L−1)): 1,724 failures. W1: every valid x at b ∈ [7, 40] (15.3 million):
  0; mutant b^(e+1) | x³: 8.7 million failures. W2: X_W built from its definition at b ∈ [7, 41], all 4,392 prefixes
  checked with the pinned window and the congruence: 0 failures; |X_W| = 0 for b ≤ 11 and ≥ 3 from b = 12 (agrees with
  `w2.out`); mutant without the size condition: 9,565 failures. W3: every pair with (W) and not (C) at b ≤ 20 (1,930):
  K < U always; mutant K < U/b: 554 failures. P″ (`p2mut.py`, ivory, 2 s, every pair at b ∈ [7, 16]): the digit part of JoinPasses (forced list without repeat, no
  forced digit in the window) equals its form with win(y) on all 200 (C)-pairs and on all 815 pairs with (W) but not
  (C): 0 mismatches; mutation (pairs without (W)): 1,712 mismatches of 12,505, first b = 7, (1, 3). (The comparison
  of full JoinPasses in `part2.py` was no test: n ∈ A_b is false on almost every pair; slip 4.)
- **Remark (1) (Y = {0}).** The smallest base at which X × {0} exceeds 18.72·b^(s+1/3) is **b = 13824 = 2⁹·3³**
  (ratio 24.0; X = the multiples of 24), far below the report's 2¹⁸; Proposition T's 8.32 is exceeded from b = 1372 =
  2²·7³ (ratio 8.81). Not a defect: the report's example is valid; this is the smallest.

## 4. What the record may state (the sentences I would sign)

- **Theorem C.** For every base b and every prime p | b, the congruence (b^s x + y)³ ≡ y³ at p holds iff (S1)–(S3)
  hold at p (with v_p(3)), or, only when e = 1 and p ≡ 1 (mod 3), (L)_p holds: 3v_p(x) < v_p(b),
  v_p(y) = s·v_p(b) + v_p(x), and n/y (after removing p^(v_p(y))) is a primitive cube root of unity mod
  p^(v_p(b) − 3v_p(x)); the two never hold together. In particular, if e = 0 or b has no prime ≡ 1 (mod 3), the
  congruence is exactly (S1)–(S3), and Lemma T0's gloss holds with Lemma S's conclusion.
- **Theorem R.** At each prime, a rectangle with the congruence is either separated (the valuation minima meet the
  family inequalities) or of kind (R-L) (one suffix valuation as + ξ₀, prefix valuations ξ₀ or ≥ a − 2ξ₀, unit classes
  with (prefix classes + 1)·(suffix classes) ≤ 4, a bound that is attained).
- **Theorem T′.** For every b ≥ 7, every nonempty set X of valid prefixes and every set Y of suffixes containing a
  nonzero one with the congruence on X × Y: |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s+e/3) < 18.72·b^(s+e/3),
  κ = 27/(7·13·19)^(1/3); with no (L)-pair the constant of Proposition T. Proposition T's trade-off therefore covers
  every rectangle on which the window depends on the suffix through the congruence (the repair of my defect 3 of
  `W3/C4-QCE-REFEREE-2.md` is complete).
- **Corollary P″.** Theorem P holds on every rectangle of valid entries on which the windows agree pair by pair
  (condition (W)); in particular on every congruence rectangle.
- **Part 2.** W0–W3 as stated: (W) is an interval condition on T mod b^(2s+e); (W) without (C) needs gcd(T, b^(2s+e))
  < b^(s+e), never happens at y = 0, and happens on explicit rectangles X_W × {0, 1}. The size bound for (W)-only
  rectangles, (T′_W), is open.

## 5. Defects and remarks

No defect of truth found in any [P] statement. Remarks (none changes a verdict):
1. **Corollary P″ is stronger than stated.** Its proof needs only the window equality, i.e. (W); Theorem P holds on
   every (W)-rectangle of valid entries. Tested (§3, `p2mut.py`).
2. **Remark (1) of §4 (Y = {0}).** The smallest base beyond 18.72 is b = 13824 (ratio 24.0), not 2¹⁸; beyond
   Proposition T's constant, b = 1372.
3. **Theorem C.** The clause 3v_p(x) < v_p(b) of (L)_p serves only the exclusivity; dropping it leaves the "or"
   unchanged (my local mutant: it only creates "both").
4. **Theorem R.** "(prefix classes + 1)·(suffix classes) ≤ 4" is proved (|V| = 2 forces |W| = 1) and attained.
5. **Theorem T′.** κ arises in case (ii) only; the constant is independent of the number of primes ≡ 1 (mod 3) because
   the q_p belong to distinct primes and only 7, 13, 19 give a factor above 1. The proved constant is far from the
   data (largest ratio below 1 in every run of mine and of the author's).

## 6. Not covered; slips; what runs

**Not covered.** (T′_W) and every [J] part (not my task). The author's §5 table beyond the bases I ran (my
definition-only rectangles: pinned b ≤ 26 and 35, and the virtual parameters of §3); the author's claim "no rectangle
outside every separated family with both sides ≥ 2 at b ≤ 34" is checked by me only for b ≤ 26 (and it holds there).
Theorem C at p^N ≥ 2⁶² (e.g. 13⁵, 19⁴ with e = 1) in the local test; residues beyond the box below 2600 when
p^a > 2600 (7⁵, 13⁴, 19³). No Lean.

**Slips.** (1) I stopped my first driver of the large runs by its outer shell only; its inner `sh runA.sh` (PID 24136,
not recorded at start) went on and started two more runs (24367, 24392); I found them with `ps` (no pattern kill) and
stopped them; their partial output is in `runA.out`. (2) `local.c` first failed to compile (missing `math.h`), so the
first line of `runC.sh` did nothing; rerun separately as `local_bin`. (3) One ssh command contained a `sleep 0` (no
wait). (4) `part2.py`'s P″ comparison used the full JoinPasses and therefore tested nothing (both sides false on
almost every pair); replaced by `p2mut.py`. (5) The guard `if __name__ == '__main__'` was added to `part2.py` after its
run, so that `p2mut.py` can import it; nothing else changed. (6) `p2mut.py` ran on ivory (2 s, nice 19, idle load,
address cap, timeout). (7) That run wrote a `__pycache__` folder in my folder (python3 -I ignores PYTHONDONTWRITEBYTECODE; -B was
needed); removed at 21:01 UTC.

**What runs:** nothing of mine (checked 21:19 UTC on the M4 and on ivory). Both confirmation runs ended by
themselves (`local.done`, `runB.done`); their outputs are copied into `W3/c4qt-ref/`. No verdict changed. A shell
running `runA.sh` seen on the M4 at 21:19 UTC (PIDs 25392/25397) belongs to another folder (`w3-c4qw`), not mine.

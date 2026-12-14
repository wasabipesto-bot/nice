# XII-8 independent check (check2), 2026-12-14 06:49–07:19 UTC

Checker: Opus, working alone (no subagents, no Lean, no network). Inputs read: `PROOF.md`, `SKETCH.md`, `NOTES.md`,
`check.out`, `restab.c`, `thresh.py`, `gap_run.sh`, `mkbases.py`, `XII5/PROOF.md` §§1–4, `XII2/PROOF.md` Lemma 5.
I did not read `lib8.py`/`check.py` beyond their function lists, so that my code would not copy theirs. My files:
`check2/` (`ck.c`, `ck_num.py`, `ck_lem.py`, `cmp_tab.py`, run scripts, every output). All computation ran on
eventeo under `~/research/xii8check/` (at most three processes, `nice -n 10`, each under `timeout`). Nothing is left
running there or on ivory.

## Verdict

**No ERROR found. Theorem 3 holds as stated**, in my reading line by line and in every experiment. Both finite
computations that are part of the proof were reproduced **in full** by independent code: the resonance table (all
659,884 primes, 24.1 million pairs: the same per-prime values, bit for bit) and the Lemma 8 supremum (a different and
sharper rigorous grid method gives lower bounds, all below ½). The two places the author named for attack are
correct. Lemma 3(c) is exact: |U(jM)| = D_{T₁}(jX/(Gm)). Corollary 4′ is correct: r is a multiple of M and divides
m/d, and d = G. Neither is the case of a "period-2G twist". I found a few SLIPs and two small GAPs. Neither GAP
affects the statement.

## Theorem 3 as I would sign it

Let G ∈ {3, 8, 9}, m = b − 1 = G·M with M a prime (M > 3), L = ⌈b/5⌉, and n = [a]^u [c]^v with u + v = L and
w = min(u, v). Let a ≠ c both lie in 𝒦_G(m), where:
- G = 3: gcd(x², m) = 3 and x³ ≡ ±9 (mod 3m);
- G = 8: gcd(x², m) = 4 and x³ ≡ ±8 or ±24 (mod 4m);
- G = 9: gcd(x², m) = 9 and 2x³ ≡ ±27 (mod 9m).

The digits a and c may come from different τ. Then the digits of n² and n³ repeat a value: two digits of n² in the
window 𝒫 of the longer end are equal, or such a digit equals a digit of n³ in the window 𝒬 of a designated cube
segment (X₁, X₅/X₃ or X₇). So n is not nice, in each of these cases:
- (a) a + c ≠ m, w ≥ 7m/100, and M > 343,543 (G = 3), M > 48,313 (G = 8), M > 38,183 (G = 9).
- (b) a + c = m and one of:
  - G = 3, w ≥ 7m/100, m ≥ 1,101,000;
  - G = 8, τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000;
  - G = 9, w ≥ 0.0885·m, m ≥ 949,000.

(G = 4 is proved the same way, but it is redundant: XII2 Lemma 5 already excludes those bases.)

Inputs that were not re-proved here:
- XII5 Lemmas 3, 4, 5 and 7. I read them and their hypotheses hold for the middle windows; I also tested them numerically.
- XII6's exact run to 10⁶, which closes the bases below the thresholds.
- XII2 Theorem M2, for the case left out.

## Exact consequence for conjecture 12

Combine Theorem 3 with Lemma 2(c), with XII6 (every base ≤ 10⁶, all digits) and with the G = 3 gap run (all digits,
every b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000). Then, **for every prime M > 3**:
- **m = 9M:** no nice two-run word has both digits in 𝒦₉(m), for any split. Lemma 2(c) gives W ≤ m/9 + 4, so
  w ≥ 0.0885·m.
- **m = 3M:** a nice two-run word with both digits in 𝒦₃(m) must have one run longer than L − 7m/100 (about 0.13·m).
  Bases with m < 1,101,000 are closed outright, for all digits.
- **m = 8M:** a nice two-run word with both digits in 𝒦₈(m) must have one run longer than L − 7m/100, or be a pair
  a + c = m with τ = ±8. Those pairs lie in F–F, which XII2 Theorem M2 closes (by its own check, not this one).

**What a nice word in these bases could still be.** None of the following is excluded by XII-8:
1. A word with a digit outside 𝒦_G(m). This includes mixed pairs with one class digit and one non-class digit. That
   only class digits have long ends is measured to 10⁶, not proved. XII5's classification starts at m ≥ 7,940,196
   and gives a longer list.
2. For G = 3 and G = 8, a split with max(u, v) > L − 7m/100. No end bound of 0.13·m is proved for these classes.
3. G = 8, a + c = m, τ = ±8. This rests on M2.
4. Any m that is not G·(prime) with G ∈ {3, 8, 9}. Examples: m = 3·composite, cofactors 12, 24 or 27, or a prime M
   with M | G. (G = 4 and every m ≡ 2 (mod 4) are dead by other arguments: XII2 Lemma 5 and the parity of n²(n + 1).)

So **Theorem 3 does not close any base above 10⁶ for conjecture 12.** It closes only the balanced class pairs. For
G = 9 it closes every class pair.

## Findings

### ERROR
None.

### GAP
1. **PROOF §7, Lemma 8: "nonincreasing in m₀" is asserted, not proved.** It is also literally false for the grid
   as written: the cells and y_max move with m₀. `exc_threshold`'s bisection assumes it. This does not matter for
   the theorem: the bound computed *at* the stated m₀ is valid for every m ≥ m₀ (I checked each ingredient:
   F(jM/b) ≤ F(j/G) + 1/m₀, κ_j at m₀, the x-interval, Ē decreasing in m, concavity in y), and that alone is used.
   The stated thresholds are therefore valid, but are not proved to be the least grid points. Suggested fix: delete
   the monotonicity claim.
2. **Theorem 3 rests on three external results:** XII5 Lemmas 3–5 and 7, the XII6 run, and (for the case not
   covered) M2. The text marks them correctly. Read against XII5: Lemma 5 (mass) needs only that the a_i, and the
   b_j, be distinct elements of [0, m). Lemma 7 needs only gcd(a, r) = 1. Lemma 4 needs only the progression shape.
   All three hold for the middle windows (by Lemma 2(b) and Corollary 4′). Nothing extra is needed for composite
   m = G·M, because M ∤ G for G ≤ 9 < M.

### SLIP
1. PROOF §7's table gives Φ̄ = 0.49988 / 0.49980 / 0.49997. Its looser Lipschitz bound is correct but crude. My
   bound at the same m₀ is 0.49943 / 0.49317 / 0.49951, so the same thresholds hold with more margin.
2. Corollary A, G = 3: "E at m = 1.2·10⁶" is stated for M = 400,000. That is right (0.4634; I recomputed it). I note
   it only because the row heading says "bound on M 121,024".
3. NOTES §4.7 calls the thresholds "the points where the bound crosses ½ on a grid of 1,000". My sharper bound is
   already below ½ at m₀ − 1000 in every row, so these are crossing points of this particular bound only, not of
   the method. Harmless.
4. Not a slip in the proof, but in my first run: a ~1e-5 deviation of |U(jM)| from D_T was a floating-point
   artefact. jX was not reduced mod Gm before the sine. After reducing it, the deviation is 6·10⁻¹³.

## Line-by-line audit (what I re-derived)

- **§1 expansion and Lemma 1.** The coefficients of (mn)², (mn)³ are right, and Σ|Z_e| ≤ (2m)^p. The error
  bound b|E| ≤ 2^p b^{−p−1} < m^{−p}, and the floor argument (b·ρ/m^p is a non-integer multiple of m^{−p}), are both
  correct. The congruence b^t ≡ 1 + tm + C(t, 2)m² (mod m³) is correct.
- **Lemma 2.**
  - (a): (m + 1)(Nm + B)/m² = N + (N + B)/m + B/m². Both carry cases checked, using N, B ≤ m − 1.
  - (b): the recursion for l holds.
  - (c): the period is m/g. Position 2L − 2 is a digit of n². The bounds u ≤ m/g + 4 and v ≤ m/g + 3 are right.
  - The top run has {e > k} = {2L} in both orientations, since 2v < L + v. The low run's next exponent is v, since
    v < L.
- **Lemma 3.**
  - C(f − 1 − k, 2) = C(k, 2) − (f − 2)k + C(f − 1, 2), verified algebraically.
  - (c): R/(Gm²) = X/(Gm²) + (W₁ − (k + 1)X)/(Gm) + Q(k)/G, with Q(k)/G an integer because G divides every Y_f,
    each of which is an integer combination of a³, a²c, ac², c³. So **jMφ(k₀ + κ) − jMφ(k₀) ≡ −jκX/(Gm) exactly**,
    and |U(jM)| is the Fejér kernel (real, ≥ 0).
  - (d): all six segments re-derived, including the coincidences when u = v. The exponent order is checked in both
    orientations. X₁, X₃, X₅, X₇ expanded by hand: all four are correct.
- **Lemma 4 / Corollary 4′.**
  - Write h/m = p/ℓ. Since M ∤ G, v_M(m) = 1, so M ∤ h gives M | ℓ. Since M ∤ X, M ∤ e₀ = gcd(ℓ, X), so M | r.
  - r | m/d holds prime by prime. Hence √r/T ≤ √(m/d)/T with r ≥ M ≥ T.
  - d = gcd(X, GM) = G·gcd(X, M) = G when G | X and M ∤ X.
- **Theorem 2.**
  - Window sizes and positions: 𝒫 has 2T₂ − 1 positions ending at ≤ 2L − 2. 𝒬 has 2T₁ − 1 positions, from lo + 4
    to lo + w − 1, with centre lo + T₁ + 3. Both lie below the top of n² and n³.
  - Frequency bookkeeping for |h| < 2b: the non-multiples of M are 1 ≤ |h| ≤ 2m − 1 and ±(2m + 1). The multiples
    are jM for 1 ≤ |j| ≤ 2G, with j = ±2G at F(2 − 2/b).
  - Constants: 2π²/(3b³) + π²/(12b³) = 3π²/(4b³). Correct.
- **Lemma 5.**
  - (a) uses T₁ ≥ (w − 4)/2, n₂ ≥ (W − 4)/4, and monotonicity of (w − 4)(L − w − 4) for w ≤ L/2. I checked that E
    decreases on a grid from 10⁴ to 10¹⁰.
  - (b) uses sin πx ≥ 2x.
  - (c) the Poisson identity Σ_{j ≥ 1} 2F(j/G) = G − ½ is exact to 10⁻¹².
- **Lemma 6.** The normal forms are correct, and G | xyz.
- **Lemma 7.** Re-derived mod Gm. For G = 8, a² ≡ 4 (mod 8) gives the 4m terms. For G = 9, 9m is odd, so
  5a³ ≡ (5τ + 9m)/2. The phases are ±30j/m, ±10|t|j/m, and j/2 ± 7.5j/m. All correct.
- **Lemma A.** Re-derived for all four G. The congruence (η + 2jt_a)³ ≡ 27j³t_a²t_c (G = 3: t_a² = 1; G = 9:
  8(η + jt_a)³ ≡ 27j³t_c), the bounds (121,024; 5,903,326; 725,355; 1,206,829) and the cube-table step are all
  recomputed. I also enumerated **every** (η, j, t_a, t_c) in range: every exact equality has the claimed form
  η + 2jt_a = 3jσt_a, with 0 exceptions. The final steps c′ = a′ or a + c = m use the residue of x′ mod 4, mod 2 or
  mod 3, and are correct.
- **Corollary A.** Recomputed: R_A = 0.0354, 0.3982, 0.2851, 0.1984 and E = 0.4634, 0.0452, 0.1147, 0.2001.
  The sums are all below ½.
- **Proof of Theorem 3(a): the reduction to finitely many cases is proved.**
  - Above the table's upper end, M exceeds Lemma A's bound (and is ≥ 400,000 for G = 3). Corollary A is then
    analytic, since R_A and E both decrease in m.
  - Below that end, the table covers every prime 20,000 ≤ M < M_end. It is complete for each prime:
    - classes come from all cube roots;
    - a cubic has at most 3 roots mod M, and the program finds 0, 1 or 3, each verified;
    - every lift to x′ < λ·M is tested against the definition.
  - The table bounds the resonant part by B(pair) = max over orientations of min over segments, which is valid by
    Lemma 5(b) for any w ≥ 0.07m.
- **§7 / Lemma 8.** The x-interval [C(y/2 − 2/m₀), Cy/2] is correct, because T₁ is between (w − 4)/2 and (w − 3)/2.
  The other steps are also correct:
  - κ_j is maximal at m₀;
  - |sinc′| ≤ π/2, so the Lipschitz bound for sinc²(jx) is πj;
  - Ē is concave in y, so its maximum on a cell is at an end;
  - for G = 9, the odd-j terms use ‖z‖ ≥ 0.49 and T ≥ (θm₀ − 4)/2.
- **Corollary 4.** For G = 9: w ≥ L − m/9 − 4 ≥ 4m/45 − 3.8 ≥ 0.0885m once m ≥ 9,772. Correct.
- **The author's finding about g = 4 pairs, confirmed from `XII6/run1e6/pairs.txt`.** 24,235 pairs split by cofactor
  as G = 4: 20,686; G = 8: 3,293; G = 3: 131; G = 9: 108; G = 6: 17. All 20,686 G = 4 pairs have both digits even
  and v₂(m) = 2, so XII2 Lemma 5 excludes them.

## Audit of the computations

| computation | what I did | result |
|---|---|---|
| **Resonance table (T)** | My own code (`ck.c tab`) has its own cube roots (baby-step giant-step on the 3-Sylow group, roots verified, three distinct) and B written from Lemma 5(b). I ran it on **every** prime of all four ranges and compared per prime with the author's `restab … all` | 659,884 primes, **24,061,808 pairs**. 0 mismatches in digit and pair counts; max \|ΔB\| = max \|ΔΦ\| = 0. Same summary lines: last prime with Φ ≥ ½ is 343,543 / 48,313 / 38,183 / 193,247; max B 0.000520 / 0.000140 / 0.000168 / 0.000732; least best-segment distance 1,332 / 5,968 / 11,637 / 1,792. Largest Φ above the threshold: 0.499999 (G = 3), 0.499934 (G = 8), 0.499967 (G = 9). The margin is small, but far above double rounding error |
| **Class completeness** | Brute force over **every** x in (0, m) from the definition, compared with the cube-root construction | 3,039 primes (G = 3: 835; G = 8: 937; G = 9: 1,029; G = 4: 238), 11,694 class digits, 0 mismatches |
| **Lemma 8 supremum** | Independent rigorous bound (`ck_num.py`): per-term interval maximum of sinc² by sampling plus a Lipschitz term in t, 20,000 cells | Bounds 0.49943 (G = 3), 0.49317 (G = 8), 0.49951 (G = 9), and 0.49959 / 0.49866 / 0.49772 / 0.49725 (G = 4 rows): all < ½. At m₀ − 1000 they are still < ½ |
| exact Φ, random sample | Theorem 2's Φ with real class digits a and c = m − a, the §7 segment, random prime m ≥ m₀ up to 8·10⁶, random w plus both extreme w, both orientations | **240,000 evaluations** (2 × 20,000 per τ-row with seed 11, plus 40,000 per G with seed 99). max Φ = 0.4883 (G = 3), 0.4764 (G = 8), 0.4954 (G = 9) |
| exact Φ, the grid's extremes | **Every** prime with m ∈ [m₀, m₀ + 20,000) and **every** admissible w, both orientations, ±τ | G = 3: 336 primes, 22.4 M evaluations, max 0.49259 (at m = 1,101,003, y = 0.0827). G = 8: 153 primes, 4.2 M evaluations, max 0.48427. G = 9: 123 primes, 2.7 M evaluations, max 0.49545 (at y = θ = 0.0885) |
| **Finite range G = 3** | My own build of `XII6/bridge.c`, run on 337 of the 2,638 bases: every 8th, plus all bases with an end-passing pair. I also checked that the author's list equals all primes M with 10⁶ ≤ 3M < 1,101,000 | Same sha256 (dc58c2ff…) as the author's binary. **Output byte-identical** to the author's for all 337 bases, including the checksums. 12 pairs, 3 words, nice 0, bad 0 |
| Lemmas 1, 2, 3(c), 4′, mass (`ck_lem.py`) | 120 random class words with m ≤ 22,500. Exact digits from Python big integers; ρ_k from the definition | Lemma 1: 964,542 digits, 0 failures. Lemma 2 progression: 113,174 positions, 0 failures. Lemma 3(c) M(ρ_{k+1} − ρ_k) ≡ −(X/G)m² (mod m³): 239,478 positions, 0 failures. \|U(jM)\| = D_T to 6·10⁻¹³ (2,448 cases). Corollary 4′: largest ratio 0.954 (14,400 cases). Mass bound: ratio ≤ 1 − 10⁻¹⁴ (16 windows) |

## The direct test of the conclusion (fresh bases, exact arithmetic)

`ck direct`, on fresh random bases b = G·M + 1 (M prime) with at least two class digits:
- **Class digits:** found from cube roots and checked against the definition.
- **Pairs and splits:** up to 3 random ordered pairs per base; 3 splits each (w = ⌈0.07m⌉, or ⌈0.0885m⌉ for G = 9
  with a + c = m; w = ⌊L/2⌋; a random w), in a random orientation.
- **Scope:** only words in Theorem 3's scope are kept.
- **Exact digits of n² and n³:** found without Lemma 1. m^p n^p is expanded and normalised to base b, then divided
  by m^p by long division in 128-bit arithmetic, and the remainder is checked to be 0.
- **What is tested:** the segment the proof designates is taken: least B(X) for (a); the central segment (G = 3, 8)
  or X₁ (G = 9) for (b). For it I compute Φ, and I test for a collision between 𝒫 and 𝒬 or a repeat inside 𝒫.

| G | bases | M range | words (generic / a + c = m) | max Φ | Φ ≥ ½ | no collision | least shared values |
|---|---|---|---|---|---|---|---|
| 3 | 100 near the threshold | 343,544–367,000 | 207 / 0 | 0.4909 | 0 | 0 | 8,909 |
| 3 | 300 | 367,000–1,000,000 | 480 / 1,524 | 0.4914 | 0 | 0 | 8,076 |
| 8 | 100 near the threshold | 48,314–56,000 | 675 / 6 | 0.4918 | 0 | 0 | 3,324 |
| 8 | 300 | 56,000–400,000 | 2,031 / 231 | 0.4621 | 0 | 0 | 3,894 |
| 9 | 100 near the generic threshold | 38,184–45,000 | 144 / 0 | 0.4872 | 0 | 0 | 3,050 |
| 9 | 100 near the a + c = m threshold | 105,445–112,000 | 207 / 483 | 0.4954 | 0 | 0 | 4,844 |
| 9 | 300 | 112,000–350,000 | 471 / 1,521 | 0.4872 | 0 | 0 | 5,685 |

That is **1,300 bases and 7,980 words** with m up to 3.15·10⁶. Every word has Φ < ½ for the designated segment, and
every word shows the collision, with thousands of shared values. 1,125 words also repeat a square digit inside 𝒫.
**No counterexample.** The test of Φ is the informative one: a collision is expected at a random rate of about
0.01·m values.

## What I did not check

- **XII5's lemmas (minorant, median split, mass, Gauss-sum expansion):** I read them, but their own checks were not
  redone. Lemma 5 (mass) was retested numerically on 16 windows only.
- **The XII6 program and its run to 10⁶ (`MERGE.txt`), and Theorem M2:** taken as inputs.
- **The author's `check.py` / `lib8.py`, and the `midseg`/`wincol` experiments:** not read, and not re-run except
  the `bridge` sample.
- **Lemma A above the table's range:** checked only by its proof and by the exhaustive enumeration of the equality
  step. I did not scan primes above 6.1·10⁶.
- **G = 4:** checked only in the table and in Lemma 8, since it is redundant for conjecture 12.

Finished 07:19 UTC (`date -u`).

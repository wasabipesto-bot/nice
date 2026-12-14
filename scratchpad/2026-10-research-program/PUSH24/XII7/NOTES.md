# XII-7 notes (2026-12-13, 14:47–16:26 UTC)

Files: `SKETCH.md` (data and mechanism, written first), `PROOF.md`, `lib7.py`, `check.py` → `check.out` (exit 0,
46 s), `gap.py` → `gap_6880923_14287922.out` (+ `gap_raw_with_duplicates.out`, `gap_runs.log`), `mid.py` → `mid.out`
(experiment). Inputs used: [C12] reduction; XII5 Lemmas 1, 2, 3, 4, 5, 8(i).

## 1. Status, exactly

**Proved here (written proof, a test of every lemma, no independent check yet, nothing in Lean):**

1. **Theorem 1 (resonant certificate)** for m = G·M, M prime, M ∤ x, T ≤ M: the minorant average restricted to the
   frequencies in Mℤ is at most (M/b)[√(m/d)/T·(b/n₂ − ½) + π²/(12b³)]. It is XII5's Lemma 6 with the resonant
   subgroup evaluated exactly by Poisson summation instead of bounding one frequency. Uniform in the class.
2. **Corollary P1** (prime m): D_T(X/m)·|P₁||Q₁| ≥ κ(m, T). XII5's Corollary P′ is the case |P₁||Q₁| ≤ 1.
3. **Lemma H** (any subset of a sample of T points has |Σ e(θ)| ≤ (√2/4)T + ½|S₁| + (√2/8)|S₂|; sharp for four
   clusters), Lemma S, Lemma D, Lemma Z (h·x² ≡ σ and x³ ≡ τ small ⇒ x ≡ t₀ with t₀³ = τ), Lemma X (digits 1, m − 1).
4. **Theorem P: for every prime m ≥ 6,880,923, every digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10, so base
   m + 1 has no nice two-run number.** Analytic for m ≥ B_P = 14,287,922. For the 458,509 primes in
   [6,880,923, B_P): Corollary P1 gives x³ ≡ τ, |τ| ≤ 10, and an exact computation exhibits a collision inside both
   ends for all 11,917,354 digits with |τ| ≤ 12 (x = 1, m − 1 by Lemma X).
5. **Lemma R** (exact count of collisions between a quadratic and an arithmetic progression modulo a prime on a
   rectangle with Fejér weights, error √M·T₁T₂T₃, no logarithm). Proved and tested; not yet applied.

**Tested, not proved (data):**
- the law of `SKETCH.md` for m/g prime: a long end needs g ≥ 3, q < g/2, q·X ≡ τ (mod g·m), and
  N ≤ min(1/g, (g − 2q)/|τ|)·m + o(m) (`check.out` M: exhaustive to b = 30,001, largest excess 0.0144·m for b ≥ 10⁴);
- the middle (`mid.out`, §4): in all 86 candidate words with b ≥ 3,000, every long cube segment that is not slow
  shares digit values with every long square segment at 0.55–1.33 times the random rate len₂·len₃/m.

**Guessed:** the thresholds of the two routes in §4 and §5 (10⁸ or more for §4; about 10⁷–10⁸ for §5).

**Which of (A)–(D):**
- **(A) reached for m prime**: every class at once, no class list left (XII5's row "g = 1: x³ ≡ τ, 174 classes, open").
  Not reached for m/g prime with g ≥ 2.
- **(B)** proved only in the lossy form that Theorem 1 gives (PROOF §5: drift ≤ g − 2 + 0.9 where the truth is
  g − 2). The sharp c(q, τ) = min(1/g, (g − 2q)/|τ|) is data. With it, the classes that can take part in an
  end-passing pair with a common prime m/g are: g = 4, τ ∈ {±8, ±16, ±24} (F and the ±24 class); g = 3, τ = ±9 (G3);
  g = 9, q = 2, τ = ±27; these are exactly the pair types in the enumeration (1,301 + 14 + 3 pairs).
- **(C)** not proved. The experiment and Remark (c) of Theorem 1 give a concrete route (§4).
- **(D)** only Remark (b) of Theorem 1: M may be any divisor of m coprime to x with all prime factors ≥ T.

## 2. What a complete proof of conjecture 12 still needs after this

1. **Prime m < 6,880,923:** the all-digit bridge (XII6's program reaches 8·10⁶). Nothing class-specific.
2. **m = G·M with M prime (the cores of F, G3, g = 9, and every other class):** by the law the two ends can never
   close the pair types above (ends up to m/8 + m/12, m/9 + m/9: sums 0.208, 0.222 against L = 0.2·m). **The middle
   is unavoidable there**, and §4 says how it kills: uniformly, except for the pairs with c ≡ a (mod M).
3. **Composite m in general** (no prime factor ≥ T ≈ m/27): different problem; the walls of XII2 shorten the ends
   there (data: `SKETCH.md` fact 3), nothing uniform is known.
4. An independent check of this directory (§3), and an all-digit second implementation below the thresholds.

## 3. What an independent checker should attack first

1. **PROOF §2, the non-resonant bound:** every h ∉ Mℤ, 1 ≤ |h| ≤ 2m − 1, has M | r_h (so [X5.8(i)] applies with r ≥ T), and
   [X5.5] may be used with the resonant terms subtracted. Everything rests on it.
2. **Corollary P1:** m·φ(k) ≡ X(km + 1)/m² (mod 1), hence |U(m)| = D_T(X/m); and 2F(m/b) ≤ (1 + 2/b)/2.
3. **Lemma H** with n₂ ≥ T/2 (the constant √2/2 fixes B_P) and **Lemma Z**'s integrality |σ|³ + 8τ² < m (it fixes Λ*).
4. **The finite part:** that a False from `probe_fast` exhibits a collision inside the C12 windows (it is
   `lib5.sieve_low/high`; K2 re-runs 1,200 primes with lib5's own code), that all cube roots are found (K3: every
   prime), that |τ| ≤ 12 ⊇ Lemma G1's list. Runs 3 and 4 overlapped for 10 s (two processes; duplicate lines removed).
5. Monotonicity in m of (C1)–(C3) (argued in PROOF §3.6; tested on a grid of 19,000 points only).

## 4. The middle: a uniform route for pairs (plan with data; **not proved**)

Write m·n = a·b^L + (c − a)·b^v − c. The digits of n³ fall into ten segments; on the segment above exponent e the
digits are those of a quadratic phase whose "cube" is X_e = Σ_{e_i > e} Y_i (Y_i the coefficients of m³n³):

| segment (v ≤ u ≤ 2v) | length | X_e |
|---|---|---|
| [0, v) low end | v | c³ |
| [v, 2v) | v | 3c²a − 2c³ |
| [2v, L) | u − v | c³ − 3c²a + 3ca² |
| [L, 3v) | 2v − u | c³ − 6c²a + 3ca² |
| [3v, L + v) | u − v | a³ − 3ac² |
| [L + v, L + 2v) | v | a³ + 3ac² − 6a²c |
| [L + 2v, 2L) | u − v | −2a³ |
| [2L, 2L + v) | v | 3a²c − 2a³ |
| [2L + v, 3L) high end | u | a³ |

(`mid.py` computes X_e this way; at the two ends it reproduces |τ| = 8, 9, 27 of the classes.) Theorem 1 applies to any
long square segment against any long cube segment (Remark (c)), with X_e in place of X.

**Step 1 (fast segments die).** If X_e is not slow modulo G·m (no q ≤ 2(2G − 1) with q·X_e ≡ small), every resonant
|U(jM)| is small and the certificate fails: a collision. Data: 318 fast long cube segments in the 86 candidate words,
each shares 0.55–1.33 × (len₂·len₃/m) digit values with **every** long square segment (hundreds of collisions at
b ≈ 10⁵). 82 of the 86 words have such a segment.

**Step 2 (all long segments slow ⇒ c ≡ ρ·a mod M, ρ³ = c³/a³ rational).** a³, c³, 3a²c − 2a³, 3c²a − 2c³ slow
give a²c and ac² slow, and (a²c)² = a³·(ac²), (a²c)(ac²) = a³c³ become identities between small integers once M
exceeds the product of the heights. For the classes at hand ρ³ = ±1 (τ_c/τ_a = ±1; 2 is not a cube), so **c ≡ ±a
(mod M)**. The four remaining candidate words are exactly this: (51100; 36303, 14796), (56608; 39918, 16689),
(77290; 68448, 8841), (91210; 80772, 10437), all with **a + c = m** (G3, m = 3P). (Two more words with a + c = m,
b = 3,028 and 4,120, count as fast only because the cut m/50 is below 90 there. No other candidate has c ≡ ±a mod M.)

**Step 3 (c ≡ −a dies by drift; c ≡ a is the residue).** For c ≡ −a the middle cubes are X_e ≡ ±5a³, −7a³, ±10a³,
−2a³: slow, but on the segments of length v the coset phase drifts by 5|τ|·v/m ≥ 3 (|τ| ≥ 8, v ≥ 0.075·m), above
g − 2 for g = 3, 4: by the law they collide; `mid.out` shows the random rate there too (0.7–1.1).
For c ≡ a (mod M), c ≠ a (for g = 4: c = a ± m/2, e.g. (m − 2, m/2 − 2); XII2's roadmap lists the pairs
(m − 2, m/2 ± 2) as open) every X_e is ≡ a³ or −2a³ (mod M): the whole word is slow. That family is finite per a
(at most 2G − 1 digits c) and explicit; it needs the exact digit analysis of all fifteen segments (as Theorem A of
`PUSH24/XII` did for one end), or §5. None of the 86 candidate words is of this kind.

What is missing for a theorem: (i) Theorem 1 written for middle windows (the digit forms are Lemma M of
`PUSH24/XII/NOTES.md`; junctions cost O(1) positions); (ii) an explicit "fast" threshold: all |U(jM)| <
(1 − 2η)/(2G − 1); (iii) the heights in step 2: my rough count puts the integrality threshold at M ≈ 10⁸ or more, above
the present bridge; (iv) step 3 for c ≡ a. So this is an asymptotic closing argument for m = G·M, uniform in the
class, with one explicit residual family; it is not a proof today.

## 5. Exact counting for g ≥ 2 (Lemma R is proved; the application is not written)

For a class digit, q·X ≡ τ (mod g·m) with τ small, the cube digits along k ≡ k₀ (mod 2q) are exactly ι_t + e_t with
ι_t an integer quadratic in t modulo m (in a fixed coset of gℤ while the carry ⌊(τk + P₀)/m⌋ is constant) and
e_t ∈ {0, 1} a threshold indicator moving at speed |τ| per step. On a rectangle where e_t and the square wrap are
constant, Lemma R counts collisions with no minorant: a collision exists once T₁T₂·μ > M^{3/2} (μ = mean height of
the arc's triangle at the square digits). I expect: g ≤ 2 ⇒ no end ≥ 3m/40, and the sharp law, for M of order
10⁷–10⁸. The work is bookkeeping of the rectangles.

## 6. Ideas that failed, with the reason

1. **Global counting by residue classes ("2L/M is not an integer unless 5 | G").** Equidistribution modulo M makes
   each (residue class mod G) × (arc of the digit circle) all-square or all-cube, not each residue class; the
   territories are arcs with fractional measures, so no integrality contradiction arises.
2. **Sharp law from the certificate with G = g ≥ 2.** A minorant with non-negative transform has integral ≤ ½ (Poisson
   on ½ℤ); it tolerates a hard overlap of 0.14–0.17 of a coset, and with the triangular weight in k a drift of
   g − 2 + 0.9 (`check.out` C8). So it cannot exclude g = 2 with |τ| ≤ 10, nor bring G3 below 0.21·m.
3. **Killing |V(m)| by "the digits are distinct" alone.** n₂ distinct digits only force |P₁| ≤ sinc(n₂/b) ≈ 1 − 10⁻³,
   which puts the threshold near 10¹²; the arithmetic-progression structure (Lemmas H and S) is needed.
4. **Exact cell indicator in Fourier space.** Its coefficients decay like 1/h; with the product trick the Wiener norm
   is ≈ (4/π)·ln m times larger, without it the error exceeds the main term. Thresholds above 10⁸.
5. **A split other than the median.** Splits at other quantiles change (1 − |P₁||Q₁|)·√(|I||J|) by under 6 %.
6. **A degree-4 majorant in Lemma H (to bring B_P under 8·10⁶).** It lowers |P₁||Q₁| to about 0.46, but then step 1
   (|τ| ≤ 7) binds at 1.40·10⁷ unless the digit m − 2 is treated by hand; the finite part was cheaper (16 minutes).

## Extension to 2²⁴ − 2 (2026-12-14, 08:39–08:48 UTC)

Why: the Lean design `F12/BLUEPRINT-F12.md` starts the analytic part at b ≥ 2²⁴ (m ≥ 16,777,215) instead of m ≥ B_P,
so PROOF §4's exact computation must also cover every prime 14,287,922 ≤ m ≤ 16,777,214.

**What gap.py proves per digit (read against PROOF §4 and the [C12] definitions, `PUSH24/XII2/PROOF.md` §0).** For each
prime m in the range, E₀ = ⌈m/10⌉, and every digit x ∉ {1, m − 1} with x³ ≡ τ (mod m), 1 ≤ |τ| ≤ 12 (roots by
`lib7.CubeRoots`): `probe_fast` returns "decided" for an end only after exhibiting a cube digit equal to a square digit
(i) in the low window: cube digits of the b-adic −x³/m³ at positions 0 … E₀ − 1 against square digits of the b-adic
x²/m² at positions 0 and 2 … E₀ − 1; (ii) in the forced high window for u = E₀: digits z₃+1 … E₀ − 4 of (x/m)³ against
z₂+1 … E₀ − 3 of (x/m)². A repeat inside the window of length E₀ gives J(x) ≤ E₀ − 1 and K(x) ≤ E₀ − 1 (the window for
any u ≥ E₀ contains it), i.e. J, K < m/10 as integers vs ⌈m/10⌉. Undecided ends would be printed as `U` lines (none).
This is what Theorem P needs for those digits; x = 1, m − 1 are Lemma X (b ≥ 9), not computed.

**§3 and the digit set on the new range.** §3.6 is analytic for every prime m ≥ B_P = 14,287,922 (C1–C3 hold and
persist; `lib7.P_ok` true at 14,287,922 and 16,777,214), so for the written proof nothing more is needed there; the
computation is owed only to the Lean threshold. The set Corollary P1 leaves does depend on m: `lib7.tau_max` = 10 at
m = 6,880,923 but **7 on the whole new range** (κ = 0.58200 at B_P, 0.61425 at 2²⁴ − 2; D_t(8/m) = 0.57279 < κ). So on
the new range P1 leaves a subset of {0 < |τ| ≤ 10} (namely |τ| ≤ 7); Lemma G1's |τ| ≤ 10 remains valid as a superset,
and the run covers |τ| ≤ 12 ⊇ both. Nothing changes direction; no gap.

**Run** (eventeo, `~/research/xii7gap`, files copied unchanged, sha256 identical; `gap_runs.log`): two halves in
parallel, `gap.py 14287922 15527922` (323 s) and `gap.py 15527922 16777215` (337 s), concatenated as
`gap_14287922_16777214.out` (125 `B` lines, 4.7 kB): **150,299 primes, 3,909,158 digits, no `U` line (no digit
undecided), largest number of cube positions examined for one digit 5,183.**

**Independent verification** (`ext24/`, standard library and one C file, no code shared with gap.py/lib7/lib5):
- `verify_ext.py prep`: own sieve of Eratosthenes: **150,299 primes in [14,287,922, 16,777,214], first 14,287,961, last
  16,777,213** (matches the design's count). The `B` lines tile the range contiguously with no overlap and no other
  line; per block, nprimes = own count and ndigits = Σ over the block's primes of (#roots of x³ ≡ τ, |τ| ≤ 12, by Euler's
  criterion: 1 per τ if m ≡ 2 mod 3, 3 or 0 if m ≡ 1 mod 3) − 2: total 3,909,158; nundecided = 0 in every block;
  0 problems. (The output has block lines only, so "each prime exactly once" is checked at block granularity:
  contiguous disjoint blocks with exact per-block prime and digit counts.)
- `ends.c`: for given (m, x) generates the four digit sequences of the windows directly by division (b-adic division for
  the low end, long division for the high end, z₂, z₃ counted) and reports the first cube digit occurring among the
  window's square digits, with a square position. Self-test (`selftest.py`): every prime 1,000 < m < 3,000, all 6,682
  digits: ends.c finds a collision exactly where `probe_fast` does (0 mismatches), and every reported pair passes the
  closed-form check below.
- 200 random (m, x) of the new range (seed 20261214, 200 distinct primes 14,301,179 … 16,771,043, all 24 values of τ;
  `ext24/samples.txt`, `ext24/ends.out`, ends.c 44 s): **every one has a collision in both ends**, and each reported
  pair is re-checked by closed forms (high digit j of R/Q = ⌊b·(R b^{j−1} mod Q)/Q⌋; low digit j of −R/Q =
  ⌊b·(R b^{−j−1} mod Q)/Q⌋, XII2 Lemma N(i), with x²/m² = 1 + (−(m² − x²)/m²) and its carry), positions inside the
  windows, z₂, z₃ recomputed, x³ ≡ τ: **0 failures**. Largest first-collision cube position 2,522 (low), 2,520 (high).

**Statement now covered:** Theorem P's finite part (PROOF §4, Computation G2) holds for **every prime
6,880,923 ≤ m ≤ 16,777,214**: every digit x ∉ {1, m − 1} with x³ ≡ τ (mod m), 1 ≤ |τ| ≤ 12, has a square–cube collision
inside both ends of length ⌈m/10⌉ (files `gap_6880923_14287922.out`, `gap_14287922_16777214.out`). With Lemma G1
(|τ| ≤ 10 for m ≥ 6,880,923) and Lemma X this gives J, K < m/10 for every digit, i.e. exactly what F12 needs below
b = 2²⁴. Nothing in Lean; Lemma X and Lemma G1 remain written-proof inputs for that range.

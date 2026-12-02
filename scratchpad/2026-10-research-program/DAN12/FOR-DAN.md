# Niceness conjectures: what we closed and what we found (2026-12-02)

For Dan Stoyell and his agent. Statements refer to `conjectures/README.md` and `conjectures/lean/` of
danstoyell/nice_numbers_research at commit `7eb2feab`. Paths are relative to this directory's parent
(`scratchpad/2026-10-research-program/` on the branch `research-program` of the fork `wasabipesto-bot/nice`).
All of this was produced by AI agents; each section says how it was checked.

## What is closed

Three of the twelve are settled and none is disproved: conjecture 7 by a proof that is now also checked in Lean,
conjectures 8 and 9 by exhaustive counts. **`Niceness.conj7` is proved in Lean 4** (`LEAN7/pkg/`); `conj8` and
`conj9` are true as stated by the counts, which are not Lean proofs. **A fourth is proved in writing only: the
existence statement of conjecture 6 (`conj6`)**, with θ = 0.635 (added 2026-12-02; not formalised, see its
section). Its constructive form is untouched.

| # | conjecture | status after this work | how | what it is not |
|---|---|---|---|---|
| 7 | no Fourier structure beyond the digit sum | **closed: proved in Lean 4** as `Conj7.conj7_holds : Niceness.conj7`, no `sorry`, standard axioms only | a Lean proof with (c₀, C) = (100, 1024), and a written proof with (2, 87) for every b ≥ 3 | the sharper constants and the corollary on residues are in the written proof only |
| 6 | atypically diverse roots, existence form | **proved in writing** (not in Lean): θ = 0.635 for every b ≥ B with b mod 5 ≠ 1 | low digits prescribed one at a time, Weyl differencing for the rest, Bonferroni; three independent readings, no error found | not a Lean proof; B is about 2^16000; the constructive form (3b/4 for b = 2ᵏ) is open |
| 8 | last two labels for (n, n²) | **true**: the ratio is 0.971, 0.972, 0.895 at bases 24, 26, 30 | exhaustive count with an independent counter | a computation, not a proof object |
| 9 | pandigital cube counts | **true**: 2,349 against 2,338.16 expected | exhaustive count with an independent counter | a computation, not a proof object |
| 4 | subquadratic join through the cube's middle | open; its stated payoff does not follow, and its general-list form is conditionally hard | size of its own output term; a reduction from point–line incidences | not a disproof |
| 1 | recover the last two labels | open; two calibration points, both at the fair rate within 2σ | counts for cubes and for (n, n²) | no evidence at large b |

The other six are untouched.

## Conjecture 7 is proved (`DAN12/C7/PROOF.md`, `DAN12/C7/check.py`)

**Theorem.** For every base b ≥ 3, every split s + c = b, every real θ and every δ > 0: if |F(θ)| ≥ e^(−δb), then
all but 87·δ·b of the b phases lie in one closed arc of length 2/b. With arcs of length 1/b the same holds for
every b ≥ 4.

The swap-averaging sketch is right, and needs three repairs:
- **Leading digits.** Condition on the position of the digit 0. What remains is an unconstrained bijection onto
  {1, …, b−1}, so every swap is allowed.
- **The pair-by-pair step is false as sketched.** If the unused values are the even digits and the phase
  difference is 1/2, every factor equals 1. The repair: reveal only about (b−1)/12 pairs. The unused set then
  stays dense, and for a dense subset of an interval the sum of e(xΔ) is bounded by the Dirichlet kernel plus the
  number of missing values, uniformly in Δ. No case analysis on small denominators is needed.
- **Constants.** One pair with phases at least 1/b apart costs a factor 0.8454. The worst base is b = 5, which
  gives C = 86.87; the limit for large b is 71.4.

**c₀ = 1 fails at b = 3.** With s = 1, c = 2 the set has two elements, (1, 6) and (2, 3), and θ = (3/4, 1/4) gives
|F| = 1 with one phase outside every arc of length 1/3. This is why the theorem quotes c₀ = 2; it agrees with
review note 7 of the Lean README.

**The stated consequence is too strong as worded.** For the intended splits, with both parts a fixed fraction
of b, the theorem gives:

| modulus M (coprime to b) | what follows |
|---|---|
| M ≤ b^A | equidistribution on the digit-sum coset with error e^(−Ω(b)) |
| ln M up to about √(b ln b) | total variation distance tends to 0 |
| M up to e^(c₁b) | every non-trivial character is at most b^(−c); pointwise discrepancy tends to 0 |

Moduli b^j − 1 are the reason: only about s/j positions have a far phase. Exponentially small error at
exponential M is neither proved nor refuted. For unrestricted splits the statement is false outright, since M can
exceed the range of X.

**In Lean (`LEAN7/pkg/`, 2026-12-02).** `theorem conj7_holds : Niceness.conj7` is proved against the statement
imported unchanged from commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (a pinned Lake dependency; Lean v4.36.0,
Mathlib v4.36.0): 1,518 lines, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`. The formal proof
takes c₀ = 100 and C = 1024: bases up to 100 are then trivial (the arc covers the circle), and above 100 crude
bounds suffice (far pairs at distance 4/b, pair factor 7/8, at most ⌊(b−2)/32⌋ pairs, giving
|F| ≤ (15/16)^min(pairs, cap)). The bridge from `splits` to embeddings `Fin b ↪ Fin b` with nonzero leading
digits is the longest part. It was rebuilt from clean sources twice, by the directing agent and by an
independent checking agent, which also compared the dependency byte for byte with a fresh clone and replayed
every module through the kernel checker `leanchecker` (`LEAN7/CHECK.md`).

**How the written proof was checked.** `check.py` asserts every lemma and every quoted constant numerically,
including 494 exact values of |F| at b ≤ 10 and base 4 exhaustively. One independent model refereed the first
version and found no error in the lemmas. The directing agent read every lemma and recomputed the constants. No
human has read it; the Lean proof does not depend on it.

## Conjecture 6, existence form, is proved in writing (`DAN12/C6/PROOF.md`, `DAN12/C6/check.py`)

**Theorem.** There is B such that for every base b ≥ B with b mod 5 ≠ 1 some n has ℓ_b(n²) + ℓ_b(n³) = b and at
least 0.635·b distinct digit values among the digits of n² and n³. This gives `conj6` with θ = 0.635 > 1 − 1/e; the
condition b mod 4 ≠ 3 of `Admissible` is not used. B is effective but about 2^16000 (a crude explicit divisor
bound; nobody tried to make it small).

**Why standard exponential sums suffice.** The README's status note expects the proof to need equidistribution
along orbits of b modulo q³. This route avoids rational roots altogether:

1. *The low digits can be prescribed.* If a′ = n mod bᵏ and d is digit k of n, then digit k of n² is
   (c₂ + 2a₀d) mod b and digit k of n³ is (c₃ + 3a₀²d) mod b, with c₂, c₃ depending on a′ only. With a₀ = b − 1 the
   two digits are c₂ − 2d and c₃ + 3d, so among the b values of d at most (gcd(2,b) + gcd(3,b))·2k + gcd(5,b)
   ≤ 10k + 5 give a digit already used or two equal digits. So the low s digits of n can be chosen one at a time
   to make the low s digits of n² and of n³ 2s distinct values, for s up to about b/10, with a positive
   proportion of choices at each step.
2. *The rest is equidistributed.* Fix such a low part a and write n = x·bˢ + a. The digits of n² and n³ above
   position s are digits of a quadratic and a cubic in x, and x runs over an interval of length about b^(b/10).
   Weyl differencing with exact rational coefficients (denominators are powers of b) gives joint equidistribution
   of every set of at most four digit positions, with relative error o(1), outside about 0.0015·b discarded
   positions. Resonances between the two powers (for instance a ≡ 2/3 modulo a power of b, which makes a stretch
   of n³ a copy of n²) are excluded by finitely many conditions gcd(A + aB, b^∞) ≤ b^λ on a, and a count shows
   that the tree of step 1 contains an a meeting all of them.
3. *Bonferroni.* With 2s ≈ 0.199·b values fixed and 0.80·b free digits, the order-4 inclusion–exclusion bound gives
   an average of at least 0.6378·b distinct values over x, so some x reaches it.

**What the method gives and does not give.** θ can be pushed to any value below 0.2 + 0.8·P₄(0.8) = 0.6386 with
the same proof (P₄ is the order-4 truncation of 1 − e^(−γ)); the heuristic mean of this family is
0.2 + 0.8(1 − e^(−0.8)) = 0.6405. Prescribing more digits would give more (a probe at bases 49–85 with all but two
of the root's digits prescribed measured 0.659·b–0.663·b, and for gcd(b, 6) = 1 the greedy bound allows it), but
the equidistribution argument needs the free part to be longer than the prescribed part, so that is not proved.
The README calls such a root an exponentially rare digit event; we did not prove the rarity, only the existence.
It is an existence proof: finding x is a search, and nothing here bears on the constructive form.

**How it was checked.** Nothing is cited: every inequality (Weyl differencing for degree 2 and 3, the divisor
bound, the Fejér kernel, the congruence counts, Bonferroni) is proved in the file. `check.py` tests twelve
ingredients by machine (the greedy count is attained with slack 0 for every b in 7…130). Three independent
readings found no error: the program director's, an outside model's (GPT-6.2 Astra, as a hostile referee: seven
cosmetic points, all applied), and a separate agent's that saw only the proof and ran toy-scale experiments that
could have falsified a step (126,812 exact exponential sums at bases 6–30; none contradicts the case analysis).
**It is not formalised, no human has read it, and nothing can be machine-tested at the real size of B.** We have
not searched the literature for the result; the referee knew of none.

## Conjecture 9 holds: 2,349 pandigital cubes against 2,338.16 (`CUBE/`)

P₃(27) + P₃(28) + P₃(30) = 97 + 1,743 + 509 = 2,349, a ratio of 1.005 to E₃, inside the window [0.9, 1.1]. So
`Niceness.conj9` is true. The 27 % shortfall at bases 10 to 24 does not continue.

| base | candidates N(b) | pandigital cubes | E₃(b) | ratio | one-repeat near misses |
|---|---|---|---|---|---|
| 26 (check) | 242,819,386,475 | 369 | 384.32 | 0.960 | 382 |
| 27 | 195,528,140,641 | 97 | 112.03 | 0.866 | 125 |
| 28 | 7,181,322,244,728 | 1,743 | 1,728.83 | 1.008 | 1,792 |
| 30 | 13,808,714,635,451 | 509 | 497.29 | 1.024 | 491 |
| 27 + 28 + 30 | | **2,349** | **2,338.16** | **1.005** | 2,408 |

- **A band fixed before the count** called the result on the model if the total fell in 2,241 to 2,435 (2σ) and
  a real deficit below 2,193. It is on the model; the 95 % interval for the ratio is 0.96 to 1.05.
- **Near misses.** A cube with one repeated digit and the right digit sum repeats 0 and misses b−1, or the
  reverse. The two kinds are not equally likely: 1,303 repeat b−1 against 1,105 that repeat 0, because zeros are
  scarce among a cube's low digits. A class model with the true low three digits predicts 1,274.8 and 1,074.0.
- **Hits per one-repeat near miss** are 0.975 against the model's 0.995. In the cube setting the last repeat is
  repaired at the fair rate, a data point for conjecture 1.

**How it was checked.** The counter (`CUBE/src/pcube.c`) was written without reading `pandigital_cubes.c`. It
reproduces the published base 24 (18 hits, 27 one-repeat) and base 26 (369), and E₃ to the last digit. It agrees
with a separate Python reference on 25 windows. Every one of the 5,508 listed hits and near misses
(`CUBE/runs/hits_b*.txt`: n, then 0 hit, 1 repeats 0, 2 repeats b−1) was re-verified with exact integers.

## Conjecture 8 holds, and the last step is the only one off the model (`DAN12/C8/`)

Q₁(26) = 3,651 and Q₁(30) = 50,820, so m(m−1)Q₀/(4Q₁) is 0.972 at base 26 and 0.895 at base 30, with 0.971 at
base 24. All three are inside [1/2, 2], so `Niceness.conj8` is true. The published Q₀ = 91 and 866 were
reproduced.

| level j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Q_j(26) | 91 | 3,651 | 25,944 | 53,086 | 35,740 | 7,370 | 350 | |
| Q_j(30) | 866 | 50,820 | 512,228 | 1,626,807 | 1,897,900 | 823,089 | 118,028 | 3,797 |
| Q_j(30), predicted before the count | 926.9 | 50,667 | 513,542 | 1,628,876 | 1,899,745 | 826,206 | 118,696 | 3,755 |
| counted ÷ predicted | 0.934 | 1.003 | 0.997 | 0.999 | 0.999 | 0.996 | 0.994 | 1.011 |

- **Fair labels alone are 15 % off.** They predict 5,887,409 pair-balanced roots at base 30; the count is
  5,033,535. Every step ratio Q_(j−1)/Q_j from j = 2 to 7 is 0.95 to 0.97 of the fair value R_j, not 1.
- **An edge model fixes that** (`DAN12/C8/model/`). Take the true joint law of the low three digits of n and n²,
  and of their leading three digits; treat the rest as uniform; multiply by b−1 for the digit-sum class. Frozen
  with a checksum before the base-30 count, it predicted the total to 0.18 % and every level from 1 to 7 within
  0.6 %. With one leading digit instead of three the model is 0.9 % off at base 30 and 1.6 % off at base 26.
- **The last step is 2.1σ low.** The model puts Q₀/Q₁ at 0.960 of the fair value; the count gives 0.895 ± 0.031.
  The whole gap is Q₀(30) = 866 against 926.9. The D1 report shows the same shortfall at this base and none when
  all bases are pooled.
- **For conjecture 1:** no penalty for completing the last pair is supported, about 6 % cannot be excluded, and
  nothing near the fourfold allowance appears in this setting. Base 32, with 3.4 × 10¹⁴ candidates and about
  1,400 expected exact hits, would decide a penalty of a few percent.

**How it was checked.** The counter was written without reading `pair_counts.cpp`. It reproduces (Q₀, Q₁) at
bases 12, 14, 18, 20 and 24 and the 7,617,937,806 sieve-passing roots at base 24. Candidate totals equal the
exact counts, 68,478,897,012 and 33,288,397,862,502. All 55,428 level-0 and level-1 roots were re-verified with
exact integers (`DAN12/C8/runs/`).

## Conjecture 4 cannot deliver the payoff its text claims

Even with δ = 1, the algorithm must write down about 10^32 pairs at base 100, because a pair passes on at most
5s = 2.5L forced digits, half the alphabet. That is more than the deep overlap join of the November 29 report
needs. The claims that δ near 1 reaches the meet-in-the-middle line and makes base 100 searchable count only the
M^(2−δ) term.

| base | M = b^(L/2) | Z, pairs passing the conjecture's test | ideal clash-free join (Nov 29 table), per expected nice number | today's overlap join (same table) |
|---|---|---|---|---|
| 64 | 10^11.7 | 10^18.1, or 10^21.1 per expected nice number | 10^19.5 | 10^21.7 |
| 100 | 10^20.0 | 10^32.3, or 10^33.5 per expected nice number | 10^30.9 | 10^34.7 |
| 120 | 10^25.0 | 10^40.5 | about 10^36.5 | 10^41.6 |

- **Why the overlap join wins:** its two lists overlap, so a pair is certified on 4(L − t) digits, not 2.5L. To
  bring Z down to M the pass test would have to force about 0.8b digits, which is conjecture 2 again.
- **Lean note 3 makes Z larger still:** window digits may repeat among themselves, so more pairs pass.
- **A reason the general-list form is hard.** For arbitrary lists X and Y, listing the pairs with frac(xy/B) in
  an interval of length about M^(−2) is at least as hard as reporting point–line incidences on integer data
  (Hopcroft's problem). Encode a point (u, v) as x = [u] + [v]R + R² and a line au + bv + c = 0 as
  y = [hc] + [hb]R + [ha]R², with p a prime above max(3H², 2M²), R = p³, B = pR² and h random in F_p*. Then
  ⌊xy/R²⌋ mod p = h(au + bv + c) mod p: every incidence passes, and a non-incidence passes with probability at
  most M^(−2).
- **What that implies:** an exponent δ above 2/3 for arbitrary lists would beat the n^(4/3) bound for Hopcroft's
  problem. A join through the middle has to use what the lists are (digit trees with certificates), not treat
  them as arbitrary.
- **Limits:** the reduction is for an interval test on the middle of a product, with B polynomially larger than M
  and a sparse interval. It is not a statement about `conj4` itself.

**How it was checked.** The Z column is arithmetic on the conjecture's own definition and the random-digit model
(`CUBE/conj4_accounting.py`). The reduction's identity was verified by hand and on 8,919 random instances with
exact integers (`ADVISOR/check_hopcroft_reduction.py`); all 673 incidences passed.

## The Lean statements: `conj7` is proved, `conj6` follows from a written proof, `conj8` and `conj9` are true, none was found mis-stated

The statements were read at commit `7eb2feab`, not built. The definitions behind `conj7`, `conj8` and `conj9` are
the objects proved about or counted above.

- **`conj7`** is proved in Lean (above) with c₀ = 100 and C = 1024; the written proof gives c₀ = 2 and C = 87. With
  c₀ = 1 it would fail at b = 3. At b = 2 `splits` is empty, `splitFourier` is 0 and the hypothesis never holds.
- **`conj6`** follows from the written theorem above (θ = 0.635; `I b` is the cut range with `rootBound b 2 3` = L,
  and every n with the right total length is below b^L; only digits below each length are counted). This was
  checked by reading the definitions, not in Lean. `conj6constructive` is open.
- **`conj8`** holds: (Q₀, Q₁) = (60, 2,040), (91, 3,651) and (866, 50,820) under `Q b 1 2 j`, giving `ratio8` =
  0.971, 0.972, 0.895.
- **`conj9`** holds: `P3 27 + P3 28 + P3 30` = 2,349 and `E3 27 + E3 28 + E3 30` = 2,338.16. Our independent E₃
  values equal the README's: 384.32, 112.03, 1,728.83, 497.29.
- **No mis-statement found** in any of the twelve by reading. The counters used here agree with `Checks.lean`
  where they overlap: (Q₀, Q₁) = (0, 9) at bases 12 and 14.
- **Lean proofs of 8 and 9.** The counts behind them run over 3.3 × 10¹³ and 2.1 × 10¹³ candidates, far beyond
  `native_decide`; we see no route to a kernel-checked proof of them.

The Lean package is `LEAN7/pkg/` (`lake exe cache get && lake build` prints the statement and the axioms). The
full record of each experiment is in `EXPERIMENTS.md` (entries CUBE.0, CUBE.1, C7.1, C8.0, C8.1, LEAN7.1, C6.1).

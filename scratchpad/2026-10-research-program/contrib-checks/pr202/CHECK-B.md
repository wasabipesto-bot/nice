# Pull request 202 (`contrib/lumen/linear-guard/`): check B

Referee B. Rebuilt from the definitions and the cited sources, then tested with my own programs, mutants
included. Started 15:55 UTC, report written by 16:03 UTC (both from `date -u`). Files: `B/FIRST.md` (written
before I read the contribution), `B/surv.c` → `B/surv.out`, `B/checks.py` → `B/checks.out` (run on the M4 in my
own folder, nice 19, one process at a time, after the busy count). Lean not compiled by me. Contributed
`check.py` and `reproduce.sh` read, not run. Referee A's files not read.

## Verdict

**PROVED, AT THE LEVEL CLAIMED (a written argument, conditional), with no error found.** No step fails.
The conditions are the contribution's own: the census by text with G1, the uncompiled changes of statements
and calls, and the cited inputs (Proposition TV, N8's weighted consumer, the start counts of `joint-retention`
§3, the separation of `band-ratio` §2, the retention test of `joint-retention` §2).

My point (d) attack (many components near the constant, summed loss above the budget) **fails**. The one-step
bound depends on the base only through c(b) and a power of b. In my exact toy the number of components
provably never enters (CRT, below). The depth sum is geometric once c > 2^96 and is below 1/1000 at
c ≥ 2^200. The places where the old proofs needed a component bound in terms of b are now served by a constant
or need no bound at all.

**What the record may state.** Written, re-derived by referee B, conditional on the above:
- There are constants K, N, not effective, with K at least exp(4C₀/η) for the proof's η, such that every
  b ≥ N with b mod 4 ≠ 3, b mod 5 ≠ 1 and every whole prime-power component p^(v_p(b)) ≥ K has a nice number.
- Hence (proved implication, `multiples`, `progression`) every positive multiple of M = 20(N+1)(K!)^K has
  one, and the bases covered have lower density at least
  (1/4 + 1/D₂)(3/5 + 1/D₅)·Π_{p<K, p≠2,5}(1 − 1/p + 1/D_p) > 0, where D_p is the least power of p that is
  ≥ K and K ≥ 6.
- The η-free special case: every b ≥ 2^120000 (admissible) all of whose whole components satisfy
  A_p^40 ≥ b, with any number of components (at most 40).

**What it must not state:**
- a theorem, a compiled result or an effective threshold;
- anything about a base with a whole component below K (b = 2ℓ, 3ℓ, …);
- that the compiled transfer chain (`block_step`, `transfer`, with a per-step power-of-b loss) holds at
  constant components. It does not, and the notes do not claim it (§3.3). The transfer is a paper
  replacement of the use of `high_first` in `independent_bound`.

**Open list.**
- 3(d1): answered on paper, conditional, via the special case above.
- 3(d2): answered for every whole component ≥ K. It stays open for a component below K.
- 3(d3): untouched (nothing effective).

## (a) §2, the guard: sound (re-derived, tested)

- **Parameters** (cited; the notes and I both rely on `N12-CROSS-B.md` §1 and `N9-REFEREE.md` §A):
  - G = ⌊3η⌊(b+3)/5⌋⌋, H = ⌊e^(C₀b)⌋, C₀ = 100000001, 0 < η ≤ 1/20;
  - `choose_cut` gives w < ⌊G/2⌋ + 1, and `bridge_at` sets a = G − w.
- **Lower bound on a.** a ≥ ⌈G/2⌉, so 2a ≥ G > 3η(b−1)/5 − 1. This is at least ηb/2 iff ηb/10 ≥ 1 + 6η/5,
  which holds at ηb ≥ 20.
- **Clearing.** If A_p ≥ e^(4C₀/η), then A_p^a ≥ e^(C₀b) ≥ H. Then p^(v_p(q)) ≤ q ≤ H ≤ p^(e·a) for every
  0 < q ≤ H, so the b-part of q divides b^a and the remaining denominator is coprime to b.
- **What the constant is.** The height bound used is H ≤ e^(C₀b) itself, not H⁴⁰ ≤ b^a. It is exponential
  in C₀/η and independent of b at every permitted cut.
- **The two alternatives in one base.** They are mixed prime by prime (`allCuts`). The order of quantifiers
  (η and C₀ fixed before K) is respected by `inputs`.
- **Tests** (`checks.out`): every b up to 2·10⁵ beyond ηb = 20, at η ∈ {1/20, 2/43, 1/137, 1/1000, 3/61}.
  - 0 failures of 4a_min ≥ ηb.
  - The worst ηb/a_min is 3.615, so the constant 4 has slack (exp(3.62·C₀/η) would do, asymptotically).
  - Mutants fail: the full window w < G (a = 1) fails at every b, and "3a ≥ ηb" fails at every b.
  - The inequality first holds for all b from ηb ≈ 8.33 on, so the hypothesis ηb ≥ 20 is safe.
- **N6.1's criterion** (clearing for all q ≤ H iff p^(a·e_p+1) > H for every p | b), checked exactly:
  - 31,059 cases (b ≤ 120, a ≤ 3, H < 260): 0 mismatches;
  - the notes' sufficient form H ≤ A_p^a never fails;
  - the mutant H ≤ p·A_p^a fails in 82 cases, as it must.
  So a component with p^(a_min·e+1) ≤ H, i.e. roughly A < exp(3.3C₀/η), is NOT cleared at the smallest cut:
  the argument does not go through below the constant, as the notes' §2 "Limit" says.
- **Consumers.** The statement obtained (`Cleared`: r·b^a/q = j/t + z, gcd(b, t) = 1, t ≤ H, at the same a)
  is what the restated `clear_dyadic` gives to `small_near`, `restore_coeff`, `pack` and `make_rows` in N12
  §1. The new hypothesis "∀ p | b, H ≤ A_p^a" is passed down from `bridge_at`, which holds C₀, η and w.
- **Read, not re-derived:** that window. It is a reading of the port's `choose_cut`/`choose_guard` in
  N12-CROSS-B. I could not read the port. If the window were wider, the mutant shows the constant
  alternative fails.

## (b) §3.1, the start: sound (re-derived the reduction; the per-component counts cited)

- **One component only.** The count works modulo one component p^e, with Q = p^⌈e/3⌉ and the lift factor
  b/p^e. Necessary congruences modulo p^e only over-count, so the unit status of the other components never
  enters. This dissolves the worry in my FIRST.md that, with many components, almost every x₀ is irregular.
- **The consumers need only a constant.** They need 1000(2·1152+10)² ≤ Λ (`inventory_start`; the forbidden
  set has at most 4 digits, N12-CROSS-A §1). Q³ ≥ A ≥ 2^200 gives Λ = ⌊Q/4⌋ ≥ 2^64 ≥ 5.4·10⁹ (`start`).
- **Where Z12.16's needs went.** Its "above b^(1/10)" was needed only to make Q large. b ≥ 2^120000 is still
  assumed (rows 1–13).
- **Primes 2 and 3** are served: the counts at 2 and 3 are those checked in `contrib-checks/pr198/`. Even
  bases are admitted by rows 1–13 ("b even or b ≡ 1 mod 4"). A base all of whose components are powers of 2
  and 3 is covered when both components are ≥ K and it is admissible.
- **Not re-derived by me:** the fibre and slope counts themselves (from pr198's checks).

## (c) §3.2, the TV divisor charge: sound (re-derived, tested)

- The bound: τ(b^r) = Π(1 + e_q·r), and (1 + e·r)^16 ≤ A^16·2^(16m) ≤ A^m per component (m ≥ 192, r ≤ 6m).
  Multiplying gives τ(b^r)^16 ≤ b^m. The constant is 1, and the number of components does not enter.
- **Exact test:**
  - no failure at A ≥ 2^200 (p ≤ 65537, e < 40, m ∈ {192, 193, 200, 500});
  - the charge holds for every A ≥ 2 at m = 192, so the 2^200 here is not needed;
  - at b = Π_{p ≤ 60} p^(least power ≥ 60) (17 components), τ(b^r)^16 ≤ b^m holds exactly.

## (d) §3.3, the transfer and its summation: sound (re-derived line by line; toy model exact)

**Per mode, not per base.**
- E_{a,C}|E_z f(C + (2a,3a²)z)|² = Σ_ξ |f̂(ξ)|²·Pr_a[ξ·(2a,3a²) ≡ 0 mod B]. The mass is Σ|f̂|² ≤ 16, and
  f̂ = 0 when b | ξ.
- For each other ξ, ONE prime p with p^e not dividing both coordinates gives β ≥ (m−1)e + 1.
- With J = p^⌈β/2⌉: either J | a, or J | 2u + 3va with gcd(J, 3v) | 6·gcd(J, u, v) = 6. So the
  probability is at most 7/J ≤ 7c^(−(m−1)/2).
- There is no union over primes and no factor ω(b), τ(b) or b.

**The rest of the bound.**
- TV costs 16·16b^(−m/16). Cauchy–Schwarz gives 4√(·), and dividing by p_i ≥ 4^(−i) gives the factor 16^i.
- E_i = 2^(4i+7−50(m−1)) ≤ 2^(−4i) for every i ≥ 294 (the notes need i ≥ 1153).
- The telescope is bounded by T_1152 = 2^(−4608) ≤ 1/1000 for every final depth. So the loss is
  ≤ 2|A_b|/1000 < 0.035|A_b|, uniformly in b and in the number of components.
- The room s − 2i ≥ b − 4g ≥ b/2 holds from 8g ≤ b.

**Exact toy** (`surv.out`): every mode (u, v) mod B = b^m, every a mod B.
- Prime powers 2^1..2^5, 3^1..3^3, 5, 25, 7, 11, 13, 31, at m from 2 to 10.
- Composites 6, 10, 12, 18, 20, 30, 35, at m = 2 or 3. Up to 1.5·10⁶ modes per case.
- Results:
  - **0 violations** of β ≥ (m−1)e + 1 or of Pr ≤ 7/J at EVERY qualifying prime;
  - the largest Pr·J is 3;
  - **0 mismatches** of Pr(b-mode) = Π_p Pr(p-part mode). This is the CRT fact that makes the worst mode one
    component's worst mode, however many components there are.
- Mutants:
  - the factor 7 replaced by 1 fails (up to 13,446 modes per case);
  - dropping the subgroup exclusion (modes with b | u, v) fails;
  - a sharper exponent (β = me) did NOT fail at these sizes, because the 7 has slack. That mutant is not
    discriminating, and I do not count it.

**Summation against the budget** (`checks.out`, b = 2^120000, c = 2^k):
- k = 96: the terms do not decrease (2^44 per term at i = 6m + 5); the sum diverges.
- k = 97: the series converges, but the partial sum is about 64, far above the budget.
- k ≥ 110: the sum is below 1/1000.
- So **a base whose components are all near 2^96 breaks this bound**, while c ≥ 2^200 leaves a margin of
  2^(−4600). A constant per-step error summed over g ≈ b/8 steps would fail, as the notes say.

The notes' bound is the one N12.3 already used with c ≥ 2^200. What is new is the per-component divisor
charge (c) and the survival bound with no prime choice. Both check.

## (e) §4, the 25 rows: no row uses a component bound in terms of b (re-derived where marked)

- **Rows 17, 18, 22 (band), re-derived.**
  - `band-ratio` §2's long case: R^730 | C(r − t), and r − t | r^27 − t^27, so R^730 | C(r^27 − t^27). Since
    R^756 | t^27, this gives R^730 | Cr^27, which is impossible because 0 < |Cr^27| < R^727.
  - The short case: |C(rU + jV)| < UR^730.
  - No component condition enters. Z12.17's "down to p⁴⁰ ≥ b" came from the CLEARING (row 24), not from the
    band.
  - Branch count (only `SceneAG.cross`, `.lower` consume the ratio): read, not checked.
- **Row 19 (upper; joint-retention §2).** The test K(t) = R ∤ t ∧ gcd(R^15, t) < R^5 is base-free for
  R = b^g ≥ 4. Z12.16's "at most nine components" came from its family ((p^e)^10 > b) and its divisor bound
  (1 + rs)^9 in the transfer. Both are gone now, through (c) and row 18. I read the counts; I did not
  re-derive them.
- **Rows 20–21, re-derived.**
  - The components with A_p^(42g) | 3cj have product P′ with P′^(42g) ≤ 3R^22 ≤ R^23, so D ≥ b^(19/42).
  - Then D^x ≥ L^(16·19/42) > L^5 > 12R^22·L^4 ≥ |3cjm|.
  - Any number of primes.
- **Row 14** is the start (b). **Rows 15–16** are the transfer (d), replacing `high_first` in
  `independent_bound`. **Row 24** is the clearing (a).
- **Rows 1–13** are as in N12. G ≤ b/8 needs only η ≤ 1/20. **Row 25** is off the path.
- The two-branch correction and the signed field (`natAbs`) are wiring. Read, not checked.

## (f) §5, quantifiers and consequences: sound (re-derived, tested)

- **`cutoff`.** If, for every admissible family F along which c → ∞, P holds eventually on F, then one pair
  K, N serves.
  - The proof takes the range of a counterexample sequence with c(b_n) ≥ n. It grows, because a term b ≥ N
    is some b_n with n ≥ K.
  - The logic is valid, and the assembly need not know whether η₀ depends on the family.
- **M = 20(N+1)(K!)^K.**
  - From the definition: 20 | b gives b mod 4 = 0 and b mod 5 = 0. For every p ≤ K, p^K | b and p^K ≥ 2^K ≥ K;
    a component at p > K is ≥ p > K.
  - Tested: 3 (K, N) pairs × 40 multiples, 0 failures.
  - The mutant M = 20(N+1)K! fails at K = 9 (the 7-component is 7).
- **Density, by my own enumeration** over a full period, equal to the notes' formula exactly:
  - K = 6, 7: 14/75;
  - K = 8: 86/525;
  - K = 9: 43/315;
  - K = 10: 817/6615.
  The counts 336, 14448 and 65360 match the notes.
- **Not effective:** K (through η) and N.

## (g) Lean files (statements only; Lean not compiled by me)

- **Scan** (brief rule 5, all five files): no hit.
- **The statements, in ordinary mathematics:**
  - `length`: ηb ≤ 4(G − w).
  - `constant`: ⌊e^(Cb)⌋ ≤ A^(G−w) when e^(4C/η) ≤ A.
  - `fortieth`: H⁴⁰ ≤ b^a and b ≤ A⁴⁰ give H ≤ A^a.
  - `clear`, `allCuts`, `spectrum`: the cleared representative with gcd(b, t) = 1 and t ≤ H.
  - `start`: Λ ≥ 1000·2314².
  - `one`, `tv`: τ(b^r)^16 ≤ b^m.
  - `step`, `drift`, `weighted`: the telescoping sum of the abstract loss 2^(4i+7−50(⌊i/6⌋−1)).
  - `inputs`, `cutoff`, `multiples`, `progression`: as in (f).
- **What no Lean statement carries:**
  - the start counts;
  - the one-step transfer estimate (Fourier, TV, survival);
  - Proposition TV;
  - the identification of ρ, w and the high weights with the port's objects;
  - every rewiring;
  - `BridgeInput`;
  - the census.

## (h) The script (read, not run)

- I rely on none of its counts. My own programs recomputed:
  - the cut inequality (wider range, more η);
  - the N6.1 criterion;
  - the TV margins;
  - the periods 1800 / 88200 / 529200 with 336 / 14448 / 65360 accepted.
- Not recounted: 996,711 and 415,420. They are not load-bearing.
- The "87 components below the fortieth root" example is the base Π_{p<450} p^(least power ≥ 2^3000). It is
  consistent with §5, and I did not recompute it.

## (j) Kill rules of issue 201

Met as written:
- **The bound at every cut:** met, but the window itself is a cited reading (see (a)).
- **The audit of divisor loss, projection, summed budget and consumers:** done; nothing hidden found by me.
- **Lean and controls:** present.

## Slips and limits

- **Not slips:**
  - The 2^200 in `tv` is stronger than needed.
  - "Q ≥ 2^66" is safe (Q ≥ 2^66.7).
- **Not read by me:**
  - the port (the cut window, `bridge_at`'s ability to pass the new hypothesis);
  - the proofs of TV and of N8's consumer;
  - pr198's start counts;
  - the SceneAG branch count;
  - Referee A's files.
- **My slips:**
  - The β = me mutant was not discriminating (reported above).
  - The partial sums in `checks.py` use floating powers of 2 for the comparison (the exponents are exact).
- **Machine use:** nothing of mine runs on ivory or on the M4.

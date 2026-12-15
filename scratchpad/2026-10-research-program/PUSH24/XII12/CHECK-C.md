# XII-12: third independent reading (tag C), 2026-12-15 02:51–03:16 UTC

**Verdict: PROVED AS STATED.** Theorem E (every prime M ≥ 631, every x ∈ 𝒦₃(3M): J(x), K(x) ≤ ⌈13m/100⌉ − 1) and the
Corollary (prime M ≥ 367,001, given XII-8 Theorem 3 and the C12 reduction). No error, no gap. The slips are those
already in the note at the top of the proof.

## Statement that may be recorded
As in PROOF §0, unchanged. It is sharp at M = 619 (x' = 477: K = 244 ≥ U = 242), which I confirmed from the definitions.

## Gaps
None.

## Slips (all already in the proof's note)
- Lemma 6: the numerator 2a + 1 + 2 min(…) should be 2a + 2 min(…). The extra +1 is slack on the safe side.
- §7 and §9 are stale; the wording of §6.1 ("27") against the note ("10 genuine violations") is confusing. My
  count: 18 digit-ends ≥ U for 23 ≤ M ≤ 619, and 10 for 101 ≤ M ≤ 619.
- K at M = 5 and 11 (L − 1 < 8) is degenerate. This does not matter for M ≥ 23.

## What I recomputed and tested (own code in `checkC/`, on eventeo `~/research/reading-xii12-c/`)
- I re-derived every lemma line by line: Lemma 1(a,b), Corollary 1 (binomial expansions), F = 3Q + θ_C, Lemmas 2–6,
  Theorem A, the inequality L − ⌈0.07m⌉ ≥ U − 1, and the Corollary's arithmetic. I also checked that 𝒦₃ here is the
  XII-8 class G = 3.
- `thA.py` (exact rationals, π bounds, sin y ≥ y − y³/6): g = 1.0011219, E₀ = 0.0011096, and g(1 − E₀) − 1 =
  1.107·10⁻⁵ > 0 at M₀ = 654,387,561. The uniform bound crosses 0 near 654,373,000. M₀ ≥ 3J₀³ + Z₀³. The terms are
  monotone in M, as used.
- `lem34.py`: I built Lemma 4 exactly as written (K, n, σ, Y, p₀) at M = 10,007, 13,001, 30,011, 10,177 and 10,243.
  The last two have six class digits; both σ and both t occur. Condition (3) holds at every point of 𝒮 (both ends).
  Every solution of (2) in the supports has equal definitional digits (119 solutions). Corollary 1 matches the
  big-integer digits on every window position.
- `exends.py` (big-integer expansions only): exact J and K for every class digit, 23 ≤ M < 5,077. Identical to
  `small_ends.out` on all 1,116 digits with M ≥ 600. For 631 ≤ M < 5,077: 563 primes, 373 nonempty, 1,102 digits,
  max 0.12587·m (M = 1,009, x' = 676), none ≥ U.
- `witc.py`: my own class enumeration (Cantor–Zassenhaus, with the count checked by Euler's criterion) and my own
  witness search. Digits come from the definitions and Lemma 1. It generates witnesses rather than re-reading the
  authors' files. Coverage, with 0 failures: every prime in [5,077, 10⁶) (77,821 primes, 310,960 ends), every prime
  in [654.3·10⁶, 654.4·10⁶) (4,912 primes), and 42,000 random primes in [10⁶, 654.4·10⁶). That is 124,733 primes,
  about 0.37 % of the range. Soundness against exact ends for M < 5,077: every exact violation is a finder failure.
  The window artefacts at M ≥ 631 are the same 10 that the authors list.
- `pcount.py` (own segmented sieve): the 66 blocks of `blocks.ver` are contiguous on [101, 654,400,000), every
  block's prime count matches, total 34,010,340. Totals: 68,017,748 digits, 136,035,453 + 43 = 2 × digits.

## Not checked
- The C12 reduction and XII-8 Theorem 3 (cited; hypotheses match; its double-precision caveat G1 is inherited).
- The authors' 1.5 GB witness files themselves. I regenerated witnesses for a sample instead.
- `check.py`, `wit.c`, `wver.c` (not read).

## Against the earlier reports
Read after the findings above were complete. Both say no error and no gap, and I agree. Their slips (stale §7, the +1
in Lemma 6, the "27" wording, M = 5/11, and B's "Lemma 4 (iii) leaves σ, n to the proof") match mine or are
cosmetic. The first report re-verified all witnesses; I did not. My addition is independent witness generation for
all primes below 10⁶ and at the top of the range, and a placement test at classes of six digits.

## Rule breaches
- The harness declined to write `checkC/FINDINGS-FIRST.md`. My first findings were fixed in my transcript before I
  opened CHECK.md / CHECK-B.md.
- None otherwise: ivory runs ≤ 5 s; eventeo about 13 min CPU at nice 15, one process at a time; nothing under /tmp;
  nothing of mine left running.

# XII-12 sketch: an end bound for the class 𝒦₃(3M) (written 2026-12-14 16:30 UTC, before the full runs)

## The plan, as decided after reading the three outside answers

The outside chain (`ADVISOR/2026-12-14-c12sharp.astra63-3.txt`, 18 statements) has two halves:
(i) an exact torus criterion + a Turán-type hexagon weight + complete Gauss sums, which with the *trivial* bound
|Gauss sum| = √M proves the end bound for M ≥ 7·10⁸ (its Statement 17); (ii) a chirp lemma and a finite certificate
(Statements 10–15) that would lower this to 6.76·10⁷, plus lookup witnesses below.

Measured cost (eventeo, 16:27 UTC): a lookup witness costs ≈ 0.35 s of generation and 7 s of independent verification
per 10⁶ of M range (≈ 50,000 primes, 2·10⁵ digit-ends) near M = 6·10⁸. The certificate costs ≈ 8,000 modular
inversions per root (the liaison's estimate: 10–20 core-hours over [6.76·10⁷, 7·10⁸)). So **witnesses are about two
orders of magnitude cheaper than the certificate on the same range**, and they need no analysis at all.

Decision: **M_c = M_an.** Witnesses for every prime M below the analytic threshold; above it only the trivial-Gauss
half (i), re-derived and re-optimised here (my own windows, placement and discrepancy constants). The chirp lemma and
the certificate are not used (their statements are not needed and are not claimed).

Statements used, in order (all re-derived in `PROOF.md`):
- **L1 (digits).** b-adic and real digit lemma; closed forms at low square positions j ≥ 2, low cube positions j ≥ 3,
  every high index.
- **L2 (windows).** J ≥ U ⇒ low positions 0..U−1 distinct; K ≥ U ⇒ high square indices [z₂, U−4], cube [z₃, U−5]
  distinct; z₂ ≤ 1, z₃ ≤ 2.
- **L3 (criterion).** Q(k) ≡ rp − n (mod M) and 0 ≤ y(p) + ρ(h(k) − 3n) < 1 ⇒ equal digits (sufficiency only).
- **L4 (placement).** A hexagon of cube offsets |u| ≤ 2a, square offsets |v| ≤ 6a, |3tu + v| ≤ 6a fits inside the
  region of L3 within the windows, for a = ⌊(3U − M − 30)/36⌋.
- **L5 (count).** Fourier expansion; main term NB/M²; |C_*| ≤ √M.
- **L6 (discrepancy).** E_sq ≤ 0.00111 for M ≥ 6.5·10⁸ (split J₀ = 500, separation Z₀ = 650 from r³ ≡ 3).
- **Threshold.** M_an from `anal.py` (exact rationals): 654,387,561.
- **Computation.** Witnesses for every prime 101 ≤ M < 654,400,000 (`wit.c`), each checked by `wver.c` (own sieve,
  digits from the definitions, class completeness).

## Kill tests, rules fixed in advance

| # | statement | test | kill if |
|---|---|---|---|
| K1 | the end bound itself | exact J, K (`ends.c`, validated against `bridge.c`'s `J_exact`/`K_exact`) of every class digit of 330 primes in [3.7·10⁵, 5·10⁶] and 8 primes near 10⁸ and 6.5–7·10⁸ | any end ≥ U = ⌈0.13m⌉ |
| K2 | L1 closed forms | all positions of the windows for small M, random positions for large M, against carry recurrences / long division (`check.py`) | any mismatch |
| K3 | L3 criterion | every pair (k, p) satisfying (2)+(3) at several small primes: digits equal | any pair with unequal digits |
| K4 | L4 placement | real class digits, M from 10³ to 10⁶: construct K, n, Y, p₀; every support point satisfies (3) and the windows | any violation |
| K5 | L5 identity and bounds | exact C at small primes both directly and by the Fourier formula; C₀, C_* against the bounds | any disagreement / bound exceeded |
| K6 | L6 discrepancy | exact E_sq = Σ V(j) P_rel(rj) at real (M, r) near 10⁶, 10⁸, 6.6·10⁸ | E_sq above the claimed bound at an M where it is claimed |
| K7 | the witness run | every digit-end of every prime 5,100 ≤ M < 654,400,000 | a digit-end with no verified witness (then compute its exact end with `ends.c`) |

A kill is reported at once, with what survives.

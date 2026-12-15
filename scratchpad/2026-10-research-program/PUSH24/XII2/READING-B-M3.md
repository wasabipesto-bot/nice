# Reading B of Theorem M3 (`PROOF3.md`, conjecture 12, G3–G3 two-run roots), 2026-12-15 02:51–03:01 UTC

## Verdict

**PROVED AS STATED**, conditional on [C12] (the reduction and the computation to b = 100,000), exactly as the
proof says.

## Statement that may be recorded

Let 3 ∥ m = b − 1, M = m/3 = 2^f M′ (M′ odd), and G3(m) = {3r : 0 < r < M, 3r³ ≡ ±1 (mod M)}. If n = [a]^u [c]^v
is nice with a ≠ c ∈ G3(m), then b > 100,001 (so M ≥ 33,334) and M ∈ 𝓔₃, where 𝓔₃ is the set of M ≥ 33,334 with
3 ∤ M for which none of items 1 (W3), 2 (T3) and 3 (Q3) holds, with the inequalities as written in `PROOF3.md`.
For 33,334 ≤ M < 400,000, 𝓔₃ has 46,449 elements: 30,291 primes, 16,056 values 2P, and 102 others. The 102 are
2^f·Q with f ≥ 6 and Q made of primes ≤ 31, plus 2·29³ and 2·31³.

## Gaps

None.

## Slips (none affects the theorem)

1. **E′_τ step 3.** The final "> 0" needs (e₀ + 2s′)/m < 11, and the proof does not say why. Missing line: e₀ ≤ s′
   and 3s′² ≤ 4m/|τ| ≤ 4m give 3s′/m ≤ 3√(4/(3m)) < 0.5 for m ≥ 50. Also, the exact remainder is (e₀ + 1.5s′)/m;
   the proof's 2s′ is a weaker bound and is fine.
2. **The proof of M3 cites "b = 100,001 ≡ 1 (mod 5)".** This is not needed: for that base m = 100,000 and 3 ∤ m, so
   G3 is empty. The first base above 100,001 with 3 ∥ m is 100,003 (M = 33,334).
3. **Measured paragraph (not used by any proof).** It says "66 end-passing G3–G3 pairs" to 60,000, but the
   author's own `check3.out` (part M) says 68. I did not resolve which count is right.

## What I recomputed and tested

All by hand, line by line:
- the ψ formula and the S_τ identity (an exact identity, not only mod 1);
- P_τ's difference formula;
- E′_τ steps 1–4;
- the counting in W_τ;
- G3W (a) and (b), and W3's constants;
- T3: the second difference 3tH/D, gcd(3H, D) = 1, the class of odd S for f ≥ 1, the pair count N, and n²η;
- Q3: F ≡ 3q + W (mod m), the q-difference, and the W step 6t/D;
- the theorem's sums against L ≥ (3M+1)/5.

T3's argument is self-contained here. It does not use Lemma T's numerical constants.

By code (`readB-M3/rb.py`, my own; run on eventeo as one niced process; outputs in `readB-M3/*.out`):
- **Lemma N(i):** 114 G3 digits in bases 50–400, 25 high and 25 low digits each.
- **P_τ, S_τ and ψ, G3W, E′_τ, T3, Q3:** all bases 500–15,000 with 3 ∥ m, plus six bases with D² | M for
  D ∈ {41, 47, 73, 89}. This covered:
  - 115k P_τ pairs;
  - 46k S_τ and ψ identities;
  - 20.9k G3W walls, tested in both directions;
  - 34k E′_τ walls, each with an actual collision and an exact check of λ(E) ≤ |Θ| < 1/2;
  - 24.8k T3 second differences;
  - 1.7k Q3 quadruples.
- **Run bounds:** the longest cube-distinct run, compared with every applicable W3, T3 or Q3 bound. Bases covered:
  1,000–3,000 (all), 3,001–12,000 (every 4th), 12 bases with square factors, and 100,003–106,000 (every 29th). There
  were no violations:
  - W3 is nearly sharp: 0.998 at b = 105,397 (run 8,790, bound 8,807);
  - T3 reached at most 0.34 of its bound;
  - Q3 reached at most 0.37.
- **𝓔₃ census:** 33,334 ≤ M < 400,000, with the result given above.

## What I could not check

- [C12], which is cited.
- G4′ and the mixed pairs (§§3–4), which are not part of M3.
- The run bounds, which I tested only on windows of 6M + 3M positions, not on the full period m².

## Against the earlier reports

`CHECK3.md` gives the same verdict: M3 is sound given [C12], with no gap. On M3 we agree:
- Its census matches mine exactly: P or 2P = 46,347 and other = 102.
- It found the same E′_τ step-3 slack (1.5s′ against 2s′).
- Its only SLIP is in G4′ §3, outside M3 and already corrected in the text.
- Its W3 margin result is the same as mine (ratio → 1, run − M/2 = O(1)).

Its own "not checked" list includes T3's window statement and Q3 by experiment. I tested both directly. Neither of
us checked [C12]. I add slips 2 and 3 above.

## My own rule breaches

None. Nothing ran under /tmp. Every ivory run was under five seconds and niced. The longer runs were on eventeo,
in `~/research/reading-xii2m3-b/`, one foreground niced process at a time, about 4 CPU-minutes in all.

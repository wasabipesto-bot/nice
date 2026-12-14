# XII-11 notes: does the reflection-progression cover check close a large class of bases? (2026-12-14, 13:36–14:50 UTC)

**Verdict by the rule fixed in `SKETCH.md` (13:40 UTC, before any run): FAILS.** The lemmas are sound (no violation
in any test), but over 10⁶ < b ≤ 10⁷ only **12.67 %** of the bases outside {prime, GP (G ≤ 9), 2^i·3^j} are closed
(cover alone 703,893; after the cheap exact treatment 1,784 more), far below the required half. No `BRIEF-PROVER.md`.

Files: `SKETCH.md` (rules), `PROOF-NOTES.md` (exact statements and proofs), `cover.c` (+ `bridge_core.c` = `XII6/bridge.c`
verbatim, sha256 20209ec8…), `val_cover.py` (independent Python transcription), `summarize.py`, `data/elines_1001_1e6.txt`
(the 80,025 exact E lines of XII6, bases 1,001–10⁶), `out/` (all outputs, summaries; the raw per-base coverage file is
on eventeo only: `~/research/xii11/cov_1e6_1e7.out.gz`, 89 MB, and `cov_1001_200001.out.gz`).
All runs on eventeo under `~/research/xii11/`, ≤ 2 processes, `nice -n 10`, `timeout`; on ivory only compiles and
checks of seconds.

## What the cover check certifies (details and proofs: `PROOF-NOTES.md`)

Per base, per class d = gcd(x³, m) of the digits with g = gcd(x², m) ≤ 9 (classes = the 2-, 3-, 7-valuations of x),
per parity of the divisor a: a scan j = 1, 2, … over the divisors a | m/d, testing Theorem 2's inequality
J + 1 > (b/m)·max(4D, 2Dr_a/(H u_a)) (D = da, M = m/D, r_a = a/gcd(a, M), S = ⌊(N − aj)/M⌋ ≥ 3,
H = ⌊(S−1)²/4⌋, gcd(j, M) = 1, u_a the cube-residue lower bound on the curvature numerator). A pass at N = h − 6
proves: **every digit of the class (any g) has a cube–cube collision in every h − 6 consecutive positions, so
J(x) ≤ h − 7 and K(x) ≤ h − 1.** If all g ≤ 9 classes pass, the base has no nice two-run number (digits with
g ≥ 11 have both ends < h by the square period; g = 10 is impossible). Otherwise what remains is exactly the digits of
the failed classes. Proved here in full (Lemma 1A, 1B, Theorem 2 with the refinement; the liaison's Lemma 1 is a case
of 1A). Cited, proved elsewhere: the closed form of the cube digits (XII2 Lemma N) and the reduction [C12].

## Validation of the implementation

- **The liaison's example** m = 9,500,618: both classes pass with J = 1,544 (9,264 steps each), as predicted. The
  odd-x class needs the cube-residue refinement (u = 3, 3, 5 as in answer 2 §8); with the generic γ ≥ 1/r it fails.
- **`val_cover.py`** (different code path: classes from the digits, divisors by trial, u by enumerating x mod rd,
  exact rationals) vs `cover one`: 200 bases, windows h − 6 and ⌈m/15⌉, 2,280 class–parity decisions (244 passes),
  **0 mismatches**; the bound u_a against the true minimum over the class digits for 3,880 (a, class) pairs,
  **never larger** (`out/val_h.out`, `out/val_15.out`).
- The H overflow at m ≳ 10¹¹ was removed (H in 128 bits) before the large samples; outputs over 2,000 bases near 10⁷
  identical before/after.

## Kill test (soundness): no violation

| test | scope | result |
|---|---|---|
| A1: certified class vs exact E lines at h | every base 1,001 ≤ b ≤ 10⁶, b ≢ 1 (mod 5): 799,200 bases; 80,025 E lines (all g ≤ 9) | **0 violations**; 1,889 bases fully certified; 1.6·10¹⁰ digit-classes certified |
| A2: each E line, cover at the largest contradicted window (N = e for J, e − 6 for K) | the same 80,025 lines | **0 certified** |
| B: certified classes at their minimal window N*, cube-only runs of every digit from k = −1 down and k = 0 up; 40 sampled digits per class, longest distinct window in 4N* | 414 bases (411 in 1,001–200,000, plus 1,000,013, 2,638,663, 3,554,773), 577 classes, 20,694,504 digits | **0 violations**; largest run / N* = 0.40 |
| Lemma 1A directly (`cover lemma`): exact hypotheses, minimal S, longest run of consecutive non-colliding pairs along max(2,000, 50S) class members must be < S | 54 bases 1,003–9,999,992, 324,000 trials, 34,618 instances satisfying the hypotheses | **0 failures**; in 14,235 instances a run of exactly S − 1 occurs (the bound is attained, so the test is sharp) |

Honest caveat on A: A is complete (every digit, every base) but weak — the long ends all live in bases (G·P) where
the cover never passes, so no certified class sits near a long end. B and the direct lemma test carry the weight.

## Coverage 10⁶ < b ≤ 10⁷ (b ≢ 1 mod 5; 7,200,000 bases; `out/coverage_summary.md`)

"Treatment" = `bridge.c`'s sieve + exact ends at h on the uncertified digits, run only when they are ≤ m/4 (W = more).

| class of m | bases | closed by cover alone | closed after treatment | closed | remaining W (cover too weak) | remaining L (long end) |
|---|---|---|---|---|---|---|
| prime | 586,081 | 0 | 0 | 0 % | 586,081 | 0 |
| G·P, G ≤ 9 | 1,045,601 | 0 | 0 | 0 % | 1,045,601 | 0 |
| 2^i·3^j | 48 | 0 | 0 | 0 % | 48 | 0 |
| P(m) > m^{2/3} | 1,743,732 | 580,196 | 0 | 33.3 % | 1,163,536 | 0 |
| m^{1/3} ≤ P(m) ≤ m^{2/3} | 3,579,889 | 123,653 | 1,777 | 3.5 % | 3,454,459 | 0 |
| P(m) < m^{1/3} | 244,649 | 44 | 7 | 0.02 % | 244,598 | 0 |
| **rest (last three)** | **5,568,270** | **703,893** | **1,784** | **12.67 %** | **4,862,593** | **0** |

- By million the closed share of the rest rises 3.0 % (1–2·10⁶) → 21.8 % (9·10⁶–10⁷).
- **Remaining bases and why:** all 4,862,593 remaining "rest" bases are W: the cover fails for the unit class
  g = d = 1 (x prime to m, the largest class) in 4,856,093 of them (in the other 6,500 only smaller classes fail); the most common uncertified patterns are
  {1/1} alone (777,310 R>2/3, 1,455,223 R13-23, 35,398 R<1/3), then {1/1, 2/2}, {1/1, 3/3}, {1/1, 4/4}, {1/1, 4/8}.
  The full list (delta-encoded b, status, uncertified classes g/d) is `out/remaining_rest_1e6_1e7.txt.gz` (4.8 MB).
  Prime and G·P bases never pass (no divisor a of the right size exists), nor do the 48 bases 2^i·3^j.
- No treated digit had an end ≥ h (no L).
- **Why (heuristic, PROOF-NOTES §4):** a usable a must satisfy roughly 30/d ≲ a ≲ √(m/(80d)) and must absorb the full
  power of every small prime of m that divides some j ≤ J ≈ 4da. At 10⁷ the window is ~[60, 350]: m = p·q·small with
  p, q ≈ 10³ (R13-23) has no such divisor, and very smooth m (R<1/3) has too many small primes to absorb. Smoothness
  hurts this method; the shape it likes is m = A·P with A ≈ 100–1,000 and P a large prime (Corollary-3 type).

## Cost and scaling

- Cover check (eventeo FX-6300, per base, all classes): median 9 µs (prime), 50 µs (R>2/3), 149 µs (R13-23), 348 µs
  (R<1/3) near 10⁶–10⁷; random samples: mean 0.25 ms at 10⁷, 0.84 ms at 10⁸, 2.3 ms at 10⁹, 7.8 ms at 10¹⁰,
  25 ms at 10¹¹, 83 ms at 10¹² (≈ m^{0.5}); max 3.1 s at 10¹². The whole 10⁶–10⁷ run took ≈ 60 min on one process
  (including 1,784 + treatment runs at ≈ 1.4 s each).
- **Trend (3,000 random bases per decade, cover alone, share of the "rest" fully certified; `out/samp_*.out`):**
  10⁷–2·10⁷: 27 %, 10⁸: 47 %, 10⁹: 59 %, 10¹⁰: 65 %, 10¹¹: 71 %, 10¹²: 75 %. Prime and G·P: 0 % at every scale.
  R<1/3 stays ≤ 31 %.
- **Price of runs** (b ≢ 1 mod 5): cover alone to 10⁸ ≈ 7·10⁷ bases × ≈ 0.6 ms ≈ 12 eventeo core-hours; to 10⁹
  ≈ 7·10⁸ × ≈ 1.7 ms ≈ 330 core-hours. It would close ≈ 36 % of all bases near 10⁸ and ≈ 50 % near 10⁹; everything
  else still needs the bridge, whose cost is ≈ 0.4·k·B² (k ≈ 3·10⁻⁷ s per unit b on ivory, XII6): ≈ 3.3·10⁵
  ivory core-hours to 10⁸ and ≈ 3·10⁷ to 10⁹ in all, of which the cover saves at most ≈ 30–45 %. **The cover check
  does not make 10⁸ or 10⁹ affordable**; it does not touch the prime and G·P bases at all, which already have
  theorems (XII9 et al.) — the real need is the "rest", where it is a partial pre-filter.

## What a run to much larger bases would establish

Only "base b has no nice two-run number" for the certified bases (a growing majority of the non-prime, non-G·P bases
above 10⁹, ~75 % of them at 10¹²), with a certificate of a few thousand to a few million integer steps each. The
uncertified unit class (g = 1) is the obstruction; an all-m theorem would need either a curvature/coprimality
argument that needs no divisor of m near √(m/80) (the 3-power example of answer 2 §10 shows the reflection-progression
family alone cannot do it), or a different collision mechanism (square–cube, Lemma 2B of answer 3, untested).

## Process log

13:36 read; 13:40 `SKETCH.md` fixed; 13:41–13:43 `cover.c`, first test on 9,500,618 (generic bound fails the odd class
→ refinement (16) added, then it passes as predicted); 13:44 killA (≈ 1 min); 13:45–13:48 `val_cover.py`;
13:46–14:45 coverage run; 13:49 lemma test (≈ 1 min); 13:51–14:03 stress B; 14:04–14:10 large samples; 14:47
summaries copied, raw outputs gzipped on eventeo, hold file `keep-up.xii11` removed. Nothing of mine left running.

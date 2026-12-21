# C6B, independent check B (Theorems A1, A2 of `PROOF-PART1.md` + `PROOF-PART2.md`)

*Started 2026-12-21 17:32 UTC (`date -u`); this file written from 17:41 UTC (`date -u`). Work alone, from the text;
no prover or designer code was read or run (`part1-work/`, `part2-work/`, `AGENDA/br.py`, `brset.c` untouched), and the
other checker's files were not read. Code and raw outputs: `C6B/check-B/` (copies of `~/claude/c6b-check-b/` on the M4).*

## Verdict

| theorem | verdict |
|---|---|
| **A2** (odd k ≥ 21, ℓ₀ = 1, (a, c) = (⌊56p/180⌋, ⌊68p/180⌋): n ∈ I_b, D(n) ≥ Lemma 8(b) bound ≥ 0.9b − 311·b^{2/3}) | **PROVED AS STATED** (every step read, the mechanism re-derived, consequences confirmed exactly at k = 21–29, side conditions exact for every odd k ≤ 4001; Lemma 3's algebra and Lemma 4's estimates read, not redone: see §5) |
| **A1** (odd k ≥ 25, ℓ₀ = −1, (a, c) = (⌊53p/180⌋, ⌊67p/180⌋): n ∈ I_b, exterior distinct ≥ 4E − 54s − 2o − 3m − 3 ≥ 0.8b − 281·b^{2/3}) | **PROVED AS STATED**; the first inequality is in fact also true at k = 21 and 23 (the unprimed window conditions (W0)–(W3) hold there; only the sufficient primed forms fail), where the b^{2/3} form is vacuous anyway |

No counterexample, no gap that changes a statement. Findings are presentational (listed at the end).

## 1. n is determined by the text

Yes. Part 1 §1 (definitions table + the displayed formula for n) together with Part 2 §9.2 (ℓ₀ and the phases)
determine n uniquely: 𝒥₆(k), the window b ≤ 216m³ and 27m³ < 512b (one j, checked for every odd k from 21 to 4001;
none at 17, 19, as the text says), m, F, s, E, V, J, D\*, e₀, v₀, v₂, e₂, h, z, κ₀, κ₂, β, T₀, T_ι, T_s, H, c\*, L.
My builder (`check-B/member.py`, written from that table only) places the s + 1 coefficients H_ι + pT_ι at digit
E − ιm, adds (b^E − 1)/p and the head c\*p²b^{L−3}; for k ≤ 21 it was cross-checked against the naive big-integer
sum of the displayed formula (equal). Its family digit counts reproduce the provers' published table digit for digit
(k = 27: T0 22,274,153, T2 23,642,531, S0 23,414,468, S1 23,870,594, T1 22,958,342, T1∩S0 11,559,045; k = 29, j = 5 the
same for all five and 36,412,973), and my exact D at k = 25, 27 equals the numbers quoted from `RESULT.md`
(23,675,869; 106,686,465). The construction is therefore the same object, reached independently.

## 2. Exact confrontation (big integers, gmpy2, on the M4)

Exact D(n) (distinct values among all b digits of n² and n³), exact exterior count (all n² positions and the n³
positions outside [L, 2L)), n ∈ I_b (lengths of n² and n³ add up to b: **true in every run**, including 17 and 19).
Bounds computed from the text's formulas with exact rationals at the run's parameters.

**A2 (ℓ₀ = 1, (56, 68)U).**

| k | j (m), s | x = m/b^{1/3} | D(n) exact | D/b | Lemma 8(b) bound (/b) | 0.9b − 311b^{2/3} (/b) | (0.9b − D)/b^{2/3} | (0.9b − D)/(b/m) |
|---|---|---|---|---|---|---|---|---|
| 21 | 5 (160), 2129 | 1.250 | 1,502,294 | 0.71635 | 1,036,026 (0.494) | < 0 | 23.5 | 29.4 |
| 23 | 6 (320), 4751 | 1.575 | 6,702,260 | 0.79897 | 5,373,714 (0.641) | < 0 | 20.5 | 32.3 |
| 25 | 5 (160), 34,078 | 0.496 | 23,675,869 | 0.70560 | 19,977,578 (0.595) | < 0 | 62.7 | 31.1 |
| 27 | 6 (320), 76,021 | 0.625 | 106,686,465 | 0.79488 | 99,078,819 (0.738) | 0.293 | 53.8 | 33.6 |
| 29 | 5 (160), 545,259 | 0.197 | 378,343,236 | 0.70472 | 323,042,237 (0.602) | 0.517 | 158.7 | 31.2 |

**A1 (ℓ₀ = −1, (53, 67)U).** (exterior positions = b − L ≈ 0.8b)

| k | exterior distinct exact | /b | /(b − L) | 4E − 54s − 2o − 3m − 3 (/b) | 0.8b − 281b^{2/3} (/b) |
|---|---|---|---|---|---|
| 21 (outside claim) | 1,172,880 | 0.55927 | 0.69909 | 1,089,535 (0.520) | < 0 |
| 23 (outside claim) | 5,646,911 | 0.67316 | 0.84146 | 5,508,965 (0.657) | < 0 |
| 25 | 18,836,966 | 0.56139 | 0.70173 | 17,452,417 (0.520) | < 0 |
| 27 | 90,353,425 | 0.67319 | 0.84148 | 88,167,137 (0.657) | 0.251 |
| 29 | 300,184,049 | 0.55914 | 0.69892 | 279,255,811 (0.520) | 0.454 |

Every bound is below the truth at every k computed. **The fractions do not rise monotonically in 21 ≤ k ≤ 29**: they
alternate with x = m/b^{1/3}, which takes a different value at each k here (the canonical window allows x ∈ [1/6, 8/3)
and x depends on k mod 12). The loss is governed by b/m: (0.9b − D)/(b/m) = 29.4–33.6 at all five k, i.e. the true
loss is ≈ 31·b/m (the proof's 30b/m term, which is a genuine loss: each family has E = 36U − 6b/m − V positions, not
36U), and the s and m² terms are small at these k. At fixed x the loss is a constant times b^{2/3} and D/b → 0.9 at
rate b^{−1/3}; I could not test two k with the same x exactly (k and k + 12 differ by a factor 2⁸ in the size of n³; k = 33
is out of reach of 8 GB). So: b^{2/3} is the true order of the loss of *this construction* (b/m with m ≍ b^{1/3});
convergence to 0.9 and to 1 is a statement about k → ∞ that the data in this range neither shows nor contradicts.

k = 17, 19 (no canonical member; the design's j = 5, 6, checked as non-canonical members): n ∈ I_b, D/b = 0.618 /
0.659 (ℓ₀ = 1); there (Q0) fails (arcs of T0/T2/T1 longer than ν) and the families overlap heavily (e.g. k = 19:
S1∩T2 27,951, S0∩T0 13,385), which is the predicted failure mode; no theorem is claimed there.

## 3. The mechanism, re-derived

My own leading-order derivation (not the provers' route):

1. **Digit = top base-p digit of an orbit point.** With pn = c\*p³b^{L−3} + b^E A(b^{−m}), the cube digit at
   y = 3E − tm − 1 − r is ⌊b·x/p³⌋ with x = W_t·b^r mod p³ (the prefix sum mod p³ shifted r places), provided the lower
   terms are smaller than the margin. Since b = 1 + p, b^r ≡ 1 + rp + C(r, 2)p² (mod p³), so if W_t ≡ u′ + pv′ + p²w_t
   then the top base-p digit of x is w_t + r·v′ + C(r, 2)·u′ (mod p) and the digit is this or one more (carry from the
   two lower base-p digits, a threshold in r). That is Lemma 5(a), and I confirmed it against the true digits at every
   used position: **0 mismatches** among 8.7·10⁴ to 2.4·10⁷ used positions per third/half at k = 19 (j = 6), 21, 23, 25, 27
   (both ℓ₀) and k = 25, j = 9 (`check-B/lemma5.py`, `l5.jsonl`). The T-design makes w_t affine in t inside each third:
   slope λ_a, start a, d, c.
2. **Lanes.** v′ = (p + e)/3 with e ≈ s (+3V), so r·v′ ≡ (r mod 3)·p/3 + (r/3)·e (mod p, as reals): the rows split
   into three classes mod 3, translated by ν = p/3 from each other (the three lanes); inside a class the value is
   phase + (r/3)e + C(r, 2) + λi, which over r < m, i < s spans ≈ ms/3 = E/3 ≈ p/15 = **12U** plus O(m² + s).
   Each class receives E/3 positions, so with |λ| ≤ 3 and column steps e + 3r + 3 ≥ s (and ≢ 0 mod 3 for λ = 3) the
   lane is filled with density 1 − O(m/s). Third 1 uses w₁ = ν − (e₀ + e₂)/3: drift ≈ 2s per lane step, span 2E/3 =
   **24U** for E/3 positions, **density ½** (λ₁ = −4 with odd steps interleaves columns of opposite parity). For
   ℓ₀ = −1, λ₁ = 0 and third 1 collapses to ≈ m values in all (measured: 142, 302, 2,542 distinct at m = 160, 320, 2560).
   Squares: y_{0,i} = 2h + i·st with st = m/3 + 2Jν, so i mod 3 picks the lane and (u, r) ↦ um + r fills an interval
   of length ≈ E/3 = 12U; 2h ≡ 2v₀/3 ≡ 2p/9 = 40U (mod ν): **S0 at [40, 52]U**; 2z ≡ −2(v₂ + m)/3 ≡ −40U and the
   (s − 1)st drift (≈ E/3 = 12U) put **S1 at [20, 32]U** (decreasing).
3. **Positions on the circle of length ν = 60U.** T0 at [a, a + 12U] (ℓ₀ = −1: [a − s, a + 12U]), T2 at [c, c + 12U],
   T1 at [d̃ − 24U, d̃] with d̃ ≡ V²/3 − 2s − 1 − a − c ≡ −(a + c) ≡ −124U ≡ 56U (mod ν) for A2: **T1 on [32, 56]U**.
   A2: S1 [20, 32], S0 [40, 52], T0 [56, 68], T2 [68, 80] ≡ [8, 20]: 48U covered with density 1 and pairwise disjoint up
   to endpoints; the free part [32, 40] ∪ [52, 56] = 12U lies inside T1's arc, which contributes density ½ there: 6U.
   Total 54U of each 60U, i.e. **0.9·p**. A1: four disjoint arcs of 12U each = 48U/60U = 0.8 of the values, which is
   the number of exterior positions (b − L ≈ 4b/5): exterior fraction → 1. This is the provers' ideal picture.

**Arcs table against the exact digit sets** (`check-B/run.py`: every digit at every used position of each family,
reduced mod ν exactly (scaled by 1620), tested against Lemma 7's arc with Part 2's error terms κ₀, κ₂, κ₁):

Claimed arc (Lemma 7, exact error terms) vs measured extent of the exact digits, in units of U = p/180, mod 60 (an
upper end above 60 wraps). "inside" = share of the family's used-position digits inside the claimed arc; lanes = digits
in the three translates.

| k, member | family | claimed [start, end] | measured [min, max] | inside | lanes (three translates) |
|---|---|---|---|---|---|
| 27, A2 | S1 | [19.977, 30.852] | [19.977, 30.852] | 100 % | 7,956,760 / 7,957,074 / 7,956,760 |
| 27, A2 | S0 | [40.023, 50.898] | [40.023, 50.898] | 100 % | 7,804,720 / 7,804,720 / 7,805,028 |
| 27, A2 | T0 | [56.000, 67.115] | [56.000, 66.802] | 100 % | 7,450,058 / 7,450,058 / 7,374,037 |
| 27, A2 | T2 | [68.000, 79.215] | [68.000, 78.905] | 100 % | 7,906,184 / 7,906,184 / 7,830,163 |
| 27, A2 | T1 | [33.492, 55.822] | [34.115, 55.822] | 100 % | 7,678,121 / 7,678,121 / 7,602,100 |
| 27, A1 | T0 | [52.898, 64.013] | [52.898, 63.700] | 100 % | as A2 |
| 27, A1 | T2 | [67.000, 78.011] | [67.000, 77.701] | 100 % | as A2 |
| 29, A2 | S1 | [19.959, 29.709] | [19.959, 29.709] | 100 % | 27,989,962 × 3 |
| 29, A2 | S0 | [40.041, 49.791] | [40.041, 49.791] | 100 % | 26,899,444 × 3 |
| 29, A2 | T0 | [56.000, 65.881] | [56.000, 65.331] | 100 % | 24,536,655 / 23,991,396 / 23,991,396 |
| 29, A2 | T2 | [68.000, 78.242] | [68.000, 77.693] | 100 % | 27,808,209 / 27,262,950 / 27,262,950 |
| 29, A2 | T1 | [35.513, 55.635] | [36.611, 55.635] | 100 % | 25,627,173 / 25,627,173 / 26,172,432 |
| 29, A1 | T0, T2 | [52.817, 62.698], [67.000, 76.876] | containment and lanes measured (100 %, same lane counts); extents not re-run (memory) | 100 % | as A2 |

S1 and S0 are tight at both ends (the square lanes are exact intervals); the cube arcs are tight at the phase end and
0.3–0.55 U generous at the far end (the (m − 1)·V-type terms of κ₀, κ₂); T1's lower end is 0.6–1.1 U generous. The measured arcs
are also the ones the ideal picture predicts (S1 [20, 32 − ·], S0 [40, 52 − ·], T0 [56, 68 − ·], T2 [68, 80 − ·], T1
[32 + ·, 56]); the "− ·" is the 2b/m shrinkage, which accounts for most of the measured loss (≈ 31·b/m) at these k.

- **Inside the claimed arc: 100 % of the used positions of every family in every run** (k = 17, 19, 21, 23, 25, 27, 29,
  both ℓ₀, and k = 25, j = 9; at k = 19 (j = 6) and k = 25 (j = 9), outside (Q0), some arcs are longer than ν so the
  test is vacuous for those families, flagged in the json).
- **Three lanes**: the three translates [α + nν, β + nν] (n = 0, 1, 2 mod p) are populated with near-equal counts in
  every family (e.g. k = 29, S1: 27,989,962 each; T0: 24,536,655 / 23,991,396 / 23,991,396).
- **Disjointness in the exact data**: A2 canonical members, k = 21–29: S1, S0, T0, T2 pairwise disjoint except T0∩T2
  = 665 (k = 21) and 28,604 (k = 23), both allowed and within Step 1's bound 32s/3 + 6m² + 2m + 5 (Part 2 says T0∩T2 and
  T2∩S1 "may overlap"); zero at k = 25, 27, 29. The T1 digits in J₁ ∪ J₂ meet none of the four and are all new
  (T1J_new = T1J positions: 99,902; 535,045; 1,671,787; 9,582,698; 28,406,689 at k = 21…29, against the Lemma 8(b)
  middle-third bound, which is positive from k = 23: 216,107; 525,730; 7,303,829; 9,491,064). A1 canonical members,
  k = 21–29: **all six pairs among S1, S0, T0, T2 empty**; T1 (collapsed) meets S0 and T0 in ≤ 154 values (not used).

## 4. Weak points attacked

- **Side conditions for every odd k.** `check-B/sidecond.py`, exact rationals, every odd k from 17 to **4001**: canonical
  j exists and is unique (all k ≥ 21; none at 17, 19); (C0)–(C3), V² < p; (Q0); every Lemma 7 arc shorter than ν; A2:
  (V1), (V2), (V3), (V5), τ < 1, the four disjointness pairs of Step 1 checked directly on the arcs (not only via the
  sufficient conditions), J₁ and J₂ (enlarged by 1) disjoint from all four arcs, Λ₁, Λ₂ ≥ 0, and the constant 311
  (exact: (0.9b − bound)³ ≤ 311³b²); A1: (W0)–(W3) directly, (W1′)–(W3′), the six arcs pairwise disjoint, the link
  4E − … ≥ 0.8b − 36b/m − 54s − 9m + 6, and the constant 281. **All hold for every odd k from 21 (A2) resp. 25 (A1) to
  4001.** The only failures are (W2′) at k = 21 and (W3′) at k = 21, 23, exactly as Part 2 reports — but (W0)–(W3) and
  the six disjointness relations themselves hold at 21 and 23, so Lemma 8(a) applies there too (and the exact counts
  confirm it). I also re-did the analytic k ≥ 31 inequalities of Lemma 9.1 and the constant computation (51.74/x + 8.62x²
  at x = 1/6, τ < 0.14) by hand: correct.
- **Hypotheses needed.** Outside the window conditions the bound exceeds the truth: k = 25, j = 9 (m = 2560, not
  canonical), ℓ₀ = −1, phases (53, 67)U: exact exterior count **21,307,267 < 26,213,089** = 4E − 54s − 2o − 3m − 3.
  There T0∩T2 = 1,396,354, T2∩S1 = 2,066,097, S1∩T0 = 1,292,001 in the exact data. Confirmed.
- **Small k.** At k = 21, 23, 25 the b^{2/3} forms are negative (vacuous) but true; the first (explicit) inequalities are
  non-vacuous and true at every k computed. Lemma 2 (lengths) holds in every run. Nothing false at 21 or 23.
- **Error terms.** b^{2/3} is the true order for this construction (Section 2: the loss is ≈ 31·b/m with m ≍ b^{1/3}).
  The explicit A2 bound is 69 % (k = 21), 80 %, 84 %, 93 %, 85 % (k = 29) of the exact D; the A1 bound is 93 %, 98 %,
  93 %, 98 %, 93 % of the exact exterior count at k = 21, 23, 25, 27, 29.

## 5. What a reader should trust

- **Verified by exact computation**: n ∈ I_b; exact D(n) and exterior counts above the theorems' explicit bounds at
  k = 21, 23, 25, 27, 29 (both theorems; A1 also at 21, 23); Lemma 5's digit formula at every used position at
  k = 19–27; every family inside its Lemma 7 arc with three lanes at k = 17–29; the claimed disjointness (and the
  allowed overlaps) at k = 21–29; side conditions and constants for every odd k ≤ 4001.
- **Re-derived**: the lane mechanism, arc positions and the 9/10 and 4/5 measures (Section 3); Lemma 9.1's inequalities
  and constants.
- **Only read** (checked line by line, not re-derived independently): Lemma 3's congruence algebra (Γ′ ≡ −2, the
  transitions into thirds 1 and 2), Lemma 4's margin/tail estimates, Lemma 6(iii) injectivity, Lemma 8.1 and the
  counting in Steps 2–4 of Lemma 8(b). Their consequences were confirmed numerically at k ≤ 29 only.
- **Not checked**: k ≥ 31 by exact digits (memory); even k (not claimed).

## 6. Minor findings (presentation, no effect on the statements)

1. **Name clash**: Part 2 uses κ₀, κ₂ for Part 1's integers (3h − v₀)/p, (v₂ + m + 3z)/p in (I3) and, in "Error terms",
   for the real quantities (m − 1)(V + 2/3) − V/3 + C(m − 1, 2) and (m − 1)(m/2 − 1/3) − V/3; Lemma 7, (Q0), (V2), (V3),
   (W2′), (W3′) use the latter. Rename one pair.
2. Theorem A1's range k ≥ 25 is conservative: its first inequality holds at k = 21, 23 as well (Section 4).

## Rule log

- One run (k = 29, ℓ₀ = 1, first version of the script, ≈ 40 s) reached a peak RSS of **10.9 GB** on the M4, above the
  8 GB (half) cap; I killed the next run of that version by its recorded PID (12885) and rewrote the cube step in chunks
  (16 chunks: k = 29 peaks 6.1 and 7.7 GiB, under the 8 GiB half). A second version with 4 chunks reached **9.0 GB** (k = 29, ℓ₀ = 1) at 17:43:58 UTC;
  I killed it within about 5 s by its recorded PIDs (13703, batch 13652) and went back to 16 chunks. Two breaches,
  both short, reported here.
- One bounded 24-second sampling loop (6 × `ps`, 4 s apart) was run over ssh to watch memory; no other waiting.
- Nothing on ivory beyond file reads/writes and three trivial python string edits of my own files; nothing under /tmp.

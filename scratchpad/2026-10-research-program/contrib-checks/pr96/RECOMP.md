# PR 96 (`contrib/lumen/nonunit-box/`, C12.66): third recomputation of the §5 ledger

Written 2026-12-20 02:35 UTC (`date -u` at 02:33). Program and outputs: `contrib-checks/pr96/R/`
(`iv.py`, `ledger.py`, `thresh.py`; `ledger_all.out`, `mesh.out`, `thresh.out`, `atthresh.out`).
Runs on the M4 in `~/claude/recomp-pr96/`, one process at a time, `nice -n 19`, about 25 s for all seven rows.

## Verdict: THE LEDGER HOLDS

All seven margins μ are positive in rigorous arithmetic. No case failed and none was left undecided.
The direction caps are at or below the contributor's in every row: max r is 222, 256, 336, 210, 198, 142, 276
against their 222, 260, 340, 210, 198, 142, 276. Every allowed pair has l ≤ 7 and |n| ≤ 8.

## Method

I wrote the program from `PROOF.md` §§1–5, using SL §§1–2 and (13), `divisor-ranks` §1 (rank lemma
4G₁G₂G₃ ≤ Z·B³) and XII15 Lemma C (cost √r/T for r ≥ T, otherwise 1/√r + r^{3/2}/(4T²)). It does not use
the contributed scripts. The arithmetic is fixed-point integer intervals at 2⁻¹⁶⁰ with outward rounding:

- π comes from alternating Machin series, ln 2 and log₂ from atanh series with a geometric remainder;
- |sin πt| is computed from the exact rational t, reflected to [0,1/2], using alternating Taylor bounds;
- roots are integer k-th roots, floored for the lower end and ceilinged for the upper end.

No decision rests on floating point. Each quantity is the ledger's own definition, with the truncations
and envelopes that §5 states. Those are:

- x_j through 4096, plus the tails 2/(π²h·4096) for u and u′ and 4/(π²h·64) for H;
- y_i ≤ Y/i²;
- K = 2Y(Σ_{i≤64} i^{−3/2} + 1/4);
- axis: |j|, |i| ≤ 4096 plus 4(y₀/(π²h)+wY)/(64√Z₀);
- block maxima through 4096 with B = 32 or 64, the better of the two on each side;
- envelopes beyond 4096: C(1/4096² + 1/(4096B)) and C(1/4096^{3/2} + 2/(64B)), doubled for both signs;
- v′ = 2Y/64.

The slopes are C_P = [E_P − B_P]₊/U_P. H_q is computed by residue classes for all 1,073 prime powers
q ≤ 8192 with p ≠ 5, over both signs of n. θ is minimised over {max C_P} ∪ {H_q > max C_P}.

The stated interval is an enclosure of μ as the ledger defines it. Its width is far below 10⁻¹², so the
intervals below are only rounded outward at the 12th decimal.

## Cases

- **Seven margin inequalities**, one per row (g,d) = (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27).
  The contributor has the same seven.
- **Directions per row:**
  - all 2,519 coprime (L,|n|) with L, |n| ≤ 64;
  - two exclusion inequalities for L > 64 and |n| > 64, using RHS(4) ≤ 2wYζ(2)/L² and ≤ 2Yζ(4)/(π²hN²);
    both hold in every row.
- **Each direction:**
  - r runs downward from the largest r with d·r²(L²+N²) < M (exceptionality);
  - the RHS of (4) uses the exact gcd(k,r), k ≤ 64, plus the k > 64 tail 4Y/(3πL²N·512√r);
  - the cap is the first r where RHS_upper ≥ μ_lower.
- Deciding instead with RHS_lower against μ_upper gives the same cap for all 71 pairs. No cap is
  sensitive to rounding.

## The seven rows (millionths unless shown as decimals)

| g,d | loss | base | axis | tail | joint | μ (enclosure) | contributor μ |
|---|---:|---:|---:|---:|---:|---|---:|
| 3,3 | 63.98 | 4001.83 | 41.83 | 1210.12 | 8895.00 | [.004787243809, .004787243810] | 4778 |
| 4,4 | 93.51 | 3407.95 | 52.71 | 1103.29 | 9784.46 | [.004558070793, .004558070794] | 4549 |
| 4,8 | 93.51 | 2409.79 | 147.02 | 1354.92 | 12097.69 | [.002897069646, .002897069647] | 2886 |
| 7,7 | 194.98 | 2393.49 | 108.09 | 829.66 | 10472.13 | [.005001634835, .005001634836] | 4992 |
| 8,8 | 236.58 | 2319.90 | 135.72 | 822.13 | 10475.50 | [.005010158414, .005010158415] | 5001 |
| 9,9 | 284.30 | 2121.33 | 168.42 | 745.97 | 9748.21 | [.005931773692, .005931773693] | 5924 |
| 9,27 | 284.30 | 1224.75 | 972.42 | 1032.39 | 13466.22 | **[.002019913777, .002019913778]** | 2009 |

- The main term is wa²/g = .018999995250 in every row.
- The tightest rows are (9,27) at .0020199, then (4,8) at .0028971, (4,4) at .0045581, (3,3) at .0047872
  and (7,7) at .0050016.
- Mine is 8–11 ppm above the contributor's in every row, almost all of it in `joint`, where they have
  13477 against my 13466. Their roundings are conservative. A run with their 1/10000 mesh rounding of the
  sine arguments (`mesh.out`) moves each μ by less than 1 ppm only, so most of the gap is their other
  widenings (s rounded down, slope and log₂ rounding). That gap is in the safe direction.

**First failure in m.** I replaced M by a smaller value throughout §§1–5 (`thresh.out`, bisection to
1,000). Row (9,27) has μ > 0 at M = 10,887,694 and not at 10,886,778. At M = 10,887,694 every other row is
still positive (`atthresh.out`; (4,8) is at .000946). Row (4,8) alone would fail below 9,180,236. So the
ledger first fails just below m ≈ 1.0888·10⁷, and holds with room at 1.6·10⁷. This bounds the ledger
only; the window and arc conditions of §1 were not re-examined at smaller M.

## Direction caps, mine (allowed (l,|n|): cap r)

- (3,3): (1,1) 222, (1,2) 96, (1,3) 38, (1,4) 3, (1,5) 3, (1,6) 6, (1,7) 4, (2,1) 24, (2,3) 3, (3,1) 4,
  (3,2) 2, (4,1) 1
- (4,4): (1,1) 256, (1,2) 90, (1,3) 6, (1,4) 10, (1,5) 10, (1,6) 1, (2,1) 32, (3,1) 6, (3,2) 2, (4,1) 2,
  (5,1) 1
- (4,8): (1,1) 336, (1,2) 138, (1,3) 12, (1,4) 20, (1,5) 19, (1,6) 4, (1,7) 1, (1,8) 2, (2,1) 60, (2,5) 1,
  (3,1) 14, (3,2) 4, (4,1) 5, (5,1) 2, (6,1) 1
- (7,7): (1,1) 210, (1,2) 5, (1,3) 18, (1,4) 1, (2,1) 27, (2,3) 1, (3,1) 6, (4,1) 2
- (8,8): (1,1) 198, (1,2) 30, (1,3) 5, (1,4) 2, (2,1) 24, (3,1) 6, (4,1) 2
- (9,9): (1,1) 142, (1,2) 32, (2,1) 16, (3,1) 3, (4,1) 1
- (9,27): (1,1) 276, (1,2) 100, (1,3) 2, (1,4) 3, (1,7) 1, (1,8) 1, (2,1) 64, (3,1) 20, (3,2) 4, (4,1) 8,
  (5,1) 3, (6,1) 1, (7,1) 1

There are 71 pairs in all. The largest l is 7 and the largest |n| is 8, both at (9,27) and (4,8). The cap on r
per row is 222, 256, 336, 210, 198, 142, 276. The contributor's is 222, 260, 340, 210, 198, 142, 276, so
their stated bound r ≤ 340 holds with room 4.

## What I did not recompute

- The analytic inputs are taken as cited: SL (6), (7) and (13), XII15 Lemmas A–D and G, the rank lemma,
  `Charge.lean`, and the validity of formulas (1)–(4) themselves. I only rederived them enough to
  implement them.
- The contributor's full cap dictionaries: I did not run `cap.py`, so I compared only the per-row maxima
  and the largest l and |n|.
- The conditions of §1 at M below 16,000,000 (see the first-failure note).

## Against the first recomputation

I read `CHECK-A.md` only after the numbers above were final.

- **Margins.** A's lower ends of μ agree with my enclosures to 0.1 ppm in all seven rows: 4787.3, 4558.1,
  2897.1, 5001.6, 5010.2, 5931.8 and 2019.9 against my 4787.24, 4558.07, 2897.07, 5001.63, 5010.16,
  5931.77 and 2019.91. Their columns loss, base, axis, tail and joint agree with mine to the printed
  0.1 ppm.
- **Upper ends.** A's upper ends (for example 2108.9 at (9,27)) are a different quantity: μ with the
  truncation tails dropped. They are not an enclosure of the ledger as stated, which is why A's interval
  is wide and mine is a point.
- **First failure.** A gives (9,27) at 10.69–10.89·10⁶ and (4,8) at 8.98–9.18·10⁶. My lower-end
  thresholds are 10,887,694 and 9,180,236, the top of each of A's ranges.
- **Caps.** The pair sets are identical in all seven rows. Caps are identical except:
  - (4,4) (1,1): A 252, mine 256;
  - (4,8) (1,6): A 3, mine 4;
  - (7,7) (1,2): A 4, mine 5;
  - (9,9) (1,1): A 140, mine 142;
  - (9,27) (1,1): A 272, mine 276.

  Mine are never lower than A's. Mine are the caps of (4) with the contributor's own k > 64 tail
  4Y/(3πL²N·512√r); A says it treats that tail more sharply. Except for (7,7) (1,2), my values are what A
  reports when it uses the contributor's μ. The difference does not affect any stated bound: all of these
  are at or below the contributor's maxima.

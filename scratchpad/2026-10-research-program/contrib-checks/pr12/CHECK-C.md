# PR 12, referee C (third reading): `contrib/lumen/c12-density`

Referee C. Worked 2026-12-15 03:02 to 03:12 UTC (`date -u`). Alone, no subagents. No contributed script run;
no Lean compiled. `C/FIRST.md` was written before the proof was read. The reports of A and B were read only after
the sections up to "Against the two earlier reports" were complete. Files are in `contrib-checks/pr12/C/`:
`ledger.py` / `ledger.out` (exact ledger), `smalltests.py` with `small1.out`, `model.out`, `linear.out`, `weyl.out`.
Everything ran on ivory at nice 19 / ionice 3 / 1.5 GB / timeout 300, the longest run taking 2.4 s. Nothing ran on
eventeo.

## Verdict

**PROVED AS STATED.** I found no gap. There are two slips (below), neither of which touches a constant.

## Recordable statement

Let m = b − 1 ≥ 10^8,000,000, with no condition on the factorisation of m. Let L = ⌈b/5⌉, and take n = [a]^u[c]^v
with 1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c, c = 0, c = m and a = m all allowed) and u, v ≥ 1 with u + v = L. Then n² and n³
together use at most (1 − 10^−700,000)·b distinct digits. Hence no nice number in these bases has a root with at
most two runs. The total digit count of a root of length l lies in [5l−3, 5l], so l = L. For b ≡ 1 (mod 5), no l
works at all. One run is the case a = c.

## The ledger and the binding inequality (my own exact script, `C/ledger.py`)

These are the constraints on log10 m, largest first.

| log10 m needed | inequality | where |
|---|---|---|
| 7,692,000 | m ≥ H^300, H = T^2564 | hypothesis declared in §4. It is never used except through the rows below |
| **7,445,856** | **A ≤ m^(1/12) with A = H^24.2, i.e. H^290.4 ≤ m** | §3 applied at the §4 modes S. This is the binding inequality actually used: the discards ½m^(−1/12) must be ≤ 1/(2A) ≤ |Ĉ(h)|/2 |
| 5,769,000.6 | 4H^225 < b | §4 additivity of lifts |
| 2,015,306.5 | 300·K·G·A³ < m, K = H^5 | §3 (3) at the S-modes |
| 1,912,746.4 | 256·G²·A³ < m | §3, e₀ ≠ 0 |
| ≤ 775,612 | all others (2m^(−4/5) ≤ 1/(4A), G ≤ m^(1/12), |D|T^51 < m, G = T^799, 200L₀ < m^(1/60), …) | |

- **Margins at the threshold 10^8,000,000.** Against the declared H^300 the margin is a factor 10^308,000. Against
  the binding inequality actually used it is 10^554,144, about m^0.069.
- **Two possible improvements (not claimed).** Each of these would close the argument earlier still.
  - If the intermediate ½m^(−1/12) is dropped and 100L₀m^(−1/10) ≤ 1/(2A) is used directly, the argument closes
    from about 10^6,205,000.
  - The binding δ-inequality is ‖f − f²‖₂² ≤ 3H³δ ≤ H^(−22), that is δ ≤ H^(−25)/3 = 10^(−641,000.48). The δ
    actually used, 10^(−700,000), has a margin of 10^58,999.
- **Constants recomputed.** All of the following match the text: 2·6·403² = 1,948,908 < C*; 1 + 2/(r*−1) = 403
  exactly; 2/r* = 1 + 1/p*; both rows of the forcing table (−9.90 ≥ −12.70 and −263.93 ≥ −269.70 in log10); the
  5.1 values q, 2|τ| ≤ 2.6·10^44 ≤ H^5; and the 5.2 heights B′, C ≤ T^1148, D ≤ T^2562, Z ≤ T^2296, each entry
  ≤ T^2562, E_X ≤ T^2563, block count 5 + 9T^2562 with norm ≤ H.

## Uniformity in m and in the factorisation (attack point 2)

- **§2 linear lemma.** The envelope K(j) = 6/(1+|j|_m) bounds |ŵ_h(j)| for every h, because the variation bound
  π + 4 uses only |h/b| ≤ ½. V carries the gcd g only through g^(1−r*) ≤ 1, after the g-fold replication
  (s/g is a unit mod M). Young's inequality on Z/m has constant 1. The b → m fold costs 2^(1/p*) ≤ 2. So C* is
  absolute.
  - Tested exactly (in floating point) for m ∈ {12, 30, 60, 64, 210, 420}, with steps s of large gcd (m/2, m/3,
    m/5, m/6, m/30, m) and β ∈ {0, ½, (m−1)/m, 1/(3m)}. The domination |Â(h)| ≤ (K∗V)(h mod m) never failed: the
    largest value of |Â| − K∗V was −0.15. The largest ℓ^1.01 norm was 4.50, growing slowly with m, against
    C* = 2·10^6.
- **Spacing (§3).** Spacing needs only n* = m/g ≥ m^(11/12), that is G ≤ m^(1/12). The denominator identity
  d_j = den((h+j)/n*), the divisibility r | g·d_j, and rh ≡ −p (mod b) were tested on 1,800 random cases with
  m ∈ {30, 60, 210, 420, 2310, 30030}: 0 failures.
- **Block, truncation and edit counts.** Truncations over any disjoint family of blocks cost at most the global
  excess, because every dropped position repeats a label kept in its own block. This bound does not depend on the
  number of blocks. The number of linear blocks is at most 5 + 9|D|, a constant. The edits in (7) are bounded by
  3 × 3δb. L₀ = 10 + log₂ b is the only quantity that depends on m, and 200L₀ < m^(1/60) absorbs it from
  m ≈ 10^12,000 on.

## Passage to "no nice two-run root" (attack point 3)

- **Length.** For 2 ≤ b < 5000, the l with b ∈ [5l−3, 5l] is always ⌈b/5⌉ or does not exist (b ≡ 1 mod 5). The
  actual square and cube lengths were checked at the extremes of n.
- **Degenerate words.** These are all handled by the general argument.
  - **c = 0 or c = m in case 5.2.** The low square end has X ≡ 0, so its period is 1. Truncation would then cost
    v − 3 > 3δb, which is a contradiction. This is what the text's "excluding digits 0 and m" means.
  - **The longer digit equal to 0 or m in case 5.1.** The same argument excludes it.
  - **a = c.** The two remainders U and V are congruent and both smaller than m, so U = V, and 27U − 8V = 19U ≠ 0.
  - **u or v = 1.** The short intervals are dropped as margins or group interiors.

## Small exact tests (attack point 4)

- **Model (1).** I compared the model against the true digits of n^p:
  - every word in bases 2–8 and 13 with L ≤ 6 (any split);
  - 400 random words in each of b = 31, 61, 211 and 421, and 40 in b = 2311 (m = 2·3·5·7·11). These include
    a ∈ {1, m}, c ∈ {0, m, a}, u ∈ {1, L−1} and L = ⌈b/5⌉.

  Formula (1) equals the true digit at all 108,157 nonzero-phase positions. All 98,372 zero-phase positions have
  digit 0 or m. Margins never exceed 36 cube positions plus 15 square positions, against the text's 51. The
  square lift d = N + ⌊β + (N+β)/m⌋ holds at every position.
- **§5 algebra.** I checked X₁ = c²(3a−2c) and X₇ = a²(3c−2a), with their adjacent junctions and length w, for all
  splits L < 40. The 5.1 gaps x³, −2x³, x³ hold with no interior junction. gcd(x³, m) divides gcd(x², m)² for every
  m < 400. X₁ divides c⁶(27a³ − 8c³). C(x−2r, 2) − C(x, 2) = r(2r+1−2x). The four lift identities and B′ac² ≡ C held
  in 20,000 random cases. Failures: 0.
- **(4).** The bound |S| ≤ J^(−1/2) + 2J/m held in 53,545 (phase, J) cases with m up to 2310, for any linear term
  and any start. Failures: 0.
- **Binning identity and |c_j| bound.** Exact to 4·10^−14 for m ≤ 6 (M = m³). Σ|c_j| ≤ 20L₀ holds.

## Slips

1. **§5, mean of f.** The text says the mean is at most 19/20 "by the anchor", but an anchor of density 1/50 only
   gives 49/50. The bound is still true because l contains all the squares, whose mass is at least
   2L − 15 − 3δb ≥ 0.39b, so the mean is at most 0.61.
2. **§1.** The excess bound 2δb + 61 could be 2δb + 10. The bound 2^(1/p*) appears in the text as 2. Both are
   harmless.

## Lean

`Density.lean` was read in full. It contains `spacing`, `defect`, `defect_sum` and `edit`, which are elementary
inequalities. It has no analytic estimate and no statement of the theorem. The scan hits only the three
`#print axioms` lines. It was not compiled (that is A's part).

## Against the two earlier reports

- **Agreement.** I agree with both verdicts (PROVED AS STATED) and the recordable statement.
- **Found by A and B that I did not note.**
  - A, slip 1: "1 at zero" in §2 is a wording slip.
  - B, slip 3: the wording "replacing b^v by b^L" in 5.1.
  - B: the tighter heights |D| ≤ 9T^2560.
  - Neither A nor B found anything that I judge substantive and missed.
- **Found here that A and B did not.**
  - Both A and B say the binding condition is H^300 ≤ m (10^7,692,000). That is the hypothesis the text declares,
    not an inequality the argument uses. The largest inequality actually used is A^12 ≤ m with A = H^24.2
    (10^7,445,856), and it can be lowered to about 10^6,205,000. At the threshold the true margin is therefore
    10^554,144, not 10^308,000.
  - The δ margin is 10^59,000 (B states the condition but not its slack).
- **Coverage of degenerate cases.** A's slip 2 is the same as my slip 1, though A justifies it with the anchor
  density and I justify it with all the squares; both justifications hold. My degenerate-word tests reached
  b = 2311 (m with five small primes), beyond A's b ≤ 301 and B's b ≤ 40.

## Own breaches

None. Nothing was written under /tmp, nothing was run on eventeo, and no process of mine is left running (checked
with `ps` at 03:11 UTC).

# PR 24, referee A: `contrib/lumen/c12-bridge` (two-run deficit for b − 1 ≥ 10^72,000)

Referee A. I worked alone, without subagents, from 04:59 to 05:10 UTC on 2026-12-15 (times from `date -u`). I did
not open referee B's directory or report, and I ran no contributed script. My files are in `contrib-checks/pr24/A/`:
`FIRST.md` (written before reading the proof), `ledger.py`/`ledger.out` (exact ledger), `smalltests.py`/
`smalltests.out` and `weyl.py`/`weyl.out` (lemma tests). These ran on ivory at nice 19 / ionice 3 / 1.5 GB / timeout 300;
the longest took 2.8 s. Lean ran on eventeo in `~/research/contrib-check-pr24-a/`.

## Verdict

**PROVED AS STATED.** I followed every step and found no gap that needs an argument added. There are only slips,
and none of them changes a constant. The threshold is real: the binding inequality closes at log10 m ≈ 70,845.

## Statement that may be recorded

Let m = b − 1 ≥ 10^72,000, with no condition on the factorisation of m, and let L = ⌈b/5⌉. Take
n = [a]^u[c]^v with 1 ≤ a ≤ m, 0 ≤ c ≤ m (a = c, c = 0 and c = m allowed) and u, v ≥ 1 with u + v = L. Then n² and
n³ together have at most (1 − 10^−12,000)·b distinct digits. Hence there is no nice number in such a base whose root
has at most two runs. The total digit count of a root of length l lies in [5l − 3, 5l], so niceness forces l = L.
This length lemma is the same one checked in pr2/pr4/pr12, and I tested it again (§Tests, 8). For b ≡ 1 (mod 5)
no l works at all.

## Binding inequality and margin (`A/ledger.py`)

These are the least values of log10 m at which each m-dependent inequality of the text holds, largest first.

| log10 m needed | inequality |
|---|---|
| **70,844.60** | §4 additivity of lifts, 4·10^(3·22906+2126) < b. **This is the binding one.** With the exact heights 6.4·10^22905 and 1.6·10^22905 it would close at 70,842.0. |
| 70,000 | §2 spacing as written: g ≤ m^(3/100) with g = 10^2100. This is the only other row near the threshold. Only g ≤ m^(1/25) is actually needed. |
| 55,786 / 55,516 | §2 discards < 1/(2A) with A = 10^10402. The first figure is via L₀ ≤ m^(1/1000), the second uses L₀ itself. |
| 35,237 | (4): t\|E\| + 2\|pτ\| < m |
| 25,006 | 2\|p\|g < m (E ≠ 0) |
| 20,810 | 5L₀/m ≤ 1/(8A²) |
| ≤ 4,139 | L₀ ≤ m^(1/1000), \|D\|·10^218 < m, r_{h0}/b < 10^−17 |

- **Margin at 10^72,000.** The margin is a factor of about 10^1155 in m. The argument also holds just below the
  threshold, down to about 10^70,845.
- **Exact checks at m = 10^72,000.** I confirmed three of the inequalities there with exact integer arithmetic:
  4·10^70844 < b, (10^2100)^100 ≤ m³, and (64·L₀·2A)^16 < m³.
- **m-independent constants.** I recomputed all 33 exactly, and all hold. They are: both forcing rows, with powers
  cleared; C*^1.01 ≤ 10^7; the (10) budget 1.650·10⁻³ < 1/400; every height in (3), (7) and (8); X₁; C, D and the
  entries ≤ 10^2088; E_X ≤ 10^2100; the block count and the norm; f − f²; the cutoff errors; both rows of the §5
  table (each recomputed value is at most the declared one); and the final contradiction. In that contradiction the
  LHS is ≥ 10^−26 and the RHS is ≤ 10^−33.2 (short regime) and ≤ 10^−108.2 (long regime).
- **Margin in δ.** The δ-inequality has slack: 3δ·10^5793 ≤ 10^−6000 would allow δ up to about 10^−11,794.

## Step-by-step (attack points)

- **(5).** I re-derived it by Weyl differencing.
  - The i² coefficient of νφ is νX/(2m) (Δ²P = X), so for shift l the step is νXl/m. Its exact denominator is
    d_j = q/gcd(h+j, q), using gcd(X/g, q) = 1 and b ≡ 1 (mod m).
  - This gives b²|S_j|² ≤ N + 2N²/d_j + 2(N + d_j)(1 + ln d_j), which is ≤ 2N²/d_j + (5 + 4 ln m)·m. That is
    within 5L₀/m after dividing by b².
  - I tested the intermediate bound on 400 quadratics with m up to 1500 and N up to m. The worst ratio was 0.31.
- **(6) and (3).**
  - (6) follows from |c_jS_j| ≥ 1/(2A), with the 5L₀/m term absorbed.
  - r | g·d_j holds. So does |z||c_j| ≤ 4, which gives r ≤ 16g(Aρ)² and |p| ≤ 64g(Aρ)²|c_j|.
  - E ≠ 0 because q ∤ 2p.
  - The 2r-class invariance of (p/r)P holds, and each class has step −2pX/m. Hence |S_j| ≤ r/|E| (tested 10,238
    times on real cube intervals; worst ratio 0.69) and |E| ≤ 2Ar.
  - (4) follows from tE = 2pτ exactly in ℤ.
- **Spacing.** The step q | d_j·d_j′·(j − j′) gives |j − j′| ≥ q/(d_j·d_j′) > s. This is Lean `separation`, which I
  also tested 3000 times, together with the formula for d_j. At most one survivor has |j| < s/2. The rank-l bound
  ls/2 gives 8(1 + ln M)/s. The whole step is uniform in m and in the factorisation, because only g enters and
  g ≤ 10^2100.
- **§3, two regimes.**
  - Forcing is re-derived with an anchor density of 1/20 (CD used 1/50): ⟨F, I⟩ = 0, then Hölder (101/100, 101),
    then a loss of ≤ 3δ.
  - (7) holds with the sign chosen.
  - **Short regime.** Groups are separated because 3w < L in both orientations. The gaps have X = x³, −2x³, x³,
    which I tested exactly. Their gcds are ≤ 800.
  - **Long regime.** The square ends have ≥ m/(2·10^145) positions, which excludes 0 and m. The valuation inequality
    gcd(y³,m)² | gcd(y²,m)³ holds (tested).
  - X₁ = c²(3a−2c) on [v, v+w) and X₇ = a²(3c−2a) on [2L+v−w, 2L+v) hold, including u = v (tested exactly).
  - gcd(3a−2c, m) | 27U − 8V (Lean `linearFactor`). U and V cannot both force zero.
  - (9) holds with no division (Lean `compress`, and tested on random integers). The ends do not split because
    |D|·10^218 < m.
  - Equal digits a = c give U = V, so 27U − 8V = 19U ≠ 0.
- **§4.**
  - f = 1 − l, where l counts only the linear blocks, so the mean is ≥ 1/20 through the unsplit long cube end.
  - f ≤ 0 on the anchor gives (10) (re-computed). At h0, |Ĵ(h0)| ≥ 10^−11 ≥ 1/A with A = 10^12.
  - The lift cannot be tiny. If |z| < 10^−16, then j = 0 and 10^16 < r_{h0} ≤ 1.6·10^2125 with r | m. The anchor's
    step p·x²/r is not an integer because gcd(x², m) ≤ 20. Complete periods vanish, which I tested 3000 times. The
    leftover is ≤ r/b, so |F̂(h0)| < 10^−15, which contradicts (10). This step is independent of the number of
    split blocks, as claimed.
- **§5.** I re-derived these:
  - W ≤ ‖f̂‖_α^α·η^(1−α).
  - ‖P − f‖² ≤ ‖f̂‖_α^α·η^(2−α).
  - ‖D‖² ≤ 40·10^t·W.
  - P − P² = (P − f)(1 − P − f) + (f − f²).
  - P − G(P) = (P − P²)(1 − 2P).
  - The identity z_{h0}·𝓛(G(P)) = 6·𝓛(D(P − P²)), by symmetrisation of pairs and triples. This is the same identity as
    CD §4 / `Chain.lean`, which I checked by hand rather than recompiled.
- **Inputs cited from CD §§1–2** (checked three times in pr12). These are the same steps with the same hypotheses:
  - the model (δb ≥ 61, 51 omitted places, phase zero);
  - truncation to a period;
  - linear splitting when m | dX;
  - the linear lemma ‖Â‖_{101/100} ≤ 2·10^6, which is uniform in m.

  I also tested the model exactly. Over 21,938 positions at 11 ≤ b ≤ 80, every model digit equals the true digit
  off phase zero, and at phase zero (4,886 positions) the true digit is 0 or m. The test included c = 0, c = m and
  c = a.

## Slips (none changes a constant)

1. §1: gcd(x³, m) ≤ 400 is true but crude. It is ≤ 89, since gcd(x³,m)² | gcd(x²,m)³ ≤ 20³.
2. §2: "using g ≤ m^(3/100)" makes the spacing row need 10^70,000. Only g ≤ m^(1/25) is needed (10^52,500).
3. §5 table: the short-regime entry ‖P − P²‖ is 10^−55.8 against the declared −54. The declared values are only
   upper bounds, so this is safe.
4. In §3, q is reused (it means m/g in §2 and the multiplier in (8)). This is notation only.
5. Bridge.lean's NOTES name a Mathlib pin of fc4f59e…, while our environment is at the v4.36.0 tag. The file
   compiles here unchanged.

## Lean (`Bridge.lean`)

- **What it states.** There are three integer lemmas, and none is an analytic or end-to-end statement of the
  theorem.
  - `compress` is the four congruences (9) from qa³ ≡ U, qc³ ≡ V and r(3ac² − 2c³) ≡ K.
  - `linearFactor` says that d | m and d | 3a − 2c imply d | 27U − 8V.
  - `separation` says that q | r(h+i) and q | s(h+j) imply q | rs(i − j).
- **Scan.** The only hits are the three `#print axioms` lines. There are no other forbidden tokens.
- **Compile (eventeo, flock, nice 10).** `lake env lean -o build/Bridge.olean src/Bridge.lean` exited with code 0.
  My own `src/AxA.lean` (`import Bridge` and `#print axioms` for the three) also exited with code 0. The axioms are
  `compress` and `linearFactor` [propext, Classical.choice, Quot.sound], and `separation` [propext, Quot.sound].

## Not checked

- I did not re-derive CD's linear lemma (§2 of c12-density). I relied on the three pr12 reports and checked that
  the statement and constants used here are the same.
- I did not recompile `Chain.lean`; I checked its identity by hand.
- The model test reached only b ≤ 80.
- (5) and (3) cannot be exercised at small m in the regime where the spacing argument applies (it needs
  m^(1/4) ≫ g·10^10402). For those I tested only the component inequalities.

## Rule breaches

None. Nothing was written under /tmp. Nothing of mine is left running on ivory or eventeo.

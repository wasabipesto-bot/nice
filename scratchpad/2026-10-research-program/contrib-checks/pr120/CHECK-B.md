# PR 120 (`contrib/lumen/explicit-intervals/`): check by referee B

Written 2026-12-20, finished 05:3x UTC (`date -u` read 05:31:27). The working files are in `pr120/B/`. I did
not read `pr120/A/`, `CHECK-A.md`, `pr116/` or `pr118/`. I read #118's `PROOF.md` as a cited source. I do not
vouch for it.

## Verdicts

| statement | verdict |
|---|---|
| S1: joint law (2) with explicit tests (1); δ = .001 from 2^192, .010 from 2^256, .040 from 2^2048 | PROVED, GIVEN the named inputs from #118. At the δ = .001 endpoint it is nearly vacuous; see (a) |
| S2: from b ≥ 2^256, either rounded half size, P(count = ⌊b/2⌋) ≥ .79/√b, nonempty setting | PROVED, GIVEN #118 (through S1 at δ = .010) |
| S3: any fixed 0 < δ < 1/20, eventually | PROVED, GIVEN #118 §§2–4 run at general c0 = 9/m (the substitutions are checked below) |
| S4: conditional law (3), up to ⌊b^.39⌋ prescribed interior digits | PROVED, GIVEN (2), hence GIVEN #118. I re-derived it, and the without-replacement effect lies inside its error |

I found no false statement and no failed lemma. No exact identity failed on exact data.

## What the record may say

- **S1.** Fix an integer m ≥ 45, c0 = 9/m, κ = 20 + 5c0, 0 < δ < γ < 1/κ, ω = 1 − κγ,
  U = ⌈max(2^(m+5)(m/45)², (A+k+6)/ω)⌉ and D = ⌈16U log₂b⌉. In every integer base b satisfying (1), (2) holds
  with R_y common to all interior specifications. This is conditional on #118 at `afa62a3`: its §2 (2)–(4), its
  §3 (initial block, lifting step, assembly, i.e. (5) there), its §4 (the coverage table via (7), (8) and C10.3
  §2 (2)) and its §5 (9) (prefix/suffix counting), each with 4.20, 6.30 and 4.195 replaced by X, Y0 and R0, the
  divisor exponents .19 and .095 replaced by .95c0 and .475c0, and .001 replaced by .005c0. Table: m = 45,
  γ = .047 and A + k + 6 ≤ .013·2^50 give δ = .001 from 2^192, .010 from 2^256 and .040 from 2^2048.
- **S2.** From b ≥ 2^256, an interval of ⌊b/2⌋ or ⌈b/2⌉ labels occurs exactly ⌊b/2⌋ times with probability
  ≥ .79/√b. This holds on every nonempty class of the length interval, or any union of such classes. It is
  conditional as in S1.
- **S3.** For every fixed δ < 1/20, (2) holds for all large b. Conditional as in S1.
- **S4.** Under (2): |Pr(E∩F)/(b^−j P_*) − 1| ≤ ε and |b^j Pr(F|E) − 1| ≤ 2ε/(1−ε), with
  ε = 2(d+k)²/min m_i + (1+η)b^−A. Here j ≤ k is the number of prescribed interior positions, and d + k must
  satisfy the bounds of §3. With fixed A, m, γ, δ and k = ⌊b^.39⌋, ε → 0.

## Attack points

**(a) Thresholds and "test size hypotheses".** The hypotheses are:
- interior tests: J·b/|V| ≤ b^δ;
- edge partitions: at most b^δ intervals at a position;
- for (4): min(p, 1−p) ≥ 2b^−δ;
- for (3): J_i·b/m_i ≤ b^δ.

I recomputed (1) exactly. Logarithms were bounded rigorously, and 2^x ≥ y was compared through integer powers
(`lemmas_out.txt` A).
- (1) holds at 192, 256 and 2048 for the three rows. It also holds on the next 3000 integers of each.
- The first B where (1) holds is 192, 225 and 1587. So 256 and 2048 are valid but not minimal ("one can take").
- The conditions used silently also hold at every row (exact check): M ≥ b^(Y0·U), w_i − 2D > b/3,
  d + k ≤ 69UB, 200(69UB)² ≤ b^(1−δ), and the #118 absorption .005c0·U·B ≥ 20B + 20. None of them pushes a
  threshold up.

**But the δ = .001 row is nearly vacuous at its endpoint.** At b = 2^192, b^δ = 2^.192 = 1.14:
- every edge partition must be a single interval, so the edge record carries no information;
- every interior test needs |V| ≥ 0.875·J·b;
- no two-part partition and no half interval is eligible.

The contributor concedes this ("some corollaries … have no eligible tests"). With δ = .001, two-part content
starts at B = 1000 (b^δ ≥ 2), and the local law at B = 2000 (b^δ ≥ 4).

The useful explicit statement is therefore S2, through δ = .010. At 2^256, b^.01 = 5.90 ≥ 4b/(b−1), and every
test it uses qualifies (interval, complement in two pieces, three edge intervals). With m = 45 and γ = .047,
the same route already works from B = 219 (A3).

**(b) δ < 1/20.** κ = max(3X + Y0, 2X + 2Y0, 5X) = 20 + 5c0. I verified this exactly, and it is the
(both covered / cube only / neither) slope of (5). Hence δ < γ < 1/κ < 1/20, and δ → 1/20 needs
m > 45/(1/δ − 20). The 1/20 is an artefact of #118's coverage exponents X → 4 and Y0 → 6. It is not shown to
be sharp.

Every substituted inequality of §2 is linear in c0. I checked them all in exact rationals at c0 = 0 and at
c0 = 1/5 (B): seed and lift divisor exponents, L² ≤ T^(8+2.05c0), initial r ≤ R, 27R/H < 1/2,
32Λ²T^(4+.475c0) ≤ R, the cube row, both square widths, the square denominator, and the slopes. All hold.
- The tightest margins at c0 = 1/5 are the lift divisor (.014) and the square width (.045c0).
- The square width margin is exactly 0 at c0 = 0, which is why m must stay finite.
- The divisor constant m^(2^m) is proved correctly. My direct value of log_T(m^(2^m)) is below the stated
  45²/(30720m) for m = 45…200.

**Mixed bases.** I read #118 §§2–4. They use only (1) of #118, c = b − 1, Λ = b³ and M < b^b; nothing there
uses b = 2^k. The one power-of-two step is in #118 §6 ("dyadic u"). Here §3 replaces it: u | b^⌈5UB⌉ when
every prime of u divides b, and D = ⌈16UB⌉ ≥ 5UB. This is correct, and it is the same repair pr112 asked for.

#118 §5's weighted two-digit envelope is NOT used. §3 here uses a one-digit envelope
g(a) = min(1, b^δ/max(1, s)) and only the counting argument of #118 (9). I checked the domination on 5,415
random interval-union tests (F), with no violation. I also checked G ≤ 2(2 + ln b)·b^δ ≤ b^γ.

**(c) The conditional claim.** In the iid model, conditioning on exact totals multiplies the uniform product
law by

  b^v/(b)_v · ∏_i (m_i)_{r_i}/m_i^{r_i},

where r_i counts edge digits and prescribed digits in part i. This is the without-replacement effect. It is
exactly the completion-mass identity of §4. I recomputed that identity in exact rationals:
- all 168 cases of the contributor's family, with no failure;
- a wider family of 2,802 cases, including infeasible totals, with no failure.

Its deviation from 1 is at most v²/(2·min m_i) ≤ η/4. Exhaustively (E), the largest ratio of deviation to η is
.12 with no violation. So the effect sits inside ε by construction. For j = b^.39 digits all in one half-size
part it is about j²/(2m) − j²/(2b) = O(b^(−.22)), for example 6·10^−18 at B = 256.

The claim is not "dividing one small probability by another" with absolute errors. (2) is multiplicative:
- the error is p_x·R_y, with R_y common to every completion and every exceptional location;
- summing over the completions J(y) therefore gives a relative error η + (1+η)b^−A for Pr(E∩F) and for
  Pr(E) separately;
- `condition` (Relative.lean, read, not compiled by me) divides two relative estimates correctly.

Pr(E) can be as small as about b^(−b^δ/2), and this does not matter.

The singletons enter as the k exceptional tests. Each costs a factor b in the envelope, and Uω ≥ A + k + 6
absorbs it. Everything in §3 survives U ~ b^.39/ω: U ≤ b^(2/5) is in (1), as are k ≤ U and b/U² ≥ 2^20.

As a trend only, a float scan (I) finds (1) satisfiable with k = ⌊b^.39⌋ from about B = 230 (m = 80,
δ = .001), with η ≈ 2^−16 there.

One point the text leaves implicit: Lean `aggregate` needs hJ for every y, so J(y) must be nonempty for every
edge record. That holds because r_i ≤ v ≤ min m_i/2.

**§5 constants (H).**
- |z − e^(−vt²/2)| ≤ v|t|³: largest ratio .165 on the grid.
- Both moduli ≤ e^(−2vt²/π²).
- π³/2 + 1/π² = 15.6 ≤ 17.
- The true sup|Bin − Gauss|·s² is ≤ .123 on a grid of n ≤ 1000. So 17 is very safe.
- The half-interval main term √b·φ ≥ .797(1 − 5/(2b)) holds for both sizes.
- The scaled error at B = 256 is 1.1·10^−18.
- The location and scale averaging is correct (|φ'| ≤ 1/s², σ − s ≤ d, s² ≥ σ²/2).

## Numerics on the M4 (exhaustive; trend only, the laws are asymptotic)

I enumerated every root with len(n²) + len(n³) = b for b = 12, 13, 17–20, 22–25, 27–30, 32 and 33, every class
separately. That is up to 3.3·10⁹ roots at b = 33. Interval endpoints and class counts agree with pr112's
enumeration at b = 12 and 17. The program is `B/enum.c` and the analysis `B/analyze.py`; output is in
`analyze_out.txt`.

**Half count, √b·P(count = ⌊b/2⌋)** (pooled; the sieve union and every class agree to within 0.002 from
b = 28 on):

| b | [0,⌊b/2⌋) | [0,⌈b/2⌉) (odd b) | interior interval, ⌈b/2⌉ | binomial (⌊⌋ / ⌈⌉) |
|---|---|---|---|---|
| 25 | .739 | .644 | .729 | .791 / .730 |
| 29 | .775 | .670 | .783 | .791 / .739 |
| 30 | .753 | — | — | .791 |
| 32 | .745 | — | — | .792 |
| 33 | .776 | .685 | .789 | .792 / .746 |

- At b ≤ 33 the ⌈b/2⌉-label interval starting at 0, in odd bases, is well below .79. The ratio to its
  binomial term rises: .76 (17), .90 (29), .92 (33).
- The interior interval of the same size is above its binomial term. The deficit is the leading-digit edge
  shift pr112 described, not a failure: S2 claims nothing below 2^256.

**Conditional laws given balanced counts** (two-part [0,⌊b/2⌋) / rest; three-part thirds). Positions are the
middle of n², the next digit of n², and the middle of n³.
- **Without conditioning,** interior digits are uniform and pairwise independent to sampling noise
  (χ²/df ≈ 1).
- **Pairs given E follow the without-replacement law, not the uniform product law.** Two-part partition,
  ratio of observed P(both in the same part) to the product law:

  | b | observed | without-replacement prediction |
  |---|---|---|
  | 28 | .9647 | .9630 |
  | 30 | .9690 | .9655 |
  | 33 | .9728 | .9688 |

  The noise is ±.0001. Three-part at b = 33: .944 against .9375. This holds for the adjacent pair in n² and
  for the cross-word pair alike. The deviation from the product law is about 1/m_i, 3 to 6 %, as the exact
  factor predicts.
- **Single digits given E** are exactly uniform in the iid model but deviate here by (1 to 2)/b (maxdev
  .027 to .067 at b = 30 to 33). This is the edge-bias term: leading digits fill the low part, which shifts
  the interior. It is the r_i of the edges in η, and it scales like d/m_i.

Both effects are O(v/min m_i) and shrink with b. Asymptotically they are inside η. At these bases η itself is
far larger than 1, since d ≫ b, so nothing here tests (3) directly.

## Gaps and slips (none affects a verdict)

1. **δ = .001 at 2^192 is nearly vacuous.** Say so in the record. The first nontrivial use is B = 1000.
2. **Table rows .010 and .040 are not minimal.** (1) holds from 225 and 1587. "One can take" is correct as
   written.
3. **"Those sections use only … b ≥ 2^125".** #118's §§2–4 are reused as an argument with new constants, not as
   a proved statement, because #118 proves only c0 = 1/5. The record should name it so. The substitutions are
   correct (B above).
4. **Lean `aggregate` needs J(y) nonempty for every y.** This is true by v ≤ min m_i/2 but is stated only in
   §4's prose.

## Not checked

- #118 itself (its §3 lifting, §4 spacing and (9) counting); per the assignment, I did not vouch for them.
- The Lean compile; that is A's task. I read `Relative.lean`: both statements match their use, and the scan
  shows only `#print axioms`.
- `check.py` and `reproduce.sh`: read, not run.
- The C10 Lemma 1.2 length bounds, cited unchanged.

## Rule breaches

None.
- All computation ran on the M4 in `~/claude/contrib-check-pr120-b/`, at `nice -n 19`, one process at a time.
- The enumeration was detached with nohup (PID 21157, recorded in `run.pid`) and polled; it finished.
- Python ran there only after it ended.
- ivory: file writes, tar and ssh only, nothing under `/tmp`.
- eventeo was not used.

At the end, `ps` shows nothing of mine on ivory or the M4.

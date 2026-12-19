# PR 98 (`contrib/lumen/phase-box/`, working copy ff7a761): referee A

Written 2026-12-19, finished 06:11 UTC. Working files: `contrib-checks/pr98/A/`. eventeo runs: `~/research/contrib-check-pr98-a/`.

## Verdict: PROVED, WITH THE GAPS FILLED BELOW

There is one slip, in §6. It changes no conclusion (see Slips). No gap is serious.

What I take as cited, as it was checked before:

- C12.66 (`nonunit-box`), its statement and the parts of its proof listed under "Use of C12.66";
- SL (6)–(7) and XII15 Lemmas A, B, C, [X5.7], as in C12.63 and C12.66;
- `unit-residuals` §1, as the model for §6.

## Recordable statement

Let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4). Let 1 ≤ x < m, X = x³, and g = gcd(m, x²) > 1.

If J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then there are integers Q, A, τ with

- Q·X = g·m·A + τ,
- gcd(A, Q) = 1,
- 1 ≤ Q ≤ 64,
- 1 ≤ |τ|/g ≤ 300 (and g | τ).

So branch (ii) of C12.66 is not needed. There is no upper bound on m. Nothing is said here about which (g, Q, |τ|/g) occur; that is PRs 100 and 102.

**Interface with 100.** Since g | X, put u = τ/g. Then the relation reads QX/g = mA + u with 1 ≤ |u| ≤ 300 and the same gcd(Q, A) = 1. This is exactly 100's hypothesis (1).

## Checks of the text, by item of the assignment

### (1) §§2–3, derived myself

**The aliases on the line (3).** I derived this myself.

- Take ξ = knR/m + j′/g and ζ = ξ + i/m at i = kL.
- Then ζ = ku/(rd) + j′/g = (vu + j′eD)/(dD), so gcd(P, D) = 1.
- X/d is a unit mod Z: for each p, either v_p(X/d) = 0 or v_p(Z) = 0.
- So the binomial coefficient ζX has denominator exactly D. The linear coefficient is Pβ/(eD) = Pγ/D.

**The single-alias cost (4).**

- [X5.7] gives D frequencies (t + η)/D with |c_t| = D^(−1/2); the parity shift is η = 1/2 for even D.
- The Fejér kernel is ≤ 1/(T² sin²(π·)).
- The exact identity Σ_{t mod D} 1/sin²(π(t + c)/D) = D²/sin²(πc) applies with c = η + Pγ. I tested it numerically (relative error 10⁻¹¹ on 2,000 random (D, c)).
- This gives (1/√D)·(D/(T sin πδ))².
- sin(πδ) ≥ 3λ on [λ, 1/2] when λ ≤ 1/6.
- m/(3T) ≤ M/(3T₀) = 6.66669 < 6.68 (exact).
- The first payment 1/√D in addition to S needs b₀ ≤ S, which holds.

**The small-P factor f₀.**

- Take a_P ∈ ℤ − η. Then σ·e·a_P ∈ ℤ, so ‖σPβ‖ ≤ σeδ.
- (2) at q = σ|P| ≤ 64 gives δ > 300/(σem).
- P = 0 needs D = 1, because P ≡ vu (mod D).

**Separation (5) and the use of `Pair.lean`.**

- The numerators in a block of length ≤ 32/g differ by eDj with 1 ≤ |j| ≤ 32.
- The twice-nearest labels U, V are integers for both parities.
- |PV − QU| < 4Bλ ≤ 1, so the determinant vanishes. Bézout then gives D | V − U.
- |2jβ − (V − U)/D| < 4λ/D ≤ 300/m. This contradicts (2) at 2|j| ≤ 64.

`separate` has exactly these hypotheses:

- t = 300/m and H = B;
- the 1/(2H) bound, which is λ ≤ 1/(4B);
- the Dt/2 bound, which is λ ≤ 75D/m;
- separation needed only at 2j (with hsep vacuous at j = 0);
- primitivity entered as a Bézout pair.

So it is what §3 needs, including both parities, P = 0 when D = 1, and either sign.

**§4.** I re-derived every bound:

- **C = .203.** C ≥ 1/(π²a) = .20264 (exact).
- **Periodization.** The sum of H(t)/g over any translate of ℤ/g equals 1 (Poisson; the tent's support is < 1/2).
- **O(t).** This is the first term plus an integral at spacing 1/g.
- **p.** I checked each value exactly:
  - i ≥ 3: 2C/i²;
  - i = 1: (2/(π²a))² = .164256 ≤ .165, using log-concavity of sinc on [0, 1);
  - i = 2: C² = .041209 ≤ .042;
  - outside [0, i]: C/(2i²) is smaller.
- **p₀.**
  - Odd i: C/(2(i − i/M)²).
  - Even i: |a(i + i/m) − i/2| ≤ i/M, so the term is about 10⁻¹⁴.
- **J-blocks.** When t > 0, ζ = 0 always lies inside the block, so the P = 0 alias is the block's one peak, and p ≥ p₀ in every case. Aliases outside the block satisfy ξ ≤ −t or ξ ≥ i + t, since i/m ≤ i/M.
- **Three blocks.** I checked:
  - the outer-block peaks: one argument is ≥ t and the other ≥ i + t, which gives 2C²/(t(i + t))²;
  - in the centre: f₀ for nonzero small P;
  - p′ for the possible peak, raised to p₀ when D = 1, since P = 0 has δ = 0 and so IS that peak;
  - the exterior beyond: O(t + 32/g).
- **Large P.** For |P| > 64/σ we get |ξ| ≥ h₁.
- **The line beyond k = 64.** x_j ≤ 1/(πj) and Σ_{k>64} k⁻³ ≤ 1/(2·64²) give Y/(πNL²64²).

The blocks are placed relative to i/2, not relative to the aliases. The exterior is charged by O, so no position of the alias lattice escapes. "One large alias per block" is enough as used. Charging f(B) on all the mass and adding one full peak per block overpays.

### (2) §1, the off-line budget

**rem.** rem = wa²/g − loss − base − axis − tail. These are NB §§1, 4 with identical parameters:

- w = .076g, h = .023999g, a = 1/2 − 1/M, T₀ = M/20 − 3;
- block sizes 32 and 64 only.

These are the quantities the referee of 96 recomputed in interval arithmetic.

**Paying the tail off the line.** All exceptional vectors lie on one line (NB §4). Off it, the clipped and the true α agree, so NB's tail bounds the true cost there. On the line, outside the box, `line` adds the full cost; the tail has already paid the clipped part, which is an overpayment.

**The off-line box sum.**

- gcd(Z, i + jR) | gcd(H₁, i + jR)·gcd(r, i + jR), prime by prime: min(a + b, c) ≤ min(a, c) + min(b, c).
- gcd(H₁, i + jR) | Lj − Ni, since H₁ = gcd(Z, L + NR).
- gcd(r, i + jR) = gcd(r, i + ju) with u = R mod r a unit. With n < 0, reflect R → −R.
- 1/Z ≤ 1/Z₀.

This is a pointwise bound. It does not use NB's joint bound (3), and "one common R mod r" only means taking the maximum over the units u mod r, which is valid.

**What remains used of C12.66's proof:**

- NB §1: the test, (1), loss, base, axis;
- NB §4: the line of exceptional vectors, the clipped tail, and (4) with the caps.

Both pr96 reports covered these in this form, at the same parameters. NB §§2–3 enter only through μ > 0, hence through the caps.

### (3) The finite calculation: all 2,666 triples, my own code

Method:

- rem is from the interval code of the PR 96 referee A (2⁻¹²⁸ fixed point, outward rounding; copied unchanged as `A/ivl.py`).
- x_j, Y and s are intervals.
- `off` comes from my C program `A/off.c`. It takes a maximum over all units u mod r of the 8,192 terms, at scale 2⁴⁸, with integer upper and lower bounds and 128-bit sums.
- `line` is my implementation of the §4 list from the text, in exact Fractions with π bracketed (`A/ledger98.py`).
- The margin interval is [rem_lo − off_hi − line_hi, rem_hi − off_lo − line_lo].

Results at M = 16,000,000 (`A/final16M.out`), in ppm:

| g,d | triples | rem ≥ | worst (L,N,r) | off ≤ | line ≤ | margin (interval) | author |
|---|---:|---:|---|---:|---:|---|---:|
| 3,3 | 406 | 13682.26 | (1,2,1) | 19.90 | 10640.20 | [3022.16, 3111.48] | 3021 |
| 4,4 | 420 | 14342.54 | (1,1,1) | 23.43 | 13341.47 | [977.65, 1054.97] | 976 |
| 4,8 | 623 | 14994.77 | (1,1,4) | 484.91 | 13658.20 | **[851.67, 957.52]** | 850 |
| 7,7 | 270 | 15473.78 | (1,1,210) | 2048.38 | 8903.62 | [4521.77, 4589.23] | 4521 |
| 8,8 | 267 | 15485.67 | (1,1,189) | 1926.90 | 9147.15 | [4411.61, 4477.31] | 4410 |
| 9,9 | 194 | 15679.99 | (3,1,2) | 510.97 | 8082.36 | [7086.66, 7148.90] | 7086 |
| 9,27 | 486 | 15486.14 | (1,1,2) | 1037.53 | 13344.24 | [1104.37, 1193.34] | 1103 |

- **Minimum margin:** 2,665 triples (the 2,666th, (3,3),(1,1,1), goes to §6). The minimum is at (4,8),(1,1,4) and lies in [0.00085167, 0.00095752]: positive beyond doubt. The same worst triple appears in every row, and the per-row values agree with the author's to within 2 ppm.
- **What it would take to lose it:** an error of more than 851 ppm. That is about 6 % of `line` (13,658 ppm) in that row, or a mathematical error in a cost. The arithmetic cannot do it.
- **Where the ledger first fails.** I replaced 16,000,000 by a smaller M throughout, keeping the same 2,666 triples:

  | M | lower end of the global minimum margin |
  |---|---|
  | 14.0·10⁶ | +587 ppm |
  | 13.5·10⁶ | +512 ppm |
  | 13.0·10⁶ | +368 ppm |
  | 12.5·10⁶ | **+30.8 ppm** (at (9,27),(1,1,90)) |
  | 12.4·10⁶ | **[−108.9, −12.0]**: fails even at the upper end |
  | 12.0·10⁶ | −234 ppm |
  | 10.0·10⁶ | −1243 ppm |

  So the ledger first fails between 12.4·10⁶ and 12.5·10⁶, at (9,27),(1,1,90). That is a margin of about 22 % in M below 16,000,000. The steep step between 12.4 and 12.5·10⁶ is the J-block bound at k = 1, D = 90 taking over the minimum there (f(B) ∝ M⁻²). It is continuous, not an artefact.
- **Completeness of the 2,666.**
  - The author's cap dictionary has the same (l, |n|) pairs as the caps the referee of 96 proved (`pr96/A/full16M.out`).
  - Every author cap is ≥ the proved one. The differences are (4,4)(1,1) 260/252, (4,8)(1,1) 340/336, (4,8)(1,6) 4/3, (7,7)(1,2) 5/4, (9,9)(1,1) 142/140, (9,27)(1,1) 276/272, (9,27)(2,1) 66/64.
  - Every r from 1 to the cap is included, and Σ caps = 2,666.
  - So the list is a superset of every (row, l, |n|, r) that C12.66 allows. Both signs of n are covered by the reflection; the off-line sum is symmetric in j.

### (4) §6 as a proof

**The lattice and its covolume.**

- G(s, v) = Σ Φ((s, v) − λ) over the lattice Λ = ⟨(1, 0), (−3R/m, 3)⟩, with Φ(σ, τ) = B_{w′}(σ)·B_{a′}(τ + D₀σ). The covolume is 3.
- The dual lattice is {(l, ξ): l ∈ ℤ, ξ ∈ lR/m + ℤ/3}.
- The shear τ′ = τ + D₀σ gives Φ̂(l, ξ) = B̂_{w′}(l − D₀ξ)·B̂_{a′}(ξ).
- So W = (1/3)·w′ sinc²(w′(l − D₀ξ))·a′ sinc²(a′ξ), as claimed.
- G(0, 0) = 1: only j = q = 0 contributes.

**The address argument.** I checked it against XII15 Lemmas A and B (M there is m/g):

- The address is 3Rj/m.
- t = A₀ − 3j, and z = {D₀y + c + t/m}, since D₀R ≡ 1 (mod Z) and D₀² = 1.
- [21/m, .3 − 21/m] is interior to both arcs of B(d).
- Removing the points near an integer takes out at most one interval, which leaves a piece of length ≥ .14.
- The tent conditions give Lemma A's (i) and (ii), and B(b) forbids the collision.

**The ξX denominator.** ξX has denominator Z/gcd(Z, l), because X/3 and R are units mod Z.

**The tail.** The bound Σ_{|l|≥B} W ≤ 6/B is true, but not by the stated reason (see Slips).

**The l = 0 terms.**

- Weight ≤ w′ by periodization.
- Their phase is linear in jβ, and (2) applies for |j| ≤ 64.
- Beyond 64: 1/(π²a′) = .20305 ≤ .204.

**Exact totals:**

- main term = w′a′/3 = .0116433;
- l = 0 terms ≤ .0014165;
- the rest ≤ S + 2√(18/M) = .0050081;
- **margin .0052187** (> .005, as claimed).

§6 alone holds down to M ≈ 3.84·10⁶.

**Why this diagonal escapes §5.** At r = L = N = 1 we have D = 1 at every multiple. So the P = 0 alias carries p₀ ≈ C/(2i²)/g at every odd i, with no factor. The new test absorbs the non-oscillating term into the main term. I did not evaluate the §5 ledger at this triple.

### (5) The statement

**τ and gcd(A, Q).** Failing (1) gives (2). The reduction is the one the referee of 96 checked:

- g | τ;
- τ ≠ 0, since Z > 64;
- gcd(A, Q) = 1 after reduction.

**Digits in both branches.** A digit in both branches of C12.66 satisfies (1); the proof only treats digits failing (1). This is consistent.

**The eleven classes** (Q ≤ 3, |τ|/g ≤ 8) are inside (1).

## Slips

1. **§6, "Since 3(1/w′+1/a′)/8 < 6".** This is false: 3(1/.07 + 1/.499)/8 = 6.1086. The correct reason is that, for |l| ≥ B, 1 − sinc(l/B) ≥ 1 − 1/π (indeed ≥ 1 − 0.12838 = 0.8716, since sinc ≤ 0.12838 on [1, ∞)), not 2/3. That gives Σ_{|l|≥B} W ≤ (1/w′ + 1/a′)/(4(1 − 1/π)B) = 5.974/B ≤ 6/B (or 4.67/B with the sharper multiplier). So min(1, 6/B) holds and nothing downstream changes. Even with the constant 6.1086, the margin would be .0051996 > .005.
2. **§4, the P = 0 term for even i.** The text notes that the script adds 10⁻⁹ without dividing by g. This overpays and is harmless; my code does the same.

## Lean (`Pair.lean`, sha256 97fb73e1…)

**Scan.** The only hits are the two `#print axioms` lines. There is no `sorry`, `axiom`, `native_decide`, `IO`, `elab` or `macro`.

**Compile.** On eventeo, against Mathlib fc4f59e (the contributor's pin; the package links are those of `contrib-check-pr96-a/lean`), with `-DwarningAsError=true`, in a systemd scope (MemoryMax 7500M):

- `Pair` exit 0;
- my `AxCheck` exit 0;
- axioms for `cancel` and `separate`: [propext, Classical.choice, Quot.sound];
- output in `A/lean-compile.out`.

**What it proves.**

- `cancel`: PV = QU, Q − P = eDj and AP + BD = 1 imply D | V − U.
- `separate`: the §3 contradiction, with the hypotheses as listed under (1).

**What it does not prove:** the Fourier analysis, the alias parametrisation (3), the cost (4), §4, §6, and the whole ledger.

## Not checked

- SL (6)–(7) and XII15 Lemma C are taken as cited.
- NB's tail, loss, base and axis formulas are taken as checked in pr96. I reused that referee's interval code for rem rather than writing a third implementation.
- I did not compute the §5 ledger at (3,3),(1,1,1).
- I did not run or copy any contributed program.
- No controls at real moduli (referee B's part).

## Rule breaches

None.

- Nothing was written under /tmp.
- On eventeo: one niced process at a time, and runs over a minute were detached with the PID recorded.
- Nothing of mine is left running on ivory or eventeo.

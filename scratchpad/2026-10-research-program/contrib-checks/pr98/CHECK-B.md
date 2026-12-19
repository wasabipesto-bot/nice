# PR 98 (`contrib/lumen/phase-box/`, issues 95, 97): referee B

Read at working copy `ff7a761`. Work 2026-12-19 05:47 – 06:35 UTC (times from `date -u`). Working files:
`contrib-checks/pr98/B/` (`FIRST.md` written before reading the proof). Own programs: `B/attack.c` (exact J, K from
the [C12] definitions; branch classification; the true alias sizes on every candidate line against the §4
allowance; block counts), `B/spot.py`, `B/sweep.py` (float re-derivation of `off` and `line`), `B/sec6.py` (§6
constants). Computation on the M4 in `~/claude/contrib-check-pr98-b/`, one process at a time, `nice -n 19`
(two detached runs, PIDs 97797 and 98849, both finished); on ivory only sub-minute niced Python. No contributed
program was run or copied.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW**, conditional on referee A's exact certification of the finite
calculation of §5 (2,665 triples, margin .00085) and of its completeness against the caps of C12.66. I re-derived
§§1–4 and §6 from XII15 Lemmas A–C, SL (6)–(7) and NB, and found no failing step. There is one arithmetic slip
in §6, which I repaired, and one typo. My own float reading of `off` and `line` reproduces the seven binding
lines of the §5 table to within 2 millionths. **No counterexample:** 1,278,323 digits of branch (ii) but not (i),
at eight real moduli ≥ 16,000,000, have exact ends, and none is long. The true alias sums on the exceptional lines
stay below the §4 allowance everywhere (largest ratio 0.995).

## Recordable statement

For m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and a digit 1 ≤ x < m with g = gcd(m, x²) > 1: if
J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ then Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300 (and
g | τ). There is no upper bound on m. This is subject to A's certification of §5. It uses C12.66, as stated and
through its proof (listed below).

## Re-derivation (attack items 1, 2, 4, 5)

- **(3) and the cost of one alias (§2).** On the line (kL, kn): L + nR = (Z/r)u with gcd(u, r) = 1, so
  ζ = ξ + i/m = k(L + nR)/m + j′/g = (vu + j′eD)/(dD), and gcd(P, D) = 1 because gcd(v, D) = 1. The binomial
  coefficient is P(X/d)/D, with denominator exactly D because gcd(X/d, Z) = 1 and D | r | Z. The linear
  coefficient is Pβ/(eD) = Pγ/D. In (4), Lemma C gives frequencies (t + η + Pγ)/D. By orthogonality,
  Σ_t D_T = (D/T²)·Σ_{c mod D} |geometric sum|², and each geometric sum is at most 1/|sin πδ|. This gives
  D^{3/2}/(T² sin²πδ). Here sin πδ ≥ 3δ on [0, 1/6] and ≥ 1/2 ≥ 3λ beyond, and m/(3T) ≤ M/(3T₀) = 6.6667 < 6.68
  (T ≥ m/20 − 3, and m/T decreases). So (4) holds. For f₀: σ·e·a_P ∈ ℤ and ‖σPβ‖ ≤ σeδ, so (2) at |σP| ≤ 64
  gives δ > 300/(σem). Correct.
- **Separation (§3) and `Pair.lean`.** Take two aliases at the same k (same D, same η), with numerators P and
  P + eDj, |j| ≤ 32, both with δ < λ. Then |PV − Q′U| < 4Bλ ≤ 1, so PV = Q′U and D | V − U. This gives
  |2jβ − (V − U)/D| < 4λ/D ≤ 300/m, which contradicts (2) at |2j| ≤ 64. The parity shift is why 2j is needed:
  the labels lie in ℤ − η, and doubling makes them integers. **Statement audit of `separate`:** its hypotheses are
  exactly what §3 uses. hb is Bézout for gcd(P, D) = 1; hq is Q − P = eDj; hsep is ‖2jβ‖ > 300/m; h1, h2 follow
  from 2δ < 2λ ≤ 1/(2B); h3, h4 follow from 2λ ≤ 150D/m = Dt/2. The statement holds for real γ and D > 0. `cancel`
  is the divisibility. I did not compile it (A does). It imports `Mathlib.Basic.Real.Basic`, as `Charge.lean`
  did; A should check that the module resolves.
- **(6) and §4.** D/(mλ) = max(1/75, 4BD/m) ≤ max(1/75, 4BD/M). Within the block |ζ − i/2| ≤ J/g we have
  |P| ≤ eD(J + gi/2). Outside the block the aliases have ξ < −t or ξ > i + t. O(t) is the product of
  H(i − ξ) ≤ C/(i + t)² with the one-sided sum of H(ξ)/g (at most 1; first term + integral). C = 1/(π²a) =
  .20264 ≤ .203. Pointwise bounds: p = 2C/i² for i ≥ 3. The i = 1, 2 values come from log-concavity of sinc on
  (0, 1): (2/(π²a))² = .1643 and C² = .0412. p₀ is exact for odd i, since the P = 0 term is H(−i/m)H(i + i/m)/g;
  for even i the sine is O(i/M). For h₁, |P| > 64/σ forces |ξ| ≥ h₁. In the three-block option there is one peak
  in each outer block, bounded by C²/(t(i + t))². The tail beyond k = 64 is Y/(πNL²64²). **"At most one large
  alias per block" suffices for every position of the blocks.** The blocks are fixed (centred at i/2), not chosen
  from the data. Every alias in a block pays f(B) except one, which pays the pointwise peak. Everything outside
  pays full cost through O. Nothing depends on where the aliases fall.
- **§1 (off) and what is taken from NB.** Write Z = rH₁. Then gcd(Z, i + jR) | gcd(H₁, ·)·gcd(r, ·) prime by
  prime, and gcd(H₁, i + jR) | Lj − Ni by subtraction. So α ≤ √(|Lj − Ni|·gcd(r, i + ju)/Z₀), with u = R mod r,
  and the maximum is taken over units u. The sign reflection (j, R) → (−j, −R) is harmless. **Used from NB:** loss
  (§1, the Fejér bound under (2)), base S(w + u − wy₀), axis, the uniqueness of the exceptional line (§4,
  Z | rr′·det), the existence of the exceptional primitive vector with caps (`cap.py`, from NB (4) with μ > 0),
  and the clipped tail (§4). The tail is now used only for modes off the line, where clipping is the true cost,
  which is a narrower use than NB's. NB's joint prime-power bound (§§2–3) is **not** used: `off` replaces it, and
  it enters only through the caps. All of these are the forms covered by `contrib-checks/pr96/CHECK-B.md`
  items 3, 5, 6. Nothing is used in a changed form except `off`, which is new and checked above.
- **§6 (the diagonal g = d = 3, r = L = N = 1).** Since R ≡ D₀ = −n (mod Z) and D₀R ≡ 1:
  D₀·3Rj/m ≡ 3j/m (mod 1), so z = {D₀y + c + t/m}. The proof's z is Lemma A's z′. Conditions (i) and (ii) of
  Lemma A follow from z* ∈ [3/M, 1 − 3/M] and z* + t ∈ (.001, .999). The arc [21/m, .3 − 21/m] is interior to
  both arcs of Lemma B(d), and the subinterval of length .14 exists (one piece has length ≥ .15 − O(1/m)).
  **Lattice:** the summation vectors are (3Rj/m − q, −3j), with basis (1, 0), (−3R/m, 3) and covolume 3. The dual
  is {(l, ξ): ξ ∈ lR/m + ℤ/3}. After the shear u = v + D₀s the transform factors as
  w′sinc²(w′(l − D₀ξ))·a′sinc²(a′ξ), divided by 3. This matches the text. G(0, 0) = 1, because a′ + w′ < 3 leaves
  j = q = 0. For l ≠ 0 the denominator is Z/gcd(Z, l), since x is a unit mod Z when d = 3. The l = 0 terms carry
  the pure linear phase jβ. Numbers (`sec6.py`): main w′a′/3 = .0116433; l = 0 cost .0014165;
  S + 2√(18/M) = .0050081; margin .00522. **Why it escapes §5:** at D = 1 the P = 0 alias does not oscillate. My
  `line` for (3, 3), (1, 1, 1) is 14,830 millionths, more than rem = 13,681.
- **(5) statement.** Reducing to gcd(A, Q) = 1 keeps |τ|/g ≤ 300, because c = gcd(j, A′) divides τ′. We have
  g | X, and τ ≠ 0 since m/d > 64 (as in pr96 item 1). Digits that satisfy both branches of C12.66 are not
  excluded and do not need to be.

## Gaps and slips (in order of seriousness)

1. **§6, slip:** "3(1/w′ + 1/a′)/8 < 6" is false. With w′ = .07 and a′ = .499 it equals 42,675/6,986 = 6.109.
   *Repair:* for |x| ≥ 1, sinc x ≤ 0 on [1, 2] and ≤ 1/(2π) beyond, so 1 − sinc(l/B) ≥ .84 (not only > 2/3). That
   gives Σ_{|l|≥B} W ≤ (1/w′ + 1/a′)/(4·.84·B) < 4.85/B ≤ 6/B, and the text's .005009 stands. Without the repair,
   6.109 gives .005027 and a margin of .0052. The conclusion is unaffected either way.
2. **§6, typo:** "Integrating min(1, 6/u²)" should be min(1, 6/u). The value 2√6 is the integral of
   min(1, 6/u)/(2√u).
3. **§3, wording:** "one large term per block" is true in the sense δ < λ, which is all that §4 uses. Terms with
   a large Fejér factor do share blocks (see below). This happens only where λ = 1/(4B) binds and f(B) > 1, so
   the §4 minimum falls back to another option. No change to the argument is needed.
4. **§2, unwritten steps:** the inequalities sin πδ ≥ 3δ on [0, 1/6] and ≥ 1/2 on [1/6, 1/2]; that D ≤ 340 < T
   for the first payment; and that S ≥ b₀. All three are true; they are written out above.

## Numerical attack (item 6), own code, exact ends

**Control of the ends code.** All E lines at 16 bases b ≤ 29,160 are identical to `elines_1001_1e6.txt`
(31 lines, `B/ctrl_*.txt`). Positive control: x = m − 2 at m = 16,000,148 gives J = 2,000,016 and
K = 2,000,025 ≥ E.

For every digit with g > 1 in the seven rows I tested (i) as |qX mod± gm| ≤ 300g for q ≤ 64. I tested (ii) as
r = Z/gcd(Z, l·x²/g + n) ≤ 340 for some coprime l ≤ 7, 1 ≤ |n| ≤ 8 (the envelope, a superset of the certified
caps). For every digit in (ii) ∧ ¬(i) I computed exact J and K; for two moduli, every second digit. On every
envelope line with r ≤ 8, and on all lines of a sample of digits, I computed the true sum
Σ_k 2x_{kN} Σ_ξ H(ξ)H(i − ξ)/g·(1/√D)Σ_t D_T((t + η + Pγ)/D) with the real T. This is the Lemma-C size of each
alias, from exact θ = PX/(dm) mod 1. I compared it with my reading of the §4 allowance. I also counted, in each
block of length 32/g, the aliases with δ < λ and those with Fejér factor > 1/2. Outputs: `B/attack_out.txt` and
`B/diag_out.txt`.

| m | shape | rows | (ii)∧¬(i) | ends computed | longest end | worst true/§4 |
|---|---|---|---:|---:|---:|---:|
| 19,891,872 | 2⁵·3³·7·11·13·23 | (4,8) (7,7) (9,27) | 470,046 | all | .00071 m | .970 |
| 16,000,632 | 2³·3³·74077 | (4,8) (8,8) (9,27) | 7,080 | all | .00063 m | .968 |
| 20,593,188 | 2²·3²·7·11·17·19·23 | (4,4) (7,7) (9,9) | 318,986 | half | .00067 m | .993 |
| 16,000,029 | 3²·1777781 | (9,9) | 210 | all | .00053 m | .942 |
| 43,046,721 | 3¹⁶ | (9,27) | 95,970 | all | .00046 m | .685 |
| 161,414,428 | 2²·7⁹ | (4,4) | 4,952 | all | .00021 m | .993 |
| 35,243,208 | 2³·3³·7·11·13·163 | (4,8) (7,7) (8,8) (9,27) | 367,108 | half | .00052 m | .970 |
| 16,744,728 | 2³·3·7·11·13·17·41 | (3,3) (4,8) (7,7) (8,8) | 357,018 | all | .00076 m | .995 |

- **No long end.** 1,278,323 exact ends were computed, and the longest is .00076·m.
- **Largest true line:** .013230 on the r = 1 line (1, −1), at three moduli. The allowance there is .013799 at
  (4,8) and .013341 at (4,4). The ratio closest to 1 is .995, on r = 1 lines, where the non-oscillating P = 0
  term is paid exactly by p₀.
- **No block ever held two aliases with δ < λ** (maximum 1 at every modulus).
- **Aliases with Fejér factor > 1/2 do share blocks.** There were 14 such blocks, with up to 9 aliases in one
  (16,744,728). All have D ≥ 81 and f(B) ≥ 7.2, so §4 does not use the block bound there.
- **Negative control (branch (i), where (2) fails), m = 19,891,872:** the true line exceeds the allowance by up to
  14×, and up to 33 aliases with δ < λ share a block (x = m − 2 has true line .092). The comparison is sensitive,
  and the bound really depends on (2).
- **Float sweep (`sweep.py`):** over all rows and all coprime (L, N) with L ≤ 7, N ≤ 8 and every r ≤ 340, only five
  triples have rem − line < 2,500 millionths. After `off`, the minima are (4,8), (1,1,4): 851; (4,4), (1,1,1):
  977; (4,8), (1,1,1): 1,002; (9,27), (1,1,2): 1,103. These agree with the table. `off` was computed only for the
  tight triples, so this is not a certification.

## Not checked

- The exact directed arithmetic of §5, the completeness of the 2,666 triples against the proved caps, and
  `Pair.lean` compiled: these are referee A's part.
- My allowance is my reading of the §4 list. I did not read `line.py` line by line, and my O(t) may differ
  slightly from its "closer factor" refinement.
- Fejér sums were evaluated at the Lemma-C level. I did not evaluate exact quadratic sums.

## Rule breaches

None known. Nothing was written under `/tmp`; no compilation on ivory; no background loops on ivory (waits were
`sleep` on the M4). Nothing of mine is left running on the M4 (checked 06:30 UTC) or on ivory.

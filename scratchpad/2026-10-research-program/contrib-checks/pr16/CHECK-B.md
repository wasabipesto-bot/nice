# PR 16 (Lumen, `run-growth`): referee B

Written 2026-12-14, 23:21–23:33 UTC (times from `date -u`). Referee A's files were not read. No contributed
script was run. My scripts and outputs are in `B/` (`FIRST.md` written before the proof was read; `ledger.py`,
`digits.py`, `cyclic.py`, `ints.py` with `.out` files). All ran on ivory under `nice -n 19 ionice -c3`, 1.5 GB cap,
one at a time, each a few seconds.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** I re-derived every step of §§2–6. Each holds. The gaps are one-line
justifications that the text leaves out. None changes a constant.

## Recordable statement

Let b ≥ 2, and let n be nice in base b: the base-b digits of n² and n³ together use each of 0, …, b−1 exactly
once. If the base-b word of n has k ≥ 1 maximal constant runs, then b − 1 < 10^(10^(30(k+1)³)). There is no
hypothesis on the factorisation of b−1. For k = 1 (a repdigit) the bound is 10^(10^240). For k = 2 it is
10^(10^810), which agrees with the checked bound 10^(10⁹) of `pr4/` but is weaker.

**Independence.** `PROOF.md` cites only `c12-revisions/effective/PROOF.md` (the linear estimate, the bin
expansion and the shift bound, all checked in `pr4/` and `pr9/`) and `c12-effective/Chain.lean` (checked in
`pr4/`). Neither `c12-density` (PR 12) nor `bounded-runs` (PR 14) is used. `NOTES.md` mentions PR 14 only to say
that it is separate. Every cited step is re-stated here with new parameters (V = H^a, V⁴ shifts, a V¹¹ tail,
V⁸ classes), and I rechecked each one with those parameters.

## The points to attack

- **Anchor with a short prefix (and k = 1).** The prefix has length t ≤ K·m/H^10000. For i in
  [pL−t−l, pL−pt), the exponents e > i are exactly the sums of upper terms, so X = x^p. Since every potential
  exponent is a junction, this range is a single gap. A piece of length at least m/(4H) has its scale entry
  m/N ≤ 4H < H^10000, so the scale gap makes it long. For k = 1 the prefix is empty and the argument is the same.
  If x is 0 or m, the period bound already gives a contradiction; the text does not say this. Tested exactly in
  6,329 anchor positions with 0 failures.
- **(10).** The proof is correct. From q | d_j(h+j) and b ≡ 1 mod q we get q | d_j(−P + l + Rj). The size is at
  most 4H^2000·V^15 = 4H^4130, which is below q, so R(h + jb) = Pm. Then e₀ is a nonzero multiple of g ≥ H^10000.
  If P = 0, the same equation gives ν = 0, which is impossible, so the claim holds there too.
- **(14).** The identity is exact given AC = A. Because S is symmetric, 2S − S = 3S. The C-side error is needed
  only on 3S, and (10) controls B there, because every element of 3S has a lift with R ≤ H^1707 and
  |P| ≤ 3H^1850. The Lean statement `projection` is exactly this step.
- **Scale gap.** There are at most k + K² + 2 + 3(K³+2) ≤ 5K³ entries (true for K ≥ 2) and 5K³ + 1 disjoint open
  intervals, so one interval is free of entries. Values at the endpoints are classified correctly (≤ H versus
  ≥ H^10000).
- **Ledger.** I recomputed 47 comparisons exactly. They hold for every H ≥ 10^10, not just H ≥ 10^964. For the
  scale ledger, the entry count and log₁₀ H_{5K³+1} ≤ 10^z hold for K = 2..40, and symbolically for all K: they
  need 20K³ + 4 ≤ 3z/4 and 4(z+1) ≤ 10^{z/4}. For k = 1, 2, 3 this gives z = 240, 810, 1920, with slack 10^74,
  10^263 and 10^633. The smallest z that would suffice is 167, 548 and 1288, so the constant 30 has room.
  **Uniformity in k:** every H-inequality is free of K once the block counts are at most H and K³ ≤ H/20. The
  only K-dependence is the number of scales, which gives the cube in the exponent.

## Gaps (each true; the argument is supplied)

1. §2: the error from the lower terms is at most K^p·b^{−2p−2}. After multiplying by b it is at most
   b^{−p−1} < 1/(b·m^p) < m^{−p}. This uses K ≤ b and i ≥ e₀ + 2p + 1.
2. §3, A: the bin lemma needs q ≥ H^10000, but the text says only "q > H". Since q is a scale entry and q > H,
   the scale gap gives q ≥ H^10000.
3. §3: gcd(x³, m) divides gcd(x², m)², which can be checked prime by prime. Tested on 20,000 random pairs with
   0 failures.
4. (10) and (11): A and B each have at most K³ + 2 ≤ H blocks; the text uses this without saying so.

## Tests (all exact, 0 failures)

- **Digit model** (`digits.py`, 400 random words, b < 160, k ≤ 7). I checked the K-term change identity,
  |junctions| ≤ K^p, and formula (2) at 6,397 trimmed positions (218 of them zero-phase, each with digit 0 or m).
  I also checked the square lift formula and the linearity of the split cube classes (18 classes).
- **Projection** (`cyclic.py`). I computed exact Fourier coefficients in Q(ζ_b) for b ≤ 20, over 60 cases
  (14 with 1 < |3S| < b). AC = A held at the coefficient level, (14) held exactly, Q̂ vanished off 2S, and
  2S − S = 3S. The numeric `projection` bound held with minimum margin 0.056. The chain identity held exactly in
  57 cases.
- **Integers** (`ints.py`). I checked the d_j formula, the lift congruence and r | g·d_j on 287,807 triples, the
  forcing of (10) on 78 instances that met its size condition, and the binomial shift identity.

## Not checked

Referee A compiles. I did not compile anything, and I did not re-derive the pr4-checked linear estimate (the
same step as before, with the same hypotheses).

## Lean (read, not compiled)

`Growth.lean` contains three local lemmas:

- `isolate`: the divisibility step of (10).
- `projection`: the coefficient bound for P² − (1−θ)P.
- `gap`: pigeonhole over the scales.

They match the text. The scan for the listed keywords found only `axiom`, in three `#print axioms` lines, which
is harmless. The obstruction in `Chain.lean` with parameter H³ fits the final constants (I checked its four
hypotheses).

## Rule breaches

The first run of `ledger.py` was slow because of huge integers. The harness moved it to the background, where its
15-byte wrapper output went under `/tmp` on ivory. I stopped it with TaskStop and confirmed the process was gone,
then fixed the script. When I added my line to `PLAN-2026-12-13.md`, I saw referee A's one-line State entry. I did
not open their files.

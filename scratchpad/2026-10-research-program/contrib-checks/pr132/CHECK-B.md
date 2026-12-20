# PR 132 (`contrib/lumen/cube-pair/`, issue 131): referee B

Working copy `2a800da`. Working files: `contrib-checks/pr132/B/` (FIRST.md written before the proof was read;
ends.c, runs.py, elines_check.py, lemmas.py, tents.py and their outputs `*.out`, `elines_hits.txt`). Computation
on the M4 in `~/claude/contrib-check-pr132-b/`, one process at a time, `nice -n 19`. No Lean compiled (referee A).

## Verdict

**PROVED AS STATED** (as mathematics; the Lean compile is referee A's). Every step of the written proof is
either elementary and recomputed here, or a cited lemma checked earlier (Lemma C / `rho_le`: pr124 A and B;
`Denominator`: pr126; the C70 bridge `lowOK_inj` / `highOK_inj` and `cube_eq`: in the package). No statement was
refuted by exact tests. **The size hypothesis cannot be dropped** (explicit counterexample below), but it is far
from sharp. **132 does not change what the package needs**: at m ≥ 9·10¹² it covers none of the four shapes left by
`F12S.c12_55f_of_shapes`.

## The statements (ordinary mathematics)

- `no_long`: m ≥ 1.6·10⁷, t odd, t ≥ 7, 2t ∣ m, m ≥ 10⁶t², x³ = 2mA + 8ε (A ∈ ℤ, ε = ±1), 1 ≤ x < m ⟹ in base
  m + 1 neither J(x) nor K(x) is ≥ ⌈m/10⌉. No gcd, admissibility or parity hypothesis: it covers (4; 2; 16)
  (A odd) and also (4; 1; 8)-type relations (A even), and degenerate x (x = 2, x = m − 2, which always satisfy
  x³ ≡ ±8 mod 2m). The hypothesis m ≥ 1.6·10⁷ is implied by m ≥ 10⁶t² ≥ 4.9·10⁷ (redundant).
- `fours`: m ≥ 9·10¹², 1 ≤ x < m, `Rel m x 4 2 A τ` (2x³ = 4mA + τ), |τ| = 16, an odd t with 7 ≤ t ≤ 3000 and
  2t ∣ m (⟺ t ∣ m/2) ⟹ ¬Long. It is `no_long` with ε = τ/16; at t = 3000 the cutoff is exactly 10⁶t² = 9·10¹²
  (equality used and allowed). Same signs as the record's class (4; 2; 16); A odd and gcd(m, x²) = 4 are not used.
- `shape`: same hypotheses with m = 4RP, R odd ≤ 3000, R ≠ 5, (R = 3 ⟹ 3 ∣ P), Long ⟹ R = 1 (R ≥ 7: t = R;
  R = 3: t = 9, and 18 ∣ 12P ⟺ 3 ∣ P). P is not assumed prime.

## The proof, step by step (all checked)

1. Long ⟹ cube labels ⌊U(k)⌋ mod b distinct on [−E, −7] (low) or [2, E − 5] (high), E = ⌈m/10⌉,
   U(k) = (m+1)X·N(k)/m³, N(k) = m²k(k−1)/2 + mk + 1. Label identity tested exactly (lemmas.py (a)).
2. Displacement: U(k+g) − U(k) = εδ + b·(integer) with g = m/(2t), δ = 8bg/m² = 4(m+1)/(tm), exactly when
   t ∣ A + 2ε(2k + g − 1) (my derivation: the non-εδ part is b·[A + 4εk + 2ε(g−1)]/t + b·integer). Solvable
   for p in [lo, lo + t) since t odd; stable along k = p + tn.
3. Carry arc: labels at k, k + g differ ⟺ {U(k)} ∈ [1−δ, 1) (ε = 1) or [0, δ) (ε = −1); distance to
   c = 1/2 + 5ε/24 is ≤ 7/24 iff δ ≤ 7/12; δ ≤ 7/12 at t = 7 iff m ≥ 48 (t = 7 binds).
4. Re((2/3)e(v) − (1/2)e(2v)) = 1/6 + (1−y)(y+1/3), y = cos 2πv ≥ cos(7π/12) = −0.2588 > −1/3. Minimum on the
   arc is exactly 1/6, at v = 0 (y = −1/3 only at |v| = 0.3041 > 7/24).
5. Window: n = T + i − j ∈ [1, 2T−1], T = ⌊m/(100t)⌋, so k + g ≤ lo + t − 1 + m/50 + m/14 ≤ lo + E − 7
   (slack ≈ 3m/350).
6. Quadratic coefficient of j·U(p+tn) ≡ 8jεt²/m (mod 1), independent of x (X/m = 2A + 8ε/m); r = m/gcd(m, 8jt²)
   ≥ m/(16t²) ≥ 62,500 (equality at m = 10⁶t² with 16t² ∣ m, e.g. m = 4.9·10⁷, t = 7). T ≥ 10√m − 1 ≥ 9√m.
   Lemma C: |tent| ≤ 1/√r + √r/T ≤ 1/250 + 1/9 < 1/8; (2/3 + 1/2)/8 = 7/48 < 1/6. Contradiction.
   (The notes write 1/√r ≤ 1/100; true, weaker than needed.)

## Exact tests (own code)

- `ends.c` (exact J, K by first collision from the definitions `LowOK`, `HighOK`, cap L − 1): validated against
  `elines_1001_1e6.txt`: 400 random entries, 0 mismatches; completeness at 60 bases (30 with entries, 30 without),
  0 differences.
- Hypothesis satisfied, every x < m with x³ ≡ ±8 (mod 2m): m = 10⁶t², +2t, +4t for t = 7, 9, 11, 13 (12 moduli);
  m = 4tP, P the next three primes above the bound, t = 7, 9, 11, 13 (12 moduli); 56P (2); many-root moduli
  63,461,216 = 2⁵·7·13·19·31·37 (972 roots) and 170,552,018 = 2·7·13·19·31·37·43 (1,458 roots).
  **0 long ends.** Largest ends: ≈ 10⁴ at generic m; structured near-misses at m = 4RP, J ≈ m/(8R),
  K ≈ 3m/(16R) (e.g. R = 7: J = 875,005, K = 1,312,519 against E = 4,900,026), largest ratio to E ≈ 0.27.
- Below the size bound, m ≥ 1.6·10⁷: 28P (t = 7; 4 moduli), 16·1,983,163: 0 long ends.
  **4P and 8P with t = P (2t ∣ m, size fails): long ends at every modulus tried (9 of 9)**, e.g.
  m = 16,000,148 = 4·4,000,037, x = m − 2 (x³ = 2mA − 8), J = 2,000,016, K = 2,000,025 ≥ E = 1,600,015.
  So the size hypothesis (in some form) is needed. In 1,001 ≤ b ≤ 10⁶ (5 ∤ m): 74,116 long entries satisfy
  x³ ≡ ±8 (mod 2m), every one at an m with such a t, largest m/t² = 0.063 (m = 1016, t = 127): no failure
  anywhere near m ≥ 10⁶t².
- Lemmas (exact rationals): label identity 15,000 cases; displacement 450 congruent k, 0 failures, and 0
  non-congruent k where it holds; carry arc ⟺ 925 cases, 0 failures; arc minimum on a 4.8·10⁶-point grid
  0.1666666667 at v = 0.
- Tent averages at real roots (m = 4.9·10⁷, t = 7; m = 81,000,018, t = 9; both windows, j = 1, 2; 120 values):
  largest 0.00489, largest ratio to 1/√r + √r/T 0.62, all far below 1/8.

## What 132 proves of `c12_55f`, and what it leaves

`fours` proves the field `c12_55f` at every m ≥ 9·10¹² for which m/2 has an odd divisor 7 ≤ t ≤ 3000, without
using Adm, gcd(m, x²) = 4 or A odd. `F12S.c12_55f_of_shapes` already reduces the field to m = 4P, 8P, 2^i, 3·2^i.
At m ≥ 9·10¹² none of these has such a divisor (4P, 8P: odd divisors of m/2 are 1 and P > 3000; 2^i: 1;
3·2^i: 1, 3), and `no_long` with t ≤ √m/1000 cannot reach t = P at 4P/8P either. So 132 covers only shapes the
bypass (`c12_57_holds`) already covers; what remains of the field is unchanged: its restriction to
4P, 8P, 2^i, 3·2^i. `shape` re-derives that 4RP collapses to R = 1, i.e. to 4P, which stays open. The notes say
this themselves (no shape reduction, no R = 1 case).

## Lean files (read; not compiled by me)

Apply, ArcPair, Exhaust, Gap: statements as above. Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`:
no hit. Only `#print axioms` (six). Nothing of my checks depends on `reproduce.sh` (read, not run).

## Not checked

The cited C70 bridge, `cube_eq`, `Block.digit_mod` and Lemma C were not re-proved (tested numerically for the
label identity; Lemma C relied on from pr124). Compile and axioms: referee A.

## Rule breaches of my own

One ssh call (the first run of `elines_check.py`) exceeded the 120-second tool limit and was moved to the
background by the harness, which writes its output file under `/tmp` on ivory (empty output). I stopped that
run by its recorded PIDs (37078, 37071) on the M4 and re-ran it with a longer tool limit. Nothing of mine is
left running on the M4 or ivory.

Report finished 2026-12-20 17:52:14 UTC (date -u on ivory).

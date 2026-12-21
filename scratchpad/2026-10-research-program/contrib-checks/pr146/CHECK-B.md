# PR 146 (`joint-count`, issue 145): referee B

Contribution: `~/projects/niceness-conjectures/contrib/lumen/joint-count/` (working copy `d6fdf73`).
Working files: `contrib-checks/pr146/B/` (`FIRST.md` was written before reading the proof). Computation ran on
eventeo in `~/research/pr146-b/` under `nice -n 15`, one process at a time. No contributed script was run.

## Verdict

**PROVED AS STATED** for the counting theorem (NOTES §1, §3, §4). The one exception is a sentence of §1 that
overreaches (slip 1 below). The algorithm is exact unconditionally, because the short-step lemma affects only
the running time. The exponent follows from the stage recurrence as written. The saving is a pure asymptotic: no
saving is visible in base 10 at any size I could reach, and none can be, because H^δ beats even one factor of
log H only when H > 10^4175 (interval, δ = 1/1008) or H > 10^1161867 (general, δ = 1/176400).

## Recordable statement

For b ≥ 2, integers a, s ≥ 0, H ≥ 1 and a fixed list of tests (e, p, w), 1 ≤ e ≤ 3, there is an algorithm that
returns the exact sparse histogram of the blocks ⌊(a+sj)^e / b^p⌋ mod b^w, 0 ≤ j < H. It runs in
O(Σ b^w · H^(1−δ) · B^K) operations of a logarithmic-cost RAM, where:

- B is the bit length of a, s, H and b^(p+w);
- K and the O-constant depend only on the list;
- δ is the product of 1/2, 1/42 and 1/4200, one factor per test of degree 1, 2 and 3.

For one square digit and one cube digit this gives δ = 1/176400, or δ = 1/1008 when s = 1. This includes the
collision count #{j : dig_b((a+sj)², p) = dig_b((a+sj)³, q)}. Only the monomial-return lemma (§2) is in Lean. The
recursion, the exponent and the cost model are proved in writing.

## Slips (no gaps found)

1. NOTES §1 says: "for H of order b^L and O(L) positions these give genuine fixed power savings after paying all
   bit and base factors as b grows". The factor b gives b·H^(1−δ) = H^(1−δ+1/L). There is a saving only when
   L > 1/δ, that is L ≥ 176401 (or L ≥ 1009 on an interval), and the poly(B) factor must also be beaten. Corrected
   line: "for H = b^L with L > 1/δ, the cost is H^(1−δ+1/L)·poly(L log b)". For nice numbers, H ≈ b^(b/5), so this
   requires b > 5/δ.
2. The model of computation is stated only at the end of §3: a logarithmic-cost RAM with O(B)-bit addresses.
   The degree hidden in poly(B) is not given. It is finite (fixed depth, O(B)-bit arithmetic, sorting), but the
   statement should say "for some absolute K depending on the list".
3. §3 says the probes cost O(N/R). This is right, but the constant is not 1: I measured up to 2.1·H probes in
   total on adversarial instances (`worstscale.out`). This is harmless.

## The proof as I read it (each step re-derived)

- **Invariant.** n^e ≡ P + ΣT (mod D), with each saved term bounded by D on the samples.
  - Substituting j = x + t·i makes the leading term c·t^d·i^d. Replacing it by ρ·i^d, where ρ is the centred
    residue of c·t^d, changes the value by a multiple of D.
  - The bound |ρ|·R^d ≤ D gives |ρ·i^d| ≤ D for i < R.
  - Restricting to a sub-progression keeps each term's values, so the bounds survive.
  - My implementation asserts both the congruence and the bound at sampled points of every node in 12,300 random
    cases. There were no failures.
- **Leaf.** When every active part is constant, P + ΣT lies in [−eD, (e+1)D). The unwrapped floor therefore takes at
  most (2e+1)Q + 1 values. An integer cubic has at most 3 monotone stretches on integer samples. So the work per
  leaf is O(Q) runs per row, independent of the leaf's length. The block is the unwrapped floor mod Q, which I
  checked. The measured maximum of (floor range)/(2eQ+2) was 0.50.
- **Width from §2.** The lemma gives t ≤ C_d·U^(k_d) with ‖(c/D)·t^d‖ ≤ 1/U. With U = r^d this gives
  |ρ|·r^d ≤ D and t·r ≤ C_d·r^(1+d·k_d) ≤ N, so R ≥ (N/C_d)^η with η = 1/(1+d·k_d), which is 1/2, 1/21 and 1/100 for
  d = 1, 2, 3.
  - I recomputed the constant arithmetic of §2.
  - For d = 2: t ≤ 2^12·U^6 ≤ 2^23·U^10, and the error is 2^16·(8U²)^6·M^(−2)·t ≤ U^(−2).
  - For d = 3: t ≤ 2^61·U^22, and the error is 2^74·(8U²)^26·M^(−3)·t² = 2^(−2)·U^(−3).
  - Both are ≤ 1/U.
- **Recurrence.** The stage has ≤ N/R + t ≤ 2N/R children, each of length ≤ R, and O(N/R) probes. That gives
  cost(N) ≤ c·(N/R)·(1 + R^(1−β)) = O(N^(1−ηβ)).
  - The depth is fixed (Σe stages), so the constants compound only a fixed number of times.
  - Skipping a stage (a leading coefficient ≡ 0 mod D) only helps.
  - The bound for each child is uniform in its polynomials, because §2 is uniform in α.
  - The product over the stages is 1/42 · 1/4200 = 1/176400. The joint saving is the product of the per-test
    factors, and this is proved by the recurrence.
- **§4, interval.**
  - Case 1: lcm(D, E) = max(D, E) is a period of the pair, and max(D, E) ≤ H^(7/8).
  - Case 2: on chunks of length ⌊H^(1/12)⌋ the leading terms pass with t = 1. After a split with step t,
    (t·R′)³ ≤ chunk³ ≤ H^(1/4) ≤ E, so the cube's leading term passes too. This leaves 1/2 · 1/21 · 1/2 = 1/84 and
    H^(1−1/(12·84)).
  - Case 3: the phase with the smaller modulus S is constant on residues mod S, and (S·H^(1/24))³ < H^(7/8)
    < max(D, E). That gives 1/42 per chunk and H^(1−1/(24·42)), plus S < H^(1/4) tails.
  - All three cases check. The free-pass claims were verified on every chunk of 800 random cases: 0 leading
    stages split. The only splitting stages are the cube's quadratic stage.

## Tests (my own implementation, written from NOTES §3–§4 before reading `count.py`)

`B/mycount.py` (the method), `B/interval.py` (the §4 wrapper), and `brute` (direct powers):

- **Random and adversarial cases.** `runtests.py`, 5 seeds, 12,300 cases, with invariant assertions on.
  - Bases 2–32.
  - Joint (2, p, 1) and (3, q, 1) at low, interior and beyond-length positions (digits padded with zeros).
  - Mixed lists of up to 5 tests with w ≤ 2.
  - Steps: s = 0; s = 1; s a multiple of b^k; s = b^k ± 1, 2; s ≈ √(kD) (s² near a multiple of D); random s up to
    10^9.
  - Starts: a = 0; a = b^k − ε; a up to 10^12. Lengths H from 1 to 4000.
  - **0 mismatches** (`tests_r1.out`, `tests_r2.out`).
- **Interval wrapper.** `interval.py`, 800 cases covering all three cases (107, 641 and 52 cases), H up to 40,000:
  **0 mismatches** (`interval.out`).
- **Fast-changing positions.** `adversary.py`: 450 cases in bases 2, 3 and 10 at H = 20,000, with positions where
  the digit moves at least one unit per step: **0 mismatches**.
- **Large-H cases against brute force.** Every scaling case with H ≤ 2·10^5 was compared with brute force, about
  60 cases up to 10^5: all agree.
- **The NOTES §5 table** (b = 10, a = 10^6+17, s = 1, H = 10^4). I get the same collisions: 1,021, 982 and 1,010.
  My probes are 5,086, 952 and 406, against their 4,559, 952 and 388. My runs are 9,545, 7,182 and 3,713, against
  their 9,757, 7,572 and 4,017. The differences come from tie-breaking and merging, which is expected
  (`scale_table.out`).

Reading `count.py` afterwards: it is the same method. It does not reduce coefficients mod D, it uses a leaf
shortcut at size 1, and its interval case 1 is a direct pass over one period. I found nothing inconsistent with
NOTES.

## Pieces against H (measured)

Merged runs per H (`runs/H`) and leaves per H, for H = 10^3 … 10^6 (`scale_A/B/C.out`, `worstscale.out`):

| regime | runs/H at 10^3 → 10^6 | leaves/H at 10^6 |
|---|---|---|
| b = 10, a = 10^6+17, s = 1, p = q = 6 | 0.84 → 0.97 (flat from 10^4) | 0.52 |
| b = 10, generic progression (a ≈ 1.2·10^14, s ≈ 10^8), p = 20, q = 30 | 0.96 → 0.98 | 0.66 |
| b = 10, worst found (a = 277759, s = 361132028, p = 18, q = 33) | 0.96 → 0.99 | 0.72 |
| b = 10, positions scaled with H (D ≈ H^1.5, E ≈ H²) | 0.98 → 0.47 (irregular) | 0.045 |
| b = 2, worst found (a = 792, s = 127, p = 26, q = 50) | 0.21 → 0.95 (rising) | 0.80 |
| b = 2, a = 3·10^15+7, s = 1, p = 50, q = 102 | 0.05 → 0.008 | 0.003 |

In base 10 the number of pieces is about H in the generic and worst cases, with log-log slope ≈ 1.00. No power
saving is visible. In base 2 some instances save a great deal, because a slope near a rational with a small
denominator gives long leaves, but the worst instances found do not.

The per-stage widths are far better than guaranteed. The smallest log R / log N observed at stages with
N ≥ 1000 was 0.50, 0.30 and 0.26 for d = 1, 2, 3, against the guaranteed 1/2, 1/21 and 1/100 (`stages.out`).
The leaves still end shorter than the O(Q) run budget per leaf at b = 10, so the work stays linear. This agrees
with the author's own remark in §5.

This is not a counterexample: the theorem is asymptotic, and its crossover lies far beyond reach (see the verdict).

## Lean files

- `Return.lean` proves `force`: if ‖f(n)‖ > 1/U for every 1 ≤ n < M, with K = U² and 4K ≤ M, then some
  1 ≤ h < K has |Σ_{n<M} e(h·f(n))| ≥ M/(8K).
- `Step.lean` proves `step`, `square` and `cube`. These are the §2 monomial returns: for d = 2,
  n ≤ 2^23·U^10 with ‖a·n²‖ ≤ 1/U; for d = 3, n ≤ 2^92·U^33 with ‖a·n³‖ ≤ 1/U. They use `invTop` from our
  `WeylTop`.
- Scan for the listed keywords: the only hits are four `#print axioms` lines (harmless). I did not compile them,
  because compiling is referee A's task.
- These files cover §2 only. Nothing about the recursion, its exactness or its cost is in Lean.

## For conjecture 2 (C2.1, A3 / R1)

This settles A3's "first test" in the literal sense: an exact count of #{n < X : digit p of n² = digit q of n³} for
middle p, q in X^(1−δ) operations, with δ = 1/1008. It also refutes (H) as literally written for any fixed number of
non-trivial h. It does not touch listing nice numbers or the inclusion–exclusion route. Those need all ≈ b
positions at once, and here δ decays geometrically with the number of tests: at least a factor 1/42 per test. A
whole-word block costs a factor b^w. The saving is also invisible below H ≈ 10^4175. So R1 is met only in its weakest
reading, with an asymptotic exponent and no practical content. The distance from listing is "b simultaneous tests
against a fixed number", as the author says.

## Not checked

- The Lean compile and axioms (referee A's task).
- The WeylTop `invTop` constants (a, e, c, f): I used them as stated in §2.
- An exact value for the degree K in poly(B).
- The general-list claim beyond 5 tests and w ≤ 2.
- The sentence "a block can grow with H".

## Rule breaches

None that I know of. Nothing was written on ivory outside `contrib-checks/pr146/`, nothing under /tmp, and no
plan-file line was written (the assignment forbids it). Nothing of mine is left running.

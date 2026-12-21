# PR 155 (`window-list`, issue 153), referee A

Working copy `40490d0` of `~/projects/niceness-conjectures` (read-only). sha256: `NOTES.md` 9b7874c3…3bd6a,
`ListWindow.lean` e1ec1510…a29f, `listing.py` 451b6928…3d6a, `check.py` 3bcf604c…ef4c07. Dan's definitions read
from `F6FULL/conj6full-audit/upstream-2c578d2/NicenessConjectures/{Basic,Statements}.lean` (statements the same
as at the pin `7eb2feab`, as recorded on 2026-12-13). My files: `contrib-checks/pr155/A/` (`FIRST.md`,
`listtest.py`, `exponents.py`, `runs40.py`, outputs `*.out`/`*.txt` copied back from the M4). All computation ran
on the M4 in `~/claude/contrib-check-pr155-a/`, one process at a time, `nice -n 19`. No contributed script was
run. **Lean not compiled** (eventeo is down; this batch compiles nothing).

## Verdict

**PROVED AS STATED** (in writing), for the modified problem below, with two caveats that the statement's form
hides and that must go into any record of it:

1. The factor 2^b (one progression computation per realised mask H) is absorbed into M^(1/100) only when
   ln b ≥ 729.6 (with the notes' 1/100; the true slack allows ln b ≥ 443.6 in row 1 and 723.3 in row 2); below
   that it is put into the constant C, which is then at least 2^(e^443). Legitimate for a statement "∃ C, k", but
   the bound says nothing at any base that can be computed.
2. It is a listing algorithm in writing only: no RAM program and no proof of `RunsWithin`; the cost is argued in
   a word-RAM sense with O(b log b)-bit integers (the notes say so).

Nothing in the argument is false, and I found no gap in the correctness part (§§1–2) or in the cost recurrence and
its exponents (§3).

## The modified problem, beside conjecture 4

Dan's conjecture 4 (`Statements.lean` §4): L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, B = bˢ, `JoinInput b X Y` (X distinct,
b^(L−s−1) ≤ x < b^(L−s) = U; Y distinct, y < B); a pair passes (`JoinPasses`) iff n = xB + y ∈ A_b (length test
len n² + len n³ = b with n < b^L, and digit-sum sieve mod b − 1), `forcedDigits b x y` (the s low digits of n² and
of n³, the common tops, capped at s, of (xB)², (xB+B−1)² and of the cubes, empty on a length change) has no repeat,
and no forced digit occurs in `joinWindow` = the s cube digits at positions L, …, L+s−1. Conjecture 4 asks for one
program listing the passing pairs in C·b^k·(1 + M^(2−δ) + Z), M = max(|X|, |Y|), for every b and every valid input.

**PR 155's problem P(o, w).** Everything identical except `joinWindow` is replaced by the w cube digits at
positions L+o, …, L+o+w−1 (0 ≤ o, o + w ≤ s; repeats inside the window allowed, as in Dan's). Z is the number of
pairs passing THIS test. The claim: one deterministic program, given b, o, w, X, Y with `JoinInput b X Y` and
**M ≥ B^(19/20)**, lists exactly those pairs at cost C·b^k·(1 + M^(2−δ) + Z), with δ = 1/16 when o = 0 and
w ≤ s/2, δ = 1/40 when w ≤ s/3 (any o).

**Distance from conjecture 4.** Two restrictions, both essential to the argument: (i) the window is at most half
(row 1) or a third (row 2) of conjecture 4's window, and the saving tends to 0 as w → s (at w = s, Q = B and the
recurrence gives no saving: √(UQd) ≥ √(U·B·b^(s/2)) ≥ B^(5/4) > B); (ii) dense inputs only. Z of the shortened
test can be much larger than Z of conjecture 4 (at base 64, model: 10^18.9 at w = 3 against 10^18.3 at w = 6), so
using P(o, w) as a first filter gives no bound in terms of conjecture 4's Z. The notes say all this themselves
(§"Result and limits"); I agree with each sentence there.

**Is density a real restriction?** For Dan's split with full pruned lists, no; for small or sparse lists, yes.
At base 64: L = 13, s = 6, e = 1, B = 64⁶ = 2³⁶ = 6.87·10¹⁰, U = 2⁴² = 4.40·10¹², B^(19/20) = 2^34.2 = 1.97·10¹⁰.
The bottoms with 12 distinct low digits number about 2.0·10¹⁰ (uniform model 2.29·10¹⁰ times the ratio
0.873–0.874 measured exactly for k = 1…4 at base 64 in `AGENDA/check-B/out_composite.txt`; k = 6 extrapolated, not
counted), i.e. just at the threshold; the 7-digit prefixes with 12 distinct top digits number about 1.4·10¹²
(model) ≫ B^(19/20). Since M is the maximum, Dan-split lists at base 64 are dense in the PR's sense, by a factor of
about 70. In general full pruned lists keep a fraction about e^(−0.0215·b) of the range while the hypothesis
allows a loss of B^(1/20) = b^(s/20), so it is a mild hypothesis for full lists at every base above about 70.
The search, however, does not run this split: it runs the keyed overlap join of shape (9, 10) at base 64
(`DAN12/FOR-DAN-JOIN.md` §1–2; 1.7·10¹⁹ pair tests in all, 1.3·10¹⁶ survivors, BX.3; per slice 33.7M children
over 4,032 job instances, CEIL.1/CW.1), whose per-key lists are tiny next to any B^(19/20). So the hypothesis
holds for the lists of conjecture 4 at base 64 and has no meaning for the search's actual join.

## The proof, line by line

**§1 (affine cube).** C = b^(L+o), Q = b^w, m = CQ, d = b^⌈(e+o+w)/2⌉, N = U/d. d | U since
⌈(e+o+w)/2⌉ ≤ (e+s+1)/2 ≤ s+e; m | (Bd)² since 2s + 2⌈(e+o+w)/2⌉ ≥ L + o + w. With x = a + dh, n₀ = aB + y:
n³ = n₀³ + 3n₀²Bd·h + 3n₀(Bdh)² + (Bdh)³ ≡ n₀³ + ch (mod m), c = 3n₀²Bd. Correct; checked for every (b, o, w)
with 7 ≤ b ≤ 1500 by exact integer exponents (3,283,238 cases, 0 violations) and on 448,191 random terms of real
trajectories (0 violations). The pigeonhole step (T + 1 residues c·i mod m in T half-open buckets of length m/T)
gives 1 ≤ t ≤ T, ct ≡ r, |r|T < m strictly: correct (no inverses, no gcd condition). Along h = j + ti the block is
⌊(A + ri)/C⌋ mod Q, A = n₀³ + cj, because adding a multiple of m = CQ to the numerator changes the floor by a
multiple of Q (also for negative numerators: floor division). The unwrapped floor is monotone in i; over k terms
it changes by less than 1 + kQ/T, so at most 2 + kQ/T runs; summed over j < min(t, N) (Σ k_j = N): at most
2T + NQ/T runs. Correct; the run bound held on all 22,472,817 trajectories of my bases 3–22 run (0 violations).
With T = ⌈√(NQ)⌉, the cost per (y, a) is O(√(NQ)) up to poly(b), and d·√(NQ) = √(UQd). Correct.

**§2 (reporting).** Index keys (H, x mod (b−1), a = x mod d, t, j = ⌊x/d⌋ mod t) for every t ≤ T: M·T records,
T depends only on (b, o, w). For each y: bottom digits from y², y³ mod B (n ≡ y mod B: correct, zero padding as
in `lowDigits`); internal repeats skipped; the length test is an interval of n (total length monotone in n; the
first n with total ≥ b and the first with ≥ b+1, sentinel UB = b^L = b^rootBound): correct, `rootBound b 2 3 =
⌊(b−2)/5⌋ + 1 = L`; the sieve depends only on n mod (b−1) = (v + y) mod (b−1) since B ≡ 1: correct. Visiting the
realised triples (H, v, a), skipping H ∩ bottom ≠ ∅ (this completes the Nodup of `forcedDigits`, whose four parts
are the two bottom blocks and the two tops), running §1 and discarding runs whose block meets H ∪ bottom, then
querying x ∈ [a + d(j + ti₀), a + d(j + ti₁)) in key (H, v, a, t, j): x ≡ a (mod d) and ⌊x/d⌋ ≡ j (mod t) make
this exactly the progression's terms i₀ ≤ i < i₁. Every passing pair is reported exactly once and only passing
pairs are reported; empty queries are charged to runs, so Z enters additively. Correct.

**My implementation** (`A/listtest.py`, written from §§1–2, not from `listing.py`), compared pair by pair with a
brute-force evaluation of the modified `JoinPasses` written from Dan's definitions: every base 3–22, every (o, w)
with o + w ≤ s (w = 0 included), full lists, lists with random holes, a one-element Y, an empty X: 272 instances,
38,691,587 pairs, 129,036 answers, **0 mismatches**; bases 27–32 (s = 3) on sampled and contiguous lists:
180 instances, 90,000,000 pairs, 113,969 answers, **0 mismatches** (`A/out27_32.txt`; base 32 has odd L).
Summed over both runs, the run bound held on all 78.5M trajectories and the affine identity at 1.57M sampled terms. The pigeonhole condition and the affine identity held at every check.

**§3 (costs and exponents), recomputed exactly** (`A/exponents.py`, output `A/exponents.out`). Recurrence:
poly(b)·(1 + MT + M·2^b·b·d·(T + NQ/T) + Z) ≤ poly(b)·(1 + M·2^b·√(UQd) + Z). Row 1: Q ≤ B^(1/2),
d ≤ b·B^(1/4), U ≤ bB, √(UQd) ≤ b·B^(7/8); row 2: Q ≤ B^(1/3), d ≤ b·B^(1/2), √(UQd) ≤ b·B^(11/12) (both checked
as exact integer inequalities in b for 7 ≤ b ≤ 1500, every allowed o, w: 0 violations). With B ≤ M^(20/19):
M-exponents 1 + 35/38 = 73/38 = 2 − 3/38 and 1 + 55/57 = 112/57 = 2 − 2/57 before the mask factor. Claimed
δ = 1/16 and 1/40 leave slacks 3/38 − 1/16 = 5/304 and 2/57 − 1/40 = 23/2280 for 2^b; the notes use 1/100, and
both inequalities 35/38 + 1/100 < 15/16 and 55/57 + 1/100 < 39/40 hold, the second by 1/11400 only. The
exponents follow. 2^b ≤ M^(1/100) given M ≥ B^(19/20) means b·ln 2 ≤ (19/2000)·s·ln b, s ≈ b/10: ln b ≥ 729.6
(443.6 and 723.3 with the true slacks). Below that, 2^b ≤ 2^(b₀) is a constant, as the notes say.

**Slips (none affects the result).** (a) "The first row includes the kill test" is not defined in the notes;
if it means the kill criterion of angle F (`DAN12/C2/ASSESSMENT.md` §3 F; `ADVISOR/2026-12-12-subexp.md`: b = 40,
s = 4, w = 1, amortised run cost per low residue below Q = 40 on more than 1 % of residues), the parameters are in
row 1 but the method does not meet that criterion. Measured (`A/runs40.out`, 20 random y, all 40 values of a): mean t
633, mean 1,253 runs per (y, a), so 5.0·10⁴ runs per y with one mask and one residue v, against Q = 40. (b) §3 bounds the triples per y by 2^b·b·d; the
bound min(|X|, 2^b·b·d) is the honest one and shows the mask factor is genuine for dense X (many distinct H).

## Comparison with C4.1 and C2.2

**C4.1 (PR 152)**: under OVC, the relative with ONE common forbidden set S of Θ(√b) digits in the window has no
M^(2−δ)·poly(b) + Z algorithm. Its hard instances have M = 2^d and b = Θ(d²), so log M = Θ(√b), and the
dichotomy is encoded in window digit 0 (position L) alone (`pr152/CHECK-A.md`). PR 155's method accepts any
poly(b)-time test on the block, so it would also list C4.1's relative with o = 0, w = 1, but only on lists with
M ≥ B^(19/20) = b^(19s/20) = 2^(Θ(d² log d)) ≫ 2^d. **No contradiction**: (i) the two statements concern disjoint
input regimes (log M = Θ(√b) against log M ≥ (19/20)·s·ln b = Θ(b log b)); (ii) padding an OV instance with dummy
entries up to density inflates the input to n^(Θ(d log d)) for n = 2^d vectors, so the dense upper bound gives
nothing subquadratic in n; (iii) the mask factor 2^b = 2^(Θ(d²)) = n^(Θ(d)) is itself superpolynomial there.
Different problems too (common S against pair-dependent forced digits), but the PR's method does not need that
difference. **C2.2 (PR 146)**: an upper bound for a fixed number of digit tests along progressions; PR 155 is
another upper bound (a single block of width up to s/2 on dense lists); no tension.

## What the record may say

- **Conjecture 4**: stays open. Recordable: "For the relative of conjecture 4 in which the cube window is cut to w
  consecutive positions from L + o (o = 0, w ≤ s/2; or any o, w ≤ s/3), everything else of `JoinPasses` kept, and
  for inputs with max(|X|, |Y|) ≥ B^(19/20): a deterministic listing in C·b^k·(1 + M^(2−δ) + Z_w), δ = 1/16
  resp. 1/40, Z_w the output of the shortened test; written, refereed by AI only; the constant absorbs 2^b below
  ln b ≈ 730, so no saving at any computable base; no RAM program; the Lean file proves the arithmetic lemmas of §1
  only." It is the first unconditional subquadratic listing result in the record for a window test on dense lists
  of conjecture 4's shape, and it shows the dense regime is not OV-hard (consistent with C4.1, which lives in the
  sparse regime).
- **Conjecture 2**: unchanged. The method applies only when M ≥ B^(19/20) ≈ b^(0.475L), and its proven bound
  M^(2−δ) is then at least about b^(0.92L), far above b^((1/2−ε)L); the output of the shortened test alone (about
  10^19 at base 64, and of order |A_b|·e^(−O(b)) in general) also exceeds b^((1/2−ε)L); it gives no route below
  b^(L/2) (R2 of `C2/ASSESSMENT.md`
  is met only for dense lists, not "on structured lists" as R2 asks; I would not reopen conjecture 2).

## The practical question (point 5): would it list the real join at base 64 faster than the search?

**No.** Numbers (`A/exponents.out` §4, §6; model figures marked): (1) The search's whole base-64 run made
1.7·10¹⁹ pair tests (BX.3). The output term alone of the shortened test at base 64 is about 10^19.3 (w = 1),
10^19.1 (w = 2), 10^18.9 (w = 3) (uniform model, |A_64| = 10^21.7 from `CUBE/conj4_accounting.txt`): the same as
the entire search, before any work, and these survivors certify only 4s + w digits (the search's survivors carry
37, BX.3). (2) The proof's own work bound per bottom y at w = 3, o = 0 (d = 4096, N = 2³⁰, Q = 2¹⁸, T = 2²⁴):
about 3·√(NQ) ≈ 6.7·10⁷ per (y, triple), times 63·4096 = 258,048 (v, a) classes even with one mask:
1.7·10¹³ per y, more than scanning every prefix (|X| ≤ 4.4·10¹²); at w = 1 it is 3.4·10¹⁰ per y, times
2.0·10¹⁰ bottoms = 6.8·10²⁰ before the mask factor, 40 times the whole search. Measured at w = 1 (`A/runs64.out`,
12 sampled (y, a)): 2.0·10⁶ runs per (y, a) (the bound is 8.4·10⁶), so about 8·10⁹ per y over the 4,032 (v, a)
classes with one mask, and about 1.6·10²⁰ in all, still about 9 times the whole search, for a one-digit window. (3) At base 64 the bound
M^(2−δ) with M = |X| ≈ 1.4·10¹² is 10^23.5, above the brute-force product |X|·|Y| ≈ 2.9·10²² (M^δ = 5.7 is less
than |X|/|Y| ≈ 70). The notes do not claim a practical gain (§4: "no claim of a faster practical search"); the
answer is consistent with them.

## Lean (`ListWindow.lean`, 87 lines): read, **Lean not compiled**

Scan: no `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`, `#eval`, `run_cmd`, `IO`,
`initialize`, `extern`, `elab`, `macro`, `syntax`; three `#print axioms` lines (harmless). Imports Mathlib only
(`Data.Int.ModEq`, `Tactic.Linarith`, `Tactic.Ring`, `Data.Finset.Card`); nothing from Dan's package. Statements,
all over ℤ:
- `cube`: C·Q ∣ (B·d)² → ((a + dj)B + y)³ ≡ (aB + y)³ + 3(aB + y)²(Bd)·j [ZMOD C·Q] (the affine identity).
- `block`: 0 < C, x ≡ y [ZMOD C·Q] → x / C % Q = y / C % Q (block extraction, floor division).
- `read`: with `cube`'s hypothesis and 3(aB+y)²(Bd)t ≡ r [ZMOD CQ]: the block of ((a + d(j + ti))B + y)³ equals
  ((aB+y)³ + 3(aB+y)²(Bd)j + r·i)/C % Q (the progression identity).
- `step`: 0 < m, 0 < T → ∃ t r, 0 < t ≤ T, c·t ≡ r [ZMOD m], −m < T·r < m (the pigeonhole step).
- `span`: 0 ≤ k, 0 < C, 0 < T, r·T ≤ C·Q → ((A + rk)/C − A/C)·T < kQ + T (one-sided variation bound).
They match §1's arithmetic exactly (I re-derived `span` by hand: (A+rk)/C·C ≤ A + rk and A < (A/C + 1)C give
((A+rk)/C − A/C − 1)·C·T < rkT ≤ kCQ). They do NOT state the algorithm, its correctness (that every passing pair is
reported once), the run count as a count, the cost, the choice of d, T, or anything about `JoinPasses`,
`joinOutput` or `RunsWithin`. The notes say the same ("The powers defining d and the algorithm and complexity
argument here are written mathematics").

## Not checked

- Compilation of `ListWindow.lean` (eventeo down, rule of the batch).
- The RAM start-up and finish paragraph of §3 (register conventions of `Machine.lean`): read, not checked against
  `Machine.lean`; it concerns a program that is not supplied.
- T_6 at base 64 was not counted (extrapolated from the exact k ≤ 4 ratios); the number of distinct masks H among
  the base-64 prefixes was not measured.
- My brute-force and listing codes share the digit primitives (`digits`, `common_top`); the reference
  definitions were transcribed from `Basic.lean`/`Statements.lean` by me.

## Rule breaches

One: a `ssh` call carrying `exponents.py` exceeded its 60-second limit (my first version looped over too many
bases); the harness killed the local ssh, the remote process kept running for about one minute until I found it
with `ps -u` (the maintainer's account on that machine) and stopped it by its PIDs (15657, 15665, 15666). No second process ran beside it (the earlier
run had finished). Nothing was written under `/tmp` on ivory; no computation ran on ivory (two text edits of my
own scripts were made with a one-second `python3` string replacement there).

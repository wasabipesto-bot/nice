# PR 106 (`contrib/lumen/prime-residuals/`, working copy 04c0fb0): referee A

Written 2026-12-19, finished 12:04 UTC. Working files `contrib-checks/pr106/A/`; computation on eventeo in
`~/research/contrib-check-pr106-a/` (two processes, `nice -n 15`, `ulimit -v 3000000`).

## Verdicts

- **(P) the digit statement at the four prime shapes: PROVED AS STATED.** My own exhaustion (own C++ program,
  128-bit exact arithmetic) reproduces every count of `expected.txt` exactly and finds a witness at both ends for
  every one of the 88,334,944 digits; zero digits without a witness. §2 (what one witness certifies) is correct;
  I proved it from XII5 Lemma 1 and the definitions of J, K in [C12] and tested it by brute force in every base
  4 ≤ b ≤ 126 against b-adic digits computed directly.
- **(H) the conditional consequence: PROVED AS STATED (as an implication)**, given 104 §§1–4 (L) with its
  exception table and the recorded C12.37, C12.64, C12.65, C12.66–C12.69. The case split is exhaustive; every
  conversion is a superset relation (no case lost).

## Recordable statements

- **(P)** For G ∈ {3, 4, 8, 9}, every prime P with 16,000,000 < m = GP < 10⁹ (b = m + 1, E = ⌈m/10⌉) and every
  1 ≤ x < m with g = gcd(x², m) and Q·x³ ≡ ±T (mod g·m), (G, g, Q, T) ∈ {(3,3,1,18), (4,4,1,24), (8,4,1,24),
  (9,9,4,27)} (no coprimality condition on A): J(x) < E and K(x) < E. By an exhaustive computation (run by the
  contributor and re-implemented and re-run in full here), resting on XII5 Lemma 1 and [C12]; Lean (`Check.lean`)
  covers only the local step "one equality inside the windows contradicts cross-distinctness".
- **(H)** If 104 §1 (L) holds with its exceptions (3P for (3,1,6); 4P, 8P, 2^i for (4,1,6); 9P for (9,4,3)), then
  for every m with 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every digit 1 ≤ x < m with an end ≥ ⌈m/10⌉ lies in
  the eleven classes, i.e. the hypothesis of C12.59 holds in the whole gap (with C12.37 for m = 2^i, 24 ≤ i ≤ 29,
  and C12.64–C12.69).

## Gaps and slips

None that affects either verdict. Remarks:

1. §2 relies on two facts not spelled out in NOTES: J ≥ E implies the low-E condition (the condition is
   inherited by every smaller v), and K ≥ E with E > 7 is a genuine (not conventional) value of K whose forced
   set contains the forced set at u = E. Both are immediate from [C12] (XII2 §0) and the "monotone in u" line of
   XII5 Lemma 2. At E = 7 the convention K ≥ 7 makes "K ≥ E" vacuous; my brute force shows exactly that (258
   "violations", all at E = 7 with K = 7 by convention); irrelevant here (E > 1.6·10⁶).
2. NOTES §3 calls the exhaustion's completeness argument "proved in writing"; it is correct, and shorter than
   stated: any admissible x has P ∤ x (g ∈ {3,4,9}) and Q x³ ≡ τ (mod P), so x mod P is a root of y³ = τ/Q; the
   roots are complete (P ≡ 2 (mod 3): cubing bijective; P ≡ 1: none iff t^((P−1)/3) ≠ 1, else three verified
   distinct roots, the maximum for a cubic); x < GP gives x = r + jP, 0 ≤ j < G, each filtered by the full
   definition. By hand: exactly one lift per root and sign (G=3: x = 3y, y³ ≡ ±2/3 mod P; G=4: x = 2y, y odd,
   y³ ≡ ±3 mod P; G=8: x = 2y, y³ ≡ ±3 mod 4P, y ≡ ±3 mod 4; G=9: x = 3y, 4y³ ≡ ±1 mod 3P); my run confirms
   "lifts ≠ 1" = 0 for every root in all four families.
3. Item asked: why positive_roots = primes for G = 8 only. Roots per prime are 1 (P ≡ 2 mod 3) or 3/0
   (P ≡ 1 mod 3, as 3 is or is not a cube; 24 = 2³·3); the total equals the number of primes exactly when
   3·#{cubic} = #{P ≡ 1}. For G = 8 over 2,000,003 … 124,999,991 this holds exactly, by chance: my slice
   P ∈ [2,000,000, 2,100,000] gives 6,872 primes against 6,757 roots, and a separate count (Python, criterion for
   3 instead of root finding, `A/count8.py`) gives 6,961,209 = 6,961,209 again. Not a defect.

## What I recomputed (all my own code; `verify.cpp`, `controls.py`, `reproduce.sh` read, not run, not copied)

**§2 by brute force** (`A/small_check.py`, run on eventeo): every base 4 ≤ b ≤ 126, every 1 ≤ x < m:
the low and high square-digit formulas (p ≥ 2), the cube label Z(k) at both ends, against b-adic digits computed
directly (Hensel for the low digits, long division for the high): 748,619 digit comparisons, 0 mismatches; and the
implication for every 8 ≤ E ≤ L − 1 with the exact windows of §2 (p ∈ [2, E−3], k ∈ [−E, −1] low, [2, E−5]
high) against true J, K from the [C12] definitions: 74,397 (x, E) cases, 27,252 with a long end, 0 cases of a
long end coexisting with a witness. Leading zeros z₂ ≤ 1, z₃ ≤ 2 asserted for every digit.

**The whole exhaustion** (`A/exhaust.cpp`): odd sieve to ⌊(10⁹−1)/3⌋, checked against π(10⁸), π(2·10⁸), π(3·10⁸)
(5,761,455 / 11,078,937 / 16,252,325, all equal); strict prime bounds per G; my own cube-root routine
(Adleman–Manders–Miller style, Pohlig–Hellman in the 3-Sylow subgroup), every root verified by cubing, distinctness
checked; both signs computed separately (roots of −t found by the routine, not by negation); candidates r + jP
filtered by gcd(x², m) = g and Q x³ ≡ τ (mod g m) in 128 bits; for each digit and end a search over the whole
window in a full-period permutation (so "no witness" would mean none exists in the window, never a skipped
digit); each witness re-verified by recomputing y_p and Z(k) from (m, x, p, k). Wall time about 4 minutes
(two processes).

| G | first | last | primes | +roots | −roots | digits | lifts ≠ 1 | no witness J / K | max probes J / K |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|
| 3 | 5,333,347 | 333,333,313 | 17,585,222 | 17,582,671 | 17,582,671 | 35,165,342 | 0 | 0 / 0 | 509 / 577 |
| 4 | 4,000,037 | 249,999,991 | 13,396,172 | 13,395,137 | 13,395,137 | 26,790,274 | 0 | 0 / 0 | 1,996 / 2,187 |
| 8 | 2,000,003 | 124,999,991 | 6,961,209 | 6,961,209 | 6,961,209 | 13,922,418 | 0 | 0 / 0 | 1,941 / 1,818 |
| 9 | 1,777,781 | 111,111,109 | 6,229,673 | 6,228,455 | 6,228,455 | 12,456,910 | 0 | 0 / 0 | 923 / 1,473 |

Contributor (`expected.txt`): identical first, last, primes, positive_roots, digits, negative in all four rows.
Totals: 44,172,276 prime-rows, 88,334,944 digits, 176,669,888 witnesses (mine), **0 digits without a witness.**
(Probe counts differ from the contributor's, as they may: another search.) Raw totals `A/out39.txt`,
`A/out48.txt`.

**Second route on a sample** (`A/sample_check.py`, Python big integers): 886 witnesses (every 200,000th digit,
both ends, all four G, both signs) rechecked with the [N] modular-power digit forms (b^(p−1)x² mod m², b^(−p−1)(m²−x²)
mod m², b^(±j…)X mod m³), together with primality of P and family membership from the definitions: all agree.

## (H): the case split

Gap 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m with a long end (J or K ≥ ⌈m/10⌉, the same J, K
throughout): units excluded by C12.64 + C12.65(c) (from m ≥ 16,000,000); non-units: eleven classes or the three
residuals by C12.66–C12.69 (recorded for 16,000,000 ≤ m < 10⁹; relation Q·X/g = m·A + u, gcd(Q, A) = 1, τ = g·u,
residuals (3;1;±18), (4;1;±24), (9;4;±27) with g = gcd(m, x²)). Each residual relation is a special case of the
relations of 104 (L) and of 106 (P), which drop gcd(Q, A) = 1 and take both signs. Residual at a non-exceptional
m: (L). At the exceptions: 3P ↔ G = 3 row, 4P and 8P ↔ G = 4 and G = 8 rows (both g = 4, T = 24), 9P ↔ G = 9 row
(Q = 4, T = 27), each for every prime in the gap (bounds above match 16·10⁶ < GP < 10⁹ strictly); 2^i ↔ C12.37
(recorded: every digit, both ends below ⌈m/10⌉, every e ≥ 24; 2^23 < 16·10⁶ < 2^24 and 2^29 < 10⁹ < 2^30, so
i = 24 … 29, inside its exhaustive part). The joint m = 16,000,000 is excluded by 5 | m in all three of
C12.69, 104 and 106. The endpoints x = 0, m are outside (H) as stated (XII5 §0: J(0) = 0; x = m: J ≤ 1, K = 2).
No base or digit falls through. (L) itself is not checked here (PR 104).

## Lean

`Check.lean` (64 lines) and its import `two-pair/Wall.lean` (253 lines), both read in full; scan for `#eval`,
`run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`,
`sorry`, `admit`, `axiom`, `opaque`: only `#print axioms` lines. Compiled on eventeo, from the working copy
unmodified (sha256 checked: Wall 65f47402…, Check 6adc203a…), Mathlib fc4f59e (the contributor's pin), in a
systemd scope MemoryMax=7500M, MemorySwapMax=0, under `flock ~/research/pr-lean.lock`: `Wall.lean` exit 0,
`Check.lean` exit 0 (no warnings), my `Ax.lean` exit 0. `#print axioms`: `reject`, `cube`, `Wall.digit_eq`:
[propext, Classical.choice, Quot.sound]. Logs `A/lean/`.

What it proves: `Wall.digit m X k` (= ⌊b·F(k)/m⌋ mod b, all integer k) equals (m+1)·((a m² + d m + X) mod m³)/m³
for any a ≡ X·C(k,2) (mod m), d ≡ X·k (mod m²) (`cube`); and `reject`: a displayed equality between the square
label `sq` (exactly the formulas of XII5 Lemma 1 (a), (b), Euclidean `%`) and that expression, with
2 ≤ p ≤ ⌈m/10⌉ − 3 and k in the stated window, contradicts `forced` (cross-distinctness of the two label sets in
the windows). It does not prove Lemma 1 (that `sq` and `digit` are the b-adic digits), the implication from J, K
to `forced`, the coverage, or any execution; those are what the brute force and the exhaustion above check.

## Not checked

104 (L) (a hypothesis of (H)); the recorded inputs C12.37, C12.64–C12.69 beyond reading their recorded statements;
XII5 Lemma 1 beyond the brute-force range b ≤ 126 (it is a recorded, proved lemma); the contributor's search
procedure and `controls.py` (not needed: my search is exhaustive over each window when it has to be).

## Rule breaches of my own

None known. Nothing written under /tmp or /dev/shm on ivory; all compilation and computation on eventeo (two
processes); nothing of mine left running on ivory or eventeo (checked 12:03 UTC). I read NOTES.md once in full
before writing `A/FIRST.md`, so that file is not blind to the proof (said there).

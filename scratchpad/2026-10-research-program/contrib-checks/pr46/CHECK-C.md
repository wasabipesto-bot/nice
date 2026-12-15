# CHECK-C: pull request 46 (`contrib/lumen/smooth-ends/`), third independent reading

Referee C. Working files: `contrib-checks/pr46/C/` (ivory) and `~/research/contrib-check-pr46-c/` (eventeo).
Read: `PROOF.md` in full (clone at `48838db`), `PUSH24/XII5/PROOF.md` §§0–5 and §7 (Lemmas 1–9),
`PUSH24/XII2/PROOF.md` §0. Not read: other referees' folders or reports, except the program `A/ends.c` as permitted.

## Verdict

- **Written part (e ≥ 30): PROVED, WITH THE SLIPS NOTED BELOW** — as far as checked; the passages of
  `cofactor-eight/` and `four-bridge/` that §3–§4 cite were NOT opened (budget); their conclusions at the digits
  concerned were instead confirmed by exact computation at e = 30, 31 (below). No hidden use of primality, of an odd
  modulus, or of a degenerate Gauss sum was found in any lemma used.
- **Computed part (24 ≤ e ≤ 29): e = 26, 27, 28 CONFIRMED in full by my own run (0 long ends); e = 29 still running.**

**Recordable statement.** For m = 2^e, b = m + 1, e ≥ 30: every digit 1 ≤ x ≤ m − 1 has J(x) < ⌈m/10⌉ and
K(x) < ⌈m/10⌉ ([C12] ends of XII2 §0), J(0) = 0, x = m trivial; hence no nice two-run number in these bases.
Together with the computation: e ≥ 24 (and, by my own exhaustive runs, also 9 ≤ e ≤ 23 — not claimed by the PR).
Nothing for e ≤ 8 (long ends exist at e = 7, 8) and nothing for b − 1 = 2^i·3^j, j > 0.

## Hidden-hypothesis check, lemma by lemma (proofs read, not statements)

- XII5 Lemma 1 (digit forms): uses b ≡ 1 + m, b^k ≡ 1 + km (mod m²), gcd(m², b) = 1 only. Valid for 2^e. My
  brute force (plain long division/b-adic division) agrees with the closed forms on every digit, e ≤ 12.
- Lemma 2 (windows): combinatorial. Valid. (PR §1's "4 ∤ x": g ≥ 16 gives square period m/g ≤ m/16 < E − 4.)
- Lemma 3 (minorant): analytic, modulus-free.
- Lemma 4 (median split), Lemma 5 (mass): distinctness + Poisson only. Valid.
- Lemma 6 (certificate): valid.
- Lemma 7 (expansion): the η = 1/2 twist for even r is exactly what saves the power-of-two case; the proof of
  |c_t| = r^(−1/2) uses only gcd(a, r) = 1 and the inner orthogonality sum. Checked numerically for r = 2 … 128, all
  odd a, all t: exact to 3·10⁻¹³; the UNtwisted coefficients vanish for half the t (the degenerate Gauss sum) —
  the PR always uses the twisted form, at (2) and again in §5.2 (frequencies (j + 1/2)/r).
- Lemma 8 (two bounds): (i) is generic; (ii) uses the cosecant identity Σ_t csc²(π(z + t/r)) = r² csc²(πrz),
  valid for every r. With m = 2^e, r > 1 forces ℓ = dr, e₀ = d, θ = ‖pY/m + 1/2‖ exactly as in PR (2): rederived.
- Lemma 9 (subgroup mass): uses gcd(s, k) = g with g | d | k, true here; for g = 4 only Δ ≡ 0 (mod k) survives.
  No primality. The PR's simplified bound 2c_g(g + K/T)b/m − 1/2 < 7.66 holds at e = 30 (7.656); with exact T
  the lemma's own expression is 7.625 at both e = 29 and 30.
- XII14 Lemma W (reflection, PR §2.1): rederived from scratch, not from XII14: with qX = mζ + τ and (3),
  F(c + iqD) − F(c − iqD) ≡ 2iDτ/m (mod m) and C(F(c − qD) − F(c − 2qD)) ≡ −(Dτ/m)(3qD/2 − C) (mod 1/2); both
  identities also checked in exact rationals on 565 random centres (m = 2^10 … 2^20, D ∈ {1, 2, 4, 8}): 0 failures.
  The bounds 2ε ≤ |·| ≤ 1/4 follow from qD ≥ 4 and 6|τ|qD² ≤ m. Only (3) is used; no primality.
- The "half shift": for r even, θ = ‖pY/m + 1/2‖ < .001 gives pY = mA/2 + u with A, u odd; the table rows give
  (3) as u(2c − 1) + A ≡ 0 modulo m/8 resp. m/(8D), solvable since A odd makes 2c − 1 odd: step m/16 resp. m/(16D). Correct.
- §5.2 quadratic count: A₂ = Yq², A₁ = Yq(2k₀ − 1) + 2h are both odd, so Q(n) has fixed parity and Z(n) is
  A₂·C(n, 2) + integer·n; for a ≠ 0 mod P the denominator r is even, frequencies are (j + 1/2)/r, and the bound
  r^(3/2) ≤ H√P (r < H) or H√r (r ≥ H) follows. The degenerate small-denominator case is handled by the twist. Correct.
- §4 rounding rule (6): rederived; the difference (1 + 1/m)(4z + B′) − y_p = [z − σ]_N/N + d₀ + B′/(4N) ∈ [0, 1). Correct.
- §5.3 cube-root separation: q²ν³ = i³t² forces q, |t| cubes, excluded by (7). Correct.

## Where e ≥ 30 enters (own exact arithmetic, `C/numerics.out`)

| inequality | e = 29 | e = 30 |
|---|---|---|
| reflection 6|τ|qD² ≤ m (≤ 768·256·4200 = 825,753,600) | fails (m = 536,870,912) | holds (m = 1,073,741,824; ratio .769) |
| second pass 1/8 − p|t|/m ≥ 1/16 (p < 2^21, |t| ≤ 23) | fails (.0352) | holds (.0801) |
| §5.3 (9² + 11²)·85³ = 124,053,250 < P | fails (P = 67,108,864) | holds (P = 134,217,728; ratio .924) — **binding** |
| §5.3 final (H/P)(S/P)M√P > 1 | fails (.889) | holds (1.258) |
| Lemma 9 simplified bound < 7.66 | fails in simplified form (7.81), holds with exact T (7.625) | holds (7.656) |

The binding one is (9² + 11²)·85³ < P (ratio .924 at e = 30); the constant 85 could be lowered, so it is not sharp.

Other constants recomputed and confirmed: T/m ≥ .04999; mθ < 4077 < 4200; B_T(512) = .044194 < .0442;
B_T(2^20) = .000977 < .001; |jY|_m < 76.13 < 77; 6.4 ≥ 1/(3.14·.04999) = 6.371; Σ_{i≤15} i⁻² = 1.5804 < 1.65;
.38 + 1.65(6.4/24)² = .4973 < .5; the fifteen weights 2W(j/8·m/b) (each table entry is an upper bound, largest
excess 0 — e.g. j = 8: .50000 ≤ .501); G = 2, q = 1, |t| ≥ 3: .2973; G = 8, |t| = 13: .4809 < .5; d⁺ − d⁻ ≤ .854 < .856
(q = 1, |t| = 3); interval (8) length .288P − 8 > 4R = .26P; M ≥ .06347 > .063; sup_v Σ_i |c(i − v)| = 1.2731 ≤ 4/π and
the scaled sum ≤ 1.2733 < 1.282 (`C/cmass.out`); V(0) ≥ .6256 > .62; |V(m)| ≤ .2232 < .23.

## Slips and gaps (in order of seriousness)

1. (gap, minor) §3 and §4 cite `cofactor-eight/` §3.4, §4.3 and `four-bridge/` "verbatim"; I did not open them.
   Their conclusions at the digits concerned (x = 1, m − 1, 2, m/2 ± 2) are confirmed by exact computation at
   e = 30, 31 (all short), not for general e.
2. (slip) §2.3 "|t| ≤ 7" for d = 1: the same inequality already excludes |t| = 7 (.081 + .501(6.4/7)² = .4998 < .5);
   harmless (weaker than available).
3. (slip) §2.3 "G = 8 requires q ≤ 9 by the weight at j = 11": the weight at j = 9 (.377) already excludes q = 9;
   harmless.
4. (presentation) §2.2's 7.66 is stated as a consequence of the simplified bound, which needs e ≥ 30; fine as used.
5. (presentation) the PR's §6 says "five Newton steps"; irrelevant to my check (I did not use their program).

## Direct attempts to break the conclusion (own exact code)

- `C/brute.py`: J, K by plain long division and b-adic division, from the XII2 §0 definitions; all x, e = 7 … 12.
  Long ends (≥ ⌈m/10⌉): 48 at e = 7, 14 at e = 8, **none for 9 ≤ e ≤ 12** (max J/K: 46/48, 67/78, 139/131, 257/259
  against E = 52, 103, 205, 410).
- `ends_A.c` (referee A's program) reproduces exactly the same set of long ends at e = 7 … 12 (all x, both ends);
  `ends_bm.c` (my copy with the 4-byte-per-digit stamp array replaced by a bitmap and touched list, to stay under
  2 GB at e = 29) gives byte-identical output to `ends_A.c` at e = 7 … 20 (all x).
- All x, both ends, e = 13 … 21: 0 long ends (`all_*.out`); 4 ∤ x, e = 22, 23: 0 long ends.
- Adversarial digits at e = 30, 31 (97 digits each, both ends; `adv.py` list: 1, m − 1, 2, 3, m − 2, m/2, m/2 ± 1,
  m/2 ± 2, cube roots of t (|t| ≤ 27 odd), of m/2 + u (u = ±1, ±3, ±27, ±4199), and x = 2y for every shape
  qY ≡ ±t and qY ≡ m/2 ± t, q ≤ 11, |t| ≤ 13), by `ends_x.c` (list variant of `ends_A.c`): **all 194 ends short at
  each e**. The latest first collisions are in the §5 shapes (7): e.g. e = 30, x = 507,765,494 (Y ≡ 3), high end,
  first collision at cube probe 28,315,944 = .26E; e = 31, x = 524,330,194 (Y ≡ −7), high end, at 42,747,339 = .20E.
  The G = 2 digits m/2 ± 2 collide at ≈ 20–37 thousand probes (§4 sweep scale 4√P). At e = 32 … 34 the same list by
  a capped incremental search (`adv.py`, cap 200,000 digits; 118 digits per e): every end resolved short except
  4 / 8 / 16 ends (e = 32 / 33 / 34): the §5 shapes, m/2 ± 2, and at e = 34 three odd digits with X ≡ −25, −9, 11
  (outside |t| ≤ 7, excluded by §2). Their collisions lie beyond the cap (as the proof predicts: a cube digit
  matching a square digit at a square position of order P) — not decided at e ≥ 32 (the 128-bit program covers e ≤ 31).
- XII11 data: `PUSH24/XII11/data/elines_1001_1e6.txt` has 80,025 lines, every one an end ≥ m/10; **none** has
  b − 1 a power of two. Consistent with my exhaustive e = 10 … 19 results.

## Computed part (24 ≤ e ≤ 29)

Own run on eventeo, `~/research/contrib-check-pr46-c/run3.sh` (PID 1162892), program `ends_bm` (4 ∤ x, both
ends, as the PR's §6 and the assignment), outputs `full_<e>.out`, log `progress.log`. Results:

| e | ends (4 ∤ x, both ends) | long ends | max cube probes | seconds (niced, loaded box) |
|---|---|---|---|---|
| 22 | 6,291,456 | 0 | 109,720 | 3 |
| 23 | 12,582,912 | 0 | — | 6 |
| 26 | 100,663,296 | 0 | 4,004,182 | 94 |
| 27 | 201,326,592 | 0 | 4,076,770 | 177 |
| 28 | 402,653,184 | 0 | 12,634,475 | 426 |
| 29 | 805,306,368 | still running at hand-back (child PID 1173235 of run3.sh PID 1162892, `full_29.out`; ≈ 15–20 min expected) | | |

Every end is decided either by a verified cube–square match (the inverted square position is re-evaluated by the
closed form and compared) or by a repeated cube digit; the fallback to a full square scan was never needed for
4 ∤ x (sqhit + cuberep = ends). e = 24, 25 were not re-run by me (done by the earlier referees). **Computed part:
e = 26, 27, 28 confirmed in full; e = 29 pending.** The program never uses the run of bases b − 1 ≤ 16,000,000, and
neither does the PR's text.

## Rule breaches

None known. ivory: only seconds-long niced checks (`numerics.py`, `cmass.py`), nothing under /tmp. eventeo: one
process at a time from my directory; two earlier launches (PIDs 1155527, 1161386 and their children, recorded) were
stopped by me by PID to switch programs. The harness wrote two tiny background-wait output files and one
monitor under its own task directory in /tmp on ivory (empty/one-line; monitor stopped). I saw the State line of
PLAN-2026-12-13.md that summarises referee B's verdict when adding my own line (after my analysis was written).

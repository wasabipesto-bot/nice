# PR 62 (`smooth-bridge`, issue 61): referee A (2026-12-18, finished 03:59 UTC)

**Verdict: PROVED AS STATED.** The cited lemmas are taken as their readings state them: [C12], XII2 Lemma N(i),
XII5 Lemmas 1–9, and XII16 Lemmas 1–2 and Corollary 5(b), (d). Everything the contribution adds (§§1–5) I read line
by line, or replaced with my own derivation and my own programs. My unit list (the §3 rule with my own weights, no
§3.3 deletions), my nonunit lists (the §2.3 rule) and my certificates cover both ends of every listed digit at all
591 bases. Nothing is uncertified.

**Recordable statement.** Let b − 1 = m = 2^i·3^j with i, j ≥ 3 and 16,000,000 < m < 10¹⁶ (591 bases, from
17,006,112 = 2⁵·3¹² to 9,882,774,340,543,152 = 2⁴·3³¹). Then every digit x has J(x) < E and K(x) < E, where
E = ⌈0.0888·m⌉. Since 2E − 2 ≤ 0.1776·m < (m + 1)/5 ≤ L = ⌈b/5⌉, [C12] (u + v = L, u ≤ K(a), v ≤ J(c)) leaves no
nice two-run number in these bases. The proof does not use pull request 60, the exact run, or the five rows.

## Gaps and slips

None that changes the statement. Remarks, in order of weight:

1. The unit list depends on the chosen weights. My weights are chained over prime-power breakpoints, with γ
   maximised by bisection and the covering inequality checked exactly at every divisor. They give 10 direct
   bases, all ≤ 1.08·10⁸: 2¹³3⁷, 2¹⁰3⁹, 2¹⁵3⁶, 2¹²3⁸, 2¹⁴3⁷, 2¹¹3⁹, 2¹³3⁸, 2¹⁵3⁷, 2¹²3⁹ and 2¹⁴3⁸ (balanced exponents,
   so many small divisors r with B(r) ≥ γ). The contribution has 11 direct bases with its own weights. I did not
   identify its 11th base, because I did not run `generate.py`. My unit list (198,280,230 digits) is therefore not
   the contribution's (271,708,482). Both are valid lists under the same mathematics, and I certified mine.
2. The §3.1 change c₁ = 3 → 2 is correct. For fixed i, the term with Δ + vD = +1 needs Δ > m/2 and the term with
   −1 needs Δ < −m/2. Both a_i, a_i′ ∈ [0, m), so only one sign can occur, and the count is at most 2N_D values of i′.
   I used the exact form M(D) = min(2N_D·bD/m, b)/n₂ − ½, which is ≤ the text's 4(1 + D/T)b/m − ½.
3. "After reduction" means the necessary lists. No symmetry is used: the contribution's 301,581,546 digits are
   exactly 271,708,482 + 28,807,020 + 1,066,044, and every listed digit has both ends certified.
4. On the low side the text uses square positions 2..E−3. That is a subset of the window (2..E−1 are available),
   so it is weaker but sound.

## The mathematics I checked

- **§1.** Possible g, from E − 4 ≤ m/g, so g ≤ 11 and g ∈ {1, 4, 8, 9}. The (e, y) table is complete. The
  reflections are XII16 Corollary 5(a), (b) and (d), in the correct form: q·D = 2 uses the pairs c ∓ qD, c ∓ 3qD,
  i.e. 5(b), and not the false data form.
- **§2.** I re-derived the following:
  - (1) for P even: q = 2, D = 1, gcd(2t, m/d) ∈ {2, 4}, 4 | 2H − t, step ≤ m/16, and d(m/B₀)(12 + 4/m) ≤ m.
  - (1) for P odd: q = 1, D = 3, walls of type H with P | tc + H, and 2·8|t|·9 ≤ m.
  - (2), from XII16 Lemmas 1 and 2 with j = 1. The two left ends of consecutive walls lie in a common interval
    of length η. D·Δu ≡ z + ½ when P is even (Y odd) and ≡ z when P is odd, so ‖D·Δu‖ = w/2. Contradiction if
    η < w/(2D).
  - The Dirichlet step and the reduction of the fraction (t ≠ 0 because P ∤ k).
  - The adjustment (q, q + k ≤ Q, one of them prime to 6; this is `Adjust.lean`).
  - A ∈ [0, k] and the W₀ bound: kw + 2|t|/m < 2.02dD² + 1 + 2/(Q − K₀) < W₀ + 1.
- **Scalar hypotheses.** All of these are asserted exactly at all 591 bases in my `gen.py`: Q > K₀, P > K₀,
  2.02·d·D²·B₀ ≤ K₀ − 1, β < 1.01, 2P + QD ≤ E − 6, m/16 + 12 ≤ E − 6, and P + 9 ≤ E − 6.
- **§3.** The covering inequality, the mass inequality < ½ − 8/b³, and γ > f₀ ≥ √m/T are checked in exact
  rationals for every divisor. The bound t_r ≥ m·u/(π√(1 − u²)) is certified by an exact inequality with
  π > 3.14159. The conditions are |pZ − mH| ≤ t (r odd) and |2pZ − mH| ≤ 2t with H odd (r even), for 1 ≤ p < 2r.
  The H parity is preserved under X → Z.

## Computation (own programs, M4, `~/claude/contrib-check-pr62-a/`; copies in `pr62/A/`)

- **Programs.** `gen.py` generates the lists. `cert.c` enumerates them, lifts cube roots (Hensel mod 3^j, the
  inverse exponent of 3 mod 2^i, CRT) and certifies. Its digit formulas use limbs of X mod m³. It searches 96
  initial positions plus 4,096 random positions (square inversion and cube repeats), then a general centre search
  over Δ = qD (D | m, q ≤ 64), solving the linear congruence for the reflection centre. Every certificate is
  re-evaluated before it is counted.
- **Validation.** Digit formulas against b-adic and long-division definitions: 544 digits × 4 sequences, 0
  mismatches. Lifting against brute force at 9 mixed bases × 3 values of e: identical.
- **Full run.** Every base, both ends of every listed digit; 3 processes, 22 min.

  | e | digits | ends | square–cube | cube–cube (sample) | cube–cube (centre) | uncertified |
  |---|---:|---:|---:|---:|---:|---:|
  | 1 | 198,280,230 | 396,560,460 | 396,560,294 | 166 | 0 | **0** |
  | 2 | **28,807,020** | 57,614,040 | 57,611,444 | 647 | 1,949 | **0** |
  | 3 | **1,066,044** | 2,132,088 | 2,130,694 | 74 | 1,320 | **0** |

  The e = 2 and e = 3 counts equal the contribution's exactly. A second run printed its witnesses, and its rows
  were byte-identical to the first run. Python big-integer replay (definitions via `pow`, independent of the C
  code) of **all 4,156 cube–cube certificates** and of 34,711 sampled square–cube certificates: 0 bad.
- **Completeness by brute force** (all digits, both ends; an end that resists every search gets an exact full-window
  test):
  - All 97 family members below 1.6·10⁷: long ends only at m = 216 (43) and m = 432 (9). These agree exactly
    with a separate big-integer program; that program also shows that the full [C12] windows give a subset.
    The §2 hypotheses fail there (P, Q < K₀), so the list method does not apply. There is no long end at any
    member from 648 to 15,925,248, so the comparison there is vacuous.
  - The 21 smallest in-range bases, 17,006,112 … 56,623,104 (711,052,323 digits): **no long end**.
- **Checksums (SHA-256).**
  - `rows_all.txt` `b255d0ae…cd6d0`
  - `g_del0.txt` `f00e22a3…86475`
  - `brute_in.out` `26148eda…bf9fb`
  - `brute_below.out` `39ecd147…f4278`
  - Witness files are left on the M4. `out/SHA256SUMS` lists them all.
- **Not run (by rule):** `generate.py`, `bridge.cpp`, `verify.py` and `audit.py`; I only read them. I did not
  derive the contribution's own γ or its 11 direct bases.

## Coverage of 2^i·3^j, i, j ≥ 0

| Row | Covered by |
|---|---|
| i = 0 (3^j) | C12.35 + the exact run |
| j = 0 (2^i) | C12.37 |
| i = 1 (m ≡ 2 mod 4) | XII14 Proposition V |
| i = 2 (4·3^j) | C12.38 + the exact run |
| j = 1 (3·2^i) | C12.41 + the exact run |
| j = 2 (9·2^i) | C12.39/40 + the exact run |
| i, j ≥ 3 | the exact run (m ≤ 15,999,999; largest member 15,925,248) + this PR (the 591 bases) + PR 60 (m ≥ 10¹⁶; 10¹⁶ is not a member) |

Nothing is left over, apart from base 10 (root 69). No member has b ≡ 1 (mod 5), since 5 ∤ m.

## Lean

`Adjust.lean`:
- **Statement.** `adjust`: k, t > 0, kz = mA + t, gcd(A, k) = 1, 2 | k or 3 | k, kt < m, m ≤ (Q − k)t
  ⇒ ∃ q, H with 0 < q ≤ Q, ¬2 | q, ¬3 | q and |qz − mH| ≤ t. This is exactly the §2.2 step for t > 0; the text
  negates for t < 0. It proves nothing else.
- **Scan.** Only `#print axioms`.
- **Compile.** Compiled on eventeo (`~/research/contrib-check-pr62-a/lean/`, made like the pr46-a directory, Mathlib
  fc4f59e). Systemd scope MemoryMax=7500M, MemorySwapMax=0, 13 GB available, `-DwarningAsError=true`: exit 0.
  Axioms: propext, Classical.choice, Quot.sound.

## Rule notes

Each brute-force script ran its `cert` processes under one idle `bash` wrapper, so the process table briefly held
3 compute processes plus 2 idle shells. Nothing of mine is running on the M4, eventeo or ivory.

# PR 52 (`contrib/lumen/mixed-bridge/`, issue 51): referee B

Read at `70e1f60` in the read-only clone. Working files: `contrib-checks/pr52/B/` (`FIRST.md` written before the proof
body was read). No contributed script was run (`audit.py`, `tests.py`, `reproduce.sh`, `finite.cpp` were read only);
all code is mine, from the mathematics. I did not read `pr52/A/` or `CHECK-A.md`.

## Verdict

- **Written part (j ≥ 19): PROVED AS STATED** (in the same sense as PR 50: conditional on the cited lemmas XII2 §0
  [C12], XII5 §0, Lemmas 1–9, XII8 §0 and Lemmas 1–3, whose hypotheses I checked against each use here).
- **Computed part (j = 14 … 18): PROVED AS STATED.** j = 14 CERTIFIED by my own independent exhaustive enumeration
  (`B/c14.out`, finished 21:09 UTC); j = 15 … 18 checked by reading `finite.cpp` only (method sound; not re-run by me).

**Statement that may be recorded.** For every j ≥ 14 and b = 4·3^j + 1 there is no nice number whose base-b digits
are two runs [a]^u[c]^v (u, v ≥ 1, a ≠ c). j ≥ 19 written (with a finite local table, 110 pairs (q, |t|) / 176 residues
mod 6561, recomputed here and equal to the Lean bit set); j = 14 … 18 by exhaustive end enumeration. It uses neither PR 50
nor the exact run nor any unrecorded result: checked by reading every citation (only XII2, XII5, XII8, and an adaptation
of XII14 §2 re-derived in the text and in `Reflection.lean`).

## Binding inequality at j = 19 (exact, `B/consts.py` → `consts.out`)

The binding condition is the **short test on the grid relation for d = 27** (§3, last row of the grid table, used to
force 3 | q): 7.1·d·|t|·q·D² ≤ m with d = 27, D = 4, q ≤ 430, |t| ≤ 2699:
7.1·27·2699·430·16 = 3.5597·10⁹ ≤ m₀ = 4·3¹⁹ = 4,649,045,868: **lhs/m = 0.7657 (margin 1.306)**; at j = 18 lhs/m = 2.297
(fails). The next-tightest m-dependent conditions at j = 19 are §4's N|t|/m bounds (.8709 of .3 for d = 4, .8281 for d = 1)
and the translation followed by the short test (.4916, .4132); at j = 18 these fail too (2.61, 2.48, 1.47, 1.24, and
§4 III off-grid 1.87). The contributor's NOTES name the translation as the obstruction at j = 18; it is one of five
failures there, and not the tightest at j = 19 (a presentational point, not an error).

**What changed from PR 50 (29 → 19).** PR 50 bound every off-grid frequency only by r < 1/γ² with γ ≈ .0014
(r < 520,000, |t| < 1.1·10⁷), then needed the large-displacement reset (factor 2592B) before a short test:
7.1·36²·2592·B·1.1·10⁷ ≈ 2.6·10¹⁴. Here the first pass keeps the square window whose gcd with m is known (g = 1, 4, 9),
and XII5 Lemma 9 bounds the mass of each nested subgroup {h : (m/K) | h}, K = 4·3^k (108·3^k): the telescoped off-grid
cost is < .427 / .493 / .45 even with every off-grid |U| as large as .0642 (.0214 for d = 27). So an off-grid frequency
with |U| ≥ .0642 must have r < 243 (r < 2187), giving |t| < 971 … 23,200 and q < 648 … 108·1458, and the short test applies
directly for d = 1, 4 (no reset; D = 36 or 9, the latter with an even centre modulus M = 4·odd), and after a translation
by J = 2m/27 (factor 2BdD = 216B or 54B, not 2592B) for d = 27. Off-grid excluded, a grid index must carry |U| ≥ .001
(.00023), which gives a short relation (q ≤ 14, 7, 430); then a second pass with the longer square (II only) finishes as
in PR 50. All constants below were recomputed.

## Step by step (my derivations; all agree with the text unless stated)

- **§1 windows.** Lengths and classes as in PR 50 (re-derived there and here). The low/high square formulas: I derived
  them independently from the b-adic expansion (low digits of n² are those of c²/m² exactly, since n·m ≡ −c mod b^v;
  digit at position K − 1 is ⌊(m+1)λ/m²⌋ with λ = −c²(1 − Km) mod m²; with λ = αm + β this is α + [α + β ≥ m], α = N_p,
  β = m − s, i.e. N_p + [N_p ≥ s]) and they agree with the text; y_p ≡ (s + 1) + [N_p − s]_m (mod b) is the lifted
  progression of step x² used in Lemma 9.
- **§2.** (2) and its progressions: for M = 2·odd, t even, (2) holds mod 2; for M = 4·odd, t ≡ 2 (mod 4), q even, H odd,
  t(2z − 1) ≡ 2 and 2(ηH + qW) ≡ 2 (mod 4), so (2) holds mod 4 for every z; the odd part needs 3 ∤ t. Correct. Even-r
  relations really have q = 2N even, H odd (nearest odd integer to 2NZ/m), N odd (p odd, e₀ odd), so t = 2NZ − mH ≡ 2
  (mod 4) since m ≡ 4 (mod 8). The short test and the translation identity F(k + J) − F(k) ≡ 2ηZ (mod m) for 27J = 2m:
  as in PR 50 (checked there); `Reflection.lean` states exactly these (below).
- **§3 off-grid bounds** (u₀ = .0642 ⇒ √r ≤ 15.58, r < 243; .0214 ⇒ r < 2184 < 2187): table rows recomputed:
  |t| bounds 969.9 < 971, 3262 < 3264, 6881 < 6900, 23,149 < 23,200; q bounds 162, 648, 648, 54·729, 108·1458.
  Short-test products 1.437·10⁹, 1.214·10⁹, 1.444·10⁹ (< 1.5·10⁹ as stated); translation + short 2.285·10⁹B, 1.921·10⁹B.
- **Lemma 9 use** (the point flagged in the assignment). Lemma 9 needs D | m/d, k = dD = K, and gcd(s, K) = g with
  g | d, s the square step. Here s ≡ x² (mod m) and K | m (K ≤ 4·3^15 needs j ≥ 15; 108·3^10 needs j ≥ 13), so
  gcd(s, K) = gcd(gcd(x², m), K) = g because g ∈ {1, 4, 9} divides K; and g | d in every row (1|1, 4|4, 9|27). The
  first-pass square is chosen of known class: II odd prime to 3 (g = 1), I and II-interior the even end (g = 4: x even,
  prime to 3), III an end of an odd 3‖x digit (g = 9). {h : r_h | K/d} = {h : (m/K) | h} ⇔ the 3-part of r is ≤ 3^k
  (r | m/d has 2-part dividing 4). The stated mass 2c_g(g + K/S)B − .5 is an upper bound for Lemma 9's
  c_g·N_K·bK/(m·n₂) − 1/2 with n₂ = ⌈S/2⌉, N_K = 1 + ⌊(S − 1)g/K⌋ (exact values at m₀: 5.5095, 7.5001, 7.5214, 7.9656,
  17.5427 against the table's 5.527, 7.501, 7.527, 8.206, 17.562). Outside bounds max((1 + r²/4S²)/√r, √(m/d)/S) at
  r = 3^(k+1): .001372, .004115, .000792, .000210, .002376 (table: .001372, .004116, .000793, .000210, .00238).
  Telescoped costs (Abel summation; valid since u_{i−1} − u_i ≥ 0 and the masses are upper bounds): .42565 < .427,
  .49249 < .493, .44124 < .45 (2b/S = 57.14 and 45.05). The second pass (II only) changes the square to the longer run
  and uses only Lemma 5's 2b/S, which needs no gcd: correct, as the text says.
  Test on real data (`lemma9.py` → `lemma9.out`): base 4·3⁸ + 1, real low-end square labels of 9 digits (g = 1, 4, 9),
  K = 36 … 972, windows S = 150, 450, random median subsets: Σ_{(m/K)|h} f(h/b)|P(h)|² ≤ (b/n)c_gN_K/n₂ in all 54 cases
  (max ratio .71).
- **Grid.** d = 1: r = 4, γ = .001 ⇒ |t| ≤ 1628 < 1630, q ≤ 14; d = 4: r = 1, |t| ≤ 287.8 < 292, q ≤ 7; d = 27: r = 4,
  γ = .00023 ⇒ |t| ≤ 2676 < 2700, q ≤ 430. .493 + 7·.001 = .5 and .45 + 215·.00023 = .4995 < .5. 3 ∤ q ⇒ 3 ∤ t ⇒ short test
  (M odd in every row: m/36, m/36, m/108). gcd(q, t) = gcd(q, m) from gcd(q, H) = 1; v₃(t) = v₃(q) since v₃(q) ≤ 5 < j.
- **§4.** (7) from 3 | q, 3 ∤ NH (distance from ½ℤ of an integer over q with 3 | q is ≥ 1/(2q)). r ≤ 354,294 = 2·3¹¹
  (d = 1), N|t|/m ≤ .2484; d = 4: .2613; |U| ≤ 1.7·10⁻⁵ < .0014 there; 1/√520000 = .001387. Costs .0434 < .044,
  .0561 < .057. III: inactive θ ≥ 1/(4q) needs 215·2700/m ≤ 1/1720 (ratio .215); active i are multiples of
  q/gcd(q, 2) (q | 2N, N = i/gcd(i, 4) | i), so A ≤ (π²/6)(57.44/|t|)² and |t| ≥ 340 gives .4971 < .5; off grid
  r ≤ 39,366 = 2·3⁹, N|t|/m ≤ .1555 < .25, |U| ≤ 1.4·10⁻⁴; r ≥ 3¹⁰ gives .004115 < .0042; .0042·45.06 = .1893 < .20.
- **§5.** Identical to PR 50 §4 with the same constants (.044, .057, .738, .091, .06499, .03499); totals recomputed
  .2584, .4900, .4904, .4947. Class logic re-derived: after I and II, both lengths < .13m so w > .07m; this rules out odd
  digits prime to 3, 9 | x odd (m/81 + 4) and 6 | x (m/36 + 4); both even impossible (n²(n + 1) ≡ 2 mod 4); one even is
  closed by II on the designated interior (X₇ for even a, X₁ for even c: the x² factor sits on the designated side).
- **§6.** w ≥ .0888m from .0888m + m/9 + 4 < L (holds for m ≥ 45,000; ratio .9996 at every j). Z values and their
  3-adic facts; A ≡ C (mod 3) from the square periods; A ≢ C (mod 9) from 27 | n and 5L − m ∈ {1, 2, 3, 4}; all as in
  PR 50 and as encoded in `Local.lean`.
- **Finite table** (`local.py` → `local.out`, my own code from (9)): q ∈ 3ℤ ≤ 430, 1 ≤ |t| ≤ 339, v₃(t) = v₃(q),
  gcd(q, t) = gcd(q, 4·3^j): **110 pairs** (max q 186, max |t| 96); closest value of A(q, t) to .30 is .29917 (q = 78,
  |t| = 84), .00083 away, so double precision cannot change the list; **176 residues** mod 6561; **54 roots** A mod 2187
  (all prime to 3); **956** ordered pairs agreeing mod 3 and differing mod 9; **32** after (3C − 2A)A²; **0** after
  (3A − 2C)C². **My residue set equals the Lean bit set bit for bit, my 54 roots equal `roots`, and my 110 (q, |t|) equal
  the 110 `rows` of `Local.lean`** (`cmplean.py`).

## Lean files (scanned, not compiled by me)

Scan of both files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: only the nine `#print axioms` lines. Finite checks use
`decide +kernel`.

- `Local.lean`: `root_table` (the A < 2187 with A³ mod 6561 in the bit set are exactly the 54 `roots`), `test`,
  `reduce_middle`, `in_table`, `no_pair` (as in PR 50, new table); `valid_table` (each of the 110 rows (q, t, G, v, x)
  has G·6561 | 3¹⁹, vq ≡ G and vt ≡ Gx mod G·6561, ±x in the set); `residue` (3¹⁹ | m and qz ≡ ±t mod m for a row ⇒ z mod
  6561 in the set); `square_constraint`, `digit_constraint` (from 729 | n²(n + 1), n ≡ 3(Au + Cv) mod 27,
  1 ≤ 5(u + v) − m ≤ 4), and `obstruction`: those inputs plus the four `reachable` congruences give False. It proves the
  last step of §6 from stated inputs; the generation of the rows from (9), and everything analytic, are outside Lean
  (as the contribution says).
- `Reflection.lean`: `raw`/`label` encode ⌊bF(k)/m⌋ mod b with Y = dW and C = 2m²·const; `pair` is the reflection
  identity under hX: qX = mζ + τ and hw: D(τ(2c − 1) + 2(ηζ + qY)) = mL (this is (2) with ζ = dH, τ = dt);
  `reflection`: η = ±1, D > 0, qD ≥ 4, m ≥ 10, 71|τ|qD² ≤ 10m ⇒ one of the pairs at ±qD, ±2qD collides (the 7.1
  criterion, either sign of τ); `translated`: 27J = 2m, (2) at modulus with factor 27D, 2ηZ = mR + s with |s| ≤ m/2, both
  i = 1 pairs at c and c + J distinct ⇒ |s| < 2·(m + 1)/m·27D|t|, i.e. (3). These match the text. The existence of
  centres inside the windows (room) and the application are in writing only.

## Computed part

What must be enumerated (derived in `B/FIRST.md` before reading §7): by [C12] u + v = L = ⌈b/5⌉, and a nice word has
u ≤ K(a) (high end) and v ≤ J(c) (low end); so a base is certified when max K + max J < L, or (their route) when every
high end is < E = ⌈.0888m⌉ and every low end ≤ m/9 + 4 (sum < L at j ≥ 14: 3,824,679 < 3,826,376 at j = 14).
Their split: digits prime to 3 both ends tested, 3‖x odd only the high end (low ≤ m/9 + 4 by the square period
m/g = m/9), 6 | x or 9 | x have g ≥ 36, ends ≤ m/36 + 4 < E: 13m/9 tests (27,634,932 at j = 14, matching NOTES).
`finite.cpp` (read, not run) certifies an end by a cube label equal to a square label at a solved position p ∈ [2, E − 3]
within one period (m/g ≥ m/9 > E), or by a repeated cube label among probes ≥ 512: every certificate found is a genuine
repeat; the label formula, the base constants and the Newton inverse (u ≡ 1 mod 3, and mod 8 when 2 | n) are correct;
64-bit bounds hold (2m² < 2^64 at j = 18). Its max probe count 1,595,201 at j = 14 (.0834m) agrees with my max K/m
≈ .0836–.0845 at j = 9 … 12.

My own enumeration (`B/endsc.c`, own derivation: exact b-adic low digits, exact fractional high digits with a proven
±1 bottom-carry margin, leading zeros skipped; computes J(x), K(x) for EVERY x in [1, m − 1]; digits 0 and m by hand:
c = 0 repeats 0 at position 0, c = m gives square digits 1, 0, 0, a = m gives top digits m, m): certified for
j = 5 … 12 on ivory (sum < L every time, so those bases have no two-run nice number either). **j = 14 (m = 19,131,876), every digit
x ∈ [1, m − 1], both ends, done on eventeo (`B/c14.out`):** `DONE J=14 m=19131876 L=3826376 maxJ=1034482 at 15943227
maxK=1595205 at 15943233 capped J:0 K:0 maxJ+maxK=2629687 < L`. So u ≤ 1,595,205 (.0834m < E = 1,698,911) and
v ≤ 1,034,482 (.0541m) for every digit, and u + v ≤ 2,629,687 < L = 3,826,376 (.687L): no two-run nice number at j = 14,
independently of §7 and of `finite.cpp`. My max K agrees with their max probe count 1,595,201. The extreme digits
are x = 5m/6 − 3, 5m/6 + 3 (odd, 3‖x). j = 15 was queued and cancelled at the director's request (referee A's run
covers it); j = 16, 17, 18 not re-run by me.

## Gaps

None found in the written part.

## Slips (none affects the result)

1. NOTES "Kill rules": the translation is named as what fails at j = 18; five m-dependent conditions fail there, and at
   j = 19 the tightest is the d = 27 grid short test (.766 of m), not the translation (.49).
2. §3 "Its two median factors have at most 1 + ⌊(S − 1)g/K⌋ indices in each permitted class": true with XII5's
   convention (S positions, n₂ = ⌈S/2⌉); under §1's own wording "2S − 1 consecutive positions" the count would be
   1 + ⌊(2S − 2)g/K⌋ with n₂ = S, and the stated mass 2c_g(g + K/S)B − .5 still bounds it. Notation only.
3. §4 "summing the first ten inverse squares and bounding the rest by 1/10" gives 1.5498 + .1 = 1.6498 ≤ 1.65: fine.
4. §1 low-end cube labels at positions 0, 1, 2: the plain form ⌊(m + 1)λ/m³⌋ (used by `finite.cpp` from k = −1) omits a
   term c³/b^(K−1) that is not < 1 there; I proved exactness only from position 3, but found no mismatch at positions
   0 … 3 for every digit of j = 3 … 8 (`lowpos.out`). Cited form (1) covers it; no effect.

## What I recomputed and tested (all own code, in `B/`)

1. **End-digit formulas** (`ends.py check`, `check.out`): my low (b-adic λ form) and high (fractional-expansion μ form)
   digits against big-integer digits of real n², n³, b = 4·3^j + 1, j = 2 … 5, 300 random words each (a, c, u, v):
   0 mismatches except c = m (the formula is not claimed there; c = m has end ≤ 2 by hand: square digits 1, 0, 0).
2. **C enumerator vs Python** on every digit of j = 5, 6: identical J(c), K(a) lists (`c5.all`/`p5.all`, `c6.all`/`p6.all`).
3. **Conclusion, exact search** (`search.py`, `search.out`): j = 1 … 4 (b = 13, 37, 109, 325), every (a, c, u, v) not
   excluded by my certified end bounds checked in full by big integers (189, 3308, 7981, 12,685 words): no nice word.
4. **Conclusion by my end enumeration** (`endsc.c`, `ends-small.out`, `c8.out` … `c12.out`): for j = 5 … 12 the
   certified bound max K(a) + max J(c) < L already excludes every two-run nice word (sums / L: .86, .80, .75, .70, .72, .69,
   .71, .69 for j = 5 … 12). The longest ends belong to odd 3‖x digits next to 5m/6 (x = 5m/6 ± 3, ± 9);
   max K/m = .0845, .0845, .0841, .0836 at j = 9 … 12, below §7's E = .0888m; max J/m ≈ .054, below m/9.
5. **Lemma 9 on real labels** (`lemma9.out`), **finite table** (`local.out`, `cmplean.py`), **all m-dependent
   inequalities at j = 18, 19, 20** (`consts.out`): as reported above.
6. **Low cube labels at positions 0 … 3** (`lowpos.out`): plain λ-form exact for every digit, j = 3 … 8.

## Not checked

- Lean compilation (referee A's task).
- The cited lemmas (XII5 Lemmas 1–9, XII8 Lemmas 1–3, XII2 §0) beyond their hypotheses and the forms used; XII5
  Lemma 9 was additionally tested on real labels (above).
- j = 15 … 18 of the computed part by my own code (j = 14 done; see above); the minorant/certificate chain end to end on a real word (none exist).

## Rule breaches

Nothing else. ivory: light checks only, niced, one at a time, nothing under /tmp or /dev/shm. eventeo: one process (`nice -n 15`,
`ulimit -v 2000000`, detached), in `~/research/contrib-check-pr52-b/`; I stopped only PIDs I had recorded (my j = 13 run
1317016 and its parent, and my first j = 14 attempt 1322646, to restart it with progress output; then my runner 1323085 on the director's
instruction so that j = 15 never started; the j = 14 worker 1323088 finished by itself). Other agents'
processes on eventeo were seen in `ps` (by directory) and not touched.

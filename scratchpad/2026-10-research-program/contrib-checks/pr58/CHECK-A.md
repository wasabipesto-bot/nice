# PR 58 (`contrib/lumen/three-dyadic/`, issue 57): referee A

Read at `58b6910` in `~/projects/niceness-conjectures/contrib/lumen/three-dyadic/` (PROOF.md, NOTES.md, Centres.lean,
Local.lean read in full; bounds.py, verify.py read for format and set definitions only; bridge.cpp, sweep.py,
tests.py, reproduce.sh not run, not used, not copied). No contributed program was run. Working files:
`contrib-checks/pr58/A/` (FIRST.md written before the proof was read; check58.py, numerics58.py, sweep58.py,
ends58.py, brute_list.py, Axioms58.lean and their outputs `*.out`, `lean-compile.log`). Computation on eventeo in
`~/research/contrib-check-pr58-a/` (one niced process at a time, `ulimit -v 2000000`).

## Verdict

- **23 ≤ i ≤ 57: PROVED AS STATED.** The necessary list (§§1–4.2) re-derived and every constant recomputed exactly;
  the finite computation re-run **in full at every exponent 23 … 57** by my own generator and certifier: my list
  equals the contribution's count at every exponent (148,861 at i = 23, 24; 877 at 25 … 57; 326,663 in all), every
  one of the 653,326 ends is certified below E′ by an exactly recomputed repeated label (0 uncertified ends), and at
  every exponent every pair (digit whose high end my search left ≥ E) × (digit whose low end it left ≥ E) has equal
  digits (0 unequal pairs).
- **i ≥ 58: PROVED AS STATED.** §5 constants and the second table (10, 5, 3 entries) recomputed and equal; §6
  constants recomputed; the 32 interval certificates of §7.1 recomputed with my own exact code (32/32, all κ = 0,
  max k₀ = 5, shortest interval 0.0156 > 0.01); the period-one argument derived (data identical at i = 58 … 90) and
  the conclusion tested by direct modular powers at i = 58 … 63, 80, 100, 179, 300 (all 32 ends + x = 3, m − 3 have
  a repeated label in the E-window); §8 recomputed (mod 128: 6 roots, only the 6 diagonal pairs; mod 64: 4 unequal
  pairs survive, as NOTES says) and brute-forced at i = 7 … 16.
- **Lean: compiled** (Centres exit 0, Local exit 0, my axiom file exit 0; no warnings or errors printed). Auxiliary
  lemmas only (see below).

No gap found. Slips: none that change a line of the argument; remarks below.

## Statement that may be recorded

For every i ≥ 23, base b = 3·2^i + 1 (m = b − 1) has no nice two-run number n = [a]^u[c]^v (u, v ≥ 1, a ≠ c,
a ≠ 0; XII2 §0). Precisely: with E = ⌈.084m⌉, E′ = ⌈.116m⌉, no digit has a high or low end of length ≥ E′, and a
digit with an end ≥ E is of the form 3A with A odd and 9A³ ≡ ±3 (mod m) or (i ≥ 58 argument) in the d = 3 table;
the finite computation (i ≤ 57) and §8 (i ≥ 58) show the high-end and low-end survivors are equal digits. (As a
by-product the one-run case [a]^L is also excluded, since L ≥ E′ and no end reaches E′; this is not part of the
claim.) Computed parts as listed under "What I recomputed".

## The two-threshold logic (attack point 1)

L = ⌈b/5⌉ ≥ ⌈m/5⌉ ≥ ⌈.084m⌉ + ⌈.116m⌉ − 1 = E + E′ − 1 (two ceilings of reals summing to m/5 exceed ⌈m/5⌉ by at
most one). So if u ≤ E − 1 then v = L − u ≥ E′, and symmetrically. Exactly checked at every i = 23 … 199
(`numerics58.out`; the slack L − (E + E′ − 1) is 0 at i = 23, 24 and 1 from i = 25 on: tight, but true). Hence once
no end reaches E′, both u ≥ E and v ≥ E, i.e. a has high end ≥ E and c has low end ≥ E. What is concluded about a
digit with an end in [E, E′): nothing directly; it is only placed in a "retained" set for that side, and the
contradiction comes from a ≠ c: for i ≤ 57 the retained sets of the two sides have no unequal pair (computation);
for i ≥ 58 both digits are 3A, 3C with A, C odd and §8 forces A = C. "Equal digits" is excluded by the definition:
XII2 §0 defines a two-run word with a ≠ c.

## Retained digits (attack point 2)

Which digits have long ends: every end my certifier could not close at E is a digit x = 3y with 9y³ ≡ ±3 (mod m)
(equivalently x³ ≡ ±9 mod 3m; the q = 1, |t| = 3 entry of the d = 3 table — the very entry for which §6 needs E′).
There are exactly two such digits per exponent (x and m − x). They are really long, not an artefact:

- exact low end at **i = 25, x = 42,020,583** (9y³ ≡ −3), by b-adic long division of x²/m² and −x³/m³ with no formula
  from the proof: the first repeated digit occurs at length 10,796,274, so the low end is 10,796,273 = 0.1073m, above
  E = 8,455,717 and above m/10, below E′ = 11,676,943 (`ends.out`).
- every digit of base 3·2^i + 1 by long division at i = 9 … 13 (`ends.out`): ends ≥ E occur only at i = 9
  (x = 1305: low 140, high 157; E = 130, E′ = 179) and i = 12 (x = 4377: high 1080; E = 1033, E′ = 1426), both of the
  9y³ ≡ 3 class, and both below E′. So a single-threshold test at E (or m/10) cannot work in this row; E′ is needed.

Every surviving pair has equal digits: at i = 36 my search retains x = 13,144,871,193 on both sides (the
contribution reports i = 25, 31, 36 with a common digit; at 25 and 31 my cube–cube search closed the other side at
E). The retained sets depend on the search; the conclusion only needs that whatever is retained pairs to equal digits.

## Step-by-step check of the written part

**§1.** g = gcd(x², m) ∈ {1, 4, 3} for an end ≥ E: l ≤ m/g + 4 and m/12 + 4 < E (exact, all i ≥ 23), and 16 | g if
4 | x, 12 | g if 6 | x. Rows (d, K, ρ₀, w) re-derived: x = y (d = 1, Z = y³), x = 2y (d = 8, Z = y³), x = 3y with y
odd, 3 | y allowed (d = gcd(27y³, m) = 3, Z = 9y³, s ≡ 9y², s/g ≡ 3y²). Interior segments: with a = 3A, c = 3C the
coefficient sums are ±a²(3c − 2a), ±c²(3a − 2c) (as in PR 54 reports), = ±27A²(3C − 2A); gcd with m is 3, so d = 3,
Z₇ = 9A²(3C − 2A), Z₁ = 9C²(3A − 2C), odd multiples of 9, K = 3. The sign η does not matter later (the signed list
is symmetric). XII8 Lemma 3 itself (W integral) not re-read; relied on via the third readings.

**§2, integer test.** Re-derived: (2) solvable with step M/4 (left side ≡ 2 + 2 mod 4, slope 2t with 2-part 4);
F(z + jqD) − F(z − jqD) ≡ jdD·(left side of (2)) + 2ηjDτ/m ≡ 2ηjDτ/m (mod m) since dD·M = m; the β-difference
mod ½ term by term (−(Dτ/m)(3qD/2 − ηβ)); the remainder ≥ 4βD|τ|/m (3qD/2 ≥ 6 ≥ 5β) and ≤ ¼ because
4D|τ|(3qD/2 + β) = dD|t|(6qD + 4β) ≤ 7.1d|t|qD² when qD ≥ 4. M = m/12, m/24, m/6 are powers of two.
**Half-integer test (d = 8).** Re-derived both identities; with dD = 72 and M = m/24, dD(tz + H) = 3m(tz + H)/M, so
h = 3(tz + H)/M as written (the only change from nine-dyadic); remainder strictly between 3βD|τ|/m (qD ≥ 9 > 4β)
and ½ (9·8·200·(47·9 + β) ≪ m); room M + 3qD ≤ E − 6 at i = 57 and 58.

**§3.** T = ⌊(E − 5)/2⌋ = 1,056,962 at m₀ = 3·2²³, T/m₀ = 0.0420 ≥ .04199; 2b/T = 47.619 < 47.7. Inversion,
exact (4th powers): odd r ≤ 3, γ = .0442: mθ ≤ 82.24 ≤ 83; d = 3, r = 1, γ = .0626: mθ ≤ 30.31 ≤ 31; even r: the
largest even divisor of m/d below the cutoff is 384, 384, 128; |t| = 2mθ ≤ 6258.8 < 6300 and 2307.1 < 2310 (the
d = 3 margin is thin but exact); θ < .001 in all cases (θ⁴ ≤ 1.5·10⁻¹⁵); sin(π/1000) ≥ 3.14/1000 by an enclosure.
Odd r: h = jm/K, 1 ≤ j < 2K, N = j/gcd(j, K/d), r = (K/d)/gcd(j, K/d): N ∈ {1, 2, 4, 5} (d = 1), {1, …, 47} \ 3ℤ ∪
{1, …, 15} (d = 8), {1, …, 5} with r = 1 (d = 3). Correct.

**§4.1, nested subgroups.** The layering argument re-derived (u_k decreasing; a frequency first entering subgroup k
has r ≥ 2^k, so |U| < u_k; the telescoped sum with Lemma 9's masses). Subgroup k = multiples of m/(K·2^k) because
r | K2^k/d ⇔ 2-part of r ≤ 2^k (K/d carries the 3-part of m/d); Lemma 9 with divisor K2^k/d, which divides m/d
(K2^k | m for k ≤ 16 < i − 3); its hypothesis gcd(s, K2^k) = g holds: g = 1 trivially; g = 4: s ≡ 4y² with y odd
prime to 3; g = 3: s ≡ 9y² and gcd(9y², 3·2^k) = 3 (also when 3 | y). For the interiors the square window belongs
to an end digit 3A (g = 3) and the interior has d = 3, so g | d as Lemma 9 needs. u-conditions checked exactly for
every k from k₀ to last + 1 ((1 + 4^k/4T²)² < 2^k u_k², m/d < u_k²T², 2^k < T). **Costs at m₀** (text form
M_k = 2c_g(g + K2^k/T)β − ½ / exact N_k = 1 + ⌊(T − 1)g/(K2^k)⌋): d = 1: **0.47544** / 0.47508 (claim < .476);
d = 8: **0.45246** / 0.44730 (< .453); d = 3: **0.46132** / 0.46102 (< .462); all < ½ − 8/b³. They decrease in m.

**§4.2.** Three centres (d = 1, 8): P = M/4 = m/48, m/96; room 3P + 2qD ≤ E − 6 (1,609,704 and 860,154 against
2,113,924 at m₀); 2ε = 4βdD|t|/m = .0120, .0240 < ⅓; XP²/m = Zm/(16dD²) = Z·2^{i−8}/3 (d = 1, D = 12) and
Z·2^{i−7}/3 (d = 8, D = 3): exact denominator 3 since 3 ∤ Z (checked at i = 23, 24, 57, 58, 100). Two centres
(d = 3, P = m/24): room 2P + 2qD = 2,103,292 ≤ 2,113,924 (0.5 % margin); 16β(F(k + P) − F(k)) = bZ(2k + P − 1) + 2Z
+ 2Z/m re-derived, first term odd, H′ odd, t′ = 16mδ, |t′| < 192β|t| ≤ 443,520.02 < 444,000. Integer test with
q = D = 2 on 2Z = mH′ + t′: 7.1·3·444000·2·4 = 7.57·10⁷ ≤ m from i = 25 (1.006·10⁸), not at 23, 24 (the exact form
4D|τ|(3qD/2 − β) = 5.33·10⁷ also fails at 24): so keeping (6) at i = 23, 24 is necessary as the text says.
"Different from PR 56": with one factor 3 in m the three-centre obstruction has denominator 3 (not 9) and d = 3 can
only afford two centres (3m/24 > E); the multiplier becomes 16 and the step m/24 — checked as above.

**§4.3, the list's size.** For each (c, t) the congruence c·y³ ≡ t (mod m), y odd, has at most 2^{v₂(c)} solutions
y mod 2^i (unique odd cube root) and is a single condition mod 3, so the list size is bounded independently of m:
(5) gives 158 (d = 1) + 685 (d = 8) + 34 (d = 3) = 877 at every i, and (6) adds 147,984 at i = 23, 24 (|t′| <
444,000, t′ ≡ 18y³: v₂ = 1 and 3 | t′, y < 2^i: two lifts per t′). Total 148,861 / 877, equal to the table.

**§5 (m₁ = 3·2^58).** Even r: |U| ≥ .0012 ⇒ r < 700,000 (exact at 57, 58); mθ < 5.5·10⁶; integer test conditions
7.1d|t|qD² ≤ m with q < 4d·700000: ratios .036/.146/.009 (d = 1/8/3) at i = 58, .073/.291/.018 at i = 57; room
M/4 + 4qD ≤ E − 6. Odd r: 47·.009 + 47.7·.0012 + 8/b³ = 0.48024 < ½; |t′| < 200 (mθ ≤ 182.2). gcd(q, t) = gcd(q, m)
from gcd(q, H) = 1; v₂(t) = v₂(q); 3 | t for d = 3 (3 | Z), 3 ∤ t for d = 1, 8 when 3 ∤ q. (7): the Fejér bound
D_T(z) ≤ (T sin πz)⁻², 1/(3.14·.04199) = 7.584 < 7.59, C(3) = .578 ≥ 1/√3, error < .06. **Second table recomputed**
with my own code (f by rigorous sine enclosures, all |t| ≤ 200 scanned, not stopping at the first failure):
d = 1: q = 1, |t| ∈ {1, 5, 7, 11, 13, 17, 19, 23, 25, 29}; d = 8: (4: 4, 20, 28), (8: 8), (16: 16); d = 3: (1: 3, 9),
(3: 3) — **10, 5, 3 entries, identical to the text**, and the passing |t| are an initial segment (no later |t|
passes). Rational cubes: |t|/(qρ₀) = 1 exactly for (1,1), (4,4), (8,8), (16,16) and (d = 3) (1,9); the others
(5, …, 29; 5, 7; 1/3, 1/9) are not cubes.

**§6.** Recomputed for every non-cube entry at i = 58: room E₀ − 7 − 2qλH₀ ≥ cm; |δ(0)| ≤ 0.3 (d = 1, |t| = 5, the
worst), 0 (d = 8), **0.9825 < .983** (d = 3, q = 1, |t| = 3) and 0.3275 (d = 3, q = 3); v < .00031 / .003;
δ⁺ − δ⁻ ≤ 0.9828 < .9837; arc N₀(1 − 0.9828) − 8 > 4lR = .016N₀; l(2S + 2) ≤ E − 3. M ≥ 0.00392 > .003; separation
(16²·81 + 27·29²)·3000³ < 2^55 (true maxima q²ρ₀² = 729, w³t² = 841 are smaller); (10): 1.25²·256·10⁻⁴ < 1; the
final positivity ((H₀/P)(S/P)M√P)² with floors minus one = 5.19 at P = 2^55.

**§7.1.** Shapes re-derived: y³ ≡ ε (mod m/q) ⇒ y ≡ ε; x = αm + e, e = ±1 (q = 1, α ∈ {0, 1}) or e = ±2 with
α = 2h/q, h odd < q/2, q = 4, 8, 16 (h odd because H = h(y² + εy + 1) must be prime to q): 2 + 2·(1 + 2 + 4) = 16
shapes. I re-derived start, off, cut (the square carry thresholds s and m − s), the cube decomposition F(k) = A(k)
+ {z} + ε(k) (with (X − e³)C(k,2) ≡ 0 mod gl although 3αg can be ½-integral; c₁·l integral, 2gl | R), and the
matching condition off + gp₀ + a₀ ≡ ⌊z⌋ + c₀ (mod gl). **32 certificates recomputed** in exact rationals
(`sweep58.py`, my own search over k₀ < 512, p₀ < 8, a₀, c₀, shift): 32/32 found, κ = 0, max k₀ = 5, shortest
interval 0.0156 (x = m/8 + 2, low) > .01. Hitting: increments of sign e, |·| < 32R√m (1.8·10⁻⁵m at i = 58),
total span R²J(J − 1)/2 ≈ 2m > m. **Period one** (my derivation): for α with denominator ≤ 8 and gl ≤ 32,
replacing m by 2m changes α²m, α³m, α³m², 3α²em by multiples of gl once 2^14 | m, and r₀ = {2αe}, cut, start do not
depend on m; so the certificate data (r₀, B mod gl, off, cut, ⌊z⌋ mod gl, {z}) are the same at every i ≥ 14 (I
checked equality at every i = 58 … 90); the m-dependent parts (|ε| < 10⁻⁴, increments < .001m, span > m) only
improve. The row 9·2^i needed period six because there the denominators of α involve 9 and m/9 enters; here the only
odd factor of m is the 3, which never enters the shapes. **Direct test**: at i = 58 … 63, 80, 100, 179, 300, every
one of the 32 ends has an actual cube/square label equality inside the E-window, both with random cube positions
and in the §7 regime (|k| ≤ 2√m, k ≡ k₀ mod 512).

**§7.2.** 9y³ ≡ ±9 ⇒ y ≡ ±1 (mod 2^i), x ∈ {3, m − 3}. x = 3: D(−2) = y₈ = 81 and D(2) = y₄ = 27 checked by direct
labels at every tested i; x = m − 3: m ≡ 3 or 6 (mod 9), the choice of h, and p = (W ± 15)/9 ≤ m/18 + 2 < E − 3
re-derived; direct matches found at both ends at every tested i.

**§8.** Signed list: q = 1 gives 9A³ ≡ ±3, ±9 (mod m), q = 3 gives 27A³ ≡ ±3, i.e. 9A³ ≡ ±1 (mod 2^i); the same for
Z₇, Z₁. Mod 128: roots 1, 41, 51, 77, 87, 127 (= `Local.roots` by its definition, slopes {1, 3, 9, 119, 125, 127} =
±1, ±3, ±9 mod 128), only the 6 diagonal pairs pass; mod 64: 4 unequal pairs survive (as NOTES). Lift: equal
residues mod 128 ⇒ the same signed representative (six distinct residues mod 128) ⇒ 9A³ ≡ 9C³ (mod 2^i) ⇒
2^i | (C − A)·9(C² + CA + A²), second factor odd ⇒ A = C. Brute force at i = 7 … 16: never an unequal pair.

## The finite computation, re-run at every exponent (attack point 3)

My own programs (written from the mathematics): `check58.py gen` (2-adic bit lifting of the odd cube root and CRT
with the residue mod 3; rows (5) with N-sets and bounds 83/83/31, and (6) 18y³ ≡ t′, |t′| < 444,000, at i ≤ 24);
`check58.py run` certifies each end: square–cube pairs by inverting the §1 square progression at ≤ 4,400 cube
positions, then cube–cube pairs u, u + w with Xw small mod m; every certificate is re-checked independently
(windows: squares [2, E − 3], cubes [2, E − 5] high, [−E, −1] low; labels by the binomial formula, not `pow`). An
end not closed at E goes to the retained set of its side and is then certified in the E′-window. Label formulas
tested against long division / b-adic division for every x at m = 24, 48, 96, 192 (34,888 labels, 0 mismatches,
including the §1 forms yₚ = Nₚ + [Nₚ ≥ m − s] / [Nₚ ≥ s]). `brute_list.py` tests every x < m at i = 23 directly
against the conditions: 148,861 digits, list hash 9569194930467049854, identical to the generator's (`A/brute23.out`).

| i | listed (mine = text) | ends: square–cube | cube–cube | retained high | retained low | unequal pairs | uncertified at E′ |
|---|---|---|---|---|---|---|---|
| 23, 24 | 148,861 each | 297,720 each | 2 each (m − 2) | – | – | 0 | 0 |
| 25 | 877 | 1,751 | 3 | – | 42,020,583 | 0 | 0 |
| 26, 29, 30, 34, 35, 40, 42, 44, 47–57 | 877 each | 1,752 | 2 (m − 2) | – | – | 0 | 0 |
| 27, 28, 37, 39 | 877 each | 1,751 | 3 | – | – | 0 | 0 |
| 31 | 877 | 1,751 | 3 | – | 6,182,481,639 | 0 | 0 |
| 32 | 877 | 1,751 | 3 | 259,969,305 | – | 0 | 0 |
| 33 | 877 | 1,752 | 2 | 12,624,932,583 | – | 0 | 0 |
| 36 | 877 | 1,752 | 2 | 13,144,871,193 | 13,144,871,193 | 0 | 0 |
| 38 | 877 | 1,752 | 2 | – | 13,144,871,193; 811,488,849,639 | 0 | 0 |
| 41, 43 | 877 each | 1,752 | 2 | 3,311,679,754,521 | – | 0 | 0 |
| 45 | 877 | 1,752 | 2 | 82,476,516,954,393 | – | 0 | 0 |
| 46 | 877 | 1,752 | 2 | – | 23,076,599,312,103 | 0 | 0 |

Totals: 326,663 digits, 653,326 ends, 77 by two cubes (text: 71; different search), 12 ends needed E′ (text: 20).
Every retained digit is 3y with 9y³ ≡ ±3 (mod m). Rows per exponent: 158 / 685 / 34 by (5), plus 147,984 by (6)
only at i = 23, 24. Full line per exponent with list hashes: `A/runall.out`. Run time 3.5 min on eventeo.

The contribution's own run cannot be compared certificate by certificate (its stream is a pipe); I compared counts,
set definitions (`verify.py`'s candidate sets: N-sets, bounds 83/31/444,000, c = 18 for (6), lifts with the digit
bound) and the retained-digit class.

## Lean

Both files byte-identical to the contribution (sha256 c283b5bb…f2b456 Centres, 80c49339…71df2 Local). Scan for
`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit except the `#print axioms` lines. `Local.test` uses
`decide +kernel` (kernel reduction, no extra axiom). Compiled on eventeo in `~/research/contrib-check-pr58-a/lean/`
(links to the resolved packages as in the PR 56 package; Lean 4.36.0, Mathlib fc4f59e5 as NOTES names), one attempt
at 13 GB available, each file in a systemd user scope MemoryMax=7500M MemorySwapMax=0 under
`flock ~/research/pr-lean.lock`, `lake env lean -o build/F.olean src/F.lean`: **Centres exit 0, Local exit 0**, and
my `Axioms58.lean` (imports both) exit 0, 28 s in all (`A/lean-compile.log`):
`diagonal`, `test`, `triple`, `translate`, `pair`, `stable`: [propext, Classical.choice, Quot.sound]; `second`:
[propext, Quot.sound].

What they prove: `Centres.lean` — `raw m X k = (m+1)X(m²k(k−1) + 2mk + 2)` (= 2m³·βF(k) at an end), label
`(u/M) mod b`; `stable`/`outside`/`small` (rounding); `pair` (the reflection identity of §2 given qX = mζ + τ and
D(τ(2c − 1) + 2ζ) = mL); `second` (second difference 2m²(m+1)XP²); `triple` (three misses with the same drift d,
|6d| < M, and 3(u − 2v + w) = M·N force 3 | N — the order-three obstruction of §4.2); `translate` (two misses at k
and k + J, 24J = m, X = 3Z, give |2m²(2Z − mH)| < 16|d| with H displayed — (6) before the oddness of H′, which is
outside Lean). `Local.lean` — `diagonal`: for i ≥ 7, odd 0 < a, c < 2^i with 9a³, 9c³, 9a²(3c − 2a), 9c²(3a − 2c)
each ≡ one of ±1, ±3, ±9 (mod 2^i), a = c: exactly §8's final step, including the lift. Not in Lean: the windows,
the Fourier/subgroup bounds, the necessary lists, the tables, §6, §7, the finite computation, and any statement about
nice numbers (the conjecture package is not imported).

## Remarks (no gap, no slip affecting a conclusion)

1. Two-threshold slack is 0 at i = 23, 24 (L = E + E′ − 1 exactly): still sufficient (v ≥ L − E + 1 = E′).
2. Every inequality of §§5–7 that is stated "at m₁" also holds at i = 57 (positivity² 2.59, separation ratio 15.4,
   integer-test ratio .291); the binding ones fail only at i = 55 (positivity² 0.65, integer test d = 8 ratio
   1.17). So i ≥ 58 is conservative; the overlap with the finite range is harmless. Not recorded beyond the claim.
3. §6.3's constant (16²·81 + 27·29²) is not the maximum of q²ρ₀² + w³t² over the entries actually used (729 + 841);
   it is a valid, larger bound.
4. The retained sets (and the counts 71 / 20 of the text) depend on the certificate search; only "0 uncertified at
   E′" and "0 unequal pairs" carry the proof, and both hold in my run.
5. The text's "both inequalities of the integer test hold at m₁ and improve thereafter": the second ("room") is
   M/4 + 4qD ≤ E − 6 with q up to 4d·700000: checked.

## What was not checked

- XII5 Lemmas 3–9, XII2 §0, XII8 §0 and Lemma 3 were not re-proved; I checked each use here (modulus 3·2^i, divisor
  K2^k/d in Lemma 9 with gcd(s, K2^k) = g, two thresholds) and rely on the third readings for the lemmas themselves.
- The completeness of the list was checked by my re-derivation, and the generator against direct enumeration of
  the conditions at i = 23 (equal sets); brute force over all digits of real bases only at i = 9 … 13 (outside the claim).
- The analytic table (7) uses floating-free rationals but sines by Taylor enclosures; π by 3.14159265 < π < 3.14159266.
- The contributed programs were read, not run.

## Rule breaches

None. One process of mine at a time on eventeo (check58 run, then sweep58, then ends58 chain, then the Lean compile,
then brute_list); ivory used for seconds-long checks only, nothing under /tmp.

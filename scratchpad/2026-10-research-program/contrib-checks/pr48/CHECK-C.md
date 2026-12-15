# PR 48 (`contrib/lumen/ternary-ends/`): third independent reading (referee C)

Read in the working copy at `48838db`. Working files: `contrib-checks/pr48/C/` (FIRST.md, local.py/local.out,
reflect.py/reflect.out, search.py, ends.py; eventeo outputs copied as run.out, ends.out, lean.out). I did not read
`pr48/A/`, `pr48/B/`, `CHECK-A.md`, `CHECK-B.md`, and ran no contributed script.

## Verdict (written part, e ≥ 19): PROVED AS STATED

Recordable statement: **for m = b − 1 = 3^e with e ≥ 19 there is no nice two-run number n = [a]^u[c]^v (any digits
a ≠ c, any split u + v = L, both orientations).** The proof does not claim, and does not use, that every end is short:
it uses "end < E = ⌈.0888m⌉" for units only and "end ≤ m/g + 4 ≤ m/9 + 4" for multiples of 3. The computed part
(e = 16, 17, 18) was NOT re-run by me.

No gap found. Slips: none that changes anything (see §6).

## 1. Hidden hypotheses in the cited proofs, for m = 3^e (proofs read, not only statements)

- XII2 §0 [C12] reduction (u + v = L, v ≤ J(c), u ≤ K(a), forced digits are actual digits): base-generic, no arithmetic
  of m used. Lemma N(i) (cube digits as ⌊b{F(k)/m}⌋): uses only b ≡ 1 (mod m) and gcd(m³, b) = 1. Clean.
- XII5 Lemma 1 (square digit forms): generic; the b | x² carry is at k = 1 only, avoided (p ≥ 2). Clean.
- XII5 Lemma 2 (windows): generic; gives 2T − 1 ≤ m/g. Clean.
- XII5 Lemma 3 (minorant f, F, ε_b < 8/b³): no m arithmetic. Clean.
- XII5 Lemma 4 (median split), Lemma 5 (mass ≤ b/n₂): uses only distinctness of the a_i, b_j. Clean.
- XII5 Lemma 6 (certificate): uses only square–square and square–cube distinctness. Clean.
- XII5 Lemma 7 (expansion, |c_t| = r^(−1/2)): proof uses only gcd(a, r) = 1 and the parity of r; it is the
  modulus of a quadratic Gauss sum computed by squaring, never its value, so nothing degenerates at r = 3^j. Clean.
- XII5 Lemma 8 (two bounds): generic; with the PR's linear term the proof goes through verbatim (I re-derived
  rβ = pW + ηpZ/m for h/m = p/(dr); r odd so no half shift; at r = 1, h = jm/d with j < 2d NOT necessarily prime
  to 3, |U| = D_T(jZ/m) exactly). Clean.
- XII5 Lemma 9 (subgroup mass): needs g | k (here 9 | 27·3^10, 1 | 3^10) and the identity {r_h | D} = {n | h},
  prime by prime, no primality of m. Clean. I recomputed 5.5069 (< 5.51) and 17.5618 (< 17.57).
- XII8 §0 table and Lemma 1 (digit away from junctions): needs b ≥ 8 and m ∤ σ only. Clean.
- XII8 Lemma 2 (square segment = lifted AP, period m/gcd(B, m)): generic. Clean.
- XII8 Lemma 3 (a)(b)(d): generic (the identity C(f−1−k,2) = C(k,2) − (f−2)k + C(f−1,2) and the exponent bookkeeping);
  only (c) uses m = G·M and the PR does not use (c). With a = 3A, c = 3C every Y_f is a multiple of 27, so the
  linear coefficient c₁ = −Σ Y_f(f − 2) is too; X₇ = 27Z₇, X₁ = 27Z₁. Checked on real words (§4 below). Clean.
- XII14 §2 (Lemma W): its Step 2 DOES use that P is an odd prime (P ∤ 2τ). The PR replaces this by: centre
  condition modulo m/D with dD = 27, divided by d, leaves 2t (3 ∤ t) as the coefficient modulo m/27 — invertible.
  I re-derived it (§2 below). The rest of Lemma W (Steps 3–6) is generic. Clean after the replacement.

## 2. Re-derivations

**Two-centre reflection (§2).** With F(k) = X·C(k,2) + dWk + ηXk/m + const, X = dZ, qZ = mH + t:
F(c₀+j) − F(c₀−j) = Xj(2c₀−1) + 2dWj + 2ηXj/m; at j = iqD this is iD[τ(2c₀−1) + 2ζ] + 2ηiDτ/m with
τ = dt, ζ = d(ηH + qW). Under (3) the bracket times iD is a multiple of m. (3) modulo m/D divided by d is
t(2c₀−1) + 2(ηH + qW) ≡ 0 (mod m/27): one class modulo m/27 because 3 ∤ t. The difference at the left ends is
D[dmH(2c₀−3qD−1) + hm]/2 − 3τqD²/2 + ηDτ/m; times B₀ = b/m the first part is b·(integer)/2 ∈ ℤ (b even), so the
residue modulo 1/2 is −(Dτ/m)(3qD/2 − ηB₀), between 2ε and 1/4 under qD ≥ 4 and 7.1|τ|qD² ≤ m (4(3/2 + B₀/4) < 7.1,
3qD/2 ≥ 6 > 5B₀). Translation: F(k + m/27) − F(k) = Zmk + Zm(m/27 − 1)/2 + Wm + ηZ ≡ ηZ (mod m) because m/27 is odd
and the quadratic and linear coefficients are multiples of 27; B₀ηZ ≡ ηZ/m (mod 1). All exact-checked on random
data (reflect.out: 7,902 identity checks, 0 failures; 171 synthetic instances of the first test's hypotheses, in
none were both pairs non-collisions).

**Mismatch modulo 3 and 9 (§5).** Square segments [v, min(2v, L)) and [max(2v, L), L+v) have above-sums
c(c−2a) = 9C(C−2A) and a(2c−a) = 9A(2C−A); if A ≡ −C (mod 3) both cofactors are ≡ 0 (mod 3), and
(2C−A) − 2(C−2A) = 3A forbids both ≡ 0 (mod 9): one sum has valuation exactly 3, period m/27 < w − 3, two equal
digits of n² (positions ≤ L + v ≤ 2L − E). Digit sum: m odd so m(m+1)/2 ≡ 0, n²(n+1) ≡ 0 (mod 3^e), 3 | n, n+1 a unit,
3^⌈e/2⌉ | n; A ≡ C (mod 9) gives n ≡ 3AL (mod 27), so 9 | L; but 5L − m ∈ {1, 2, 3, 4} (b mod 5 ∈ {0, 2, 3, 4} as
3^e ≢ 0 mod 5). Correct.

**Upper list of §4 (own table).** Own enumeration over G ∈ {1, 3, 9}, q < 2G, 3 ∤ q, 1 ≤ |t| ≤ 14, 3 ∤ t,
gcd(q, t) = 1, of Σ_{i<2G/q} min(1, (7.18G/(27i|t|))²)(2f(iq/G) + 2/m) ≥ .3 retains exactly the 16 triples of the
PR's table; the nearest excluded value is 0.2866 ((9, 11, 1), (9, 11, 2)), the nearest retained 0.3150 ((9, 2, 5)),
so float rounding cannot matter. S = ±{1, 2, 4, 5, 35, 49, 61, 73, 91, 97, 98, 104, 119, 121} (28 residues mod 243)
recomputed identically; it equals the Lean list `slopes`. Upstream constants recomputed: .45 + 53·.00094 = .49982,
|jZ|_m < 234.0, the inactive θ ≥ .000698, Σ i⁻² = 1.626, .45 + 1.65(7.18/45)² = .4920, the r ≤ 3^9 bound 2.2·10⁻⁴
(< .0042), .0042·45.1 = .189.

**Local test (§5), directly mod 243.** Over all A, C mod 243 with 3 ∤ AC, A³, C³ ∈ S, A ≡ C (mod 3), A ≢ C (mod 9):
288 pairs mod 243 (= 32 classes mod 81, each lifting 9 ways), 90 (= 10 classes mod 81) pass Z₇, **0 pass Z₇ and Z₁**.
Roots of S mod 81: {1, 16, 25, 31, 40, 41, 50, 56, 65, 80}, as stated. Z₇ mod 243 depends only on (A, C) mod 81
(checked exhaustively). Z₁ alone also leaves 10 classes, so both middle segments are needed, as the notes say.

**Where e ≥ 19 enters (exact, local.out).** Two inequalities fail at e = 18 and hold at e = 19:
- the binding one: second test → first test with q = 4, 7.1·27·16·|t′|, |t′| ≤ 54B₀·6899 → 372,546:
  1.1427·10⁹ vs 3^19 = 1,162,261,467 (ratio 0.983); vs 3^18 ratio 2.95;
- the unit case r ≤ 81: 7.1·800·161·729 = 6.67·10⁸ (ratio 0.574 at e = 19, 1.72 at e = 18).
Every other size condition (G = 27 case 3.8·10⁷, two centres 2m/27 + 2q ≤ E − 6, T ≥ .04439m, lengths
(E−1) + (m/9 + 4) < L, m/27 + 4 < E, θ ≥ .00069) holds already at e = 18. Section 3's sine inversions: 764.5 < 800,
6880.6 < 6900, 36.8 < 40, with θ < .001 in each.

## 3. Scope and the positive control traced through the proof

Every use of an end bound: §1 (units < E by assertion 1; multiples of 3: ≤ m/g + 4, from the square period on
positions 2 … l−3, true for all digits; 9 | x gives ≤ m/81 + 4 < E; endpoints 0, m bounded); §4 G = 27 exclusion and
§3 use the reflection inside windows that exist because BOTH lengths are ≥ E, not because any end is short. No step
assumes a short end for a digit divisible by 3 exactly once.

Positive control c = 2m/3 + 3, C = 2·3^(e−2) + 1 (my own long division: J = m/9 + 1 at e = 5 … 12, both ±3, run.out).
C ≡ 1 (mod 81), C³ ≡ 2m/3 + 1 (mod m). In the C³ test (low end of c, d = 27) the r = 1 frequency j = 9 has
|9Z|_m = 9: reduction gives j′ = 3, a′ = 2, q = 1, t = 1, A₀ = 18, G = 9: the triple (9, 1, 1) is in the table and
C³ ≡ 1 ∈ S. So the long low end survives its own test — consistent with the proof, which never claims it fails. It is
excluded only jointly: the partner must satisfy A ≡ 1 (mod 3), A ≢ 1 (mod 9), A³ ∈ S, i.e. A mod 81 ∈ {16, 25, 31, 40};
(Z₇ ∈ S, Z₁ ∈ S) = (no, no), (no, yes), (no, yes), (yes, no): every partner fails one middle segment (c = 2m/3 − 3
is the mirror A → −A). At every e = 6 … 11 the only multiples of 3 with an end ≥ E are exactly these two controls
(their long end is the low one, J = m/9 + 1; their high ends are short), and their (x/3)³ mod 243 lie in S (ends.out).
The largest unit end over all units was 0.075m, 0.054m, 0.037m, 0.021m, 0.012m, 0.007m at e = 6 … 11 (well below
.0888m, though assertion 1 is only claimed from e = 19); the largest high end of a g = 9 digit was 55, 111, 278, 524,
1504, 4508 (≈ 0.025m at e = 11).

## 4. Exact tests

- Exhaustive, no reduction at all (every a, c, u, both orientations): e = 2 (finds 69 = [6][9] in base 10, the
  known nice two-run number — sanity), e = 3, 4, 5: no nice word otherwise.
- Exhaustive with only the elementary low-end pruning (the low v digits of n², n³ depend on c, v only and must be
  2v distinct values): e = 2 … 6 (e = 6: 9,546,992 words): none. e = 7 (1.6·10⁸ words) not run.
- Middle segments X₇, X₁ against big-integer n³ at e = 6, 7, 8 (random A, C prime to 3, random split, both
  orientations): 11,764 digits, 0 mismatches; c₁ divisible by 27 every time; X = 27Z every time.
- End lengths (J and K, from the definitions, by long division) of every digit at e = 5 … 11 (ends.out): see §3.
  Positive controls J(2m/3 ± 3) = m/9 + 1 at e = 5 … 12 (run.out).
- §2 identities on random exact data, e = 8 … 13: 0 failures.
- e = 16 (finite.cpp's range) and e = 17, 18: NOT re-run by me.

## 5. Lean (`Local.lean`)

Read in full. States: `root_table` (cube roots of `slopes` mod 81), `test` (finite table over roots²),
`reduce_middle` ((3c−2a)a² mod 243 depends on a, c mod 81, by an explicit ring identity), `in_table`, and
`no_pair` (for all integers a, c: a ≡ c (mod 3), a ≢ c (mod 9), a³, c³, Z₇(a, c), Z₇(c, a) mod 243 in `slopes` ⟹ False).
That is exactly the final implication of §5, nothing more (no estimates, no niceness). Scan: the only hits are the four
`#print axioms` lines; no `sorry`, `native_decide`, `axiom`, `opaque`, `unsafe`, `extern`, `#eval`, `IO`, macros.
`decide +kernel` is used (kernel evaluation, no extra axiom). **Compiled** on eventeo (own package
`~/research/contrib-check-pr48-c/lean/`, made like `~/research/leanc/scratch-6r/`: Lean 4.36.0, Mathlib at the
`v4.36.0` tag of that package, not the `fc4f59e…` commit the notes name; systemd scope, MemoryMax 13.2 GB, 14.8 GB
available): `Local.lean` exit 0 in 10 s, my `Ax.lean` (imports it) exit 0. Axioms: `no_pair`, `test`, `root_table`:
[propext, Classical.choice, Quot.sound]; `reduce_middle`: [propext, Quot.sound]. `#check` of `no_pair` shows the
statement above.

## 6. Remarks, slips (none affects the result)

- §2 "modulo 1/2": the first part is in fact an integer (b even); the half comes only from 3τqD²/2. Harmless.
- §3 bounds the r > 1 part of the subgroup by its whole mass (which includes the r = 1 terms): an overestimate. Harmless.
- §1 "An end of a unit below E has length < .0888m": trivially true; the substance is assertion 1.
- The stated "5L − m is one of 1, 2, 3, 4" is right (5 cannot occur since 3^e ≢ 0 mod 5).
- §6's description of the computed part was read but not checked.

## 7. Rule notes (my own)

On eventeo I briefly had a second process of mine beside the running search: `ends.py` for a few seconds (stopped by
its recorded PID at once) and a 10-second helper that summed J(c) at e = 6, 7. The detached search wrote one stray pid
file in `~` on eventeo (moved into my directory). Nothing else.

## 8. Not checked

The computed part e = 16, 17, 18 (finite.cpp) and the exhaustive search at e ≥ 7; Lemma 9 and Lemmas 3–8 of XII5
beyond reading their proofs for hidden hypotheses (they were checked twice earlier, `PUSH24/XII5` readings); the
[C12] reduction itself (cited, outside this PR); `audit.py`, `tests.py` not run (by the brief).

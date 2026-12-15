# PR 48 (`contrib/lumen/ternary-ends/`, issue 47): referee A

Read in the public working copy at `48838db` (`Local.lean` sha256 `ea1691e7…3cffbc`). Working files:
`contrib-checks/pr48/A/` (FIRST.md, ends.c, brute.py, tables.py + tables.out, controls.py + controls.out, Mine.lean);
the runs on eventeo in `~/research/contrib-check-pr48-a/`. No contributed script was run; my programs were written
from the mathematics (XII5 Lemma 1, XII2 Lemma N), not from `finite.cpp`/`audit.py`/`tests.py`.

## Verdict

- **Written part (e ≥ 19): PROVED AS STATED**, given the cited inputs ([C12] reduction; XII5 Lemmas 1–9; XII8
  Lemmas 1–3), which this report re-reads only where the contribution changes them. No gap found; two cosmetic slips.
- **Computed part (e = 16, 17, 18): PROVED AS STATED for e = 16 only** (my own exhaustive run, 0 failures); e = 17, 18 NOT re-run (run stopped at hand-back), so for those the contribution's own computation is unconfirmed here.
- **Lean (`Local.lean`): not compiled** (hand-back came before the compile slot; scan clean).

**Statement that may be recorded.** For m = b − 1 = 3^e with e ≥ 16 there is no nice two-run number in base b
(e ≥ 19 by the written argument §§1–5, e = 16, 17, 18 by an exhaustive check that every unit has both ends below
E = ⌈0.0888m⌉ and every digit with v₃ = 1 has its high end below E, plus square periods for the rest). Nothing is
claimed for e ≤ 15, for other rows, or about short ends in general (the low end of a digit with v₃ = 1 can be m/9 + 1).
It uses neither the exact run (b − 1 ≤ 16,000,000) nor PR 46: neither is cited in PROOF.md, and 3^16 > 1.6·10⁷ anyway.

**Binding inequality** (the only one that fails at e = 18): the second test of §2 hands the first test the relation
4Z = m·4H′ + 4t′ with |t′| < 54B₀·6900, needing 7.1·|τ|·qD² = 7.1·(27·4|t′|)·4 ≤ m, i.e.
7.1·27·16·54.01·6900 = 1,143,050,356.8 < 3^19 = 1,162,261,467: **margin 1.65 % (19.2·10⁶)**; it fails at 3^18 by a factor
2.95. (With the sharper |t| ≤ 6880.6 actually derived the margin is 1.9 %.) The unit-case instance of the first test,
7.1·800·162·729 = 670,796,640, also needs e ≥ 19 (ratio 0.577 at 3^19, 1.73 at 3^18).

## Step-by-step reading (what I re-derived)

**§0–§1, setting and (1).** E = ⌈.0888m⌉, T = ⌊(E − 5)/2⌋ ≥ .04439m checked exactly at e = 16…19. End ≤ m/g + 4
follows from the square period m/g (high: the ≥ u − 4 forced square positions z₂+1…u−3 are distinct, so u − 4 ≤ m/g;
low: positions 2…v − 1, so v ≤ m/g + 2). With assertion 1 (unit ends < E): units < E, v₃ = 1 ≤ m/9 + 4, v₃ ≥ 2 ≤ m/81 + 4, endpoints 0, m bounded. As
.0888m + m/9 + 4 < m/5 (exact margin 0.0000889m − 4: 3,822 at e = 16, 103,308 at e = 19), both u, v ≥ E, so
v₃(a) = v₃(c) = 1: (1) holds.

**Form (2).** Re-derived from XII8 Lemma 3's proof: R = X + m(W₁ − (k+1)X) + m²Q(k), Q(k) = X·C(k,2) + c₁k + c₀ with
c₁ = −Σ Y_f (f − 2), so F(k) = X·C(k,2) + c₁k − Xk/m + const: η = −1, and dW = c₁ is divisible by 27 because every
Y_f is a cubic form in a = 3A, c = 3C. X₇ = 3a²c − 2a³ = 27·A²(3C − 2A) = 27Z₇, X₁ = 3ac² − 2c³ = 27·C²(3A − 2C) = 27Z₁;
3 ∤ Z₇, Z₁ (≡ −2A³, −2C³ mod 3), so m ∤ X. The segments [2L, 2L+v), [v, 2v) (u ≥ v) and [L+2v, 2L+v), [v, L) (u < v)
are XII8's rows for X₇, X₁ (length w, lower end an exponent, "omit four" = k − e* ≥ 4). **XII8 Lemmas 1–3 use no
primality**: Lemma 1 needs b ≥ 8 only, Lemma 2 needs m ∤ σ, Lemma 3 needs m ∤ X; "m = G·M, M prime" is a standing
assumption of that file that the three proofs never invoke (part (c) needs only G | Y_f). The end tests (d = 1 units;
d = 27, Z = A³ or C³) are XII5 Lemma 1(c) with W = 0, η = +1.

**§2, centre condition (3) and the division by 27.** F(c₀ + j) − F(c₀ − j) = dZ·j(2c₀ − 1) + 2dWj + 2ηdZj/m; with
j = iqD, qZ = mH + t, τ = dt this is iDd·mH(2c₀−1) + iD[τ(2c₀−1) + 2d(ηH + qW)] + 2ηiDτ/m, so (3) gives ≡ 2ηiDτ/m (mod m).
d = 1, D = 27: t(2c₀−1) + 2(ηH + qW) ≡ 0 (mod m/27); d = 27, D = 1: 27[t(2c₀−1) + 2(ηH+qW)] ≡ 0 (mod m), i.e. the same
congruence mod m/27. In both cases the coefficient 2t of c₀ is a unit mod 3^(e−3) (3 ∤ t), so the centres are one
class mod m/27, as claimed. (The divisibility 27 | dW is what makes the d = 27 division legitimate; correct here.)

**First test.** The collision argument (labels ⌊B₀F̃⌋ mod b, wrap harmless since B₀m = b) is right. The difference
F(c₀−qD) − F(c₀−2qD) = m(dHD(2c₀−3qD−1) + h)/2 − 3τqD²/2 + ηDτ/m re-derived exactly. Times B₀: the first term is
b·(integer)/2, an integer because b = 3^e + 1 is even, so the statement holds mod 1, stronger than the "mod 1/2" written
(slip 1, harmless); the remainder is −(Dτ/m)(3qD/2 − ηB₀). Lower bound ≥ 2ε needs 3qD/2 − B₀ ≥ 4B₀, i.e. 3qD/2 ≥ 5B₀: true
for qD ≥ 4. Upper bound ≤ 1/4 needs 4D|τ|(3qD/2 + B₀) ≤ m, and 4(3/2 + B₀/(qD)) ≤ 6 + B₀ < 7.1. Known only mod 1/2 the
value X or X + 1/2 is still at distance ≥ 2ε from ℤ because 2ε ≤ |X| ≤ 1/4. ✓.

**Second test.** F(k + m/27) − F(k) = mZ(2k + m/27 − 1)/2 + mW + ηZ ≡ ηZ (mod m) (d = 27, m/27 odd) ✓; then
‖B₀ηZ‖ = ‖Z/m‖ < ε = 54B₀|t|/m ✓; 3 ∤ t′ because 3 ∤ Z and 3 | m ✓; room: 2m/27 + 2q ≤ E − 6 ✓ (q < 39,366).

**§3.** Recomputed (tables.out): Lemma 9 masses 5.5069 < 5.51 (d = 1: K/T ≤ 0.001145) and 17.5618 < 17.57 (d = 27,
g = 9, K = 27·3^10); 2b/T ≤ 45.055 < 45.1; 1/√243 = .06415 < .0642, 1/√2187 = .02138 < .0214, 1/√3^11 = .002376 < .00238;
the sine inversions: unit r ≤ 81: mθ ≤ 764.5 < 800, p < 162; middle r ≤ 729: mθ ≤ 6880.6 < 6900, p < 39,366; unit r = 1:
|Z|ₘ ≤ 36.8 < 40; costs .46108 < .462 and .44152 < .45. The subgroup identity {r_h ≤ 3^10} = {(m/(d·3^10)) | h} holds
since Z is a unit. Lemma 9's hypotheses (square gcd g dividing k = d·3^10; g = 1 with c_g = 3, g = 9 with c_g = 1) hold
for the square window on the high end of a = 3A (g = gcd(9A², 3^e) = 9).

**§4.** The reduction jZ = ma + t₀ → qZ = mA₀/27 + t with 1 ≤ q ≤ 53, 3 ∤ qt, gcd(q, A₀) = gcd(q, t) = 1 re-derived
(gcd(q, t) = 1 because any common prime ≠ 3 would divide 3^(e−3)A₀). |jZ|ₘ ≤ 234.003 < 235 (tight, 0.4 %). G = 27
excluded by the first test (7.1·27·16·53·235 = 38,201,976 < m). Inactive j: the case split (27/G) ∤ j (distance ≥ 1/27
before dividing by q) and (27/G) | j, q ∤ j/(27/G) (distance ≥ 1/q) both give ≥ (1/27 − 53·235/m)/q ✓. |t| ≤ 14: .45 +
1.65·(7.18/45)² = .4920 < .5 ✓ (Σ i⁻² ≤ 1.6263). r > 1 with 1 < r ≤ 3^9: p|t|/m ≤ .0128 < 1/54 ✓, |U| ≤ 2.2·10⁻⁴ <
.0042; r ≥ 3^10: 1/√3^10 = .004115 < .0042 ✓; cost .1811 < .2 ✓. 2f is 1-Lipschitz (|F′| ≤ 1/2) ✓.
**My own table** (floating point; every excluded case has S ≤ 0.2866, every retained one S ≥ 0.315, so the 0.3 cut is
far from rounding): exactly the 16 (G, q, |t|) rows of the PROOF's table; for G = 1 nothing (q = 1, S = .035). The
residues ±q⁻¹t mod 243 are exactly S = ±{1, 2, 4, 5, 35, 49, 61, 73, 91, 97, 98, 104, 119, 121} (28 residues), identical
to `slopes` in Local.lean. qZ ≡ t (mod 243) needs 243 | m/27, i.e. e ≥ 8 ✓.

**§5.** A ≡ C (mod 3): the two square segments [v, min(2v, L)) and [max(2v, L), L + v) have coefficient sums above
them c(c − 2a) = 9C(C − 2A) and a(2c − a) = 9A(2C − A) (recomputed from the exponent list of XII8 §1; no other exponent
lies inside either segment), both of length w ≥ E; if A ≢ C then 3 | 2A − C, 2C − A and 2(2A − C) + (2C − A) = 3A forces
one valuation to be exactly 1 (also when 2A − C = 0), so one sum has v₃ = 3 and XII8 Lemma 2(c) gives period m/27 < w − 4:
a repeated square digit ✓. A ≢ C (mod 9): digit sum gives n² + n³ ≡ m(m+1)/2 ≡ 0 (mod m), 3 | n, so 3^⌈e/2⌉ | n; n ≡ 3(uA
+ vC) (mod m), and A ≡ C (mod 9) gives n ≡ 3AL (mod 27), so 9 | L; but 5L − m ∈ {1, 2, 3, 4} (5L − m = 5 would need 5 | m)
✓. Local test, recomputed by brute force: roots mod 81 = {1, 16, 25, 31, 40, 41, 50, 56, 65, 80} (same as Lean `roots`);
32 ordered root pairs agree mod 3 and differ mod 9; **10 pass Z₇** ((1,25), (1,31), (25,31), (40,1), (40,16), (41,65),
(41,80), (56,50), (80,50), (80,56)); **none passes Z₇ and Z₁**; Z₁ alone also passes 10. A direct sweep over all unit
pairs (A, C) mod 243 (not through the roots) leaves no survivor. Reduction mod 81 of A³, Z₇, Z₁ mod 243 checked.

**Positive controls** (controls.out, b-adic digits by exact big-integer arithmetic, 1/m ≡ −R_K mod b^K): x = 2m/3 ± 3,
e = 7 … 12: **J = m/9 + 1 in all 12 cases** (> E = ⌈.0888m⌉). Not a contradiction: these x have v₃ = 1, and the proof
never asks a v₃ = 1 low end to be short; it uses only J ≤ m/9 + 4 (true, by the square period m/9), and for nice words it
derives v₃(c) = 1 and then works with the middle segments, not with a short low end.

**Slips (cosmetic).** (1) §2: the difference is determined mod 1, not only mod 1/2 (b is even); the written weaker form
is still sufficient. (2) §1: "the end has length ≤ m/g + 4" is right for the high end (forced digits from z₂ + 1) and
loose for the low end (≤ m/g + 2); harmless.

## Computed part (my own program, `A/ends.c`)

For every x with 3 ∤ x both ends and for every x with v₃(x) = 1 the high end: it walks the cube digits (state X·b^k mod
m³ in three base-m limbs, digit = ⌊b·R/m³⌋), and for each cube digit looks for an equal square digit in the window by
inverting the arithmetic progression of XII5 Lemma 1 (a), (b), and for an equal earlier cube digit (hash set). Positions
used: low end square 2…E−1, cube 0…E−1; high end square 2…E−3, cube 3…E−4 (a subset of the forced digits for u = E,
since z₂ ≤ 1, z₃ ≤ 2), so a repeat found is a certificate that the end is < E. **Validated** against an independent
big-integer digit computation (brute.py): for e = 4, 5, 6, 7 every window's verdict and its exact probe count agree
(126 + 378 + 1,134 + 3,402 windows, 0 mismatches; e = 4, 5 have 82 and 40 genuine failures, matched exactly).
Combined with the square periods (v₃ = 1 low ends ≤ m/9 + 2, v₃ ≥ 2 ends ≤ m/81 + 4 < E, endpoints), a nice word would need
u + v ≤ E − 1 + m/9 + 2 < m/5 < L.

| e | windows | probes | max probes | certified by cube repeat | fails | time |
|---|---|---|---|---|---|---|
| 16 | 66,961,566 | 825,147,948 | 789,738 | 1,446 | 0 | 122 s |
| 17 | not run to completion (stopped) | | | | | |
| 18 | not run | | | | | |

Window counts equal 14m/9 and agree with NOTES.md; probe totals differ slightly (different position ranges and
match priority), the maximum 789,738 at e = 16 agrees.

## Lean

States `no_pair`: for all integers a, c with a ≡ c (mod 3), a ≢ c (mod 9), and a³, c³, (3c−2a)a², (3a−2c)c² all mod 243 in the 28-element `slopes` (= my S), False; plus the two kernel-decided tables and the reduction mod 81. It proves only the final finite step of §5, nothing about niceness. Scan: only hits are four `#print axioms` lines (no native_decide, sorry, axiom, etc.; `decide +kernel` only). Package prepared in eventeo `~/research/contrib-check-pr48-a/lean/` (manifest from scratch-6r, Mathlib fc4f59e = the contributor's rev) but **not compiled**. My independent Python brute force reproduces both tables and the implication (above), so the content is confirmed outside Lean.

## Not checked

The cited Fourier machinery itself (XII5 Lemmas 3–8: inequality (4), the bounds (5)) was not re-proved; I checked that
the contribution uses them with their hypotheses (any linear term, odd r so no half shift, r = 1 via integrality of jW)
and recomputed every constant fed into them. The [C12] reduction is cited. `audit.py`'s interval arithmetic was not run
(rule); my table is floating point with a 0.013 margin at the cut.

## Rule compliance

Nothing written under /tmp or /dev/shm on ivory; ivory computations niced, each under 5 min, one at a time; eventeo runs
one niced process at a time (the e = 16, 17, 18 loop was sequential; a first launch failed at once because
`/usr/bin/time` is absent, and was relaunched). No contributed script run; the other referee's files not read.

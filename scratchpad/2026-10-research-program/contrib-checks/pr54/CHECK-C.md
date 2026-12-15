# PR 54 (`nine-dyadic`), referee C: §5 only (interval certificates for the rational-cube ends)

**Verdict on §5: PROVED AS STATED.** I recomputed all 1,296 certificates with my own exact code. Every recorded
statistic of the table matches. I derived the period-6 argument myself and it holds, and I also checked it
directly at every exponent up to 300. Every inequality in §5 that depends on i beyond i mod 6 is monotone in m
and holds from i = 56 or earlier. The conclusion (a square digit equals a cube digit at tested positions of every
§5 end) was checked exactly on the real digit definitions at 24 exponents, in two independent ways. I found no gap.
There is one textual imprecision, noted below; it is harmless.

Scope: §5 alone. It takes from §3 the list of q values at which the ratio is a rational cube (q = 1, 4 for d = 1;
q = 4, 8, 16, 32 for d = 8). I did not recompute §3. Referee B recomputed it.

I ran none of the contributed scripts. I read `sweep.py` only for its output format and search order. My code
(`pr54/C/table.py`, `hits.py`, `idx2.py`) was written from the text and run on eventeo in
`~/research/contrib-check-pr54-c/`: one process, `nice -n 15`, `ulimit -v 2000000`, every run under three minutes.

## 1. What a certificate is

Shapes. In the rational-cube case qy³ ≡ ±q (mod m) with gcd(q, H) = 1. Cubing permutes the units modulo 2^k, and
modulo 9 the cube of a unit is ±1. Together these give y ≡ ε (mod m/(3q)). So the digit is x = αm + e with
e ∈ {±1, ±2}, α = h|e|/(3q) ∈ [0, 1] and g = gcd(x², m) = e². I checked g = e² for every shape and every i.
When q > 1, h is odd: H = h·(y² + εy + 1)/3, and that factor is odd. Keeping 0 < x < m gives 9 + 9 + 45 + 45 =
**108 shapes**, all distinct.

A case is a shape × side (low, λ = −1; high, λ = +1) × the class of i mod 6. That gives 108 × 2 × 6 = **1,296**
cases.

Notation. l = 48, R = 18432, κ ∈ {0, λ/16}.
- b₀ = α²m + 2αe, B = ⌊b₀⌋, r₀ = {b₀}, s = m·r₀ + g.
- off = λ(B − g) − [λ < 0].
- cut = r₀ at the low end and 1 − r₀ at the high end.
- z = e³·C(k₀, 2) + (α³m² + 3α²em + 3αg)·k₀ + α³m + 3α²e + e³κ.
- start = {r₀(p₀ − λ) + λα²}.

A certificate is a tuple (κ, k₀, p₀, a₀, c₀, shift) that satisfies two conditions:
- off + g·p₀ + a₀ ≡ ⌊z⌋ + c₀ (mod gl);
- the following intersection is an interval I of length > 1/100:
  - [0, 1];
  - [start − shift, start − shift + .0888g];
  - [cut, 1] if a₀ = 1, otherwise [0, cut];
  - [1 − {z}, 1] if c₀ = 1, otherwise [0, 1 − {z}].

It certifies the following. Put the cube position k ≡ k₀ (mod R) near κm, take the square position p ≡ p₀
(mod 48), and suppose the integer w = [A(k)]_m (where F(k) = A(k) + {z} + ε(k)) satisfies w/m ∈ I with margin.
Then:
- D(k) = w + c₀;
- N = w + c₀ − a₀ is a square coordinate N_p with carry a₀, at a tested position p ∈ [2, E − 3];
- so y_p = D(k), and the two digits repeat.

The hitting lemma steps k by λR for ⌊2√m/R⌋ steps. Along these steps the lift of A(k) moves monotonically with
steps < 32R√m < .001m and total change > m. So some w lands within .001 of the midpoint of I.

## 2. Table: mine against the contribution's

The contribution does not record the 1,296 entries. `sweep.py` makes them at run time; no output file is
committed. It records only four statistics (PROOF §5 and NOTES), and I compared those. My search order matches
`sweep.py`'s for the purposes of these statistics: κ = 0 for every k₀ < 512 first, then κ = λ/16.

| recorded claim | mine |
|---|---|
| 108 shapes | 108, all distinct |
| all 1,296 cases have an interval > .01 | yes; smallest first-found length 1/96 ≈ .0104 (α = 1/24, e = 2, low, i ≡ 59) |
| two cases use κ ≠ 0 | yes, exactly two, and they are mirror images (x ↔ m − x): α = 5/6, e = 2, low end, i ≡ 4 (mod 6) (the class of 58); α = 1/6, e = −2, high end, i ≡ 0 (mod 6) (the class of 60). Neither has any κ = 0 certificate with k₀ < 512. |
| k₀ ≤ 12 suffices | yes; the largest first k₀ is 12 |

**No disagreement.**

My full table is `pr54/C/table.tsv`. It has one row per case: the first certificate (κ, k₀, a₀, c₀, shift, p₀),
the interval [lo, hi], its length, the number of κ = 0 certificates with k₀ < 512, and the best length with
k₀ < 16. `pr54/C/summary.tsv` has one row per shape × side: the period of the first-found certificate in i
(6 for 144 rows, 1 for 72), the smallest and largest length over the six classes, the k₀ values, and which
classes need κ ≠ 0.

As side checks, at every shape, side and i = 58…63 I confirmed from the digit x itself:
- B = ⌊x²/m⌋;
- s = x² mod m = m·r₀ + g;
- N_p ≡ off + g·p (mod gl) at several p;
- |N_p/m − start − g·p/m| ≤ 10/m (mod 1).

## 3. The period-6 argument

**Algebra.**
- All the normalised quantities (r₀, cut, start, α², the width .0888g, and 3α²e, 3αg, e³κ) are independent of i.
- From i ≥ 21 on, the following terms are ≡ 0 (mod gl = 48 or 192), because 64 | 2^i/q² and a factor 3 is present:
  - α³m²·k₀ = 3h³|e|³·2^(2i)·k₀/q³;
  - 3α²em·k₀ = 3e·(α²m)·k₀ with α²m = h²e²·2^i/q²;
  - the shift of κm in k.
- What is left depends on i only through 2^i:
  - off (mod gl) depends on α²m (mod 3), which depends on 2^i (mod 3);
  - ⌊z⌋ (mod gl) and {z} depend on α³m = h³|e|³·2^i/(3q³), which depends on 2^i (mod 9).

So the whole certificate condition has period dividing 6. The paper says "gl⁴ | 63m". That is a correct
sufficient condition, because lα ∈ Z (α has denominator ≤ 48 in every shape), so every m-dependent term of b₀
and z changes by a multiple of gl when m becomes 64m. It is terse, but it is right.

**Direct check.** Each of the 1,296 class certificates, re-evaluated exactly at every i ≡ i₀ (mod 6) with
i ≤ 300, gives the same congruence and exactly the same interval: 0 failures.

**Hypotheses that depend on i beyond i mod 6.** All of them are monotone in m and hold from i = 58:
- **(a)** 32R√m < .001m. The ratio is 0.366 at i = 58 (0.518 at 57, 0.732 at 56; it fails at 55). My code asserts
  1000·32R(⌊√m⌋ + 1) < m at every tested i.
- **(b)** The divisibilities gl | m, 16R | m, gl | R·c₁ and 2gl | R, used for A(k) ≡ ⌊z⌋ (mod gl) and for the
  increment formula. They hold for i ≥ 15.
- **(c)** |ε(k)| < .0001. This needs |k − κm| ≤ 2√m + 3R, so |ε| ≤ (8·(2√m + 3R) + 12)/m.
- **(d)** The stepped positions lie in the tested cube range: m/16 + 2√m + 3R < E − 5, and the low end mirrors it.
- **(e)** The square class p ≡ p₀ (mod 48) inside [2, E − 3] covers its arc up to losses g·(l + 5)/m, which is far
  below the .001 inset.
- **(f)** The sum of the steps exceeds m: it is at least R²J(J − 1)/2 ≈ 2m with J = ⌊2√m/R⌋.

Increment formula. I verified exactly, at every tested case, that the closed-form lift

> A(k_start) + e³·(R·d₀·j + R²·C(j, 2) + j·C(λR, 2)) + 3λαgR·j

is ≡ A(k_j) (mod m) at j = 0, 1, 2, J/2 and J − 1. At those j each step has the sign of e and absolute value
< 32R√m, and the total over J steps exceeds m.

Imprecision (harmless). "All increments have the sign of e since λ(k − κm) ≥ R" also needs the term 3αgR (at most
12R in absolute value) to be dominated. It is, by R² ≫ 12R. The text leaves this implicit.

## 4. Exact tests of the conclusion

The digit definitions:
- cube digit: D(k) = ⌊b·(x³·b^k mod m³)/m³⌋;
- square digit, low end: ⌊b·((−x²·b^(−p−1)) mod m²)/m²⌋;
- square digit, high end: ⌊b·(x²·b^(p−1) mod m²)/m²⌋.

Algebraically these equal the §1 formulas for y_p. I checked them against the actual digits of n² and n³ for
two-run n in base 289 (`idx2.py` and `hits.py index`):
- low square digit = position p of n², for every p ≥ 1;
- low cube digit = position −k − 1 of n³;
- high square digit = position 2L − p;
- high cube digit = position 3L − k − 1.

I ran two tests, each over every shape and both sides:

1. **Certificate hits (`hits.py hits`).** The exponents are i = 58…69, 100…105 and 1000…1005, each using the
   certificate of its class computed at 58…63.
   - Method: build k by the hitting argument (binary search on the monotone lift), then verify directly that D(k)
     equals the square digit at the solved position p.
   - Assertions:
     - p ∈ [2, E − 3], p ≡ p₀ (mod 48);
     - k is in the cube range;
     - the carry bit is a₀ and the cube carry is c₀;
     - D(k) = w + c₀;
     - |w/m − midpoint| ≤ .001.
   - Result: **5,184 hits, all verified.** The smallest margin of w/m to an end of the interval is .0052 (the
     paper needs > .003).
2. **Certificate-free search (`hits.py random`).** At i = 58…69 and 100…105, I sampled cube positions k uniformly
   in the tested range and tested exactly whether D(k) is a square label at a position in [2, E − 3], with the
   carry checked and the square digit recomputed.
   - Result: all 3,888 cases (216 × 18) found a collision. The worst case needed 308 samples.

## 5. Not checked

- §3, which supplies the list of rational-cube q values.
- §§1–2 beyond the digit-formula and index conventions above. The formula ranges and the identification of the
  tested end positions are taken from XII5 Lemmas 1–2 as cited.
- §4 and §6.
- The Lean files.
- Whether certificates exist with κ = 0 and k₀ ≥ 512 for the two exceptional cases; this is not needed.

## Rule breaches

None. Each run on ivory took a few seconds (TSV summarising, `date`, `ps`). Every computation ran on eventeo as
described above, and nothing of mine is left running on ivory or eventeo. My eventeo directory holds only my
scripts and `table.tsv`.

# PR 82 `seven-dyadic` (issue 81): referee B (foundations, completeness)

Referee B, for the research coordinator. Started 12:51 UTC 2026-12-18; report written 13:35 UTC.
Working files: `contrib-checks/pr82/B/` (ivory) and `~/claude/contrib-check-pr82-b/` (M4). Contributed programs
were read, not run or copied. Referee A's files were not read.

## Verdict

**PROVED AS STATED** for the conclusion "no nice two-run number for b − 1 = 7·2^i, 22 ≤ i ≤ 43", with the
completeness checks below all passing: at i = 22 and i = 23 the claim is verified outright by brute force over
every digit with no analysis; for 24 ≤ i ≤ 43 the necessary list is reproduced independently (same counts,
5,364 per exponent), its constants recomputed, and every digit of a superset of it (5,982 per exponent) certified
by my own program at every exponent 24 … 43. The analytic steps I could not re-derive from scratch (XII5 Lemmas 3–9 as
applied, XII16 Lemmas 1–2 and Corollary 5(b)) are cited at the hypotheses I checked; referee A carries the line
by line reading of the text.

## Recordable statement

For m = b − 1 = 7·2^i with 22 ≤ i ≤ 43, every digit 0 < x < m has both ends (the high end K(x) and the low end
J(x) of [C12]) shorter than L′ = ⌈0.092·m⌉, and shorter than E = ⌈0.09·m⌉ except possibly the low end of
x = 122,067,316,497 at i = 36, which is < 43,878,346,521 = 0.091216·m (first square–cube collision, found by an
exhaustive scan; whether a cube–cube collision brings it below E is not settled). Hence no nice two-run number
in these 22 bases. With the exact run (b ≤ 16,000,000 contains 7·2^i for i ≤ 21) and C12.53 (m ≥ 10¹⁴ contains
i ≥ 44) the whole row 7·2^i is closed for conjecture 12.

## (a) Coverage of the row

| i | m = 7·2^i | covered by |
|---|---:|---|
| 0 … 21 | 7 … 14,680,064 (b ≤ 14,680,065) | exact run, b ≤ 16,000,000 (C12.42–C12.53 record) |
| 22 … 43 (22 bases) | 29,360,128 … 61,572,651,155,456 | this contribution |
| ≥ 44 | ≥ 123,145,302,310,912 ≥ 10¹⁴ | C12.53 (no nice two-run number for m ≥ 10¹⁴) |

7·2^43 = 61,572,651,155,456 < 10¹⁴ ≤ 7·2^44, 7·2^21 + 1 = 14,680,065 ≤ 16,000,000 < 7·2^22 + 1. No gap.
The end bound gives the exclusion: L = ⌈b/5⌉ ≥ (m + 1)/5 > 0.184·m > 2(L′ − 1), so u + v = L with u ≤ K(a) ≤ L′ − 1
and v ≤ J(c) ≤ L′ − 1 is impossible; the digits 0 and m have ends ≤ 2 (XII5 §0).

The label sets used (squares 2 ≤ p ≤ l − 3; cubes 2 ≤ k ≤ l − 5 high, −l ≤ k ≤ −1 low) are subsets of the forced
digits of [C12]: (x/m)² ≥ 1/m² > b⁻² gives at most one leading zero, (x/m)³ ≥ 1/m³ > b⁻³ at most two, so the forced
digits contain digits 2 … u − 3 of the square and 3 … u − 4 of the cube (C(k) is digit k + 1); at the low end the
b-adic x²/m² differs from −(1 − x²/m²) only by a carry that stops before digit 2 (XII5 Lemma 1(a)), and C(−j−1) is
digit j of −x³/m³. So a repeated label inside the window of length l proves the end < l. This is what my brute
force and certifier test.

## (b) Brute force over all digits (my program `B/ends.c`)

Labels by exact base-m mixed-radix arithmetic (Y = [x³b^k]_{m³} = y₀ + y₁m + y₂m², C = y₂ + [y₁ + y₂ ≥ m or
(y₁ + y₂ = m − 1 and y₀ + y₁ ≥ m)], multiplication by b or b⁻¹ = 1 − m + m² digitwise; squares likewise mod m²).
Validated (`B/validate.py`) against digits from the definitions (long division for the high ends, b-adic inversion
for the low ends): 4,756 label vectors at 13 moduli up to 4.8·10¹¹ agree (the only mismatches are at m = 6.2·10¹³,
where x³ overflows 128 bits; the program is used only for m < 2^42), and the end length of every digit agrees
with a from-the-definition computation at m = 28, 56, 97, 112, 224. For every digit the program computes the exact
"label end" e(x) = largest l whose label set is repeat-free (capped at 0.92·m), both ends.

| i | m | digits | reach E (high / low) | longest high | longest low |
|---|---:|---:|---|---|---|
| 22 | 29,360,128 | all 29,360,127 | **0 / 0** | 0.089733·m (x = 17,264,401, g = 7) | 0.062500·m |
| 23 | 58,720,256 | 41,943,040 tested + 16,777,215 skipped (exact shortcut below) | **0 / 0** | 0.026933·m | 0.062500·m |
| 21 | 14,680,064 | all | 0 / 0 | 0.061274·m | 0.070114·m |
| 20 | 7,340,032 | all | 0 / 1 | 0.062501·m | 0.096970·m (x = 2,584,337) |
| 19 | 3,670,016 | all | 0 / 0 | 0.062501·m | 0.065336·m |
| 18 | 1,835,008 | all | 0 / 1 | 0.068781·m | **0.099913·m** (x = 1,085,679) |
| 17 | 917,504 | all | 0 / 0 | 0.076376·m | 0.063388·m |
| 16 | 458,752 | all | 0 / 1 | 0.062509·m | 0.095524·m (x = 290,577) |
| 10 … 15 | | all | 0 / 0 | ≤ 0.0631·m | ≤ 0.0655·m |
| 9 | 3,584 | all | 1 / 0 | 0.0915·m (x = 273) | |
| 7, 8 | | all | 0 / 0 | | |
| 3 … 6 | 56 … 448 | all | many (tiny bases) | | |

i = 23 was run with one exact shortcut: digits with m/g ≤ E − 5 are skipped, since the square labels at p and
p + m/g coincide ([x²b^(p−1)]_{m²} changes by (m/g)·s·m ≡ 0 mod m² with g = gcd(s, m)); the shortcut is exact.

**Would the list method find them?** Every digit reaching E at 7 ≤ i ≤ 22 (four digits: i = 9, 16, 18, 20) is in
the g = 7 row and satisfies rule (1) with N = 1, |49y³|_m = 7 (`B/inlist.py`, `B/inlist_low.out`); so is the
near miss at i = 22 (x = 17,264,401, high end 0.08973·m, also |49y³|_m = 7). At i = 5, 6 every reaching digit
satisfies rule (1); at i = 3, 4 (m = 56, 112) 32 digits do not, which says nothing: there E ≤ 11 and the analytic
constants are meaningless. **Remark worth recording:** the family x = 7y with 49y³ ≡ ±7 (mod m) (X ≡ ±49) has ends
oscillating around 0.09·m along the row: 0.0955 (i = 16), **0.0999 ≥ 0.092** (i = 18), 0.0970 (i = 20), 0.0897
(i = 22), ≥ 0.0900 and < 0.0913 (i = 36). The bar E is crossed at some exponents and even L′ at i = 18 (inside the
exact run, so harmless). The claim stands only because the 22 exponents happen to fall below L′; no uniform bound
below L′ holds for this family, so the result is a finite verification, not a pattern that extends.

## (c) My own list and an independent certifier (`B/certify.py`, `B/ccsearch.py`)

**Re-derivation of the necessary conditions.** Rows: g = gcd(x², m) ≤ m/(E − 4) < 11.2 forces g ∈ {1, 4, 7}, i.e.
x odd with 7 ∤ x (d = 1, Z = x³), x = 2y (y odd, 7 ∤ y; d = 8, Z = y³), x = 7y (y odd; d = 7, Z = 49y³). Odd r
divides m/d, so r ∈ {1, 7} (d = 1, 8) or r = 1 (d = 7); h = jm/K₀ with K₀/d = 7, 7, 1, so N = j/gcd(j, K₀/d):
N ∈ {1..6, 8..13} (d = 1), N ∈ {n ≤ 111 : 7 ∤ n} ∪ {7, 14} (d = 8), N ∈ {1..13} (d = 7). Inversion bound
mθ ≤ r^{3/4}/(3.14·0.04499·√γ): 144.87 (r = 7, γ = .0442) ≤ 164 and 40.03 (r = 1, γ = .031251) ≤ 46; even r:
2mθ ≤ 6,556 (r = 448) < 7,400 and 8,618 (r = 512) < 9,700; |t′| < 112β·9,700 = 1,086,400.0 < 1,086,500
(`B/costs.py`). θ ≤ 2.3·10⁻⁴ at i = 22, so sin πθ ≥ 3.14θ holds (needs θ ≤ 0.0176).

**Selection inequality, recomputed in exact rationals** (`B/costs.py`, caps uₖ checked against
max((1 + r²/4T²)/√r at r = 2^k, √(m/d)/T), the latter < u_{last+1} at i = 22: 0.0041 < 0.005527 for d = 1):

| d | upper cost at i = 22 | i = 23 | i = 24 | i = 43 | text |
|---|---:|---:|---:|---:|---:|
| 1 | 0.459449 | 0.457669 | 0.456779 | 0.455890 | .460 |
| 8 | 0.433462 | 0.418999 | 0.411768 | 0.404537 | .434 |
| 7 | 0.486464 | 0.484692 | 0.483805 | 0.482919 | .487 |

All < 1/2, decreasing in i (worst case i = 22 as claimed); Σ W ≤ 2b/T − 1/2 = 43.94 < 44; T = 0.045000·m. The
masses Mₖ match XII5 Lemma 9 with divisor Bₖ/d (N_k ≤ 1 + Tg/Bₖ, n₂ ≥ T/2, Bₖ | m checked). Using the
superset "multiples of m/Bₖ" for "2-part of r ≤ 2^k" only enlarges the masses (for d = 8 it is a strict superset
when e₀ = 1, harmless).

**Even r.** Three centres (d = 1, 8): XP²/m = Z·2^(i−6)/7 resp. Z·2^(i−7)/7 recomputed; 2ε ≤ 5.7·10⁻² < 1/7 at
i = 22. Two centres (d = 7): 8Δ = bZ(2k + P − 1) + 2Z + 2Z/m re-derived; A odd and t′ ≡ 2 (mod 4) re-derived;
Corollary 5(b) of XII16 with qD = 2 uses the pairs c ∓ qD, c ∓ 3qD (z ± 2, z ± 6) — the correct form, not the false
c ∓ 2qD — and its hypothesis D|τ|(4qD + 4 + 4/m) ≤ m is 7·1,086,500·(12 + 4/m) ≤ m: true from i = 24, false at
i = 22, 23 (hence rule (2) kept there). Sizes hP + 2qD ≤ E − 6 hold at every i ≥ 22 (e.g. 2,125,824 ≤ 2,642,406 at
i = 22 for d = 7).

**My list.** Solving c·y³ ≡ t (mod 7·2^i) by a 2-adic cube root and a mod-7 test, my own code reproduces the
contribution's counts exactly with its N sets: 5,364 digits at i ≥ 24 (1,062 g = 1, 4,248 g = 4, 54 g = 7) and
160,570 at i = 22, 23 (+155,216 from rule (2)). I certified the larger set with N ∈ 1..13 / 1..111 unrestricted:
5,982 digits per exponent.

**Certifier.** For each digit and end: cube labels C(k) along the window, the square position with the same label
found by inverting the square progression (closed form, then re-checked), cube repeats by a dictionary, then cube
positions spread over the whole window; for the few structured digits left (x³ ≡ ±8, ±49 mod m: x = m − 2,
2^k ± 2, the X ≡ ±49 family) a reflection search for cube–cube pairs k, k − δ with I(k) − I(k − δ) ∈ [−3, 3].
Every equality reported is recomputed from the definitions with modular powers, positions checked inside the
window of length E.

| exponents | digits | ends certified < E | not certified |
|---|---:|---:|---|
| 24, 29, 33, 36, 40, 43 (full list, on ivory) | 5,982 each | all but one | i = 36, x = 122,067,316,497, low |
| 24 … 43, g = 7 row (on ivory) | 54 each | all but the same one | |
| **24 … 43, full list (on the M4)** | 5,982 each (119,640) | 239,279 of 239,280 ends: 239,218 at the first pass, 61 of the 62 left by the cube–cube reflection search | only i = 36, x = 122,067,316,497, low |

**The exceptional end at i = 36** (m = 481,036,337,152, E = 43,293,270,344, L′ = 44,255,343,018;
x = 7·17,438,188,071, g = 7, 49y³ ≡ 7, X ≡ 49 mod m). The contribution's witness C(−44,016,364,159) =
S(33,192,808,717) = 405,316,056,495 is confirmed exactly. My exhaustive scan (`B/scan36.c`, validated against a
from-the-definition search at six small cases) over every cube position −L′ ≤ k ≤ −1 finds the FIRST square–cube
coincidence at C(−43,878,346,521) = S(7,972,729,122) = 404,042,613,604 (confirmed with modular powers): so no
square–cube collision lies inside E, and the low end is ≤ 43,878,346,520 = 0.091216·m < L′. Cube–cube collisions
inside E were searched by the reflection method (δ < 2·10⁵) without success, but not exhaustively (an exact search
needs a 60 GB bitmap); whether this end reaches E is open, exactly as the contribution says.

## Gaps and slips

- No gap in the logic found for the conclusion. 
- Slip (cosmetic): the contribution's i = 36 witness is not the first collision; a shorter one exists (above).
- Caution, not a gap: the result is a finite verification at the bar L′ for a family whose ends reach 0.0999·m at
  i = 18; nothing here bounds that family below L′ at other moduli.
- Not re-derived from scratch by me: XII5 Lemmas 3–8 (the Fourier lower bound, |U| bounds), XII16 Lemmas 1–2 and
  Corollary 5(b), cited as read in their checked readings, at hypotheses I checked above. The brute force at i = 22
  (and 23) does not depend on them.

## Not checked

- `Spacing.lean` (referee A compiles; I did not read it in full).
- The contribution's `verify.py` / `bridge.cpp` (read only partially, not run).
- Exhaustive cube–cube search at the i = 36 low end.

## Rule breaches

None known. ivory: only short niced runs (each ≤ 90 s CPU, one at a time, nothing under /tmp). M4: at most two
processes of mine at a time, nice 19, all inside `~/claude/contrib-check-pr82-b/`.

Own slip: `ends.c` computes its "Lp" as ⌈0.92·m⌉ instead of ⌈0.092·m⌉. Effect: the cap of the end computation is
0.92·m (ends are exact up to there, which only makes the data more complete), and the `reachLp_*` counters in its
summaries mean "≥ 0.92·m" and are not used; every comparison with L′ above is made from the per-digit records.

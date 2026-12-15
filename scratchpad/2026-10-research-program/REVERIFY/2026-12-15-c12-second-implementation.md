# Conjecture 12: a second, independent exact search above b = 100,000 (2026-12-15)

Written 2026-12-15 (work 02:57–05:50 UTC). Files: `REVERIFY/c12-second/` (`c12.c` = search, `brute.c` = plain brute
force, `run_block.sh` / `run_list.sh` = resumable chunk runners, base lists `smooth7_bases.txt`,
`smooth11only_bases.txt`, `random100_bases.txt`, outputs in `out/`, summary `out/COVERAGE.txt`). Computation on
eventeo (`~/research/c12-second/`, one process at `nice -n 15`, foreground chunks of at most 540 s).
sha256: `c12.c` b50bb201…d790e9, `brute.c` 63670a97…810876 (identical on ivory and eventeo).

**Independence.** `c12.c` and `brute.c` were written from the pinned definitions only (`Basic.lean`: `Nice`,
`word`, `Nat.digits`; `Statements.lean`: `conj12`). `PUSH24/XII6/` (notes, outputs, `bridge.c`) was not opened until
the program, its validation and all production runs were finished. The only other program text read beforehand
was `PUSH24/XII11/NOTES.md` lines 55–90 (cover-check statistics, no search code), as the brief said.

## Result

- **No nice two-run number in any base covered**, except n = 69 in base 10 (a = 6, u = 1, c = 9, v = 1), found by
  both programs.
- Covered: every base 2–2,000; **every base 100,000–105,999** (4,800 with a possible root length; the 1,200 with
  b ≡ 1 mod 5 have none); **every b ∈ (10⁵, 10⁶] with b − 1 7-smooth and 5 ∤ b − 1 (164 bases)**, every such b with
  largest prime factor of b − 1 equal to 11 (255 bases), and 100 random b ∈ (10⁵, 10⁶] (b ≢ 1 mod 5). 5,309 bases
  above 100,000 in all; per-base lines in `out/block.out`, `out/smooth7.out`, `out/smooth11.out`,
  `out/random100.out`.
- **Agreement with the published record:** all 5,309 bases are in the XII6 bridge run (`PUSH24/XII6/run1e6/`), whose
  `S` lines for them say nice = 0 and bad = 0. On the per-base diagnostics both programs print, they agree wherever
  the definitions coincide (details under "Comparison").
- Core-hours used: **≈ 2.3 eventeo core-hours** of the 4 allowed (tally below).

## Method

Base b, m = b − 1, root n = [a]^u[c]^v, L = u + v, so m·n = a·b^L + (c − a)·b^v − c.

**Length.** n has L digits, so 5L − 3 ≤ ℓ(n²) + ℓ(n³) ≤ 5L; a nice n needs the sum to be b. So L = ⌊(b + 3)/5⌋,
and no candidate exists when b ≡ 1 mod 5 or L < 2. For that L there are (L − 1)·m² candidates (u, a, c): about
2·10¹⁴ at b = 10⁵. Three discard rules, each a proved statement about the actual number, cut them to
almost nothing:

1. **LOW (depends on c only).** For i < v the digit i of n² is digit i of the b-adic integer c²/m², and of n³ that
   of −c³/m³. Proof: n ≡ c(b^v − 1)/m ≡ −c·m⁻¹ (mod b^v), m being a unit mod b^v. The b-adic digits come from
   x = p/q ↦ d = p·q⁻¹ mod b, p ← (p − dq)/b, with q⁻¹ ≡ ±1 mod b (m ≡ −1), and |p| ≤ q throughout, so 64-bit
   arithmetic is exact for b ≤ 2·10⁶ (checked in the program). K_c := 1 + the first position at which the 2(k+1)
   digits so far contain a repeat (pigeonhole: K_c ≤ b/2 + 1). Every candidate with v ≥ K_c has a repeated digit
   in n² n³, so it is not nice. (ℓ(n²) ≥ 2L − 1 > v, so these positions are real digits.)
2. **HIGH (depends on a only, a < m).** Write n = b^L·y, y = (a + s)/m, s = ((c − a)b^v − c)/b^L, |s| < b^{v+1−L}.
   Then floor(n²/b^{2L−P}) = floor(b^P y²) and floor(n³/b^{3L−P}) = floor(b^P y³) exactly. Compare with
   Z₂ = b^P a²/m², Z₃ = b^P a³/m³: |b^P y² − Z₂| < 2b^{P+v+2−L}/m² and |b^P y³ − Z₃| < 3b^{P+v+3−L}/m³; the fractional parts
   of Z₂, Z₃ are nonzero multiples of 1/m², 1/m³ (a²/m² terminates in base b only if m | a, and gcd(b, m) = 1).
   So when **L ≥ P + v + 5** both perturbations are below 1/m², 1/m³ (b ≥ 2) and the floors equal floor(Z₂),
   floor(Z₃): the digits of n² at positions 2L − 1 … 2L − P are the fractional digits 1…P of a²/m², and the same for
   n³ at 3L − f. With z₂, z₃ the numbers of leading zero fractional digits, ℓ(n²) = 2L − z₂ and ℓ(n³) = 3L − z₃.
   P_a := the first depth at which either (i) the significant digits of a²/m², a³/m³ so far contain a repeat, or
   (ii) both leading digits are known and z₂ + z₃ ≠ 5L − b (length wrong). Every candidate with v ≤ L − P_a − 5 is not
   nice. Digits by long division (128/64-bit `divq`, quotient < b).
3. **AM (a = m).** n = b^L − δ with 1 ≤ δ ≤ b^v; for v ≤ L − 3, n² ∈ (b^{2L} − b^{2L−2}, b^{2L}), so digits 2L − 1 and
   2L − 2 of n² are both m: not nice.
4. **Survivors** (v < K_c and v > L − P_a − 5, or the AM range) go through the digit-sum condition (n ≡ ua + vc mod m;
   nice ⇒ n² + n³ ≡ b(b − 1)/2 mod m) and then a full exact check: n², n³ by schoolbook multiplication in base b,
   lengths and every digit counted.

Since K_c and P_a are typically ≈ √b while L ≈ b/5, there are no survivors above a few thousand except where some
c or a has an unusually long collision-free expansion (e.g. bases b ≡ 5 mod 20 near 10⁵, where c = a = b − 3 reach
K, P ≈ b/8; 27 bases of the block had survivors, 3 words passed the digit sum, all exact-checked, none nice).
Cost per base O(b·√b) for the tables, plus the survivors.

## Validation (all passed)

| test | scope | result |
|---|---|---|
| `brute.c` (no filter at all: every u, a, c for every L with 5L − 3 ≤ b + 5, full n², n³, definition) vs `c12 search` | every base 2–116 (115 bases) | identical per base; both find exactly 69 in base 10 (`out/brute_a.out`, `brute_b.out`) |
| `c12 verify`, exhaustive: **every** candidate of the base, its discard reason checked digit by digit against exact n², n³ (LOW: all K_c low digits of both powers; HIGH: all P_a top digits of both powers and the two lengths; AM: the two top digits), and its exact niceness computed | every base 7–115 with candidates (88 bases, 6.79·10⁶ candidates) | 0 mismatches, 0 discarded nice numbers; 246,461 survivors exact-checked; the one nice number is 69/base 10, not discarded |
| same, stratified random sample (uniform v; v < K_c; v near L) | every base 116–2,000 (two passes with different seeds: 900 + 90 samples per base to 700, 120 + 90 above) | 0 mismatches in 682,800 sampled candidates (306 of them survivors, exact-checked) (`out/verify_final_*.out`, `verify_final2_101_2000.out`) |
| same at large b (exact 20,000-digit roots) | b = 100,000 and 100,003, 9 candidates each (LOW, HIGH-collision, HIGH-length) | 0 mismatches |
| ASan + UBSan build | search 2–300, verify 2–98 (exhaustive) | clean |
| optimised arithmetic (64-bit b-adic step, `divq`) vs first version (128-bit) | search 2–2,000, b = 100,000 and 100,004 | output identical except CPU time |

Validation of *every* candidate in every base to 2,000 by plain brute force is not affordable (Σ L·b² ≈ 8·10¹¹
candidates, ≈ 200 core-hours); the plain brute force stops at 116, the exhaustive instrumented check at 115, and
2–2,000 is covered by the rules' digit-by-digit checks on samples plus the exact check of all survivors.

## Cost (eventeo FX-6300 under load 15–20, CPU time per base)

| bases | mean CPU s/base |
|---|---|
| 100,000–105,999, b ≢ 0 mod 5 | 0.39 |
| same, b ≡ 0 mod 5 (the length rule never fires, HIGH runs to the collision) | 0.97 |
| (10⁵, 10⁶], 7-smooth / 11-smooth / random, b ≢ 0 mod 5 | 4.4 / 4.0 / 6.7 |
| same, b ≡ 0 mod 5 | 10.3 / 9.9 / 16.9 |

A survivor that passes the digit sum costs ≈ 10 s at b ≈ 10⁵ (schoolbook cube of a 20,000-digit number).
For comparison the bridge's measured cost on eventeo is 0.048 s/base at 10⁵ and 0.50 s/base at 10⁶ (`RUN-1E6.md`):
mine is ≈ 8–20× slower (O(b^1.5) against its ≈ O(b)); the whole range 10⁵–10⁶ (720,000 bases, mean ≈ 7.5 s each)
would take ≈ 1,500 eventeo core-hours with this program, so it is a spot-check tool, not a replacement.

**Core-hour tally (CPU time):** brute 9.7 min; sanitizer builds 1.5 min; verification 24 min (11 min of it a first
pass rerun after the arithmetic change); production 5,864 s = 97.7 min (block 2,559 s, smooth7 958 s, smooth11
1,404 s, random 943 s); diagnostics/timing ≈ 2 min. **Total ≈ 135 min ≈ 2.3 core-hours.**

## Comparison with the published record (`PUSH24/XII6/`, read after everything above was finished)

- **Final result:** for all 5,309 bases above 100,000 covered here, the bridge's `S` line reports nice = 0, bad = 0
  (`run1e6/MERGE.txt` VERIFIED). Same conclusion. For 2–2,000 both report only 69/base 10.
- **Low-end diagnostic J(c)** (bridge `E … J` lines: digits with end ≥ h = ⌈L/2⌉) against my K_c − 1, bases
  101–2,000: the same 1,582 (b, c) listed by both, identical values in 1,580; the other 2 (b = 110, c = 57: 21 vs my 22;
  b = 148, c = 142: 29 vs 30) are the bridge capping at L − 1. At the large bases checked (100,125; 100,665; 101,625;
  103,205; 104,265) J = K_c − 1 exactly (e.g. 12,513 for c = 100,122 at b = 100,125).
- **High-end diagnostic.** The bridge's K(a) is a different quantity (an end in u), not my fractional depth P_a; where
  both are listed, K(a) − P_a is 2 or 3 (two exceptions, −1 and 0; and the bridge does not use the length condition, so it lists ≈ 3.6× more
  high-end digits than I keep). Not comparable value by value; not a disagreement.
- **Words through the digit-sum congruence** (bridge `W` lines vs my survivors that pass the digit sum), 101–2,000 and
  100,001–105,999: 3,043 words common; 1,211 only mine (my high-end rule is weaker; all exact-checked: not nice);
  8,347 only the bridge's: 8,343 fail the length condition ℓ(n²) + ℓ(n³) = b (checked with Python big integers,
  including all 6 such words in the block), and the remaining 4 (b = 105) have a repeated digit among the top two
  digits of n² or n³ (checked with big integers), which is what my HIGH rule reported. In the block the three
  words I exact-checked (b = 100,665; 101,625; 104,265) are exactly the bridge's `W` lines for those bases.
- **Bases with long ends:** each of the 27 block bases where my survivor count was positive has a bridge `P` line
  (end-passing pair) involving the digit b − 3, and there my survivor count exceeds their `words=` by 1, 2, 3 or 6
  (my margin of 5 in rule 2 against their exact end). The bridge has words in 107 block bases; in the other 80 my
  length rule removes the digit a before any word is formed.

No disagreement with the published record was found.

## Caveats

- Above 100,000 this is a sample (5,309 of 720,000 bases), chosen as the brief asked; it is not a second full
  verification to 10⁶ (that would be ≈ 1,500 eventeo core-hours with this program).
- `c12.c`'s `dump` mode and `C12_WORDS` print were added after the production runs for the comparison only; the
  search logic is unchanged (search 101–2,000 rerun with the final build gives the same counts).
- Process slips, recorded for the director: one foreground call exceeded the 120 s default and was moved to the
  background by the harness (output under ivory `/tmp`, deleted; the orphaned remote process was killed by PID after
  ≈ 2 min); one chained call's ssh timed out while a 540-s chunk was still running, and that chunk finished on its own
  timeout a minute later; three short timing runs (≈ 5 s CPU) on eventeo ran without `nice`; one awk line on ivory
  wrote a few kB to `/dev/shm` and deleted it at once. Nothing of mine is running (`ps` on eventeo and ivory, 05:50 UTC).

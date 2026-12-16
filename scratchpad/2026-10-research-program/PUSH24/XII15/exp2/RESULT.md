# XII-15 experiment 2: the statements of PROOF.md §13 on exact data (2026-12-16, 04:02–05:40 UTC)

## Verdict on the kill criteria

1. **A long end outside the classes in a growing family: not met.** Ends ≥ ⌈m/10⌉ outside the 15 classes: 4 digits,
   all at m ≤ 1,964. Ends ≥ ⌈3m/40⌉ outside the 25 classes: 188 digits, all at m ≤ 12,092. None in any family up to
   m = 1.6·10⁷.
2. **An end-passing pair at an m outside the stated shape in a growing family: not met.** The largest m with a pair
   outside "m = G·P, G ∈ {3, 4, 6, 8, 9}, P prime" is 768. At 5 | m the largest m with any pair is 525.
3. **A failure of [W-D] as stated: not met.** The wall holds at every one of 1,276,399 tested centres that satisfy its
   hypotheses. It also holds in a stronger form (below).

Two corrections and one addition come out of the data. The addition (walls at half-integral centres) explains every
observed end maximum except one class, and it closes G = 7.

## 1. Code, checks, ranges

- `bridge2.c`: a copy of the validated `XII6/bridge.c` (sha 20209ec8). Three changes: bases with 5 | m are no longer
  skipped; E lines are printed at ⌈3m/40⌉; two modes read bases ("list") or digits ("endslist") from stdin.
- `val2.py`: my own big-integer J and K, straight from the [C12] definitions (b-adic series for the low ends, long
  division for the high ends).
- Checks, all including 5 | m:
  - exact mode of `bridge2` against `val2.py`, every digit of every base 101 ≤ b ≤ 401: 200,239 E and P lines,
    byte-identical;
  - sieve mode against exact mode, 101 ≤ b ≤ 2,001: 223,395 lines, identical;
  - sieve test at the cut 3m/40, 2,002 ≤ b ≤ 6,001: 16,002,000 digits, 0 errors.
- `wdtest.py`, `wdhalf.py`: the cube digit D(k) from F(k) in exact integers. Self-test against long division and the
  b-adic series: 0 mismatches.
- `classdig.c`: lists every digit with g = gcd(x², m) ∈ [2, 12], Q ≤ 4, |τ| ≤ 12g. Every one of the 25 classes is
  covered. Exact ends of these digits come from `bridge2 endslist`.

| set | bases | bar | pairs |
|---|---|---|---|
| every b, 1,001 ≤ m ≤ 30,000 | 29,000 | 3m/40 | all |
| every b, 100 ≤ m ≤ 2,000 (validation run) | 1,901 | 3m/40 | all |
| 5 \| m, 1,005 ≤ m ≤ 200,000 | 39,800 | 3m/40 | all |
| 5 ∤ m, 1,001 ≤ m ≤ 10⁶ (`XII11/data/elines_1001_1e6.txt`; exp1 pairs) | all | m/10 (h = ⌈m/10⌉ when 10 ∤ m) | all |
| families (`fam_tags.txt`), 10⁵ ≤ m ≤ 1.6·10⁷ | 542 | 3m/40 | all |
| extra families (`ext_tags.txt`), 10⁴ ≤ m ≤ 1.6·10⁷ | 188 | 3m/40 | all |
| class digits with exact ends at the family bases and 104 small composite bases | 671 bases, 61,620 digits | all ends | — |
| every digit of 29 composite bases near 3·10⁴ | 839,939 digits | all ends | — |

The 542 family bases:
- m = G·P for every G = 1 … 30, six sizes each from 3·10⁵ to 1.6·10⁷, plus 40 more with G = 7;
- 51 balanced semiprime cofactors G·P₁·P₂ (P₁ ≤ P₂ ≤ 2P₁; G ∈ {1, …, 9, 12});
- every 2^i·3^j in [2·10⁵, 4·10⁶] and 120 other 7-smooth m;
- 94 prime powers.

The 188 extra bases: 150 random m = 7P (10⁴ to 1.6·10⁷) and 40 m = G·p₁·P (G ∈ {3, 4, 8, 9}, p₁ ∈ {11, 13, 31, 101, 1009}).

A digit's class is (g; Q; |τ|) with Q·x³ = g·m·A + τ, gcd(Q, A) = 1, τ ≠ 0, chosen to minimise 2Q + |τ|/g (Q ≤ 13).
"Shape" uses G = the 7-smooth part of m and H = m/G.

## 2. Statement by statement

**Conjecture L** ("for m ≥ M₁, 5 ∤ m, m ≢ 2 (mod 4): an end ≥ ⌈m/10⌉ forces m = G·P with P prime and G ∈ {3, 4, 8, 9},
or m = 2^i·3^j"). **Confirmed, with M₁ = 784.**
- Below that there are 172 exceptions at m ≤ 783 (every shape: primes, 7P, 12P, 27P, products of two primes; mostly
  unit digits).
- From 784 to 10⁶ there is no exception: 37,093 bases with a long end (5 ∤ m), every one 3P, 4P, 8P, 9P or 2^i3^j.
- Families to 1.6·10⁷: 20 bases with a long end. They are 4P, 8P, 3P and seven 2^i·3^j (the largest 9·2¹⁸ =
  2,359,296).
- At 5 | m the analogue also holds, but only by a margin of O(1). Long ends occur only at m ≤ 10,390 (5P, 10P, smooth
  and other small shapes). Above 10,390 the (5; 1; 25) digits keep ends ≥ 3m/40 (1,071 digits at 5P and 10P) and stay
  at ≤ ⌈m/10⌉ − 3, squeezed under a wall at m/10 (§3).
- Note: reading B reported long ends at 5 | m only up to m = 2,560; the full run finds them up to 10,390
  (b = 10,391, x = 8,935, K = 1,039 = m/10).

**§13.4 structure (1)/(2)/(3)** (5 ∤ m, m ≢ 2 mod 4). **Confirmed.**
- Every base with a long end, 1,001 ≤ m ≤ 10⁶, is in (1) m = G·P (36,566 bases) or (3) heavy-smooth (18 bases, all
  2^i3^j).
- Case (2) (balanced semiprime) never occurs. G = 7 never occurs either.
- Smooth bases with a long end are exactly the 2^i3^j bases: no 7-smooth m with 5 or 7 as a factor has one above
  m = 2,560.

**Theorem S classes in the data** (not a test of the theorem, which starts at 10¹⁶):
- ends ≥ m/10 outside the 15 classes: 4 digits at m ≤ 1,964 ((4; 1; 24) three times, (3; 1; 18) once);
- ends ≥ 3m/40 outside the 25 classes: 165 digits (every b, m ≤ 30,000; largest m 12,092) and 23 digits (5 | m;
  largest m 5,965);
- none in the families.

**Conjecture P** ("pairs only at m = G·P, P prime, G ∈ {3, 4, 8, 9}"; G ∈ {3, 4, 6, 8, 9} without the congruences).
**Confirmed.**
- Every b, 1,001 ≤ m ≤ 30,000: 1,579 pairs, all at 4P (1,203), 8P (338), 3P (31), 6P (4), 9P (3).
- 5 ∤ m to 10⁶ (exp1): 28,301 pairs, all of that form.
- 5 | m: no pair for 526 ≤ m ≤ 200,000.
- Families and extra bases: 4 pairs (at 4P and 8P), and none at:
  - balanced semiprimes;
  - G·p₁·P;
  - G ∈ {7, 12, 16, 18, 24, 27, 36};
  - smooth bases;
  - prime powers.
- The largest exception overall is m = 768 (2⁸·3).

**[W-D]** (§13.4: "if q·X = m·ζ + τ, D | m, q·D ≥ 4, 6|τ|q·D² ≤ m, the centres c with τ(2c − 1) + 2ζ ≡ 0 (mod m/D)
… both ends ≤ σ + 4qD + 5"). **Confirmed, and confirmed in a corrected (stronger) form.**
- Direct test of the reflection itself (D(c − qD) = D(c + qD) or D(c − 2qD) = D(c + 2qD)):
  - setup: every q ≤ 6, every divisor D of m, up to 10 centres per (q, D) anywhere in |c| ≤ L;
  - digits: 37,912 slow digits (q ≤ 4, |τ| ≤ 64) at 104 bases with composite cofactors, smooth m, prime powers and
    5 | m; 4,000 long-end digits up to 10⁶; 3,000 class digits up to 1.6·10⁷;
  - result: 1,276,399 centres satisfy the hypotheses, **0 failures**.
- The corollary (ends ≤ σ + 4qD + 5, minimised over D and over q ≤ 12) is never exceeded: every long-end digit, all
  52,320 class digits with a usable D, and every digit of the 29 small composite bases.
- **Correction 1 (q·D):** q·D ≥ 4 can be weakened to q·D ≥ 2: there are 0 failures in 72,596 centres with
  q·D ∈ {2, 3}. q·D = 1 does fail, at 2–7 % of centres (e.g. b = 10,202, x = m − 2, q = 1, τ = −8, D = 1, c = 2).
- **Correction 2 (the constant 6):** no failure while 6|τ|qD²/m ≤ 1.5 (over 100,000 centres). The first failure is at
  1.728 (b = 18,001, x = 2,996, q = 1, τ = −64, D = 9, c = −3,015). So the constant cannot go below about 3.5.
- **Addition, [W-D½] (walls at half-integral centres; not in §13):**
  - statement: let q·D be odd and ≥ 3, and 6|τ|qD² ≤ m. Then every odd s with τ(s − 1)/2 + ζ ≡ 0 (mod m/D) has
    D((s − qD)/2) = D((s + qD)/2) or D((s − 3qD)/2) = D((s + 3qD)/2).
  - why: for Δ = qD·j with j odd, F(k + Δ) − F(k) ≡ D·j·[τ(s − 1)/2 + ζ] + D·j·τ/m (mod m), where s = 2k + Δ is odd.
    It is the same computation as Lemma W, Step 1.
  - test: 0 failures in 233,844 centres with ratio ≤ 1, and in 56,251 more with ratio ≤ 2. It fails at q·D = 1.
  - effect: when m/D is odd, the half-integral walls fall between the integral ones, and the step of the walls halves,
    from σ to σ/2.

**Law A** (α ≤ (g − 2Q)/|τ| + o(1) outside the rational-cube classes). **Confirmed with an O(√m) error term.**
- The largest excess (e − αm)/√m is 3.02, for (3; 1; 9) at m = 223,206; it is at most 1.76 in the other classes.
- At m ≥ 10⁵ only (3; 1; 9) (3.02) and (4; 1; 16) (0.02) exceed α at all.
- A usable form: e ≤ αm + 3.1·√m.

**Law B** (the displayed bound E(x) ≤ min_D m_D/gcd(2u, m_D) + 4QD + 5). **Never exceeded** (an_elines, an_all, an_five,
an_fam, class digits). It is tight (e/bound > 0.95) only in a few places: (4; 1; 8) at 8P, (9; 2; 27) at 9P, (3; 1; 9) at 12P, and
(5; 1; 25) at 10P. Elsewhere it is up to 2× too weak, and the half-integral walls account for the difference.

## 3. Observed maximal ends by class and shape (`table.md`; m ≥ 10⁴, every source merged)

Law B′ = the wall bound with both kinds of centres (q ≤ 6, D | m, 6|τ|qD² ≤ m): largest gap between consecutive
walls + 4qD + 5 (`lawb2.py`). Law B′ is **never exceeded**: 110,987 digit records with a bound, plus all 839,939 digits of the
small composite bases.

| class (g; Q; \|τ\|) | Law A α | shape | max e/m (at m) | Law B′ gap/m | e/B′ max |
|---|---|---|---|---|---|
| (3; 1; 9) | 1/9 | 3P, 6P | 0.1241 (10,938); 0.1051 at 6·10⁶ | 1/6 | 0.74 |
| (3; 1; 9) | 1/9 | 12P / 15P / 24P / 30P | 0.083 / 0.030 / 0.027 / 0.026 | 1/12, 1/30, 1/24, 1/30 | 0.98 / 0.89 / 0.64 / 0.79 |
| (4; 1; 8)\* | — | 4P, 8P | 0.1257 (10,072); 0.1250 at 1.57·10⁷ | 1/8 | 1.000 |
| (4; 1; 8)\* | — | 12P, 16P, 20P, 24P, 28P | exactly the gap: 1/24, 1/16, 1/40, 1/24, 1/56 | same | 1.000 |
| (4; 1; 16) | 1/8 | 4P | 0.1256 (10,924) | 1/8 | 1.000 |
| (4; 1; 24) | 1/12 | 4P / 8P | 0.0932 (10,196) / 0.0891 (15,112); 0.0613 at 1.57·10⁷ | 1/8, 1/16 | 0.74 / 0.98 |
| (4; 2; 16)\* | — | 4P, 8P | 0.0625 (2.9·10⁵), 0.0633 (2.9·10⁶) | 1/4, 1/8 | 0.25, 0.51 |
| (4; 2; 16)\* | — | 12P … 28P | 3/4 of the gap, every G: 0.0625, 0.0469, 0.0375, 0.0313, 0.0268 | 1/G | 0.750 |
| (5; 1; 25) | 0.12 | 5P, 10P | 0.0999 (36,545), 0.1000 (10,390) | 1/10 | 0.998 |
| (6; 1; 36) | 1/9 | 6P | 0.0828 (26,706) | 1/12 | 0.986 |
| (7; 1; 49) | 5/49 | 7P | 0.0690 (361,991) | 1/14 | 0.965 |
| (7; 1; 49) | 5/49 | 14P / 21P / 28P | 0.058 / 0.023 / 0.035 | 1/14, 1/42, 1/28 | 0.81 / 0.95 / 0.98 |
| (8; 1; 64)\* | — | 8P | 0.0589 (10⁷) | 1/16 | 0.94 |
| (9; 1; 27)\* | — | 9P, 27P | 0.0556, 0.0185 | 1/18, 1/54 | 1.000 |
| (9; 1; 27)\* | — | 2^i3^j, 3^9 | 0.1113 (18,432); 0.1112 at 3^9 | 1/9 or **no wall** | 1.000 / — |
| (9; 2; 27) | 0.185 | 9P | 0.1113 (16,407) | 1/9 | 1.000 |
| (9; 2; 54)\* | — | 2^i3^j | 0.0847 (26,244) | **no wall** | — |
| (12; 3; 72) | 1/12 | 12P | 0.0416 | 1/24 | 0.998 |
| any class | | G·p₁·P, p₁ ≤ 1,009 | ≤ the gap m/(G·p₁) scale (max 0.057, (11; 2; 121) at p₁ = 11) | | ≤ 0.99 |
| any class | | G·P₁·P₂ balanced | **≤ 3.0·√m** for m ≥ 10⁵ (87 bases, 15,178 digits); max e/m 0.0093 | — | — |

(\* = rational-cube class; Law A is silent there.)

Reading the table:
- **Law B′ governs every class at G·P, at G·p₁·P and at the walled smooth bases.** Its gap is m/(2D) where §13's Law B
  has m/D (D = G, Q = 1, m/D odd), and this is the "improvement to m/8 by half-integral centres" that §13.4 mentions
  for g = 4. The observed maximum reaches 0.99–1.00 of Law B′ in (4; 1; 8), (4; 1; 16), (5; 1; 25), (6; 1; 36),
  (9; 1; 27), (9; 2; 27) and (12; 3; 72).
- **Law A is the binding law** for (3; 1; 9) at 3P and 6P (1/9 < 1/6) and for (4; 1; 24) at 4P (1/12 < 1/8).
- **A third mechanism, strictly below both laws:**
  - (4; 2; 16), a rational-cube class of the 15: its maximum is m/16 at 4P and 8P, and exactly 3/4 of the wall gap at
    G·P for 12 ≤ G ≤ 28. It never reaches 3m/40 above m = 11,048, so a proof of the 1/16 law would remove it from the
    list.
  - In the heavy-smooth bases with no usable wall ((9; 1; 27) at m/9, (9; 2; 54) at 0.085, (4; 2; 16) at 1/16, (4; 1; 24)
    at 0.064 at 2²¹), the ends are set by something other than walls, perhaps a coset law.
- **No observed end exceeds Law A + 3.1√m, Law B, or Law B′.**

## 4. The four open items

1. **[W-D]: true on the data, and worth proving in the stronger form.** Prove it for general D with q·D ≥ 2, together
   with [W-D½] for odd q·D ≥ 3. The proof of XII14 Lemma W should carry over: Step 1 there is the case of even Δ, and
   odd Δ is the same computation.
2. **Balanced semiprime cofactor: looks like an artefact.** At m = G·P₁·P₂ (P₁ ≈ P₂) no digit of any class has an end
   above 3.0·√m (m ≥ 10⁵). That is the size of a random collision. The obstacle is the hypothesis 6|τ|qD² ≤ m, not the
   numbers. The data suggest proving that these digits are not slow at all modulo the cofactor, rather than finding a
   wall.
3. **Heavy-smooth m: a real obstacle, but a narrow one.** Above m = 2,560, long ends occur at m = 2^i·3^j only, up to
   3.19·10⁶ (2·3¹³; 9·2¹⁸ = 2,359,296 is the largest with m ≢ 2 mod 4):
   - (9; 1; 27) at m/9 + O(1);
   - (3; 1; 9) up to 0.107.
   At several of these bases there is no usable wall at all. Conjecture L already lists 2^i·3^j as an exception. No
   other heavy-smooth m (with a factor 5 or 7, or a prime power p^k with p > 3) has a long end above m = 2,560. The
   prover should treat 2^i·3^j as its own family.
4. **G = 7: an artefact of Law B as written.** At m = 7P (180 bases, 368 digits of class (7; 1; 49), m ≤ 1.6·10⁷):
   - the largest end is 0.0690·m (m = 361,991), always below m/14, the Law B′ gap (D = 7, q = 1, odd);
   - there is no end ≥ 3m/40 at 7P above m = 7,147, no long end above m = 553, and no end-passing pair above m = 768.
   Theorem S (m ≥ 2·10¹⁷) puts every long-end digit at m = 7P in (7; 1; 49). [W-D½] with D = 7, q = 1 bounds both
   ends of every such digit by m/14 + 33 once m ≥ 14,406, and m/14 + 33 < m/10. Together these would close G = 7.

**What a prover should aim at next:**
- (i) [W-D] with q·D ≥ 2 and [W-D½], in one lemma. With Theorem S this closes G = 7, explains G = 5, 6 (m/10, m/12),
  and gives m/8 for g = 4 at m = 4P from q = 3, D = 1.
- (ii) The 2^i·3^j family separately.
- (iii) A non-wall argument for balanced cofactors.
- (iv) Optional: the 1/16 law for (4; 2; 16).

## 5. Not computed

- Every m at the bar 3m/40 beyond 30,000 when 5 ∤ m. The file to 10⁶ is at m/10 only.
- 5 | m beyond 2·10⁵.
- Nothing above m = 1.6·10⁷ (the code's limit). "P up to 10⁷" was reached only for G = 1; for G ≥ 2, P ≤ 1.6·10⁷/G.
- The families are samples (6 sizes per G), not all P.
- Law B′ uses q ≤ 6. Its additive term 4qD + 5 is borrowed from Corollary W, not derived. [W-D½] is a data-found
  statement with a one-line derivation of the congruence, not a proof.
- Unit digits at the bar 3m/40 were not analysed separately. In the complete ranges none has an end ≥ 3m/40 above
  m = 12,092.
- No proofs.

## Files (all in this directory)

- Code:
  - `bridge2.c` (with `driver.sh`, `driver2.sh`);
  - `val2.py`, `classdig.c`, `mkbases.py`, `mkext.py`, `mkwdbases.py`;
  - `analyse.py`, `report.py`, `analyse_cls.py`, `lawb2.py`, `chk_b2.py`, `chk_allx.py`, `table.py`;
  - `wdtest.py`, `wdhalf.py`.
- Runs (`runs/`):
  - `all_1001_30000.out.gz`, `five_1005_2e5.out.gz`, `run_101_2001_val.out.gz`;
  - `fam.out`, `ext.out`, `cls.out.gz`, `ends_cls.out.gz`, `progress.txt`.
- Analyses:
  - `an_elines/`, `an_all/`, `an_five/`, `an_fam/`, `an_ext/` (report.txt, b2.txt, digits_b2.jsonl.gz, pairs.jsonl.gz);
  - `an_cls_report.txt`, `cls_digits_b2.jsonl.gz`, `table.md`;
  - `wd_slow.out`, `wd_long.out`, `wdhalf_slow.out`, `wdhalf_long.out`, `wdhalf_cls.out`, `chk_allx.out`
    (`allx_ends.out.gz`).
- eventeo `~/research/xii15-exp2/` holds the same raw outputs uncompressed: `all_1001_30000.out`, `fam.out`,
  `five_1005_2e5.out`, `cls.out`, `ends_cls.out`, `ext.out`, plus the validation files `br_*`, `val_101_402.out`,
  `run_101_2002.out`. Nothing larger.
- Runs: eventeo, one process at a time, `nice -n 15`, `ulimit -v 2000000`, 04:06–05:32 UTC. Short checks on ivory under
  the ivory rules.

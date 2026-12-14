# XII-9: second independent check (referee B), 2026-12-14 16:57–17:20 UTC

Text checked: `PROOF-v1.md` (with `SKETCH.md`, `NOTES.md`, `tables.py`/`lib9.py`, `tables.out`, `check.out`).
`PROOF.md`, `CHECK.md` and `check2/` were not opened until the sections above "Against the first check" were written.
Scripts and outputs: `checkB/`.

## Verdict

**No ERROR and no GAP found.** Proposition A (with its computed lists), Theorem W, Theorem 4 and Corollary 5 hold as
stated, given the cited inputs ([X7.1], [X5.n], [X8.2c], [X8.4], [C12], [N]) and, for Corollary 5, the soundness of
the probe sieve of `bridge.c`. Three SLIPs, none of which touches a result: one false parenthetical claim after
Theorem W (§0, lines 67–68), one mislabelled integer in the application of the walls (§4), one loose gloss of the
class definition (§0). I re-derived every lemma of §§2–6 by hand, re-implemented Computation T from the lemma texts
(same 17 + 78 classes), and ran four small experiments of my own (exact certificate scan of every residue on three
bases, Theorem W at the edge of its hypothesis on 175 digits, exact ends from the definitions on six bases): no
counterexample anywhere.

## The statements as I would sign them

m = 9M, M prime, b = m + 1, E = ⌈0.0885·m⌉ (α = 177/2000 exactly).

- **Proposition A.** For prime M ≥ 10⁶ and a digit x, 1 ≤ x ≤ m − 1, M ∤ x, with J(x) ≥ E or K(x) ≥ E: if 3 | x
  (x = 3x′), then q⁰·(x′³ mod 3M) = 3M·a + t with gcd(a, q⁰) = 1 for one of the 17 pairs (q⁰; ±|t|) of the table;
  if 3 ∤ x, then q⁰·(x³ mod m) = a·m + τ with gcd(a, q⁰) = 1 for one of the 78 pairs (q⁰; ±|τ|) of the table. The
  tables are the output of Computation T and part of the statement. — Signed as stated.
- **Theorem W.** m = G·M, G ≥ 3 odd, M an odd prime, 1 ≤ x ≤ m − 1, q·x³ = P·m + τ with q ≥ 1 odd, M ∤ τ,
  M ≥ 100·G·q·|τ|. Then every set of consecutive integers on which the cube digits D(k) are pairwise distinct has
  fewer than M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements; hence J(x) < M/2 + 1 + 6Gq + √(2GqM/|τ|) and
  K(x) < M/2 + 7 + 6Gq + √(2GqM/|τ|). — Signed as stated. **Not** signed: the parenthetical "both ends below
  0.0565·m (M ≥ 10⁶, q ≤ 7, |τ| ≥ 1, M ≥ 900·q·|τ|)" (SLIP 1); what is true is the same claim for the 62 listed odd
  classes.
- **Theorem 4.** For prime M ≥ 10⁶ and a nice two-run number [a]^u [c]^v in base 9M + 1: a ∈ ℛ(m) and K(a) ≥ E, or
  c ∈ ℛ(m) and J(c) ≥ E, with ℛ(m) the 5 + 27 classes (up to sign) of §0. — Signed, resting on the lists, Theorem W,
  [X8.4] (= Corollary 4 of XII-8, G = 9; its hypotheses m ≥ 949,000 and a ≠ c hold) and [X8.2c].
- **Corollary 5.** For each of the 55,010 primes 1,000,003 ≤ M ≤ 1,777,771 (b from 9,000,028 to 15,999,940; count
  re-done, `checkB/primecount.out`) base 9M + 1 has no nice two-run number. — Signed, given Theorem 4 and the
  computation R (sieve soundness cited from XII-6, not re-checked; my exact ends agree on five of these bases).

## Findings

### ERROR
None.

### GAP
None that affects a result. Two remarks that are not gaps:
- Computation T is floating-point, not interval arithmetic. The closest unlisted pair to its threshold is
  (5; 86) for 3 ∤ x: S₁ = 0.163072 against ½ − Ē₁ = 0.163289 (margin 2.2·10⁻⁴); for 3 | x, (10; 1): S₉ = 0.37299
  against 0.38776. The margins exceed rounding error by eleven orders of magnitude (`checkB/margin.out`).
- Corollary 5 rests on the probe sieve of `PUSH24/XII6/bridge.c` (cited, validated there and in `validate.out`); I
  did not re-read that code.

### SLIP
1. **§0, after Theorem W (lines 67–68):** "every digit with an odd-denominator slow cube has both ends below 0.0565·m
   (M ≥ 10⁶, q ≤ 7, |τ| ≥ 1, M ≥ 900·q·|τ|)". False as stated: at M = 10⁶ the bound M/2 + 7 + 54q + √(18qM/|τ|) is
   509,764 = 0.05664·m for (q, |τ|) = (5, 1) and 511,610 = 0.05685·m for (7, 1). Neither pair is a listed class
   (3 ∤ x needs τ ≡ ±q mod 9; 3 | x gives 27 | τ); the largest bound over the listed odd classes is 508,322.3 =
   0.05648·m at (7, 2), as §4 says. Fix: "for the 62 listed odd classes". Nothing downstream uses the general form
   (all bounds stay below E = 0.0885·m by a wide margin).
2. **§4, "Application to m = 9M":** "q⁰·X = 27(3Ma + t) = 9a·m + 27t" treats X = x³ as 27·y with y = x′³ mod 3M. In
   fact x′³ = y + 3Mc, so q⁰X = 9(a + q⁰c)·m + 27t: the integer P is 9(a + q⁰c)/3^i, not 9a/3^i. Theorem W needs only
   *some* integer P, so nothing changes.
3. **§0, class definition for 3 | x:** "the fraction a/q⁰ nearest to x′³/(3M) is in lowest terms" glosses the
   definition (q⁰y = 3Ma + t, gcd(a, q⁰) = 1); "nearest" is only true for |t| < 3M/2 and is not used. Cosmetic.

## What I re-derived by hand

- **Lemma 1.** Multiples of M with |h| < 2b = 18M + 2 are jM, |j| ≤ 18; U(0) = Σw_T = 1, F(0) = ½; j = ±18 gives
  F(2 − 2/b) ≤ π²/(3b³); 2/3 + 1/12 = 3/4. Correct, and the non-resonant term of [X7.1] form (i) (XII-7 line 86–88) is
  the one used.
- **Lemma 2 (3 | x).** (j/9)·X·C(k, 2) = j·3x′³·C(k, 2) ∈ ℤ; the remaining phase is linear with slope
  jX/(9m) = j·x′³/(3M); the Fejér sum gives exactly D_T. Correct; no resonant term is lost (all 17 positive j, the
  negative ones by conjugation).
- **Lemma 3 (3 ∤ x).** j/9 = p/r, gcd(pX, r) = 1 since 3 ∤ X; [X5.7] applies (r ∈ {1, 3, 9} odd); the single t with
  t ≡ −N (mod r) gives ‖·‖ = ϱ_p/r, the r − 1 others ‖·‖ ≥ (1 − ϱ_p)/r ≥ 1/(2r) and D_T ≤ r²/T². Correct. The p_j
  that occur (j = 1…17) all lie in 𝒫.
- **Lemma 4.** Both derivatives recomputed; Ē₉(9·10⁶) = 0.112237, Ē₁ = 0.336711 recomputed.
- **Lemmas 5, 6 (one fraction).** The determinant bound (34B/T, resp. 306B/T, < 1 for T ≥ 700, 7000) forces one
  fraction a/q⁰ with q⁰ | every small frequency; t (resp. τ) is an integer; for multiples of q⁰ the phases are exactly
  i·t/(3M) (resp. i·τ/m), all others are > B/T away. The filters: 3 | x — a prime ℓ ≠ 3 dividing q⁰ and t divides a;
  3 | q⁰ ⇒ 3 | t; 9 | q⁰ and 9 | t ⇒ 3 | a. 3 ∤ x — ℓ | gcd(q⁰, τ) ⇒ ℓ | a (ℓ ∉ {3, M}); τ ≡ q⁰x³ ≡ ±q⁰ (mod 9).
  All are necessary conditions, so filtering by them cannot drop a real class. The ten 3 | x pairs they remove
  ((2; 2), (2; 4), (3; 1), (3; 2), (4; 2), (6; 1), (6; 2), (8; 2), (9; 1), (9; 2)) are each impossible by one of
  these lines.
- **Uniform bounds S₉, S₁.** T/(3M) ∈ [1.5α − 1/M, 1.5α − 2/(3M)], T/m ∈ [α/2 − 3/m, α/2 − 2/m]; |(sinc²)′| ≤ π;
  κ increasing; F′ ≥ −½ gives w̄_j. The ranges |t| ≤ 150, |τ| ≤ 4,067 are those of the lemmas.
- **W1–W6.** All re-derived: the identity F(k₁) − F(k₂) ≡ τe″/M (mod m) (e″(S − 1) even; e″·l even because M is
  odd); W2 both signs; the sweep identity Θ(w) term by term (k − k° = −2Gqw, k + k° + 1 = S + 1 − Gq(e₀″ + 2w),
  τ(S + 1) + 2P = lM + 2τ, G/m² = 1/(GM²)); W4 (λ increasing); W5 (w ≥ 2 since |τ|H(1)/M < 0.04;
  H(w − 1) ≥ 2Gq(w − 1)² needs Gq·e₀″ ≥ 2, true for G ≥ 3; |Θ| ∈ [¼ − c, 0.4515]; λ < 0.2015/(Gq)); W6 (walls are one
  class mod M as M is prime and M ∤ τ; an interval of length ℓ holds ≥ ⌊ℓ⌋ integers; the constant M/2). The passage
  to J, K through [N] (z₃ ≤ 2 gives K − 6). Correct.
- **Application (G = 9).** For the odd 3 | x classes (q, τ) = (q⁰/3^i, 27t/3^i): (1, 27t), (1, ±27), (5, 27t),
  (7, 27t); hypothesis M ≥ 900q|τ| needs at most 510,300; bounds ≤ 508,322.3 < E.
- **§5.** x = jM: gcd(x², m) = M for 3 ∤ j; for j ∈ {3, 6} the square expansions are constant.
- **Theorem 4.** Case analysis complete: long digits outside ℛ are in 𝒦₉ ((2; ±1) ⇔ 2x³ ≡ ±27 mod 9m, gcd(x², m) = 9);
  13 ≤ E − 1; L − E + 1 ≥ (m + 1)/5 − αm > m/9 + 4 for m > 9,772; 2E − 2 ≤ 0.177·m < L; [X8.2c] applies to 𝒦₉ digits
  (m ∤ x²); [X8.4] for two distinct 𝒦₉ digits (its Theorem 3(a) needs M > 38,183, 3(b) m ≥ 949,000; Corollary 4
  needs no split condition for G = 9). Digits 0 and m: J(0) = 0, J(m) ≤ 1, K(m) = 2 (XII-5's convention).

## What I only read

[X7.1] (Theorem 1 of XII-7: read its proof, form (i), lines 72–94; not re-checked), [X5.*], [X8.2c], [X8.4] (read the
statements and the proof of Corollary 4, lines 396–398), [N] (read Lemma N(i) of XII-2), `bridge.c` (not read).

## Experiments (`checkB/`; on eventeo under `nice -n 10`, one process at a time, ≈ 2 CPU-minutes in all)

1. **Computation T re-implemented** (`tablesB.py` → `tablesB.out`; written from the lemma texts, no import of
   `lib9`). Same lists at M₀ = 10⁶: 17 classes (3 | x) and 78 (3 ∤ x), identical to §3. B = 25 and 40 give the same
   lists, B = 15 adds two 3 ∤ x classes, B = 10 adds more (B is a free parameter; any value gives a valid list).
2. **Exact scan of the certificate** (`scan.c` → `scan.out`): for M = 1,000,003, 1,299,709, 1,777,703 every residue
   y ∈ [0, 3M) (3 | x) and every X₀ ∈ [0, m) with X₀ ≡ ±1 (mod 9) (3 ∤ x), whether or not it is a cube, with the exact
   T, w_j and non-resonant term: every residue whose bound reaches ½ lies in a listed class (38 / 154, 38 / 128,
   36 / 98 flagged; 0 unlisted). Largest value outside the lists: 0.4802 / 0.4978 (the latter at (5; 86)), then
   0.466 / 0.456 and 0.452 / 0.414. So no resonant class is lost at these three bases, independently of the lists'
   derivation.
3. **Theorem W at the edge** (`walltest.py` → `walltest.out`): G ∈ {3, 5, 9}, q ∈ {1, 3, 5, 7}, τ ∈ {1, −2, ±3, −G,
   2G + 1, 9, 27}, the first two primes M ≥ 100Gq|τ| (ratio 1.000–1.04): 175 digits, the longest run of pairwise
   distinct D(k) over k ∈ [−2M, 2M]; largest run/bound 0.9855 (G = 9, q = 1, τ = 27: run 12,162 = M/2 + 3.5).
   Identities W1, W3 exact (rational arithmetic) at 20 random walls per case: 0 failures. Also q with 3 | q
   (G = 9, q = 3, τ = 3: 0.884) and τ divisible by 3. Outside the hypothesis (M ≈ M_min/6) and for even q the bound
   was not violated either (not claimed by the proof).
4. **Exact ends from the definitions** (`endsb.c`, b-adic recursion and long division written from [C12]'s
   definitions; validated: J(m − 3) = 55,558 at b = 1,000,072 as in §0, and the nine kill-test ends at b = 291,430
   reproduced exactly). Six bases M = 1,000,003, 1,000,037, 1,299,709, 1,400,039, 1,777,007 (five inside
   Corollary 5's range) and 3,000,017 (above it); every digit M ∤ x whose residue has a fraction a/q⁰ (q⁰ ≤ 17, lowest
   terms) with |τ| ≤ 400 (3 ∤ x) or |t| ≤ 150 (3 | x): about 7,650 digits per base, including all of ℛ(m) (168, 174,
   222, 174, 174, 174 digits; the counts agree with `mkrdig.py`). **No digit outside 𝒦₉ has an end ≥ E.** Largest
   ends: ℛ(m) 0.0580·m (M = 1,400,039); odd listed classes 0.0556·m = M/2 + small (the digit m − 3); unlisted near
   classes 0.0419·m. 𝒦₉ digits reach 0.1087·m, as expected. §5 digits jM: J ≤ 10, K ≤ 12 (J(3M), J(6M) = 2, K = 7).

## What I did not check

[X7.1], [X5.*], [X8.*] themselves; the probe sieve and the 12-minute Computation R (only its prime count, its digit
counts on five bases, and exact ends on those five bases); the kill test; §§8–10 (judgements and the finite-range
cost estimate) beyond the one proved claim in §9 (Theorem W for 𝒦₃: q = 1, τ = ±9, M ≥ 2,700, bound
m/6 + √(2M/3) + 25 — re-derived, correct).

## Against the first check

(Written after the sections above, on first opening `CHECK.md`, 17:16 UTC.)

**Agreement.** Same verdict (no ERROR, no GAP affecting a statement), same four statements signed, same reading of
Theorem 4's case analysis and of [X8.4]'s hypotheses. Its SLIP 1 is my SLIP 1 (same numbers: 0.05664·m, 0.05685·m;
it adds the right reason the pairs cannot occur, 5x³ ≡ ±1 and 7x³ ≡ ±1 (mod 9) being impossible); its SLIP 2 is my
SLIP 3. Its Computation T re-implementation and mine agree with the author's lists.

**What I found that it did not.**
- My SLIP 2: in §4 the integer P of the wall representation for 3 | x is 9(a + q⁰c)/3^i (x′³ = y + 3Mc), not 9a/3^i;
  the first check marks "q⁰X = 9a·m + 27t" as correct. Harmless (Theorem W needs only some integer P), but the
  displayed identity is false as an identity whenever x′³ ≥ 3M.
- The floating-point margin of Computation T: the nearest excluded pair (5; 86) misses the threshold by 2.2·10⁻⁴
  (S₁ = 0.163072 vs 0.163289); it also comes within 0.0022 of ½ at M = 1,000,003 in the exact scan (0.4978, the
  author's C2 number). Not a defect, but it is the place where a change of constants (α, B, M₀) would first add a
  class.
- An exhaustive test of Proposition A's chain in residue space: at three bases every residue (cube or not) whose
  exact certificate bound reaches ½ is in a listed class. The first check sampled digits (near classes plus 20,000
  random digits per base, 300 bases); the two tests are complementary (mine is complete in residues at three
  bases, its covers more bases).
- Theorem W at the literal edge of its hypothesis (M within 0.3 % of 100·G·q·|τ|) and with 3 | q; the first check's
  configurations have M far above 100Gq|τ| for the small (q, τ).

**What it found or did that I did not.** An audit of the author's `rd/` and `rd65/` files (every prime once, cut,
terminators) and exact definitional ends of ℛ(m) on 500 bases of Corollary 5 (I did five, with digit counts only
compared, not checksums); a reading of `bridge.c`; Theorem W with G = 15 and 27; a near-class search on 50 bases
beyond the computed range (I did one, M = 3,000,017); a stress test of Lemmas 5/6 on 2·10⁵ synthetic values.

**Disagreements.** None.

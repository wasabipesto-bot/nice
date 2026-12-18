# PR 78 (`nine-translates`, issue 77), referee A (written 2026-12-18, finished 13:06 UTC)

## Verdict: PROVED AS STATED (class-conditional)

The Lean theorem `nine_translates` compiles (dependencies first, all unmodified, exit 0, axioms propext,
Classical.choice, Quot.sound), its label Z equals XII16 §1's Z at every integer position (negative ones included),
and the written divisor choice produces a valid factorisation certificate for every m in the claim. The written
steps outside Lean are short, and I checked each one. I found no gap. There are two slips in the wording and none
in the mathematics.

## Recordable statement

Let m = b − 1 > 16,000,000 with 5 ∤ m, 9 | m, and suppose m/9 is composite with a prime factor outside {2, 3}. Let
1 ≤ x < m with gcd(x², m) = 9 **lie in one of the five g = 9 classes**: Q·x³ = 9mA ± T, with (Q, T) ∈ {(1,27),
(1,54), (2,27), (2,54), (3,27)}. Then for every integer a there are a ≤ i < j < a + m/12 with Z(i) = Z(j) (Z as in
XII16 §1). Hence J(x) ≤ ⌈m/12⌉ − 1 and K(x) ≤ ⌈m/12⌉ + 5, both < ⌈m/10⌉. This is **conditional on the digit being in
a class**. It classifies nothing: below Theorem S's threshold (10¹⁴ as re-proved, 9·10¹² if PR 76 stands) it does not
say that a long end has g = 9 in these classes, so **by itself it closes no base** in 16,000,000 < m < 10¹⁴. Excluded:
m = 9P (P prime) and m/9 = 2^i·3^j. The class (3, 27) is empty here (mod 81).

## Statement audit (the decisive part)

**Lean (`Combine.lean`, `nine_translates`, signature printed by my `AxCheck.lean`).** For all integers
m X y A e H D z w a: `classes m X A e`, e = ±1, X = 27y³, m = 9DH, 2 ≤ D, 7 ≤ H, 6z = 1 + Hw (so gcd(H, 6) = 1),
2 | D → 2 ∤ X, 16,000,000 < m, and H ≤ 1333 → [(2 | D ∨ 3 | D) ∧ ∃u v, Hu = 1 + Dv] ⟹ ∃ i j, a ≤ i < j,
12(j − a) < m, Z m X i = Z m X j.

- **Label.** Lean Z = ⌊(m+1)·X(m²k(k−1) + 2mk + 2)/(2m³)⌋ mod (m+1), with Euclidean division by 2m³ > 0, so it is
  the floor at every k ∈ ℤ. Since X(m²k(k−1) + 2mk + 2) = 2m²F(k), this is ⌊bF/m⌋ mod b = ⌊b{F/m}⌋, which is XII16's
  Z. `Wall.digit_eq` (compiled) states the literal (m+1)·(phase mod 2m³)/2m³ form. My own code checked the
  integer formula against Fraction arithmetic for k ∈ [−40, 40) at six moduli.
- **What a "factorization certificate" is.** A split m = 9·D·H with D ≥ 2, H ≥ 7, H prime to 6 (Bézout witness
  z, w), the parity implication, and, only when H ≤ 1333, the conditions 2|D or 3|D and gcd(H, D) = 1 (witness u, v).
- **Hypotheses in Lean:** the class relation with X = 27y³, e = ±1, m = 9DH and the certificate, m > 16·10⁶.
  **Only in writing:** x = 3y (9 | x² ⇒ 3 | x); 9 | m and "m even ⇒ x odd" (both from gcd(x², m) = 9); the divisor
  choice; 5 ∤ m (used only to get H ≥ 7); the identification of Z with cube digits and the end bounds (XII5 Lemma
  1(c) / XII16 (E), cited as stated there). The hypotheses 1 ≤ x < m and gcd(Q, A) = 1 are not needed.
- **The written choice covers every m in the claim.** (i) If the 2,3-part D₀ of m/9 is ≥ 2, take D = D₀ and H the
  part prime to 6. Then H ≥ 7, because m/9 has a prime factor ≥ 7 (5 ∤ m). gcd(H, 6) = gcd(H, D) = 1 and 2|D or
  3|D hold by construction. If 2 | D then m is even, so x and X are odd. This covers 2P, 3P, 2^i3^jP,
  2^i3^j·(many primes) and 2^i3^j·P². (ii) If D₀ = 1, take D the least prime factor p ≥ 7 of m/9 and H = m/(9p).
  H is prime to 6, H ≥ p because m/9 is composite, so H² ≥ m/9 ≥ 1,777,778 > 1333² = 1,776,889, H ≥ 1334, and
  the H ≤ 1333 clause is vacuous. This covers P·P′, P², small·large and many small primes. No shape is missed.
  "Composite" is used only in (ii).
- **Size conditions at m just above 1.6·10⁷ (exact integers; each one is also a hypothesis that Lean discharges).**
  Small branch: D ≥ ⌈16,000,002/(9·1333)⌉ = 1334 (Lean needs only 144). H ≤ 17 needs 55,296·H² ≤ m, i.e.
  15,980,544 < 16·10⁶ (the tightest margin, 0.12 %). H ≤ 60 needs 4,320·H² = 15,552,000 ≤ m. For 61 ≤ H ≤ 1333,
  10η ≤ 1 ⇔ 60(m+1) ≤ mH; placement is (R−12)(H−24) > 288 (4,884 at the corner). Large branch: the r-table
  satisfies 25r ≤ r²|w| and 2r²|w| ≤ 1250 ≤ H for every row; placement is D(9H − 3600) > 12H (16,812 > 16,008 at
  D = 2, H = 1334). In the w = 0 branch (only m/9 = P², H = D = P), 216(m+1)D ≤ m² holds.
- **From collision to the ends.** The integers j with a ≤ j and 12(j − a) < m are exactly ⌈m/12⌉ positions, so (E)
  holds with B = ⌈m/12⌉ − 1. a is arbitrary, so negative positions (the low end, Z(−j−1)) are covered.

**Slips (wording only).** (1) The NOTES dictionary writes the hypothesis "6z = 1 + Hw"; it is an H-prime-to-6
certificate, which the text never says. (2) "When D ≥ 2, H ≥ 7 by the prime factor assumption and 5 ∤ m": correct,
but at this point H is the part of m/9 prime to 6, which the text does not say in that sentence.

## Controls (own program `A/controls_a.py`, run on eventeo; output `A/run_a.out`)

The class digits came from exact cube roots mod m/3 (CRT, Hensel), each asserted against Q·x³ ≡ eT (mod 9m) and
gcd(x², m) = 9. For each digit I took the first repeat from start a, using an exact label bitset. I tested 20 moduli
from 1.6·10⁷ to 1.0·10⁹: H = 7, 11, 13, 17, 49, 59, 61, 1331, 1333, 1001, 3P, 72P, P², P·P′, 7·19·13,367, a
product of 7 primes, 2·55,555,559, 10,007·10,037 and 10,007². Every nonempty class and both signs were covered,
with 4–8 digits per modulus and 2–9 starts each (random in [−m, m), −⌈m/12⌉, −1, 0). Result: no window without a
collision. The worst case is 2P at m = 1,000,000,062: the first collision is at j − a = 55,555,562 ≈ H + 3, against
W = 83,333,339. There the collision is forced by the wall alone, and m/12 is needed. **All starts a ∈ [−m, m)** came
back with zero windows lacking a collision at m = 16,515,072 (H = 7, class (1,27)+), at 16,000,227 (3P, (2,54)−)
and at 16,670,889 (P², w = 0, (1,54)+). Just below the range, the exact run's long g = 9 ends (ends ≥ ⌈L/2⌉,
`ends_by_class.txt`, `class_9_1_27.txt`) are at 9P (class (9,2,27)) and at 2·3^f, 3^f, 9·2^i (class (9,1,27)) only.
Both shapes are excluded by the claim, so the run is consistent with it. That run says nothing about ends between
m/12 and m/10.

## Lean

All five files were read in full. The scan found no hits except `set_option maxHeartbeats`. Compiled on eventeo in
`~/research/contrib-check-pr78-a/lean/` (Mathlib fc4f59e, Lean 4.36.0, package links as in pr46-a, systemd scope
MemoryMax=7500M, MemorySwapMax=0, flock, nice 10), one file at a time: Nine.lean (heavy-nine, unmodified) exit 0,
Wall.lean (two-pair, unmodified) exit 0, Translate.lean 0, Large.lean 0, Combine.lean 0, my AxCheck.lean 0. There
were no warnings. `#print axioms`: nine_translates, large and small_cofactor use [propext, Classical.choice,
Quot.sound], and label uses [propext]. Logs are in `A/lean/`. The Lean proves the local collision theorem above.
It does not prove the digit identification, the end bounds or the divisor choice.

## Not checked / breaches

I did not re-derive the proofs inside Lean; the compile carries them. I did not re-read XII5 Lemma 1(c) or XII16 (E);
they are cited as stated. I did not run or copy the contributed test.py or reproduce.sh. Own breach: I read NOTES.md
in full, argument included, before writing FIRST.md. One ssh call hit its 60 s local timeout while the first control
run continued remotely; that run then died of a MemoryError in my dict-based search (a limit of my program, fixed
with a bitset) and was rerun. Nothing of mine is left running on ivory or eventeo.

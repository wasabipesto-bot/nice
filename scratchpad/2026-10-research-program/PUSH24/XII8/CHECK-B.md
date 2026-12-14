# XII-8, second referee (B): check of `PROOF-v1.md` (Theorem 3, the middle of the word)

Referee B, 2026-12-14, 16:57–(end time below) UTC. Written before opening `CHECK.md` or `check2/`; the last section
is the only one written after reading them. Scripts and outputs: `checkB/`.

## Verdict

**No ERROR found. Theorem 3 (a), (b), Corollary 4 and Theorem 2 hold as stated**, given the two finite
computations (the resonance table and the grid supremum), which I re-derived in their logic, re-implemented in part
and spot-checked, and given the cited inputs [X5.3]–[X5.5], [X5.7] (whose proofs I re-read for the hypotheses used
here) and [M2] (used only for part (c), not checked). One GAP of presentation (floating point in the two
computations; margins are large, so it is harmless) and a handful of SLIPs. Every analytic step was re-derived by
hand: §2 below.

## 1. The theorem as I would sign it

Let G ∈ {3, 8, 9}, M > 5 prime, m = G·M = b − 1, L = ⌈b/5⌉, and 𝒦_G(m) the class of the brief (G = 3: gcd(x², m) = 3,
x³ ≡ ±9 mod 3m; G = 8: gcd(x², m) = 4, x³ ≡ ±8, ±24 mod 4m; G = 9: gcd(x², m) = 9, 2x³ ≡ ±27 mod 9m). Let a ≠ c in
𝒦_G(m), n = [a]^u [c]^v with u + v = L, w = min(u, v), W = max(u, v).

(a) If a + c ≠ m, w ≥ 7m/100 and M > 343,543 (G = 3), 48,313 (G = 8), 38,183 (G = 9);
(b) or if a + c = m and: G = 3, w ≥ 7m/100, m ≥ 1,101,000; G = 8 with τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000;
G = 9, w ≥ 0.0885·m, m ≥ 949,000;

then some digit value occurs twice among the digits of n² and n³; more precisely, either two digits of n² in the
window 𝒫 (2T₂ − 1 positions inside the longer run's square segment, T₂ = ⌊(W − 3)/2⌋) coincide, or a digit of 𝒫
equals a digit of n³ in the window 𝒬 (2T₁ − 1 positions, T₁ = ⌊(w − 3)/2⌋) of one of the three designated cube
segments of the orientation of (u, v). So n is not nice. Part (a) rests on the computation T (every prime
20,000 ≤ M < 1.1·10⁶, 6.1·10⁶, 8·10⁵) and on Lemma A above it; part (b) on the grid bound of Lemma 8.

Not covered: G = 8, a + c = m, τ = ±8 (part (c), referred to [M2]).

**Corollary 4 as signed.** If n = [a]^u [c]^v is nice with a, c ∈ 𝒦_G(m), m = G·M, M prime, then: G = 9: m < 949,000;
G = 3: m < 1,101,000 or W > L − 7m/100; G = 8: m < 447,000 or W > L − 7m/100 or {a, c} is an F–F pair (excluded by
[M2]). With XII6 (every b ≤ 10⁶) and the G = 3 gap run of §8: **no nice two-run word with both digits in 𝒦₉(9M), in
any base; for m = 3M and m = 8M, none with both digits in the class and both runs ≥ 0.07·m.**

**What it does not give for conjecture 12.** (i) Nothing about pairs with a digit outside 𝒦_G(m): the statement
"only class digits have long ends" is measured to 10⁶, not proved for m = G·M (XII5's Theorem C gives a longer
list, and only for m ≥ 7,940,196). So Theorem 3 by itself closes **no base**: in particular it does not give "every
base with b − 1 = 9·prime" (the plan's State entry of 17:03 UTC reads as if the Anvil run plus this theorem did;
that needs in addition a proved classification for G = 9 above the run's range). (ii) Nothing for G = 3, 8 when one
run exceeds L − 0.07m ≈ 0.13m. (iii) Nothing for composite M, or for cofactors other than 3, 8, 9 (and 4).

## 2. Findings

### ERROR
None.

### GAP
**G1 (presentation; harmless).** The two finite computations that are part of the proof (`restab.c`, `thresh.py`)
are in double precision, without interval arithmetic or a stated error budget. The quantities involved are sums of
at most 17 terms of size ≤ 1, so rounding is ~10⁻¹⁵, against margins of ≥ 10⁻⁶ in the table (the tightest: Φ =
0.499998997 at M = 343,547, G = 3) and ≥ 3·10⁻⁵ in Lemma 8 (0.49997 for G = 9). The proof should say so in one
sentence; nothing changes.

### SLIP
- **S1** (Lemma 5): the hypotheses should include θm > 5 (positivity of c_G = Gm/(θm − 5) and of θm − 4 in E);
  implicit everywhere it is used.
- **S2** (proof of Theorem 3(a), §6): "choose the orientation of (u, v)" — the orientation is given by the split, not
  chosen; the table covers it because B(pair) is the maximum over both orientations. Wording only.
- **S3** (Lemma 8): "nonincreasing in m₀" is stated but not used (the bound at m₀ is already valid for all m ≥ m₀ by
  construction) and is not proved; harmless. Also y may exceed 1/10 there (up to 0.1 + 0.5/m₀), outside the stated
  range 0 < θ ≤ 1/10 of Lemma 5; the monotonicity in m used there holds for any 0 < y < 1/5 (I re-derived it), so
  only the citation is loose.
- **S4** (Computation T): "largest prime with Φ ≥ ½" counts primes whose class has no generic pair (Φ = E there;
  e.g. M = 343,543 itself has an empty class for G = 3). Conservative, but the threshold is then the one of E alone,
  which the text could say.
- **S5** (§0, Theorem 3(a)): the windows 𝒬 of X₁ and X₇ are called "middle" segments; they are the segments next to
  the ends. Cosmetic.

## 3. What I re-derived by hand

- The expansions (m n)² and (m n)³ (all 6 resp. 10 coefficients, with coinciding exponents added), Σ|Z_e| ≤ (2m)^p,
  ΣZ_e = 0.
- Lemma 1 with its margins (b|E| ≤ 2^p b^{−p−1} < m^{−p} from 4m² < b³, 8m³ < b⁴; the distance of b·ρ/m^p to ℤ is
  ≥ m^{−p} because gcd(b, m) = 1), the congruence b^t ≡ 1 + tm + C(t,2)m² (mod m³).
- Lemma 2 (a)–(c), including the floor computation of (m+1)(Nm + B)/m², the period m/gcd(a², m), and the count of
  real digits (n² ≥ b^{2L−2}, so 2L − 2 is a digit; for the cube, positions ≤ 3L − 3 are digits and every 𝒬 lies
  below 2L + v − 1 ≤ 3L − 3 when u ≥ 2).
- Lemma 3: the identity C(f−1−k, 2) = C(k, 2) − (f−2)k + C(f−1, 2); (b) and (c); M/m³ = 1/(Gm²); Q(k)/G ∈ ℤ needs G
  to divide every Y_f, and every Y_f is an integer combination of a³, a²c, ac², c³ (checked each of the ten).
  (d): for both orientations the ordering of the ten exponents, that the segment start is an exponent, that no
  exponent lies strictly inside, the length w, and X₁, X₃, X₅, X₇ from X = −Σ_{f ≤ lo} Y_f; u = v and coincidences
  (L = 2v, 3v = 2L) checked.
- Windows: 𝒫 and 𝒬 have 2T₂ − 1, 2T₁ − 1 positions, centres k_c, k₀ = lo + T₁ + 3, start at margin 3 resp. 4, end
  inside the segment (2T₁ + 2 ≤ w − 1, 2T₂ + 1 ≤ W − 2).
- Corollary 4′: r | m/d, gcd(a, r) = 1, M | ℓ because M ∤ h (M is prime and M ∤ G, so v_M(m) = 1), M ∤ e₀ because
  M ∤ X, so M | r, r ≥ M ≥ T₁; Lemma 4 = [X5.7] + Fejér sum, valid for any linear coefficient. **M prime is used
  exactly here**; M ∤ G is used here and in d = gcd(X, GM) = G (G | X, M ∤ X).
- Theorem 2: the frequencies |h| < 2b = 2m + 2 split into h = 0, non-multiples of M (|h| ≤ 2m − 1 and ±(2m + 1)), and
  h = jM with 1 ≤ |j| ≤ 2G (2GM = 2m); none is missing. |U(jM)| = D_{T₁}(jX/(Gm)) exactly; the two edge errors
  2F(2 − 2/b) ≤ 2π²/(3b³) and 2F(2 − 1/b) ≤ π²/(12b³) sum to 3π²/(4b³). [X5.4]/[X5.5] need only an AP mod m of
  distinct values in [0, m) with y ≡ A + l (mod b): Lemma 2(b) gives it with s = A = −B, and distinct digits give
  distinct l. [X5.3]'s Ψ_y ≤ 0 needs only 0 ≤ y < b and ⌊b{φ}⌋ ≠ y. No hypothesis of a cited lemma depends on m
  being prime or squarefree.
- Lemma 5 (a)–(c), including Poisson Σ_j F(j/G) = G and |F′| ≤ ½.
- Lemma 6 (all three normal forms, including that for G = 9 x′ ≢ 0 mod 3 is forced by 2x′³ ≡ ±1 mod 3), and that
  G | xyz.
- Lemma 7 (the four congruences mod G·m, the G = 8 correction 4m, the G = 9 halving with 9m odd, the reduced phases).
- Lemma A, all three cases G = 3, 8, 9: the reductions d_j = 9·dist(3jX′, Mℤ), 8·dist(jX′, 8Mℤ),
  27·dist(jX′, 3Mℤ); the congruences after multiplying by a′ (resp. 2a′) and cubing; the four integer bounds and
  their sums (121,024; 5,903,326; 725,355 are exactly the sums); the cube argument for G = 8 (t_a²t_c a cube forces
  |t_c| = |t_a|); the case analysis c′ ≡ ±a′ (mod M) plus the congruence mod 4 (G = 8) or mod 3 (G = 9) giving c = a
  or a + c = m. Correct.
- Corollary A's three numerical rows (recomputed by hand: 0.0354/0.4634, 0.3982/0.0452, 0.2851/0.1147).
- The reduction to a finite table: within [20,000, M_end) every prime is computed; above M_end Lemma A + Corollary A
  apply for **every** larger M because both E and R_A decrease in m (M_end exceeds the Lemma A bound for each G, and
  400,000 for G = 3). The table enumerates **ordered** pairs and both orientations, and all four cubes. Complete.
- Lemma 8 / `thresh.exc_sup`: the y-range [θ, 0.1 + 0.5/m₀] (w ≤ L/2 ≤ 0.1m + 0.5), the x-interval
  [C(y/2 − 2/m₀), Cy/2] from (w − 4)/2 ≤ T₁ ≤ (w − 3)/2, F(jM/b) ≤ F(j/G) + 1/m₀, κ_j increasing in z, the Lipschitz
  constant (|sinc′| ≤ π/2 holds: the true maximum of |d sinc²/dt| is 1.697 < π), the G = 9 odd-j term with
  ‖z‖ ≥ ½ − 127.5/m ≥ 0.49, Ē at the cell's endpoints (denominator concave in y). Every ingredient is valid for all
  m ≥ m₀ at once.
- Corollary 4 (w ≥ 4m/45 − 3.8 ≥ 0.0885m for m ≥ 9,772 from Lemma 2(c) for both digits of 𝒦₉).
- The G = 8 bookkeeping of Corollary 4: generic → (a); a + c = m forces τ_c = −τ_a, so τ ∈ {±24} → (b) and τ ∈ {±8} →
  (c); nothing else. The τ = ±8 digits are F(m) of XII2 (x = 2r, r³ ≡ ±1 mod m/2).

**Only read, not re-derived:** the internals of [X5.3]–[X5.5], [X5.7] beyond their hypotheses (they have their own
checks); [M2]; §8's finite runs (XII6, the bridge runs) and their outputs.

## 4. Experiments (all mine, `checkB/`)

1. **`t1_forms.py` → `t1_forms.out`** (ivory, seconds). (i) My exact digit oracle (pow modulo m^p for the high
   terms, exact integers for the near terms, an exact fallback; no margin argument) against Python big integers on
   120 random words, b ≤ 300: 18,425 digits, 0 mismatches. (ii) The cube X of each designated segment computed as
   Σ_{f>lo} Y_f from my own expansion, against the table of §0, and "start is an exponent, none strictly inside":
   9,000 segments, 0 differences. (iii) Lemma 3's closed form ⌊b·ρ_k/m³⌋ (ρ_k = R mod m³ as written in the proof)
   and Lemma 2's square form, against big-integer digits of class words (G = 3, 8, 9; four primes each, m ≤ 921;
   up to 6 pairs and 4 splits each, including w = 12 and u = v): 13,518 cube digits and 15,124 square digits at the
   proof's margins, 0 wrong (and 0 wrong one step closer, 522 + 174 digits: the margins are sufficient, not sharp,
   here). (iv) Lemma 3(c) as an exact rational identity M(φ(k+1) − φ(k)) ≡ −X/(Gm): 12,996 cases, 0 failures.
2. **`t3_table.py` → `t3_table.out`** (ivory). `restab.c` compiled unchanged, run on 52 primes (the three threshold
   neighbourhoods M ≈ 343,543 / 48,313 / 38,183 and three ranges near 9·10⁵, 3·10⁶, 7·10⁵); per prime the class by
   brute force over every x < m **from the definition**, every ordered pair, B(pair) from Lemma 5(b) with exact
   integer cubes, E, Φ: digits and pair counts identical, largest deviation of Φ 4.8·10⁻¹⁴. Threshold primes
   confirmed: Φ(343,543) = 0.500004, Φ(343,547) = 0.499999 (G = 3); 0.500066 / 0.499934 at 48,313 / 48,337
   (G = 8); 0.500009 / 0.499967 at 38,183 / 38,189 (G = 9).
3. **`t4_lemmas.py` → `t4_lemmas.out`** (ivory). (a) Lemma 7's reduced phases on every a ∈ 𝒦_G with c = m − a for
   8 random primes per G: 1,216 (pair, j), 0 wrong. (b) Lemma A's conclusion at fresh primes above its bounds
   (G = 3: 2 primes with digits, least d_j 20,970 and 377,388 ≥ 360; G = 8: 3 primes above 5.9·10⁶, least d_j ≥
   1,049,352 ≥ 496; my two G = 9 draws had empty classes, so no G = 9 instance). (c) Lemma 8 re-implemented
   independently (40,000 cells, termwise endpoint maximum plus the true Lipschitz constant): 0.49957 (G = 3,
   m₀ = 1,101,000), 0.49562 (G = 8, 447,000), 0.49970 (G = 9, 949,000), all < ½; and > ½ at 1,050,000 / 420,000 /
   900,000, so the thresholds are near the method's true limit.
4. **`t2_concl.py` (eventeo; outputs copied to `checkB/eventeo_t2.out`, `eventeo_t3.out`, `eventeo_t4.out`)**:
   the conclusion itself on fresh bases (primes drawn by `pick.py`, seed in the file, outside every range I know
   the author used for samples; two "edge" primes per G lie between the (a) threshold and the (b) threshold). Per
   base: 𝒦_G(m) by brute force from the definition, one ordered pair, every split with w ≥ ⌈θm⌉ (θ = 0.07; 0.0885
   for G = 9 with a + c = m) in both orientations, with stride 40 (extreme and balanced splits always included) or
   stride 1 (= **all** admissible splits); for each split a witness, i.e. a position of 𝒫 and a position of 𝒬 of a
   designated segment of that orientation with equal digits, **both digits computed by the exact oracle** (the
   index that proposes candidates is never trusted), and Theorem 2's Φ (min over the designated segments).

   | G | pairs | bases | splits | without witness | largest Φ |
   |---|---|---|---|---|---|
   | 3 | generic, stride 40 | 5 (M 354,997 – 782,911) | 13,491 | 0 | 0.48386 |
   | 3 | a + c = m, stride 40 | 5 (M 441,479 – 867,803) | 14,379 | 0 | 0.45317 |
   | 3 | generic, **all splits** | M = 344,479 (edge: m = 1,033,437 < 1,101,000) | 62,007 | 0 | 0.49120 |
   | 8 | generic, stride 40 | 5 (M 53,717 – 169,049) | 5,974 | 0 | 0.46650 |
   | 8 | a + c = m, τ = ±24, stride 40 | 2 in scope of 5 drawn (the other 3 have no τ = ±24 digit) | 2,954 | 0 | 0.34849 |
   | 8 | generic, **all splits** | M = 48,407 (edge: m = 387,256) | 23,237 | 0 | 0.49145 |
   | 9 | generic, stride 40 | 5 (M 81,937 – 264,403) | 13,384 | 0 | 0.33572 |
   | 9 | generic, **all splits** | M = 74,293 (edge, w ≥ 0.07m) | 40,119 | 0 | 0.35258 |
   | 9 | a + c = m, strides 4,000 / 600 | 3 (M 118,967; 234,917; 236,549) | 10 + 85 + 85 | 0 | 0.47945 |

   **Every one of about 175,700 (word, split) instances has a verified witness and Φ < ½.** Not completed: three
   G = 9 family bases (256,307 and two others), and an all-splits run for a family pair; see the next remark.

   *Remark (not a defect).* For a + c = m the first witness in my scan order comes very late: on average 1,000–2,400
   cube digits per split for G = 3 and 8, and 14,000–45,000 for G = 9 (the window 𝒬 has ≈ 0.09m positions), against
   8–25 for generic pairs. That is why the G = 9 family runs were slow and were cut by their timeouts. The
   certificate only asserts existence, and existence held every time, but the collision rate inside these
   designated segments is far below the random rate over much of the window: the near-resonant phases of Lemma 7
   (jX/(Gm) within C·j/m of 0, resp. of ½ for G = 9) are visible in the data. It is consistent with the resonant part being the
   binding term in Lemma 8 (Φ̄ within 3·10⁻⁴ of ½ for G = 3 and 9).

## 5. What I did not check

[M2] and part (c); the XII6 run and the G = 3 gap run (§8) and every output file of the author; `check.py`; the
table over its full range (only 52 primes recomputed; the author's and the first checker's runs cover the rest);
Lemma A for G = 9 on an actual instance above 725,355 (by hand only); G = 4 throughout (irrelevant: excluded by
XII2 Lemma 5).

## 6. Against the first check

Written after my sections 1–5, on first opening `CHECK.md` (I did not open `check2/`).

**Agreement.** Same verdict (no ERROR), the same theorem as signed, and the same account of what it does and does
not give for conjecture 12 (no base above 10⁶ is closed by it; the missing pieces are the classification, the
unbalanced splits for G = 3, 8, and [M2] for part (c)). We re-derived the same steps and agree on every one I
listed in §3, including the two points the author asked to attack (Lemma 3(c), Corollary 4′).

**What it found that I did not.**
- Much larger computations: the whole resonance table recomputed bit for bit (659,884 primes) against my 52; class
  completeness on 3,039 primes; 29 million exact Φ evaluations at the grid's extremes; the G = 3 gap run partly
  re-run with byte-identical output; an exhaustive enumeration of the equality step of Lemma A. I did none of these
  at that scale (my brief asked for a reading with small experiments).
- Its GAP 1 (Lemma 8's "nonincreasing in m₀" is not proved and literally false for the grid as built) is my S3; it
  argues the falsity more precisely than I did. We agree it does not affect the theorem.

**What I found that it did not.**
- G1: the two computations are not interval-certified; harmless, but not stated anywhere (CHECK.md mentions the
  rounding error only in passing in the table row).
- S1 (Lemma 5 lacks θm > 5 as a hypothesis), S2 ("choose the orientation"), S4 (primes with no generic pair count in
  "largest prime with Φ ≥ ½"), S5 (cosmetic).
- The direct test over **all** admissible splits of one pair per G (23,237; 40,119; 62,007 splits at the three edge
  primes), where CHECK.md tested 3 splits per word on many more words. The two designs are complementary; neither
  found a failure.
- The remark that a + c = m words reach their first collision late (up to ~45,000 cube digits per split for G = 9),
  i.e. well below the random rate in the designated segment. CHECK.md reports "thousands of shared values" per
  window in total; the two observations are compatible (counts over the whole window vs. position of the first one).
- The plan's 17:03 UTC State entry reads "this also closes … the 67,954 bases 9M + 1 … (so 'every base with
  b − 1 = 9·prime')". Theorem 3/Corollary 4 do not give that: they cover only words with both digits in 𝒦₉, and the
  classification for G = 9 is not proved above the computed range. CHECK.md's own consequence section is right;
  it predates that entry.

**Disagreement.** None on substance. One small consistency question for CHECK.md: it reports that 1,125 words
"also repeat a square digit inside 𝒫". By Lemma 2 that is possible only when 2T₂ − 1 > m/gcd(a², m) (or the c
analogue), i.e. essentially only for G = 9 with W > m/9 (generic words with w near 0.07m); for G = 3 and 8 the
window is shorter than the period m/3, m/4 and cannot repeat. If any of the 1,125 has G ∈ {3, 8}, its digit
computation should be looked at; I could not check this without opening `check2/`.

## Times

Started 16:57 UTC; my findings (sections 1–5 except the experiment table) were written at about 17:10 UTC, before
`CHECK.md` was opened; finished 17:29 UTC. eventeo: about 22 minutes of CPU in total, one process at a time under
`nice -n 10` and `timeout`, in `~/research/xii8-refB/`; nothing left running there or on ivory.

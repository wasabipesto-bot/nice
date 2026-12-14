# XII-9 independent check (check2), 2026-12-14 08:39–10:08 UTC

Checker: Opus, working alone (no subagents, no Lean, no network). Read: `PROOF.md`, `NOTES.md`, `SKETCH.md` (§0–1),
`tables.py`, `lib9.py` (only after writing my own Computation T, to compare), `mkrdig.py`, `rdig_run.sh`, `ends.c`,
`bridge.c` (the probe sieve and the exact ends), `check.out`; the cited inputs `XII2/PROOF.md` §0–2, `XII5/PROOF.md`
Lemmas 7–8, `XII7/PROOF.md` §1–2, `XII8/PROOF.md` Corollary 4 and `XII8/CHECK.md`. My files: `check2/`
(`tabck.py`, `ck.c`, `lem23.py`, `lem56.py`, `audit_rd.py`, `cmp.py`, `mklists.py`, base lists, every output).
All long computation ran on eventeo under `~/research/xii9check/` (at most two processes, `nice -n 10`, `timeout`);
on ivory only checks of a few seconds.

## Verdict

**No ERROR found.** Proposition A, Theorem W, Theorem 4 and Corollary 5 hold as stated, in my line-by-line reading
and in every experiment. Both computations that are part of results were reproduced by independent code: the class
lists of Computation T (identical, 17 + 78 classes at M₀ = 10⁶, and the stated shrunken lists at 10⁸), and
Computation R on 500 of the 55,010 bases (including the two smallest and two largest primes): the same digit sets
(count and checksum, 500/500), and **every digit of ℛ(m) has J, K < ⌈0.0885·m⌉ by exact definitional ends**
(largest end 0.06196·m). The author's run is complete (every prime of the range exactly once, right cut, no undecided
or long digit, every chunk terminated). The two places named for attack (§3 Lemmas 5, 6, Computation T; §4 Lemmas
W1–W6) are correct. Findings: two SLIPs, no GAP that affects a statement.

## The statements as I would sign them

Setting: b = 9M + 1, m = 9M, M prime, L = ⌈b/5⌉, E = ⌈0.0885·m⌉, J, K the ends of [C12] (XII2 §0). Inputs taken as
given (each checked elsewhere): [C12], [N] (XII2 Lemma N), [X5.3], [X5.7] (XII5 Lemma 7), [X7.1] (XII7 Theorem 1,
form (i)), [X8.2c] (XII8 Lemma 2(c)), [X8.4] (XII8 Corollary 4, which needs a ≠ c, true for two-run words).

- **Proposition A.** M ≥ 10⁶ prime, x a digit with M ∤ x and J(x) ≥ E or K(x) ≥ E. Then x lies in one of the 17
  classes (q⁰; ±t) (3 | x) or 78 classes (q⁰; ±τ) (3 ∤ x) of `tables.out` (block M₀ = 10⁶); a class means
  q⁰·x′³ ≡ t (mod 3M), resp. q⁰·x³ ≡ τ (mod m), with the fraction a/q⁰ in lowest terms. As stated.
- **Theorem W.** m = G·M, G ≥ 3 odd, M odd prime, q·x³ = P·m + τ, q ≥ 1 odd, M ∤ τ, M ≥ 100·G·q·|τ|: every run of
  consecutive positions k with pairwise distinct cube digits D(k) has fewer than M/2 + 1 + G·q·(6 + √(2M/(Gq|τ|)))
  elements; hence J < M/2 + 1 + 6Gq + √(2GqM/|τ|), K < M/2 + 7 + 6Gq + √(2GqM/|τ|). As stated. (The remark after it
  needs a restriction, SLIP 1.)
- **Theorem 4.** M ≥ 10⁶ prime, n = [a]^u[c]^v nice (u, v ≥ 1, a ≠ c, a ≠ 0) in base 9M + 1: a ∈ ℛ(m) with K(a) ≥ E,
  or c ∈ ℛ(m) with J(c) ≥ E. As stated.
- **Corollary 5.** For every prime 1,000,000 ≤ M ≤ 1,777,777 (55,010 primes, 9,000,028 ≤ b ≤ 15,999,940) base 9M + 1 has
  no nice two-run number. As stated (Theorem 4 + Computation R, whose probe sieve is the validated `bridge.c`; I
  re-proved the computational half by exact ends on 500 of the bases, not on all).

Chain: Lemma 1 (X7.1 at h = jM, |j| ≤ 18) → Lemma 2 (3 | x, exact) / Lemma 3 (3 ∤ x, Gauss) → Lemma 4 (non-resonant
error Ē_d, decreasing) → Lemmas 5/6 (one fraction) → Computation T → Prop. A; Lemmas W1–W6 → Theorem W → the 62 odd
classes have both ends < 0.0565·m < E; §5 (digits jM: runs ≤ 13 via [X8.2c]; 3M, 6M: K = 7, J ≤ 2); [X8.4],
[X8.2c] → Theorem 4; Computation R → Corollary 5.

## Exact consequence for conjecture 12, and what is not implied

**Consequence:** conjecture 12 holds for the 55,010 bases b = 9M + 1 with M prime, 10⁶ ≤ M ≤ 1,777,777 (given the
cited inputs).

**Not implied:**
- Theorem 4 by itself closes **no** base: it only reduces a base to its ~182 digits of ℛ(m), which must then be
  settled by computation or by a lemma not written (PROOF §8). For M > 1,777,777 nothing is closed.
- Corollary 5 is a finite statement about 55,010 bases; it is not "every prime M ≥ 10⁶".
- Nothing for M < 10⁶ beyond what XII-6 `run1e6` already covers (b ≤ 10⁶): the 67,954 bases 111,119 ≤ M ≤ 999,983
  are planned (`fr_run.sh`), not run.
- Nothing for composite M or other shapes of m (§9 is judgement, not proof).
- Statement (S) ("every digit outside 𝒦₉ has both ends < 0.0885·m") is **not** proved: open for the digits of ℛ(m)
  (measured only), and for the digits jM the text bounds the **runs** (≤ 13, via [X8.2c] and §5), not the ends; that
  suffices for Theorem 4. The digits 0 and m enter only through [C12] (J(0) = 0, K(m) = 2).
- Proposition A excludes the digits with M | x by hypothesis; Theorem 4 handles them by runs, correctly.

## Findings

**ERROR:** none.

**GAP:** none that affects a statement. (One remark: Theorem 4's case "both digits in 𝒦₉" uses [X8.4], whose
Theorem 3 needs a ≠ c; PROOF.md does not restate the definition of a two-run word, but XII2 §0 has a ≠ c, so the case
a = c is not a two-run word and nothing is missing.)

**SLIP 1 (§0 Theorem W, the sentence after the display).** "every digit with an odd-denominator slow cube has both
ends below 0.0565·m (M ≥ 10⁶, q ≤ 7, |τ| ≥ 1, M ≥ 900·q·|τ|)": read literally this is false for (q, |τ|) = (5, 1) and
(7, 1): the K bound M/2 + 7 + 54q + √(18qM/|τ|) at M = 10⁶ is 0.05664·m and 0.05685·m. Those pairs cannot occur for
m = 9M (5x³ ≡ ±1 and 7x³ ≡ ±1 (mod 9) have no solution); over the pairs that occur the largest value is 0.05648·m
(q = 7, |τ| = 2), and the application in §4 uses the listed classes only (largest 508,322.3 = 0.05648·m, which I
recomputed). No effect on any result.

**SLIP 2 (§0, the class (q⁰; t) "in words").** "the fraction a/q⁰ nearest to x′³/(3M) is in lowest terms": it is the
nearest fraction **with denominator q⁰**; the formal definition (q⁰y = 3Ma + t, gcd(a, q⁰) = 1) is right and is what
the code uses. Harmless.

## Re-derivation (what I checked line by line)

- **Lemma 1.** Multiples of M with |h| < 2b = 18M + 2 are jM, |j| ≤ 18; h = 0 gives F(0)V(0)U(0) = ½; ±h conjugate;
  j = ±18: F(2 − 2/b) ≤ π²/(3b³) each; 2/3 + 1/12 = 3/4. h = ±(2m + 1) is inside the non-resonant part of [X7.1]. ✓
- **Lemma 2.** jMφ(k) = (j/9)F(k), X/9 = 3x′³ ∈ ℤ, so the phase is linear with slope j·x′³/(3M); Fejér sum = D_T. ✓
  Numerically from the definitions (`lem23.py`, 629 cases, three M, random windows): |U − D_T| ≤ 2.4·10⁻¹⁵.
- **Lemma 3.** j/9 = p/r, r ∈ {1, 3, 9} odd, gcd(pX, r) = 1 (3 ∤ x); [X5.7] needs r odd and gcd(a, r) = 1 ✓;
  |c_t| = r^(−1/2); the resonant t is t ≡ −N (mod r) with ‖·‖ = ϱ_p/r; all others ‖·‖ ≥ 1/(2r), D_T ≤ r²/T². ✓
  `lem23.py`: 1,411 cases, U/(first bound) ≤ 1.000000, (first)/(second) ≤ 1.000000 (both attained).
  **No resonant term is lost:** all sixteen j with 9 ∤ j and j = 9 are in Σ_{j=1}^{17}; every p_j lies in
  𝒫 = {1, 2, 4, …, 17} (j = 3, 6, 12, 15 give p = 1, 2, 4, 5; j = 9 gives p = 1, r = 1).
- **Lemma 4.** E − 5 ∈ [αm − 5, αm − 4) ⇒ (αm − 6)/2 ≤ T ≤ (αm − 4)/2; both factors positive and decreasing. ✓
  Ē₉(9·10⁶) = 0.112237, Ē₁ = 0.336711 recomputed.
- **w̄_j.** F′ ≥ −½ ⇒ F(j/9 − j/(9b)) ≤ F(j/9) + j/(18b); Σ_{1}^{17} 2F(j/9) = 9 − ½ by Poisson. ✓
- **Lemma 5.** |j a_{j′} − j′ a_j| ≤ 34B/T < 1 (T ≥ 700); q⁰ | every j ∈ Z; jξ ≡ i·t/(3M) for j = iq⁰; ‖j₁ξ‖ =
  i₁|t|/(3M) because a_{j₁} = i₁a is the nearest integer; t ≠ 0 (M ∤ x′, q⁰ < M); the three filters follow from
  gcd(a, q⁰) = 1. ✓ Stress test (`lem56.py`): 199,955 values y (70 % placed near a/q, T ∈ {700, …, 398,247}),
  105,873 with a small frequency: one fraction every time, every filter holds, |t| ≤ 3MB/T: 0 violations.
- **Lemma 6.** Same with 34·9B/T < 1 (T ≥ 7000) and i|τ|/m ≤ 3060/T < ½; 3 ∤ q⁰ since q⁰ | p ∈ 𝒫; τ ≡ q⁰x³ ≡ ±q⁰
  (mod 9); gcd(q⁰, τ) = 1. ✓ (Conversely gcd(q⁰, τ) = 1 ⇒ gcd(a, q⁰) = 1, so for 3 ∤ x "lowest terms" is automatic.)
- **Computation T bounds.** D_T = sinc²(Tz)κ(z), |d sinc²/du| ≤ π, T/(3M) ∈ [1.5α − 1/M₀, 1.5α], T/m ∈
  [α/2 − 3/(9M₀), α/2], κ increasing, ranges |t| ≤ 150, |τ| ≤ 4,067. ✓ Proof of Prop. A: (a) impossible
  (0.0053 < 0.388; 0.0023 < 0.163), (b) lands in an evaluated (q⁰, |t|). ✓
- **Lemma W1.** F(k₁) − F(k₂) = X·e(S − 1)/2 + Xe/m, Xe = (Pm + τ)Ge″; integer part G e″(τ(S − 1) + 2P)/2 = m·e″l/2,
  e″l even. ✓ **W2** ✓. **W3**: ψ(k) ≡ (X/m)C(k + 1, 2) + X(k + 1)/m² + X/m³; k − k° = −2Gqw;
  C(k+1,2) − C(k°+1,2) = −qA; the sum reduces to Θ(w) exactly (I redid the algebra term by term). ✓ **W4** ✓
  (λ increasing in e″). **W5**: H(1)|τ|/M < 0.04; H(w − 1) ≥ 2Gq(w − 1)²; H(w) − H(w − 1) = Gq(e₀″ + 4w − 2) − 2;
  |Θ| ∈ [0.249, 0.4515], λ < 0.068. ✓ **W6**: interval for walls of length 2n − 2 − 2GqE*, M consecutive integers
  hold a wall, parity e″ ≡ S. ✓ J, K via [N]: K − 6 counts the cube positions z₃ … u − 5. ✓
- **Application, G = 9.** q⁰X = 9a·m + 27t for 3 | x; divide by 3^{v₃(q⁰)}; hypothesis M ≥ 900q|τ| ≤ 510,300 ✓;
  E − bound = 0.2965M − 7 − 54q − √(18qM/|τ|) increasing. ✓
- **§5.** 3 ∤ j: gcd(x², m) = M, [X8.2c] gives u ≤ 13, v ≤ 12. j = 3, 6: (j/9)² has constant digits (b ≡ 1 mod 9),
  K = 7; b-adic digits b − M, b − M − 1, b − M − 1, … ⇒ J ≤ 2. ✓ Measured (my code, 500 bases): largest end of a
  digit jM = 12.
- **Theorem 4.** One digit not in 𝒦₉ and not a long ℛ digit ⇒ its run ≤ E − 1 (13 ≤ E − 1); the other run
  ≥ L − E + 1 > (m + 1)/5 − 0.0885m ≥ m/9 + 4 iff m > 9,771.4 ✓; a 𝒦₉ partner contradicts [X8.2c] (≤ m/9 + 4), a
  non-class partner gives u + v ≤ 2E − 2 < 0.177m < L ✓; both in 𝒦₉: [X8.4] with m ≥ 9·10⁶ > 949,000 ✓.

## Audit of the computations

**Computation T (independent, `tabck.py` → `tabck.out`).** Written from the statements of Lemmas 4–6 before reading
`lib9.py`. Two bounds: (i) the author's formula S₉/S₁ re-coded from the text; (ii) a sharper rigorous bound (sup of
sinc² over the exact admissible interval of T/(3M), resp. T/m, by a grid plus the Lipschitz constant). Both give
**exactly the author's 17 + 78 classes** at M₀ = 10⁶ (thresholds 0.387763, 0.163289; S₉^∅ = 0.005313,
S₁^∅ = 0.002284), and at M₀ = 10⁸ the 14 + 22 classes whose even part is the one stated in §3.

**Computation R (author's run, `audit_rd.py`).** `rd/`: 39 files, each ending `RDIG-END`; 55,010 S lines = exactly
the primes 1,000,003 … 1,777,771 (my sieve), no duplicate, no extra; cut = ⌈177m/2000⌉ in each; und = 0, long = 0 in
each; 10,007,724 digits; `progress.log` has no FAIL. `rd65/`: the same with cut ⌈13m/200⌉.

**Computation R (independent, `ck.c base`).** For 500 bases (M = 1,000,003, 1,000,033, 1,777,753, 1,777,771 and 496
random primes of the range, `mklists.py`, seed 20261214): every digit 1 ≤ x < m classified by the definition (smallest
q⁰ with small residue, lowest terms checked), ℛ(m) listed: **count and FNV checksum equal to the author's S line in
500/500 bases** (91,554 digits). Exact J and K of every one (carry recurrences of x²/m², −x³/m³ and long division,
my code, not `bridge.c`): **none ≥ ⌈0.0885·m⌉**; largest 0.06196·m (K, b = 10,746,424). This re-proves Corollary 5 for
these 500 bases independently of the probe sieve.

## Counterexample search

**Proposition A** (`ck base … 20000 300 29`): 250 bases in the Corollary-5 range and 50 bases with
1.78·10⁶ < M < 4.9·10⁶ (beyond the computed range, where Prop. A is what matters). In each base, exact ends of
(i) every digit of an unlisted class with q⁰ ≤ 17, |t| ≤ 150 (3 | x) or q⁰ ∈ 𝒫, |τ| ≤ 300 (3 ∤ x) — the digits
nearest to the lists; (ii) 20,000 random other digits; (iii) ℛ(m) and the eight jM. Totals: 1,826,094 near digits,
6,000,000 random digits. **No digit outside the lists has an end ≥ ⌈0.0885·m⌉.** Largest ends: near classes
0.05166·m (J, b = 41,405,158); random digits 0.00165·m; ℛ(m) 0.06179·m (all well below 0.0885).
Listed odd classes at M ≥ 10⁶ (`ck base … 2`, 12 bases with M from 1.8·10⁶ to 4.8·10⁶): 3,870 digits, both ends ≤ M/2 + 3 (0.05556·m, ratio to M/2 at most 1.00001), all below the Theorem W bound and 0.0565·m.

**Theorem W** (`ck wall G M 9 3M`): every digit x (M ∤ x) of m = G·M having some odd q ≤ 9 with M ≥ 100Gq|τ|; longest
run of pairwise distinct D(k), k ∈ [−3M, 3M] (closed form D(k) = ⌊b·N(k)/m³⌋, checked against long division and the
b-adic carries at 10 positions), exact J and K; each compared with the smallest bound over the admissible (q, τ).
16 configurations (G, M): (3; 3001, 30011, 100003, 300007), (5; 5003, 50021, 150001), (9; 20011, 60013, 111119,
200003), (15; 15013, 100003), (27; 2711, 27011, 100003); 7,772 digits. Largest run/bound per G: 0.98945 (G = 3),
0.99317 (5), 0.99783 (9), 0.99398 (15), 0.98801 (27); largest J/bound 0.99580 and K/(bound + 6) 0.99582 (G = 9,
x = m − 3: the sharp digit). Output `check2/outW.txt`.
**No violation.** Sharpness: b = 1,000,072 (M = 111,119 prime), x = m − 3: J = 55,558 = m/18 − 1.5 (and
K = 55,566), as stated.

## What I did not check

- The cited inputs [C12], [N], [X5.*], [X7.1], [X8.2c], [X8.4] were read for their hypotheses only (they have their
  own checks).
- The probe sieve of `bridge.c` was read, not re-validated in full; my exact ends replace it on 500 bases only. The
  other 54,510 bases of Corollary 5 rest on the sieve (validated in XII-6 and in `validate.out`).
- Proposition A's search is a sample (near classes + 20,000 random digits per base), not all digits of any base
  with M ≥ 10⁶; the author's all-digit kill test (158 bases above 10⁶) was not repeated.
- Theorem W was scanned on k ∈ [−3M, 3M] only, not on a full period of D.
- `check.py`, the kill test files, `fr_*` (finite range, not run by the author) and §§8–10 (judgement/plans).

Nothing of mine is left running on eventeo or ivory (`ps` checked at the end, 10:08 UTC).

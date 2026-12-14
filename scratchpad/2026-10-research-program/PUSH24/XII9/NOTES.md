# XII-9 notes (2026-12-14, 07:23–08:36 UTC)

Files (this directory): `SKETCH.md` (kill test and its rule, written before any run; result added in §4),
`PROOF.md`, `lib9.py`, `tables.py` → `tables.out`, `check.py` → `check.out` (exit 0, 100 s on eventeo),
`ends.c` (= `bridge.c` of XII-6 unmodified, sha256 20209ec8…, plus three driver modes), `validate.sh` →
`validate.out`, kill test: `mkbases9.py`, `kt_run.sh`, `kt_classify.py` → `kt_high.*.out`, `kt_low.*.out`,
`kt_*.summary`; class-restricted run: `mkrdig.py`, `rdig_run.sh` → `rd/` (cut 0.0885·m), `rd65/` (cut 0.065·m);
finite range: `fr_bases.txt`, `fr_run.sh`, `fr_merge.py`, `fr_cost.sh` → `fr_cost.out`.
All runs were made on eventeo under `~/research/xii9/` (at most three processes, `nice -n 10`, under `timeout`);
on ivory only `tables.py` (2 s). Nothing is left running on either machine.

## 1. Status, exactly

**Goal not reached.** There is no theorem "for every prime M ≥ M₀ the base 9M + 1 has no nice two-run number".

**Proved (written proof, a test of every lemma, no independent check, nothing in Lean):**
1. Lemma 1: the certificate of XII-7 at the 17 resonant frequencies jM of m = 9M, with |V| ≤ 1; Lemma 2 (3 | x: the
   resonant phases are exactly linear, |U(jM)| = D_T(j·x′³/(3M))); Lemma 3 (3 ∤ x: |U(jM)| ≤ r^(−1/2)·[D_T(‖p·x³/m‖/r) + …]).
2. Lemmas 5, 6: all small frequencies of a digit come from one fraction a/q⁰, so the resonant part is bounded by
   a function of (q⁰, t), resp. (q⁰, τ) alone; the classes are empty unless "lowest terms" and τ ≡ ±q⁰ (mod 9).
3. Proposition A (with the computed lists): for prime M ≥ 10⁶ a digit with an end ≥ ⌈0.0885·m⌉ is in one of
   17 + 78 classes.
4. Theorem W: for m = G·M (G odd) and q·x³ = P·m + τ with q odd, M ≥ 100Gq|τ|: both ends ≤ M/2 + O(√(GqM/|τ|)). For
   G = 9 this closes the 62 listed classes with odd q⁰ (ends ≤ 0.0565·m). For G = 3 it gives the G3 core the end
   bound m/6 + √(2M/3) + 25.
5. Theorem 4: for prime M ≥ 10⁶, a nice two-run number in base 9M + 1 has a digit in ℛ(m) (5 + 27 classes up to
   sign, all with even q⁰; about 182 digits per base) whose own end is ≥ ⌈0.0885·m⌉.

**Computed (finite, part of a stated result):**
- the lists (`tables.out`);
- Corollary 5: for the 55,010 primes 10⁶ ≤ M ≤ 1,777,777 every one of the 10,007,724 digits of ℛ(m) has both ends
  < ⌈0.0885·m⌉ (exhibited collisions), hence no nice two-run number in these bases (given Theorem 4);
- the same digits at the cut ⌈0.065·m⌉ (`rd65/`): none has an end ≥ ⌈0.065·m⌉ either (§3).

**Measured only:** the kill test (9,357 bases with all digits): largest end of a digit outside 𝒦₉ = 0.0645·m; no
digit with 3 ∤ x reaches m/25.

**Something the brief did not say.** (i) The digits of the specialised list do not need Theorem C at 3/40: the
certificate applied directly at α = 0.0885 with the resonant frequencies evaluated (not bounded) gives a list as
soon as it is not vacuous: from m ≈ 4.4·10⁶ for 3 ∤ x and from m ≈ 5·10⁵ for 3 | x (Ē₉ is three times smaller than Ē₁);
everything here is stated at m ≥ 9·10⁶. (ii) Half of the list is
closed by a wall lemma whose step is 9q, which was not among the tools named; it also bounds the G3 core's ends by
m/6. (iii) What is left is exactly the even denominators, for a structural reason on each side (§8 of `PROOF.md`).

## 2. The kill test (rule in `SKETCH.md` §1; fixed before the first run)

Validation: `validate.out` (ten bases b = 9M + 1 from 10,054 to 198,028: `sievetest` at cut m/25, 0 errors in
856,170 digits; `ends` at 3m/40 identical to `bridge enum`; `ends` at m/25 identical to a brute-force list).
Runs: 158 bases above 10⁶ (07:37–07:42 UTC, three processes), 9,199 bases below (07:42–08:20, two processes).

| range of m | bases | largest end of a digit outside 𝒦₉ |
|---|---|---|
| 10⁵ – 2·10⁵ | 1,144 | 0.06444·m |
| 2·10⁵ – 5·10⁵ | 3,148 | 0.06450·m (b = 291,430) |
| 5·10⁵ – 10⁶ | 4,907 | 0.06335·m |
| 10⁶ – 2·10⁶ | 21 | 0.06146·m |
| 2·10⁶ – 4·10⁶ | 42 | 0.06211·m |
| 4·10⁶ – 8.2·10⁶ | 87 | 0.06197·m |
| 8.2·10⁶ – 1.58·10⁷ | 8 | 0.05556·m |

By class (all 9,357 bases; digit-ends ≥ m/25; largest end/m; largest b where the class reaches m/25):

| class | digit-ends | largest | up to b |
|---|---|---|---|
| (2; ±1) = 𝒦₉ | 10,452 | 0.11112 | 15,750,118 |
| (2; ±3) | 4,879 | 0.06450 | 13,500,172 |
| (1; ±1) | 25,814 | 0.05562 | 15,750,118 |
| (1; ±2), (1; ±3), (1; ±4) | 5,645; 4,363; 3,197 | 0.0556 | 15,750,118 |
| (1; ±5) | 1,884 | 0.05297 | 10,800,064 |
| (4; ±1) | 151 | 0.05174 | 999,478 |
| (1; ±6) | 730 | 0.04433 | 7,909,390 |
| (3; ±3) | 21 | 0.04259 | 687,808 |
| (2; ±5) | 4 | 0.04059 | 141,040 |

All 57,140 listed digit-ends belong to digits divisible by 3. Rule: (S) stands; nothing was redirected.
The laws of `PUSH24/XII7/SKETCH.md` fit: (2; ±3): 5/81 = 0.0617; (1; ±5): 7/135 = 0.0519; (1; ±6): 7/162 = 0.0432;
(4; ±1): 1/27 = 0.037; and the walls 1/18 = 0.0556 for (1; ±1 … ±4), which the law min(1/g, (g − 2q)/|τ|) does not
contain (it gives 1/9 there): **for q = 1 the limit is the wall, not the drift.**

## 3. Numbers of the computations

- `tables.py`: thresholds ½ − Ē: 0.3878 (3 | x), 0.1633 (3 ∤ x) at M₀ = 10⁶; 0.4888 and 0.4663 at M₀ = 10⁸. Largest
  S₉, S₁ of the residual classes: (2; 3) 0.671, (4; 1) 1.483, (4; 3) 0.582, (6; 3) 0.479, (8; 1) 0.587;
  (2; 7) 1.512, (4; 5) 0.628, (8; 1) 0.208.
- Class-restricted run at 0.0885·m: 55,010 bases, 10,007,724 digits, 0 undecided, 0 long; 08:10:56–08:22:41 UTC,
  one process (13 ms per base, of which the list generation in Python is about the same as the sieve). 86 % of the
  sieve time is spent on the two digits of (2; ±3) per base (0.265 s of 0.308 s on 32 bases).
- Class-restricted run at 0.065·m (`rd65/`): the same 55,010 bases and 10,007,724 digits (same checksums), 0 undecided,
  0 long; 08:28:52–08:33:18 UTC, three processes. So in this range **no digit of ℛ(m) has an end ≥ ⌈0.065·m⌉** (the
  largest ends are those of (2; ±3), about 0.062·m).
- Finite range (M < 10⁶): 67,954 bases, Σ b = 332,959,778,734. Cost sample (`fr_cost.out`): 20 bases, 58.95 s CPU for
  Σ b = 98,105,312: 6.0·10⁻⁷ s per unit of b; one of the 20 needed pass 2 (4.15 s at b = 4.64·10⁶ instead of about 2.6);
  9.4 % of the kill-test bases have a digit with an end ≥ ⌈L/2⌉ and will need it. Estimate 56–60 core-hours on eventeo
  (about 19–20 h on three processes). `fr_run.sh` and `fr_merge.py` were tested on six bases (run, removal of one
  output, resume, merge VERIFIED / FAILED as expected). **Not run.**
- `check.py`: all parts ok, 100 s. D6 tests Theorem W with G = 3 on ten digits of 𝒦₃ (ends at most 0.62 of the
  bound m/6). H1 is the one test at the real size: for four digits of 𝒦₉ with ends
  0.093–0.108·m at M ≈ 10⁶, the resonant sum of [X7.1] including h = 0 is −0.0016 … −0.0026, against the bound
  0.075–0.103; so the 34 resonant terms cancel the ½ of h = 0 to three decimals, as the certificate requires.

## 4. What I tried for the residual classes, and why each attempt stopped

1. **The certificate with a sub-progression** (squares at positions ≡ p₀ mod 9, cubes at k ≡ k₀ mod 9, which turns a
   digit with 3 ∤ x into a problem modulo the prime M). Exact, but both windows shrink by 9 and the non-resonant
   term grows by 81: threshold M ≈ 4·10⁸, and the resonant terms are then D_{T/9}(j·x³/m), which are still ≈ 1 for the
   classes in question. Dropped.
2. **|V(jM)| by Lemma H of XII-7** (any half of a sample). It gives |P||Q| ≤ ½ + o(1), which is not enough against
   weight 1.51 (q⁰ = 2). What is true is |V(jM)| ≈ 0 for 9 ∤ j, by the equidistribution of the nine sub-progressions;
   that needs the threshold structure of the median split and a discrepancy bound (item 2 of `PROOF.md` §8), not the
   subset bound.
3. **Exact counting (Lemma R) for 3 ∤ x.** The cube digits along k ≡ k₀ (mod 4) are c₀ + B·n + 4τ·n² (mod m) with
   small 4τ and generic B, the squares l + s·p: two near-progressions with unrelated steps. Counting common values
   needs Gauss sums modulo m with the count modulo 9 exact; with arcs for the carry and the wrap my estimate of the
   threshold is M ≈ 10⁸–10¹⁰ (T₁T₂T₃ > 3·m^(5/2) with T₁ ≤ m/90, T₂ = 0.044·m, T₃ ≤ m/6). A lattice argument
   (two progressions meet in a box of area ≫ m) fails because the quadratic term 4τn² times s⁻¹ is not small.
4. **Walls for even q⁰.** Only half of the walls are exact; run ≤ m/9 + O(√m). Useless against 0.0885·m.
5. **The middle (Theorem 2 of XII-8) for a pair (digit with 3 ∤ x, class digit).** The segment above exponent v has
   cube X₁ = 3ac² − 2c³, divisible by 27, and its resonant phase is linear with a rational shift c₁/9; for c₁ a unit
   modulo 9 only j = 9 resonates. So mixed pairs could be closed in the middle if X₁ is not slow modulo m; but the
   integrality argument that excludes "X₁ slow" needs M ≳ 10¹⁰ for τ up to 97. Not pursued.
6. **Slips caught on the way.** (a) The first list generator put the 𝒦₉ digits into (6; ±3) (it ignored that the
   fraction must be in lowest terms); the run reported those digits as long, 10 in 32 bases, all of 𝒦₉. (b) The run
   bound of Lemma W6 was one too small (a real interval of length ℓ contains ⌊ℓ⌋ integers, not ℓ + 1). (c) `fr_run.sh`
   had `A || B && C`.

## 5. Next steps, with what each costs (my estimates)

1. Independent check of this directory (the two places named at the top of `PROOF.md`).
2. The finite range M < 10⁶ (`fr_run.sh`, about 57 core-hours on eventeo). With Corollary 5 it gives conjecture 12 for
   every base 9M + 1 with M prime below 1,777,778 (given Theorems 3 and 4).
3. ℛ₉ by exact counting (a proving leg; thresholds M ≈ 4·10⁵, so no bridge is needed beyond the present runs), or
   by a middle theorem for the pairs (ℛ₉ ∪ 𝒦₉)².
4. ℛ₁: "Lemma V" (thresholds ≈ 10⁸) and a prober for 1.78·10⁶ < M < 10⁸ (5.7 million primes; 128-bit phases; the
   digits of (2; ±3) started at their predicted position).
5. For G = 3 and G = 8 nothing closes before item 3's exact counting exists in a form uniform in the class.

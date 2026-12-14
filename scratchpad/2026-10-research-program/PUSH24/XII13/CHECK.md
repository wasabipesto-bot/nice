# XII-13 independent check (check2), 2026-12-14, 18:15–19:05 UTC

**Verdict: no ERROR found.** I found no false step and no missing case in the assembly of Theorem C. Every
computation I re-ran or re-implemented agrees with the author's exactly. These include the class lists, the thresholds
of Theorems A1 and A3, and the two exceptional-digit computations (X and X₂). The counterexample search found no
violation. Theorem C holds as stated, under (H) and the cited inputs [X7.1], [X7.R], [X8.2], [X8.5], [X10.1w],
[X10.6], [X10.8], [X10.9] and [C12]. Those inputs were checked before; I did not re-derive them. With the bridge run
(made by the director at 18:23–18:27 UTC with the maintainer's leave) and Computation X₂, **the threshold falls to
M ≥ 10,819,336, under (H)**. Findings: no ERROR, 2 GAPs (both minor, of rigour and of my coverage), 3 SLIPs.
Everything I ran is in `check2/` on ivory and under `~/research/xii13check/` on eventeo.

## The theorems as I would sign them

- **(H)** for a prime M: every x ∈ 𝒦₃(3M) = (1; ±1) has J(x), K(x) ≤ L − ⌈7m/100⌉. Theorem E of XII-12 gives (H) for
  every prime M ≥ 631: its bound ⌈13m/100⌉ − 1 is ≤ L − E, since ⌈7m/100⌉ + ⌈13m/100⌉ ≤ ⌈m/5⌉ + 1. Theorem E has had
  one independent check.
- **Theorem R.** Let M ≥ 3,700,000 be prime and assume (H) for M. If n = [a]^u[c]^v is nice in base 3M + 1, then it has
  a digit with a long end (≥ E on its own side) in the classes (a). For M ≥ 10,819,336 that digit has 3 ∤ x, τ(x) = ±τ,
  τ ≤ 22 and M below the threshold of τ. Part (c) of this needs Computation X₂, re-verified here.
- **Theorem D.** Let M ≥ 2,000,000 be prime, a ≠ c ∈ 𝒮(3M) = ∪_{1≤t≤6}(1; ±t), u + v = L and min(u, v) ≥ ⌈7m/100⌉.
  Then n = [a]^u[c]^v is not nice. It rests on XII-8's Theorem 2 and Lemma 5, applied with G = 3 and θ = 7/100.
- **Theorem C.** Let M ≥ 44,184,955 be prime and assume (H) for M. Then base 3M + 1 has no nice two-run number.
  **With the bridge run and X₂, the same holds for every prime M ≥ 10,819,336.**

## Assembly of Theorem C, written before reading §10 (it matches the author's)

Let n = [a]^u[c]^v be nice. Then u + v = L, u ≤ K(a), v ≤ J(c), and a ≠ 0, c ≠ 0 (J(0) = 0).

1. **A digit in {m, M, 2M}.** Its run is ≤ 7: K(m) = 2, J(m) ≤ 1, and [X8.2c] applies since m ∤ M² (3 ∤ M). So the
   other run is ≥ L − 7. The other digit:
   - is in {m, M, 2M}: impossible;
   - is outside 𝒮: its run is ≤ E − 1, impossible;
   - is in 𝒮: its run is ≤ L − E (by (S1)), impossible.
2. **A digit outside 𝒮 ∪ {0, m, M, 2M}.** Its end on its own side is ≤ E − 1:
   - (2; ±1), (2; ±3), (3; ±1), (3; ±2): by Theorem A3 at 7/100;
   - 3 ∤ x: by A1, B or X, or by Lemma E for 1, 2, m − 1, m − 2;
   - any other digit: by Proposition A at M₃.
   So the other run is ≥ L − E + 1. That exceeds every bound on the other digit: ≤ L − E for 𝒦₃ (H), ≤ U − 1 ≤ L − E
   for 𝒮 ∖ 𝒦₃ (A3 at 13/100, or Lemma E for 3, m − 3), ≤ E − 1 outside 𝒮, ≤ 7 for T0. Contradiction.
   - **𝒦₃ with an outside digit:** the bar needed of the outside digit is exactly E − 1 = L − (L − E) − 1. With
     ceilings, (H) gives ≤ L − E, so the run needed is L − E + 1.
3. **Both digits in 𝒮.** Both runs are ≤ L − E, so both are ≥ E. Theorem D then covers:
   - 𝒦₃ with 𝒦₃, 𝒦₃ with (1; ±t), and (1; ±t) with (1; ±s);
   - both orders, since the ordered pair (a, c) is arbitrary in Lemma 19 and X₇ is designated for every split;
   - every split with min ≥ E;
   - the family a + c = m through X₅ (u ≥ v) or X₃ (u < v), by Lemma 20.

   A (1; ±t) digit is bounded only by U − 1 = ⌈13m/100⌉ − 1. That is enough, because it is ≤ L − E.

**Threshold bookkeeping at M₃:**

| statement | threshold |
|---|---|
| Proposition A list at M₃ | M₃ |
| A3 at 7/100 (four classes) | ≤ 7,875,024 |
| A3 at 13/100 | ≤ 2,276,752 |
| Theorem D | 2·10⁶ |
| B(a) | 10,819,336 |
| B(b) | ≤ 40,292,185 |
| A1 | ≤ 44,184,955 |
| Lemma E | m ≥ 10⁴ |
| Computation X | complete for every prime ≥ M₃ |

**No missing case.**

## The exact consequence for conjecture 12, bases b = 3M + 1 with M prime

1. **M ≤ 333,333 (b ≤ 10⁶):** closed by the exact runs of XII-6 (`run1e6`), with no hypothesis. I did not re-check
   these.
2. **333,334 ≤ M < 10,819,336: not closed.** What would close it:
   - the prober of Theorem R(a) on 3,700,000 ≤ M < 10,819,336 (about 1.1 core-hours);
   - the all-digit run on 333,334 ≤ M < 3,700,000 (about 232 core-hours).

   As far as I know, the maintainer has not yet allowed either.
3. **10,819,336 ≤ M < 44,184,955: closed under (H).** This uses Theorem R(c) with X₂ (re-verified here) and the
   bridge run of `bridgeB.sh` (made 18:23–18:27 UTC; audited below).
4. **M ≥ 44,184,955: closed under (H)** by Theorem C.

With Theorem E of XII-12, (H) holds for every prime M ≥ 631. So every prime M ≥ 10,819,336 is closed given that
theorem.

## Findings

**ERROR: none.**

**GAP 1 (rigour, minor): floating point.** Every threshold is the least integer at which a double-precision
inequality holds, with relative margins down to 1.15·10⁻⁹ (A1 at τ = ±10, exactly at M₃). The margin far exceeds the
rounding error, and the margin grows by about 1/(2M) per unit of M. My own float code reproduces every threshold to
the integer. A fully rigorous version would use interval arithmetic or rational bounds. With the bridge run, this
matters only above 10,819,336, where B(a) has a margin of about 10⁻⁹ at M_B itself.

**GAP 2 (my coverage, not the text): Theorem B's constants.**
- What I did not recompute from the Hann transforms: ērr₀ = 0.03373, ērr⁽²⁾ = 0.04051, ērr_j, ērr′₃ and c̄₃ = 0.42016.
- What I did check:
  - 𝔅 assembles to < ½ from the stated pieces at every stated threshold (e.g. |τ| = 23 at M_B: non-resonant 0.47654,
    D̄ = 0.05170);
  - the measured values sit far inside the bounds: Z_a, Z_b ≥ 0.99965 of the main term, against the bound 1 − 0.0337;
    and |P(m)||Q(m)| ≤ 0.7206 against c̄₃/w̄₃ ≈ 0.840 (below).

**SLIP 1.** PROOF.md is now stale in three places:
- its opening says "No independent check of this file has been made";
- §11 and NOTES §4 say the bridge was "not run";
- the hypothesis (H) is called "not checked by me" — that remains true, but XII-12 has since been checked.

These should be updated now that the bridge has run.

**SLIP 2.** §9 states |D| ≤ 36,203,715,441. `thresholds.out` prints "largest |integer| ≤ 36338714816", which is the
sum of the two maxima taken separately. Both are < M₃², so nothing depends on the difference.

**SLIP 3.** §6 says the arc of z′ has "at least λ₃M − 3 residues". This is right, but only via ⌊A/3⌋ ≥ (A − 2)/3 with
A ≥ ⌈λ₃m⌉ − 7. The text does not show that step.

## Re-derivations (line by line)

- **§0.** Re-derived [Q]: L − E ≥ U − 1 and 2(E − 1) < L.
- **Lemmas 1–6.** Re-derived:
  - the multiples jM with |h| < 2b, and F(2 − 2/b) ≤ π²/(3b³);
  - Lemma 3 at j = 3: exact linear phase, |U(m)| = D_T(τ/m);
  - the coprimality and the mod-3 congruence τ ≡ q⁰x.
- **Lemmas 7–9 and 7′.** Re-derived every identity and the three κ cases.
- **Lemma 13.** Re-derived; correct.
- **§6, Lemmas 14–16 (named place 1).** Re-derived every line:
  - Lemma 14(c): θ ∈ (−1, 2) for |τ| ≤ 22, so γ = 1 for ι ≥ Λ + 1 and γ = 0 for ι ≤ Λ − 2;
  - Lemma 15(i): κ ∈ {−1, 0, 1}, |e_j| ≤ 2, ι = z + e ∈ [1, m − 2], and the three cases of Lemma 9 read with m, all
    valid;
  - Lemma 15(ii): C(a + 3n, 2) = C(a, 2) + 3na + 9C(n, 2) + 3n, giving Q′ and 3z′ + ϱ ∈ [3, m − 4];
  - Lemma 15(iii): δ′ ∈ {−1, 0, 1}, and the square sublattice step is s mod M;
  - Lemma 16: the case analysis, W ≤ 1 − λ₃, and δ ∈ {−1, 0, 1} from |𝔡₀| < m;
  - the sizes: T₁ ≥ λM/(2|τ|) − ½, T₂ ≥ αM/2 − 7/6, T₃ ≥ λ₃M/2 − 2 (stronger than stated);
  - (★₁) ⇒ T₁T₂T₃(1 − ε) > M²(√M + 8);
  - epsS_prof is a valid uniform bound for [X10.6]'s ε_S, and it is monotone in M.

  The jump of ⌊(τk + P)/m⌋ is indeed absorbed: e_j enters only through κ.
- **§7, the frequency h = m (named place 2).** Re-derived Lemma 18 from [X10.9]:
  - for h ≡ r (mod m), the frequency is r − m/b;
  - r = 0 gives the main term (ℓT/(2m))·c(−m/b), with K_T(0) = T;
  - r ≠ 0 uses dist(rs − ..., mℤ) ≥ |ν_M(r)|.

  No term is lost. The main term is real: h(½) = 0.8488 per side.
- **Lemmas 19 and 20, Theorem D.**
  - Integrality, re-derived: 27j³t_a²t_c ≡ (η + 2jt_a)³ (mod M), the sizes 729,000 + 970,299 < M, and the cube
    condition giving |t_c| = |t_a|.
  - Lemma 20, re-derived: X₅ ≡ 10a³ and X₃ ≡ −10a³ modulo 9M.
  - Recomputed Φ: generic 0.24265 (mine 0.24265); the family with |t| = 1: mine 0.27191, against the author's
    0.27163. My grid is cruder; both are < ½.
- **Lemma E.** Re-derived the explicit expansions for 3. For m − 2 and m − 3 I checked the conclusions by computation
  (below) rather than every inequality.

## Audit of the computations

1. **Class lists (Proposition A).** `check2/mylists.py` is my own code from Lemmas 4–6 and Computation T. It gives the
   same lists and the same Ē at all three M₀:
   - 12 + (88, 37, 21, 12);
   - 9 + (34, 15);
   - 8 + (23, 9).
2. **Thresholds.**
   - A1, `check2/myA1.py`: all seven M_{A1} are identical. At each threshold, the exact sizes T₁, T₂, T₃ and the exact
     ε_S satisfy the counting inequality, with ratio 1.00001–1.00004.
   - A3, `check2/myA3.py`: all eleven M_A are identical, and so are the M_I.
   - D, `check2/myD.py`: as above.
3. **Computation X.**
   - Regenerated with the author's programs, keeping the witnesses: 48,030 primes, 99,634 digits, 199,268 witnesses.
   - Verified with my own code (`check2/verify_wit.py`), from the definitions: the b-adic digit is R_j·Q⁻¹ mod b, with
     the sign of R_j tracked, including the case b | x², which the author's `low_sq` shortcut does not cover. The
     long-division digits were tested against exact b-adic division on 10,792 cases.
   - Result: 0 wrong, every digit-end has exactly one witness, no witness for an unlisted digit.
   - Independent enumeration (`check2/excmp.py`: my cube roots, my class test, my P*): 2,200 of the 48,030 primes
     (first 300, last 200, 1,700 random; 4,530 digits) give an identical set at every prime. 200 primes ≥ M₃ that are
     not listed have no violator.
4. **Computation X₂** (for R(c)), the same way:
   - 126,026 primes, 262,254 digits, 524,508 witnesses, 0 wrong;
   - 2,200 primes enumerated independently (4,568 digits): identical;
   - 200 unlisted primes have no violator.
5. **The bridge run** (`bridgeB.out`; added at the director's request).
   - **What it proves.** For every prime 10,819,336 ≤ M < 44,184,955, and every digit x with 3 ∤ x and x³ ≡ ±τ (mod 3M)
     for a τ in the list of fifteen with M below that τ's threshold, except 1, 2, m − 1, m − 2, the prober exhibits a
     cube digit equal to a square digit inside the window of length C = ⌈7m/100⌉ at both ends. So J(x), K(x) ≤ E − 1.
   - **How that covers R(c).** This is a superset of the digits R(c) leaves: those digits also satisfy P*, and the run
     does not need that.
   - **What else the threshold 10,819,336 needs** (each checked against its own threshold):
     - (H) for M ≥ 631;
     - A3 at 13/100 (≤ 2,276,752) and Lemma E, for (S1);
     - Theorem D (2·10⁶);
     - Proposition A at 7,875,024;
     - A3 at 7/100 for (2; ±1), (2; ±3), (3; ±1), (3; ±2) (≤ 7,875,024);
     - B(a) (M_B = 10,819,336);
     - A1/B(b) above each τ's threshold;
     - X₂ for the P*-violators of the 49 classes.

     All hold. So **the threshold of Theorem C becomes 10,819,336**, as the author says.
   - **Completeness.** My own sieve counts 1,956,491 primes in [10,819,336, 44,184,955), equal to the run's count. My
     own digit enumeration on 6,000 of those primes (the first 1,000, the last 1,000 and 4,000 random ones) matches
     the author's `mkdig3b.digits` at every prime: 82,790 digits, 0 mismatches.
   - **Correctness.** My own exact ends (`check2/myends.c`, from the definitions) for all 82,790 digits of the 5,510
     sampled primes that have digits: every J, K ≤ E − 1. The largest end is 0.00058·m.
   - What I relied on without checking: the run's own aggregate (no undecided digit-end, an S line for every prime). I
     did not re-run it.

## Experiments (eventeo, at most two processes, `nice -n 10`, `timeout`)

- **Exact-ends program.** `myends.c` keeps the residues mod m² and m³ as base-m digit vectors, all in 64-bit
  arithmetic. It agrees with a big-integer reference (`ref_ends.py`) on 1,812 digits of six small bases, for both
  ends.
- **Counterexample search** (`check2/search.summary`). 300 primes from 44.2·10⁶ to 9.9·10⁸ (200 below 10⁸, 100 above).
  - Digits covered (49,448 digit lines): every digit of (1; ±t) for t ≤ 6 (𝒦₃ included for the 280 primes < 3·10⁸);
    (2; ±1, 3, 5) and (3; ±1, 2, 4); 3 ∤ x digits of (1; ±τ) for τ ≤ 50, (2; ±τ) for τ ≤ 43, (4; ·) and (5; ·);
    10 random digits per prime.
  - Claims tested: E − 1 outside 𝒮, U − 1 on 𝒮. **0 violations.**
  - Largest ends: 𝒦₃ 0.1095·m, (1; ±2) 0.0556·m, (1; ±3) 0.0369·m, … (1; ±6) 0.0186·m; everything outside 𝒮 ≤ 0.00025·m.
- **Candidate words.** Over all 58,696 ordered pairs a ≠ c ∈ 𝒮 of these primes, the largest (K(a) + J(c))/L is 0.921.
  So **no candidate word exists**: Theorem D is never needed on these data, and I had no word on which to exhibit its
  collision.
- **Sublattice counting (Lemmas 14–16, Theorem A1's count)** (`check2/sublat.py`, built from the text).
  - Data: 16 primes in [2·10⁴, 1.5·10⁵]; 210 digits with |τ| ≤ 10; 420 digit-ends (156 of them need case-2-sized
    windows).
  - A window of Lemma 16 exists in every case.
  - The identities Q⁰(k₀ + 3n) = 3Q′(n) + ϱ and N_p = 3u_{p′} + ϱ_δ hold.
  - **All 49,619 solutions of the congruence with 1 ≤ z′ ≤ M − 2 are real collisions of exact digits.**
  - |count − main|/(√M·T₁T₂T₃) ≤ 0.022.
- **Frequency h = m** (`check2/hm.c`). 1,100 digits satisfying N (r ≤ 24), at 80 primes in [5.4·10⁶, 2·10⁷]; 963 of the
  digits have |τ| ≤ 22.
  - 2,200 digit-ends with the real Hann weights.
  - |S_a(m)|/(Tℓ/2m) ≤ 0.8490.
  - |P(m)| ≤ 0.8489 and |Q(m)| ≤ 0.8489, inside the bound (h(½) + ε)/(1 − ērr₀) ≈ 0.917.
  - |P(m)||Q(m)| ∈ [0.7204, 0.7206]: the main term is real and stable, as claimed.
  - |P||Q| at M and 2M ≤ 6·10⁻⁷.
- **Lemma E** (`check2/lemE.out`). Exact J, K of 1, 2, 3, m − 1, m − 2, m − 3 at 400 primes (1,000 to 9.9·10⁸): every
  stated equality and bound holds, and every end is ≤ E − 1 for m ≥ 10⁴. The largest end/√m is 2.30.

## What I did not check

- (H) / Theorem E of XII-12.
- The cited inputs ([X7.1], [X7.R], [X8.2], [X8.5], [X10.x], [C12]), beyond their use and hypotheses.
- The Hann constants of Theorem B (GAP 2).
- Lemma E's inequalities for m − 2 and m − 3 line by line (checked numerically only).
- Theorem D on a real word (none exists in my data). I did not build words at M ≈ 2·10⁶ with XII-8's Lemma 1.
- The bridge run's internals: I audited its generator and its outputs on a 6,000-prime sample, not the run itself.
- The finite ranges below 10,819,336.

Nothing of mine is left running on eventeo or ivory. The original restriction on `bridgeB.sh` was respected until the
director's message: I never ran it. The director made the run, and I audited it.

# XII-10 notes (2026-12-14, 10:36–12:47 UTC)

Files (this directory): `SKETCH.md` (kill tests and rules, written before any run; results added in its §3),
`PROOF.md`, `lib10.py` (digit forms, rectangles, Lemma R count, Hann transforms, the bounds of Lemmas 6, 9, the
uniform thresholds), `lib9.py` (unchanged copy of `PUSH24/XII9/lib9.py`, sha256 604ce7bf…), `thresholds.py` →
`thresholds.out` (part of Theorems A, B, C, D), `compX.sh`, `exc.c`, `exc.in`, `exc.out`, `exc_digits.py`, `exc_digits.in`,
`exc_probe.S.out`, `exc_probe.verify` (Computation X), `probe.c`, `probe_check.py`, `mkdig.py`, `bridge_run.sh`,
`bridge_merge.py`, `bridge_cost.sh` → `bridge_cost.out` (the bridge), `check.py` → `check.out`; kill tests:
`ktA.py`, `ktA_sum.py` → `ktA.summary`; `ktB.c`, `ktB_gen.py`, `ktB_run.sh`, `ktB_sum.py` → `ktB.summary`; `ktC.py` →
`ktC.summary`; the raw outputs of the kill tests (33 MB: `ktA.out`, `ktB_nomed.out`, `ktB_med.out`, `ktA_big.out`,
`ktB_big.out`, `ktC1.out`, `ktC2.out`) stayed on eventeo under `~/research/xii10/` and are reproducible by one command each
(`ktA.py 0 1 std`, `ktB_run.sh`, `ktBig.sh A`, `ktBig.sh B`, `ktC.py run`; then the `*_sum.py`). All runs longer than a few seconds were made on eventeo (at most two processes,
`nice -n 10`, under `timeout`; the kill tests and the checks were chained in two queues, one process each); on ivory
only runs of a few seconds (`thresholds.py`, `compX.sh`, small tests), one at a time under `nice -n 19`. Nothing is left
running on either machine; the run under `~/research/xii6prime/` was not touched (another job, `~/research/adv-c12smooth`,
started there at 12:32 UTC by someone else, is not mine).

## 1. Status, exactly

**Reached:** for every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number (Theorem C; written proof,
a test of every lemma, no independent check, nothing in Lean). The analytic part of "for every prime M ≥ M₁" is
complete with M₁ = 4,775,437. Every residual class of XII-9 has an explicit threshold for its ends; all but
(4; ±1) are ≤ 1,777,778, the end of XII-9's computed range; (4; ±1) has 16,161,395 for its ends (exact counting) and
4,775,437 through the middle of the word (Theorem D).

**Not reached:** the primes 1,777,778 ≤ M < 4,775,437 (200,353 primes), where the class (4; ±1) of 3 | x alone is
open. The prober for it is implemented and validated; the run was not made (the brief reserves it).

**Proved** (PROOF §§2–8): Lemmas 1–4 (cube and square digits of a digit 3 | x modulo 9 and modulo M; one quadratic
polynomial along a residue class; the matched arc; a matched rectangle of uniform size for every starting phase),
Proposition 5 (Lemma R applied), Lemma 6 (squares in an arc, with the dependence on the small relations of x′²),
Lemma 7 (those relations cannot occur above an explicit bound, except x = (m ± 3)/2 in (8; ±1)), Theorem A; Theorem
1w (certificate with weights), Lemma 8 (Hann window, exact transform, uniform bounds), Lemma 9 ("Lemma V"),
Theorem B; Theorem D (pairs containing a digit of (4; ±1): XII-8's Theorem 2 with an integrality argument for the
generic pairs and the explicit phases of the family a + c = m); Theorem C.

**Computed (finite, part of a theorem):** `thresholds.out` (the lists at M₀ = 1,777,778; the inequality (★) per
class; the bound 0.46518 < ½ of Theorem B; the bounds 0.41011 and 0.27403 of Theorem D); Computation X (129,152
integers factored, 25,037 exceptional primes, 150,870 exceptional digits, 301,740 digit-ends each with an exhibited
collision, the witnesses re-checked).

**Measured only:** the kill tests (§2).

**What the brief did not say, and I found.**
1. The worst starting phase is much worse than XII-9 §8 estimated for (2; ±3) and (4; ±1): the comb of q⁰ phases
   and the drift over the window leave a gap g = 9/q⁰ − 2.39|t|/q⁰; the guaranteed window has Δ-length
   ℓ = (1 − g/2)/2 and the threshold is ≈ (12|t|/(0.398·ℓ²))². For (2; ±3) that is 1.55·10⁶ (just below the computed
   range's end), for (4; ±1) 1.6·10⁷ — not 4·10⁵. The kill test confirms the worst phase is attained (smallest observed
   product within 4 % of ℓ² in each class).
2. The 3 ∤ x classes do not need a threshold near 10⁸. The integrality argument of XII-9 §8 (q⁰²ν³ = d³τ² impossible)
   needs M above the heights, but below them the digits with a small relation exist only at the primes dividing
   the non-zero integer q⁰²ν³ − r³τ²: a finite explicit list, each checked by an exact probe in microseconds. With
   that, the only thing that sets the threshold is the non-resonant term, and it is below ½ from M = 1.07·10⁶ on.
3. The median split has to go (for the proof, not for the truth): with sharp cut-offs the bound for |P(jM)| carries
   logarithms; with Hann windows in the value of a_i, b_j the Fourier expansion converges like r⁻³ and 12 frequencies
   suffice. The price is b·‖α‖₂‖β‖₂ ≈ 3b/T instead of b/n₂ ≈ 2b/T (non-resonant term × 1.5). The measured |V(jM)| are as small with the
   median split (`ktB.summary`, column "med").
4. The classes (8; ±τ) of 3 ∤ x (and five more) leave XII-9's list by themselves at M₀ = 1,777,778, so the digits
   x ≡ ±1/2 (mod M) with 3 ∤ x never have to be treated. The digits (m ± 3)/2 of (8; ±1), 3 | x, need no hand work
   either: Lemma 6 takes any profile of ν_M(r), theirs is ν_M(4k) = k, and the loss (ε_S ≤ 0.364) only moves their
   threshold to 311,261.
5. The prober with a predicted start makes the bridge almost free (§4): a digit of (2; ±3) costs a few hundred cube
   digits instead of 0.06·m.

## 2. Kill tests (rules in `SKETCH.md` §2, fixed before the first run)

Full results: `SKETCH.md` §3, `ktA.summary`, `ktB.summary`, `ktB_big.summary`, `ktA_big.summary`, `ktC.summary`. No rule
triggered; nothing was redirected; no threshold was raised.

| test | scope | result |
|---|---|---|
| KT-A, K1 (an end ≥ E) | 220 primes M from 20,011 to 1,777,031; 6,288 digit-ends of the five classes; exact ends | none; largest end/m: (2; ±3) 0.0621, (4; ±1) 0.0390, (4; ±3) 0.0149, (6; ±3) 0.0058, (8; ±1) 0.0036 |
| KT-A, K2 (forms, matched rectangles) | 307,748,311 solutions of the congruence, each compared with the two real digits | all are real collisions; no digit form failed |
| KT-A, K3 (Lemma R) | 12,576 rectangles | largest \|C − main\|/bound 0.129 |
| KT-A, K4 (thresholds) | digit-ends with M ≥ M_A: 96, 644, 1,472, 1,400 for (2; 3), (4; 3), (6; 3), (8; 1) | main/bound ≥ 1.27, 1.15, 1.05, 1.64 |
| worst phase | smallest (Δ_b − Δ_a)(1 − W) per class | 0.0763, 0.0076, 0.1489, 0.1796, 0.0863 against ℓ² = 0.0735, 0.0075, 0.1486, 0.1795, 0.0861 |
| KT-B, K5 (an end ≥ E) | the same primes; 36,738 digits of the 27 classes with 3 ∤ x | none; largest end 0.0048·m |
| KT-B, K6 (Lemma V) | Z, ‖α‖₂², 16 frequencies, three progressions per digit | no value above its bound; largest measured/bound 0.92 |
| KT-B, K7 (the certificate with measured values) | six primes from 2,000,003 to 100,000,007; 1,152 digit-ends of the 16 classes without a small ν_M(r) | right side of (W) ≤ 0.3585 < ½ |
| median split, for comparison | 7,236 digits | \|V(jM)\| ≤ 0.007 on (2; ·), (4; ·) |
| KT-C (prober) | 200 primes below 1,777,778 against XII-9's run; 20 primes with m > 1.6·10⁷ against big-integer ends | identical decisions and checksums; 0 wrong witnesses; ends consistent |

The six large primes for the five classes with 3 | x (`ktA_big.summary`): no rule triggered;
98,478,167 more solutions, all real collisions; main > bound on every digit-end with M ≥ M_A, for (4; ±1) at the three primes
≥ 16,161,395 with ratio ≥ 1.51, and not at 10,000,019 (0.997), 5,000,011, 2,000,003; every digit decided by the prober in
43–68 cube digits per base.

## 3. Numbers of the computations

- `thresholds.py` (5 s): see PROOF §4, §7. Theorem B's budget at M₀ = 1,777,778: resonant ≤ 0.0071, non-resonant ≤ 0.4581
  (ērr₀ = 0.0591, ērr⁽²⁾ = 0.0652, Ξ = 1.2033); at 2·10⁶ the total is 0.438, at 5·10⁶ 0.280, at 10⁷ 0.200.
  With the ideal profile (no small relation at all) the total at 1,777,778 would be 0.388; the profile
  N = (1043, …, 46) costs 0.077 and buys an exceptional list of 25,037 primes. A lighter profile (constant 300 for
  r ≤ 12) closes only from M ≈ 3·10⁶; constant 150 from ≈ 1.5·10⁷.
- Computation X (`./compX.sh`, 5 s): `exc` 0.14 s; `exc_digits.py` 1 s; `probe` on the 150,870 digits 0.27 s; the check of the
  301,740 witnesses with big integers 3 s. Run on ivory and on eventeo: identical `exc.out`, `exc_digits.in`, `exc_probe.S.out`
  (sha256 778d8ba7…, ccc0c838…, 6778603a…). The witness file (15.7 MB) is not kept; the script recreates and removes it;
  `exc_probe.S.out` has the per-base lines with the FNV-1a of the witnesses.
- `check.py`: exit 0, `ALL PARTS PASS`, 322 s on eventeo (one process): parts A, B (digit forms, polynomial), C, D1, E1, G1
  (rectangles of the proof on 21 bases, Lemma R, Lemma 6, Theorem A on real digits), D2, E2 (brute force), F (profiles), G2, G3
  (thresholds; (4; ±1) above 16,161,395), H (Theorem 1w on real ends), I1–I3 (Hann window), J (Lemma 9 on real progressions),
  K (Theorem B's uniform bounds), L (Computation X), M (class lists at 1,777,778 on real digits), Q, R (Theorem D), N, P (the
  summaries of the kill tests and of the prober validation).

## 4. The bridge

`probe.c` (246 lines) + `mkdig.py` + `bridge_run.sh` + `bridge_merge.py`; validation `ktC.summary` (above); cost
`bridge_cost.out` (PROOF §9). The whole range that Theorem C leaves (200,353 primes, class (4; ±1), about 400,000 digits)
costs about half a minute of one core on eventeo: 0.43 s of fixed cost per chunk (Python, XII-9's tables, a sieve), about
20 µs per prime for the list and 11 µs for the probe (2.9 cube digits per digit-end: the predicted start works). In the
mode `res` (all 21 even classes, as a check that does not rest on Theorems A and B) at most 8 minutes. `bridge_run.sh` and
`bridge_merge.py` were tried on [1,777,778; 1,780,778) (227 primes: VERIFIED) and the outputs removed. **Not run.**

## 5. What I tried, and what failed or was dropped

1. **Sharp cut-offs for Lemma V** (the median split as it is, bounded by the Fourier expansion of the indicator of
   [θ, m)): the coefficients decay like 1/r, the sum over r of |K_T| needs a spacing argument on blocks of r and
   gives (2/R₀)·ln(m/2R₀)·(2 + …): R₀ ≈ 300 for a bound 0.2, and then the integrality height R₀³τ² is 10¹¹. Dropped
   for Hann windows.
2. **Denjoy–Koksma with Ostrowski digits** for the nine sub-progressions: |P| ≤ 45·(digit sum of N)·Var/M; needs
   |ν_M(q_k)| ≳ 2700 for the convergents below 150. Worse than the Fourier bound with smooth weights; dropped.
3. **φ² ≤ φ** to avoid the transform of φ²: it gives ‖α‖₂² ≤ 1/Z, i.e. a factor 2 instead of 1.5 on the non-resonant
   term, and the threshold of Theorem B would move to about 2.8·10⁶. Replaced by the exact transform of sin⁴ (Lemma 8(d)).
4. **Pigeonhole instead of Lemma 6** (the squares occupy 0.80·M of the M residues of their class): gives 11 % of the
   main term for an arc of M/2 and nothing below 0.2·M. Lemma 6 is needed.
5. **L² (Parseval) instead of the sup bound in Lemma R**: worse by √(T₁T₂/M) or √(T₁T₃/M). The measured |𝒩 − main| is
   at most 0.13 of Lemma R's bound (typically 0.02), so the truth is far better, but I found no proof of more.
6. **A rectangle is half of the triangle of overlap.** In the worst phase the region of (n, z) where cube and
   square digits can agree is a triangle; a weight g ∗ g̃ supported in it lives on a centrally symmetric convex subset,
   the largest of which (a hexagon) has 2/3 of the triangle's area against 1/2 for the inscribed rectangle: at best a
   factor 4/3 in the product, 16/9 in the threshold of (4; ±1) (to about 9·10⁶). An estimate, not worked out; not done,
   because Theorem D and the bridge make it unnecessary.
7. Slips caught: (a) the carry rule: I first wrote ι ≥ 9Λ − (y/(3M) + ω); it is 3y/M (m·ω = 9ρ + 3y/M), so the
   ambiguous zone has width 10, not 2: found by the digit test at M = 100,003, one position. (b) The Fourier bounds of
   Lemma 6 were first written with 1/(2 sin)² instead of 1/sin² (a factor 4 too small); `ktA.out`'s column "epsS" was
   computed with the wrong formula and is not used; `check.py` E1, E2 test the corrected one. (c) The transform of
   the squared Hann window had the wrong sign on the middle term; the brute-force comparison (I1) caught it.
   (d) `hann2_env_tail` was first 3 times too small in its constant; replaced by the mean-value bound of Lemma 8(d).

## 6. Next steps, with what each costs (measured rates where I have them)

1. **Run the bridge for (4; ±1)**: `./bridge_run.sh 1777778 4775437 100000` then `python3 -I bridge_merge.py c41 1777778 4775437`:
   about half a minute for the run and as much for the merge (measured rate; 30 chunks). With XII-9's Corollary 5 this would give conjecture 12 for every base 9M + 1 with M prime ≥ 10⁶.
2. **Independent check** of this directory (the two places at the top of `PROOF.md`; then Lemma 8(b)–(d), whose
   constants I derived by hand and tested at seven primes only).
3. **The table instead of the bridge** (PROOF §8, Remark): for 1,777,778 ≤ M ≤ 4,775,436 the exact resonant part of the
   best designated segment for every pair of 𝒞₄ ∪ 𝒦₉, as XII-8's Computation T does for 𝒦₉ (about 200,000 primes, at
   most 12 digits each; my estimate 15–20 minutes in Python). It would give M₁ = 1,777,778 without the ends of (4; ±1);
   the prober reaches the same through the ends and is already validated, so I did not write it.
4. **Lemmas 1–4 for general g** (PROOF §10): one proving leg; it would give the wall lemma for τ = ±24 of 8M by exact
   counting (threshold ≈ 10⁵, my estimate) and the 0.13·m bound for the G3 core from M ≈ 1.2·10⁹.

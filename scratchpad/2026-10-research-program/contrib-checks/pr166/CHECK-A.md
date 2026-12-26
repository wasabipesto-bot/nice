# PR 166 (column fibres, `contrib/lumen/column-fibres/`, working copy 6a446a07): referee A

Written 2026-12-26, finished 05:56 UTC (date -u). Brief: `contrib-checks/BRIEF-CHECK.md` with the rules of
`ASSIGNMENTS-2026-12-26.md` lines 9–33 and the assignment `ASSIGNMENTS-2026-12-26b.md` (reader A). Files: `pr166/A/`
(FIRST.md written before the proof was read; consts.py, lemmas.py and their outputs). Lean not compiled by me.
I did not read CHECK-B, CHECK-C, B/ or C/.

## Verdict

**PROVED AS STATED.** I followed §§1–3 line by line and found no gap, no use of a statement outside its hypotheses and
no counterexample. Every explicit constant passes my exact recomputation. The slips below are in the exposition and do
not change any statement or constant.

**What the record may state (one sentence).** For every integer base b ≥ 2 and block length s ≥ 8, with B = b^s,
F = (3/2)^max(0, ω(b) − 2) and any real S ∈ [1, 32] with b^s ≥ S¹²·b^(19/3), every (W\*) rectangle X × Y at e = 1
(X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, any fibres) has |X|·|Y| ≤ 1000·(32/S)·F·b^(1/3)·B. In particular this gives
32000·F·b^(s+1/3) at every s ≥ 8 and 1000·F·b^(s+1/3) once b^s ≥ 2⁶⁰·b^(19/3), with no ceiling on b and any number
of prime factors. By-product, also proved: at s ≥ 8 every (W\*) rectangle with two columns has |X| ≤ 48·F·b^(1/3)·B (2).

**It must not state:** conjecture 4; (MF) in full; anything about the actual lists; anything for s < 8; a constant
that does not depend on ω(b) (F = 1.5^(ω−2) grows with ω); that the theorem is checked in Lean (the Lean file proves
five auxiliary lemmas); that data test the theorem. The theorem is empty at every enumerable size: it needs
mn > 1000AF·b^(1/3)·B ≤ (b − 1)·B·n, so it says nothing at n = 2, S = 1 below b ≈ 2·10⁶.

## Statements and verdicts

| # | statement (NOTES.md) | verdict |
|---|---|---|
| 1a | Y lies in one class modulo M = G/gcd(3, G), with 1 ≤ M < B (l. 57–62) | proved as stated |
| 1b | selector: gcd(bB, Σ_{p∣q} c_p·u_{y_p}) = G and Σ c_p ≤ b² (l. 67–77) | proved as stated |
| 1c | the weighted phase has reduced quadratic denominator exactly q and stays within b²/B of a fixed phase on X (l. 79–88) | proved as stated |
| 1d | (1): m ≤ 20F·r²/√q + 24r and m² ≤ 4096F²r²M (l. 65, 90–121) | proved as stated |
| 2a | progression, grid and T ∣ 6QaD, then T ≤ (9/16)t⁷ and bT³ ≤ B (l. 129–161) | proved as stated |
| 2b | local cube count ≤ 3p^(2j) for each prime, then the CRT product ≤ 3^ω(V − U)² classes mod bT² (l. 163–189) | proved as stated |
| 2c | (2): m ≤ 48F·t·B (l. 125–200) | proved as stated |
| 3a | many prefixes (m > 2H): mn ≤ 133H (l. 208–230) | proved as stated |
| 3b | two cutoffs (m ≤ 2H): the exceptions, the PC″ case ≤ 946H, the cluster case ≤ 576H (l. 232–281) | proved as stated (slip S1) |
| Th | mn ≤ 1000·A·F·b^(1/3)·B | proved as stated |

## The decisive steps, checked

**§1, the selector (attack point 2).** For each p ∣ q we have v_p(G) < v_p(bB). If p divided every u_y/G, then pG would
divide every u_y and also bB, which is impossible. So a witness y_p exists, and y₀ (u = 0) is never one. Modulo p,
c_p·u_{y_p}/G is a unit. Every other c_{p′} = b/p′^(v_{p′}(b)) contains p^(v_p(b)), so v_p(V) = v_p(G) exactly
(V = Σ c_p u_{y_p}). For p ∣ b with p ∤ q, v_p(G) = v_p(bB) and G ∣ V give v_p(gcd(bB, V)) = v_p(bB) = v_p(G).
So gcd(bB, V) = G at every b. There is no identity of M17's false kind: the cap v_p(bB) is built into the definition
of G and q, the factor 3 sits inside u_y, and a prime of b that does not divide q imposes no condition. With q = 1 the
sum is empty, gcd(bB, 0) = bB = G, and the phase is constant. Repeated columns and repeated choices are harmless (T1).
**The arc.** Each P_y − P_{y₀} lies within < 1/B of a constant modulo 1. The weights are positive integers, so the
weighted sum lies within < Σc_p/B ≤ ω·(b/2)/B ≤ b²/B. The direction is safe.
**The cited analytic steps.** M16 §1 steps 1–3 (trapezoid weight, Fejér, the Gauss-sum identity with an arbitrary
real β = hα₁, and |G| ≤ √(g′q′) for every a prime to q′) are stated there "at every base". They use only
‖f − θ₀‖ ≤ 1/(2J) and the reduced denominator. Here J = ⌊B/(2b²)⌋ makes b²/B ≤ 1/(2J). The arbitrary linear
coefficient is allowed, because step 3 evaluates ŵ at β + k/q′ for any real β. M17 §1 step 4,
Σ_{h≤j} √(g′_h·gcd(h, q)) ≤ γ\*_b·j, is proved there for any q whose primes divide b. Here q ∣ bB, and Γ ≥ γ\*_b.
So the combined phase has exactly the form those steps need. I recomputed the partial summation: it gives
m ≤ (π²/4)(W/J + ΓW/√q + π²√2·r³/(4R)), as printed.

**§2.** Q ∣ q because G ∣ gcd(3δ, bB). From m ≥ 64r, q ≤ (32F·bB/m)² < (4/9)t⁴. On x = x₀ + Qk the quadratic part is
constant modulo 1 (2ax₀k and aQk² are integers). The linear part steps by aσ/B, whose denominator D divides B. An open
arc of length 2/B ≤ 2/D holds at most 2 grid points, so each class holds at most 2⌈⌈(b − 1)B/Q⌉/D⌉ prefixes (≤ the
printed 3(1 + bB/(QD))). That gives D ≤ 6bB/m < t²/8. The offsets are y/B = (σ/B − δ/B)/2 with σ/B ∈ (1/(aD))ℤ and
δ/B = ab/(3Q), so T ∣ 6QaD. Then T < 18Q²D/b < (9/16)t⁷ and bT³ < (9/16)³t²⁴ ≤ B; this is where s ≥ 8 is used.
Since 1/B ≤ 1/(bT³), the cube (Tx + U)³ mod bT³ is fixed on all of X.
**Local count (attack point 3, the non-unit targets).** At p ∣ b, with E = v_p(bT³) and the column of valuation
w ≤ j = v_p(V − U) at one solution, there are two cases:
- 3w ≥ E: the target is 0 and there are p^(E−⌈E/3⌉) ≤ p^(2j) arguments.
- 3w < E: every solution has valuation w. There are at most 3 unit cube roots mod p^(E−3w): 1 at p = 2 and at
  p ≡ 2 (mod 3), at most 3 at p = 3 and at p ≡ 1 (mod 3). Lifting gives p^(2w) each, so ≤ 3p^(2j).

The affine map x mod p^(E−l) → Tx + U mod p^E is injective. The factor 3 per prime is paid: 3^ω ≤ 3^ω·Π p^(2j_p),
and Π p^(2j_p) ≤ (V − U)². With (V − U)/T = δ/B < 1 and T² ≤ B this gives m < 2·3^ω·B. Then 2·3^ω ≤ 48F·t at
every ω, with worst ratio³ 0.0161 over primorials up to ω = 39.

**§3.** Every cited lemma is base-free in its source and is used inside its hypotheses:
- Lemma X3 (M13 §2): no primality.
- Corollary PC / PC′ (M15 §1) in the form PC″ (M17 §5): a coset modulo any M with 2 ≤ M ≤ B, or Corollary PC itself
  at M = 1 (constants 2.29, 262, 123, below the printed 5, 262, 131); it needs dB ≥ 171b.
- Proposition A2 (M14 §1): from Lemma Y3; it needs P ≤ B/2.

The ranges cover every case:
- m < 12: mn < 12B.
- (b, s) = (2, 8), where B < 171b: mn ≤ B² = 65,536 < 1000·2^(1/3)·256.
- r < 16FS²t⁴ (only b = 2, 3): mn < 16000tB < 1000AtB, since A > 16.
- m > 2H with n ≥ 3: m(n − 2) ≤ 49152^(1/3)·F^(2/3)·tB ≤ 37H, plus 2m ≤ 96H.
- m ≤ 2H with a distance in [L, U₀]: 946H.
- m ≤ 2H with no distance in [L, U₀]: the clusters, 576H.

In the no-distance case, a set with L ≤ 1 cannot occur: then the least distance, below 8bB/m = U₀, lies in [L, U₀].
The hypothesis B ≥ S¹²b^(19/3) is used only for r ≥ S⁶t¹¹ and for M² ≥ 4bB/3. s ≥ 8 is used for J ≥ 2,
15b³ ≤ 6r, bT³ ≤ B and B ≥ 171b except at (2, 8). At S = 1 the threshold is implied by s ≥ 8. At S = 32 it is
B ≥ 2⁶⁰b^(19/3).

## Gaps and repairs

None. No step needs a repair.

## Slips (none changes a statement)

- **S1** (l. 236): "leaves only b = 2, s = 8 below 171b, when m ≤ 256". The conclusion is left implicit. It should
  read "when mn ≤ 256·256 < 1000·2^(1/3)·256 ≤ 1000H".
- **S2** (l. 237–240): the second exception first gets S⁴b² < 16 from F ≤ t. It then silently uses F = 1 to reach
  S⁴t⁷ < 16. Both are right, but the order is compressed.
- **S3** (l. 143): "at most two points, and we use the weaker bound three". With 2 the step gives D ≤ 4bB/m. The
  printed 3 is valid.
- **S4** (l. 226): m(n − 2)³ ≤ 12B²/M. The argument gives 8B²/M, so 12 is valid but loose.
- **S5** (l. 72–73): Σc_p ≤ b² is crude (the true bound is ≤ ω·b/2). It is used only through J.

## Constants recomputed (consts.py → consts.out, exact; π ∈ (333/106, 355/113), rational square-root bounds): 0 failures

- (π²/4)·6 = 14.80 ≤ 15; 2π² = 19.74 ≤ 20; π⁴√2/8 = 17.22 ≤ 18.
- Γ/(4F) ≤ 0.9521 over the first ω primes, ω = 1…39; the factor per further prime is (1 + 5^(−1/2)) ≤ 3/2.
- 15b³ ≤ 6r at s ≥ 8; J ≥ B/(3b²) ≥ 2; 20/(1 − 24/64) = 32; 3·32² ≤ 4096.
- §2: (32/48)² = 4/9 < 1/2, 6/48 = 1/8, 18·(1/4)·(1/8) = 9/16; (2·3^ω)³ ≤ (48F)³·primorial (max 0.0161).
- §3: 32⁴ = 1024²; 49152 ≤ 37³ (49152^(1/3) = 36.63); 8·4096 = 32³; 262·64 = 524·32; 160 + 524 + 262 = 946;
  4.58 ≤ 5; (256(1 + b))³ ≤ 528³b⁵ (b ≤ 10⁵, monotone beyond); 3^(7/3) = 12.98 < 13; 256³ ≤ 2·1000³.
- Headline: 32¹² = 2⁶⁰; three primes give 48000 and 1500.

Several constants sit close to their rounding (2π² = 19.74 against 20; Γ ≤ 3.808 against 4), so the mutants 19 and
3.8 would fail. The rounding is safe in every case.

## Tests (own code from the definitions, on the M4 at nice 19, one process at a time; outputs in A/)

- **T1, selector and one class** (exhaustive over all pairs where B ≤ 1500; 20,000 random sets of 2–6 columns per
  set, biased to large prime-power coincidences; every admissible witness choice, up to 2000 per set). Sets: b = 6,
  12, 30, 210, 2310, 2, 3, 9, 10, 4 at various s, and the M17 triangles (30, 1) {2, 11, 27} and (30, 2)
  {4, 548, 629}, (6, 2) {0, 32}. Result: 1,535,761 sets, 0 failures.
- **T2, local two-offset count at one prime** (p = 2, 3, 5, 7, 13; v_p(b) = 1, 2, 3; l = 0, 1, 2; exhaustive in U and
  V − U where p^(2E)·p^(E−l) ≤ 2·10⁶, sampled above). Result: 54,518 cases, 0 failures. The bound 3p^(2j) is attained
  (ratio 1.0000), so the mutant 2p^(2j) fails.
- **T3, CRT count** mod bT² (b = 2, 3, 4, 6, 10, 12, 30; T ≤ 12 with primes in b; full periods). Result: 888 cases,
  0 failures, the bound attained.
- **T4, real two-column window classes**, exhaustive over all pairs at (b, 1) for b = 2…13, (b, 2) for b = 2…7, and
  (6, 3): 25,852 pairs and 451,667 classes with |X| ≥ 2. It checks T ∣ 6QaD, ab < 3Q, at most 2 classes of k mod D per
  residue mod Q, the per-class count, and the fixed cubes mod bT³ where bT³ ≤ B. Result: 0 failures. The mutant
  "one class mod D" fails in 220 classes.
- **T5, Γ partial sums**: 460 values of q ∣ bB at 8 bases, h ≤ 3000. The smallest slack is 1.0, at h = 1.

Not testable: (1) itself, (2) and the theorem need s ≥ 8 with b large, and they are empty or out of reach at every
enumerable size. T4 tests §2's arithmetic below s = 8, where bT³ ≤ B rarely holds.

## Fibres.lean (read whole; Lean not compiled by me)

**Scan (brief rule 5).** The only hits are the five `#print axioms` lines (the substring "axiom"). There is no `sorry`,
`admit`, `native_decide`, `axiom` declaration, `opaque`, `#eval`, `run_cmd`, `IO`, `unsafe`, `extern`,
`implemented_by`, `elab`, `macro`, `syntax` or `initialize`. The import `Mathlib.Basic.Real.Basic` is the form used
by the repository's other Lean files; I could not check it against a Mathlib tree.

**What each lemma states:**
- **selector**: given b, q ≠ 0, every prime of q dividing b, and p ∤ a(p) for p ∣ q, it proves
  Σ_{p∣q} weight(b, p) ≤ b² and gcd(G·q, Σ weight(b, p)·G·a(p)) = G, with weight(b, p) = b/p^(v_p(b)).
  This is §1's identity with bB = Gq.
- **lift**: p prime, p ∤ x, p ∣ h, x³ ≡ (x + h)³ (mod p^k) ⇒ p^k ∣ 3h.
- **inverse**: over ℝ, m·u ≤ 20F·r² + 24r·u and r² ≤ 3M·u² ⇒ m² ≤ 4096F²r²M.
- **resolution**: over ℝ, 2q ≤ t⁴, a·t³ ≤ 3q, 8D ≤ t², T ≤ 6qaD and t²⁴ ≤ B ⇒ t³T³ ≤ B.
- **rotation**: over ℝ, 48tB ≤ m, 6q ≤ m and mD ≤ 3(qD + t³B) ⇒ 8D ≤ t². F is dropped; this is valid since F ≥ 1.

**What it does not state:** the existence of the witnesses; the phase estimate (1) (an input to `inverse`); the root
count ≤ 3, the zero and non-unit fibres, and the CRT product of §2; T ∣ 6QaD; all of §3; the theorem. These match the
notes' own account (l. 293–299).

## check.py (read whole, not run)

**What it tests:**
- The selector identity on the M17 triangles, on the K₄ matchings at b = 30 (k ≤ 3) and on (6, 2) {0, 32}.
- At s = 1 (b ≤ 13) and s = 2 (b ≤ 8): T ∣ 6qaD, at most 2 classes mod D per residue, the rotation inequality, and
  the fixed cubes where bT³ ≤ B.
- Local cube fibres: the zero fibre p^(⌊2E/3⌋), and pair fibres ≤ 3d² for d = p^r.
- Full periods of simultaneous cubes ≤ 3^ω·(gcd_b part of d)².
- The scale inequalities at b ≤ 3000, for S ∈ {1, 2, 4, 8, 16, 32} only, at the least admissible s.

**What it does not test:** (1), (2), Γ ≤ 4F, the §3 lemmas and their constants, real S, and the theorem.

## Coverage

- **Read whole:** NOTES.md, Fibres.lean, check.py, reproduce.sh; TOOLS/IVORY-RULES.md, BRIEF-CHECK.md,
  ASSIGNMENTS-2026-12-26b.md; W3/C4-M17.md.
- **Read in part:** ASSIGNMENTS-2026-12-26.md lines 9–33; W3/C4-Q.md §1; C4-M16.md §1; C4-M13.md §§1–2;
  C4-M14.md §1 (A1–A3); C4-M15.md §1 (PC0, PC, PC′).
- **Not read:** EXPERIMENTS.md C4.8–C4.20, M11, M12, the rest of M13–M16, the referee and audit reports of M15–M17,
  PUBLIC/OPEN.md. The detailed audit of every M13–M17 citation is reader C's task. I checked only that each cited
  statement is base-free as printed and that its hypotheses hold where it is used.

## My slips and rule notes

- Once I read the M4 busy count in the same call as a file copy. I then read it again in a call of its own before
  the start.
- No computation ran on ivory. Nothing was written under /tmp. Every M4 run was a foreground run of a few seconds
  (05:54–05:56 UTC), and none of mine runs now (checked 05:56 UTC).

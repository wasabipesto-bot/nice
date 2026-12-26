# PR 172 (uniform-columns, `contrib/lumen/uniform-columns/`, working copy 86094509): referee A

State (12:28 UTC): final. Verdicts written; the M4 run (marker DONE present, process ended, nothing of mine running there) was looked at once at 12:27 UTC: 0 failures in every test; outputs in `A/*.out`. The compile (`contrib-checks/compile-2026-12-26c/REPORT.md`): Uniform.lean compiled unmodified, exit 0, no warnings; the import flagged in S5 resolved.

## Verdict

**PROVED AS STATED.** I followed §§1–6 line by line. I found no gap, no use of a cited statement outside its
hypotheses and no counterexample; every explicit constant passes my exact recomputation (`A/consts.py`). The slips
below are expository and change no statement or constant.

**What the record may state (one sentence).** For every integer base b ≥ 210 and block length s ≥ 8, with
B = b^s, every (W\*) rectangle X × Y at e = 1 (X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, any fibres) has
|X|·|Y| ≤ 1000·b^(1/3)·B, at every number of distinct prime factors of b and with no further condition on B
(contributed; written; Lean holds five auxiliary lemmas only). With C4.21 at S = 1 (32000·F, F ≤ 3/2 below 210
since b < 210 has at most three prime factors) this gives |X|·|Y| ≤ 48000·b^(1/3)·B for every b ≥ 2, s ≥ 8.

**It must not state:** conjecture 4; anything about the actual lists; anything for s ≤ 7; that the theorem is
checked in Lean or tested on data; the remark "b ≥ 210 has pinned s ≥ 20" (not checked by me; not used); the
constant 1000 at s ≥ 8 for b < 210 (that needs pull request 168, under check).

## Object and emptiness (a), (b)

The statement (l. 13–22) is our (W\*) at e = 1 word for word: window ⌊(xB + y)³/(bB²)⌋ mod B constant on X for
each y, X ⊂ [B, bB), Y ⊂ [0, B), n ≥ 2, no fibre hypothesis. Since m ≤ (b − 1)B and n ≤ B, the claim bites only
when n > 1000·b^(1/3)/(b − 1) (n ≥ 29 at b = 210; n = 2 from b ≈ 1.1·10⁴); it is not empty, but B ≥ 210⁸ ≈ 3.8·10¹⁸
puts every instance out of computational reach. **Nothing of the theorem can be tested on data;** only its
ingredients (covering lemma, §3 counts, gcd identities, (6), constants) were tested, below.

## How F and the threshold disappear (the decisive question)

C4.21 is used only through §1 (bound (1d) of our pr166 check: m² ≤ 4096F²bBM, and m ≥ 64r ⇒ m ≤ 32F·bB/√q) and
the simultaneous cube count of §2 (2b there). Both hold for every b ≥ 2, s ≥ 8, with no threshold on B: the
threshold B ≥ S¹²b^(19/3) of C4.21 enters only its §3 assembly, which this text never uses. F enters here only
inside quantities bounded by powers of t = b^(1/3), through F² ≤ t (b ≥ 210): Z := m²/(bBM) ≤ 4096t,
μ := m/(tB) ≤ 64t√(M/B), Q < t⁵/2. Every term in which they appear carries a negative power of b at b ≥ 210,
B ≥ b⁸ (checked exactly), except the curvature term 3((ℓ/h)Z)^(1/3) of (5). That term is made F-free in §6:
§5 upgrades the window inequality to exact divisibility q | Δ(a, c) for every prefix triple within length t²h,
and the covering lemma (2) then has an ABSOLUTE leading constant 2 (the loss over 1 comes only from p = 2, 3:
4/√6 < 2) and an ADDITIVE loss 2^ω per interval; with ≤ 1 + m/t² intervals and 2^ω ≤ t²/2 this costs ≤ 3m/4,
so m ≤ 8bB/√q, Z ≤ 192, and the last gap gives mn/H ≤ 500 + 3·384^(1/3) < 524. The ω-dependence is thus
converted from a multiplicative factor into additive terms absorbed by b ≥ 210 and m ≥ 2b². The three ω-inequalities
used, F² ≤ t, 2^ω ≤ t²/2 (b ≥ 210) and 3^ω ≤ 33t (all b), hold at every ω (exact checks at ω = 1..15 at the least
admissible b, and the induction step: each further prime ≥ 13 > (9/4)³ and > 2^(3/2)). Tightest: 2^ω ≤ t²/2 at
b = 210, ω = 4 (16 ≤ 17.66).

## Statements and verdicts

| # | statement (NOTES.md lines) | verdict |
|---|---|---|
| 1 | (1) F² ≤ t, 2^ω ≤ t²/2, 3^ω ≤ 33t (l. 74–82) | proved as stated |
| 1' | M ∣ y − y₀, 1 ≤ M < B, G ≤ 3M; Z ≤ 4096t, μ ≤ 64t√(M/B) from C4.21 §1 (l. 65–90) | proved as stated |
| 2a | covering lemma (2): ≤ 2V/√Q + 2^ω(Q) (l. 94–121) | proved as stated |
| 2b | extra step: f constant mod 1 on X (2QD < B), Q ∣ Δ on X, Q < t⁴/2 (l. 143–155) | proved as stated |
| 2c | (3) m ≤ 75H via T ≤ (9/16)t⁷ and the cited cube count, 2·3^ω ≤ 66t (l. 123–170) | proved as stated |
| 3a | nonflat triples ≤ 2^(2/3)Nα^(1/3) + 8Nε (l. 181–187) | proved as stated |
| 3b | flat triples on a short interval ≤ 2R + 10Nε, ≤ 6 slopes, one line per slope (l. 188–215) | proved as stated (slip S1) |
| 3c | cells (consequence 1) and (4) with flat triples charged once (l. 219–234) | proved as stated |
| 4a | m < 2b² ⇒ mn/H < 1000 (l. 243–251) | proved as stated |
| 4b | (5) mn/H ≤ 500 + 3((ℓ/h)Z)^(1/3) for 0 < ℓ, Σ|coeff| ≤ 2b (l. 253–313) | proved as stated (slip S2) |
| 4c | no combination with 0 < ℓ ≤ h/t if mn > 1000H (l. 315–318) | proved as stated |
| 5a | Dirichlet step, then a/g, c/g ≤ b (l. 322–336) | proved as stated |
| 5b | (6) = M13 Identity 2 (every b, s; used inside its hypotheses), exactness, q ∣ Δ (l. 338–363) | proved as stated |
| 6 | m ≤ 8bB/√q, Z ≤ 192, final contradiction (l. 367–381) | proved as stated |
| Th | mn ≤ 1000·b^(1/3)·B, b ≥ 210, s ≥ 8 | proved as stated |

## The decisive steps, checked

- **(2), many primes.** For p^e ∥ Q and d the least pair valuation: if 2d ≥ e all points lie in one class mod
  p^⌈e/2⌉; else fix a pair (u, v) at valuation d; for a third point w the three distances have valuations d, d and
  v_rem (w − u, w − v differ by u − v, so one has valuation d); gcd(a, c) = gcd of the three distances has
  valuation d, so v_p(Δ) = d + v_rem ≥ e forces v_rem ≥ e − d > d: two classes mod p^(e−d). Ratio of densities
  2/p^(e/2−d) ≤ 2/√p; product of the factors above 1 ≤ 4/√6. CRT: ≤ 2^ω(Q) classes, Σ 1/modulus ≤ 2/√Q, each class
  ≤ V/K + 1 points. ω(Q) ≤ ω(b) since Q ∣ bB. Correct for every ω; no gcd identity across primes is needed (each
  prime is handled separately, unlike M17's false joint identity).
- **§2 extra step.** f = P_{y'} − P_y = (A/Q)x² + (Aσ/(QB))x + const exactly; values in (1/(QD))ℤ + const;
  2QD < t⁷/8 < B, so the open arc of length 2/B holds one grid point; weights (c, −(a+c), a)/g annihilate
  constants and linear terms and give AΔ/Q ∈ ℤ, gcd(A, Q) = 1. Then m ≤ 2bB/√Q + 2^ω and 2·2^ω ≤ t² < m.
- **(5).** Leading coefficient 3ℓM²/(bB²) exact; identity μ³ℓB/(bM) = (ℓ/h)Z checked; 12^(1/3) ≤ 3. Case M ≥ b³:
  150 + 256·b^(−1/6) + 2304·b^(4/3 − s/2) ≤ 150 + 105.1 + 10⁻⁸ < 500. Case M < b³: n ≤ 2 + 2(J − 1) + nonflat +
  (flat middles inside cells), the last counted by (4) for the second quadratic (d ≥ b², Nε₀ = 1/M ≤ 1);
  terms 4536·b^(−11/9) ≤ 6.6 < 22, 128, 6400·b^(−7/6) ≤ 12.5 < 32 at b = 210, s = 8.
- **§5.** k + j ≤ 2b, |ka − jc| < c/b ≤ h/t (c ≤ t²h); exclusion forces ka = jc, j > 0. Grid: U ≤ bB/M since
  M ∣ bB; U < B/(4b) (and equality) excludes a nonzero point; else M ≤ 4b², nM ≤ M + 4b + 8b² + 32b³/M ≤ 48b³,
  against n²M > (1000/64)²·B/t² ≥ 244·b^(22/3) > 2304·b⁶. Then bB ∣ 3Δ(y − y₀) ∀y ⇔ q ∣ Δ (gcd(bB, Δ·g') = Δ·G).
- **§6.** ≤ ⌈(b − 1)B/(t²h)⌉ ≤ 1 + m/t² pieces; Σ lengths ≤ (b − 1)B; 2^ω(1 + m/t²) ≤ m/4 + m/2.

## Slips (none changes a statement or constant)

- S1 (l. 197): "ε(z − y)/v + 2ε ≤ 1/v" needs z − y ≤ N − 4v (both outer spans ≥ 2v inside the interval), which
  holds; the text does not say it. With only z − y ≤ N the bound would be 1/v + 2ε.
- S2 (l. 283): J = ⌈2b/M⌉ ≤ 2b (the text's 3b is weaker, harmless); l. 305 the bound 128 is very loose (≤ 128·b^(−1/6)).
- S3 (l. 204): the derivative sample is within ε/v of the slope (span ≥ 2v); the text's 2ε/v is weaker, harmless.
- S4 (l. 355): n²M > 200B/t² is true (the exact constant is (1000/64)² ≈ 244); the text then weakens B/t² ≥ b⁷
  (true: B/t² ≥ b^(22/3)).
- S5 (withdrawn): I flagged `import Mathlib.Basic.Real.Basic` as possibly nonexistent; the compile report shows it
  resolved (exit 0, no warnings). My slip, not the contribution's.

## The junction

This pull request covers b ≥ 210, s ≥ 8 with constant 1000. With C4.21 (S = 1) every b ≥ 2, s ≥ 8 has 48000
(32000·F, F ≤ 3/2 for b ≤ 209). If 168 holds (b ≤ 209, every s ≥ 1, constant 1000), the two meet without a gap
at b = 209/210 for s ≥ 8 and give 1000 there; the region b ≥ 210, 1 ≤ s ≤ 7 is left to 174 (which uses this
statement; my verdict here is not conditional on 168 or 174: 172 uses neither).

## Lean file (read, not compiled by me) and check.py (read, not run)

Scan of rule 5: the only hits are five `#print axioms` lines (l. 100–102, 143–144); no `sorry`, `axiom`
declaration, `native_decide`, `unsafe`, `extern`, `implemented_by`, `IO`, `#eval`, macro or elaboration code.
- `approximate`: ∃ 0 < k ≤ b, j ≤ b with |b·ka − b·jc| < c (a ≤ c, c > 0): exactly the bin step of §5.
- `proportional`: under the exclusion hypothesis (as a hypothesis, not derived) ∃ k, j > 0, ≤ b, ka = jc.
- `twoClasses`: p prime, p ∤ u, u, v, w normalized distances (one is the sum of the other two), p^(d+e) ∣
  p^(3d)uvw ⇒ p^(e−d) ∣ p^d·v or p^d·w: the prime-power step of (2). It does not state the CRT count or (2).
- `gridImpossible`: real arithmetic of §5 (b ≥ 210, 1 ≤ M ≤ 4b², nM² ≤ (M + 8b²)(M + 4b), 200b⁷ < n²M ⇒ False).
- `pack`: m ≤ 2N/Q + w(1 + m/D), N ≤ 3MQ², 4w ≤ m, 2w ≤ D ⇒ m² ≤ 192NM: the §6 implication (with bB for (b−1)B).
None states (3), (4), (5), (6) or the theorem; the analytic steps and the chain are written only.
check.py: constant asserts (match mine), exhaustive covers of subsets of [0, 25) of size ≤ 5, the Dirichlet
collisions, rational quadratic packets, (6) on direct floors at small (b, s). Consistent with my own tests; I did not
run it and do not rely on it.

## Tests (mine, on the M4, `~/claude/contrib-check-pr172-a/`; scripts and outputs in `A/`)

Started 11:55 UTC as one detached process (nice 19, ulimit 3 GB), marker `DONE`, due 12:25 UTC; looked at once
at 12:27 UTC, outputs copied to `A/*.out`. **Results: 0 failures anywhere.**
- consts: 377 exact checks, 0 failed (worst margins at b = 210, s = 8: M ≥ b³ case 255.0 < 500; curvature 6.58 < 22;
  other terms 12.50 < 32; final 521.8 < 524; 2^ω ≤ t²/2 at ω = 4: 16 ≤ 17.67; m < 2b² case 0.029 < 1000).
- gcdq: 6498 column sets, 32490 Δ values, 6498 pairs, 0 failures; (6) on 413,248 direct-floor triples, 0 fails.
- quad: 2119 admissible quadratics, 0 violations; largest ratios to the bounds: nonflat 0.159, flat 0.109, (4) 0.118;
  at most 1 slope per short interval occurred (the generator is weak at producing several slopes).
- cover: no violation, no timeout; largest (size − 2^ω)/(2V/√Q) = 0.735 (Q = 6, V = 40, size 28), so the leading
  constant 2 has room but constant 1 would also have held on these small V (the check.py example x² − x mod 6 at
  V = 600 is the case that needs > 1; not rerun by me); 7 structured CRT sets: all triples admissible, all within (2).
- No mutants were run (my slip: the assignment asked for them); the exact margins above show which constants are
  tight (2^ω ≤ t²/2 at b = 210, ω = 4; the final 524).
- `consts.py`: every numerical inequality of §§1–6 in exact rational arithmetic (powers raised to clear the
  cube, sixth and ninth roots) at b = 210, 211, 2310, 30030, 510510 and s = 8, 9, plus (1) at ω = 1..15 at the least
  admissible b. The same inequalities were recomputed by hand above (all hold; exponents of b negative, so b = 210,
  s = 8 is the worst case).
- `gcdq.py`: at b = 210, 211, 2310, 30030, 510510 (and 6, 12, 36, 72), s = 1..3, random column sets: M ∣ y − y₀,
  G ≤ 3M, M < B; the equivalence bB ∣ 3Δ(y − y₀) ∀y ⇔ q ∣ Δ; U ≤ bB/M; Q ∣ q, D ∣ B, T ∣ B, T ∣ 6QAD, Ab ≤ 3Q;
  and (6) on direct window floors at (6,2), (10,2), (12,2), (30,1), (2,6), (3,4), (5,2), (7,2).
- `quad.py`: §3 on 3000 random rational quadratics with exact near-integer tests: nonflat bound, flat bound
  2R + 10Nε, ≤ 6 slopes, one line per slope, (4) on random unions, and the cell statement of consequence 1.
- `cover.py`: covering lemma (2), exhaustive maximum sets on [0, V], V ≤ 40, Q ≤ 64 and Q ∈ {72, …, 2310}
  (20 s cap per case), and structured two-class CRT sets at V = 400.
The verdict rests on the line-by-line reading and the exact recomputation in the text above, not on these runs.

## Rule breaches

None known. One computing process on the M4 (nice 19), the busy count read in a call of its own before the start;
nothing computed on ivory; nothing under /tmp.

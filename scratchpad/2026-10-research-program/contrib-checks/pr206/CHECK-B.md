# PR 206 (`contrib/lumen/paired-heads/`), referee B: from the foundations, with my own programs

Written 2026-12-27 (started 20:34 UTC, report written from 20:51 UTC, both by `date -u`). Brief `contrib-checks/BRIEF-CHECK.md`;
assignment `contrib-checks/ASSIGNMENTS-2026-12-27f.md` with lines 9–33 of `ASSIGNMENTS-2026-12-26.md`. Files:
`contrib-checks/pr206/B/` (`FIRST.md` written before the proofs were read; my programs `heads.py`, `transfer.py`, `fl.py`,
`ms.c`; outputs `*.txt` copied from the M4). Referee A's files not read. No Lean in the contribution. `check.mjs` read, not run.

## Verdict

**No error, no counterexample, and no failing step found. PROVED, WITH THE GAPS FILLED BELOW, with one reservation:
NOTES §2.1 re-runs the proof of C4.36 at R ≤ p^A (A = 3k−4 ≥ 11). I recomputed every changed exponent, but I did
not re-derive C4.36 §4–§6 from the start with the new constants.** C4.36 was checked by two referees only for
R ≤ p⁷ (n = 800, block m = i/100). The record must say that this extension was checked in outline only.

Per section:
- NOTES §1 (statement): matches my own statement in `FIRST.md` (below, (a)). Sound.
- NOTES §2, §2.1: the parameter arithmetic is re-derived and holds. That O§4–§6 hold with constants depending only
  on A is asserted, not written out (the reservation). §2.2, the deduction of (2), is re-derived: sound.
- NOTES §3 (the start with one low class): re-derived; sound.
- NOTES §4 (bases, exponents α_k, β_k, the grid, the band, the lengths): re-derived exactly; sound.
- NOTES §5 (the join with D_d): re-derived clause by clause; sound. Clause (iii)/(iv) for the s − d further common
  digits of each head is NOT covered (the contribution says so).
- TRANSFER §1–§4: every exponent and every inequality between explicit quantities re-derived. Sound at my level of
  reading; the implied constants are not explicit (b ≥ 16^(2/γ) at least, ineffective).

## (a) The statement and the shortened test [re-derived]

b = p·P₂·Q, 20 ∣ b ⇒ e = 0, L = 2s, s = b/10, B = U = b^s. Only when b = 10s is the band x/B ∈ [1/2, 3/4) inside the
domain [U/b, U), and only then does the length clause hold on it: n ∈ [B²/2, B²), len n² = 4s, len n³ = 6s, sum 10s = b.
The (X) exponents of `W3/C4-AP.md` §1.1 reduce at s even to a₀ = s/2, γ₂ = s/2, α₂ = max(0, ⌈s/4⌉, s) = s, γ_Q = ⌈3s/4⌉,
i.e. NOTES §4's M_x = p^(2s)P₂^s Q^(s/2), M_y = P₂^(s/2)Q^⌈3s/4⌉. With t = x/B, (xB)^k/b^(kL) = t^k, so the two
common heads with cap d are the d fractional digits of t², t³. "Both strings of length d" means the strings are stable
over the n-interval [t, t + b^(−s)]: this is the endpoint form of TRANSFER (1). D_d changes only the cap.
E(y), the window, the residues and the length clause are those of Lemma 1.1.
Main term: 2d independent uniform letters that are distinct and lie outside {0} ∪ E₀ have probability
(b−1−2s)_(2d)/b^(2d) = p_d, which is my random-model count. In the real-variable model the letters are not free. The
first letters lie in [b/4, 9b/16) and [b/8, 27b/64), so the start depends on how E₀ sits in those ranges (my mutant
below gives 0.44). On the curve the cube head is fixed by the square head up to O(1) choices. §3 handles the first point
by averaging over the classes, and TRANSFER handles the second.
**Distance to the full test.** A survivor at depth d still has to pass ≈ 2(s−d) further common letters: distinct,
nonzero, outside E₀ and outside the 2d already used. In the random model these pass with probability
exp(b∫_{0.6}^{0.8−θ/5} ln u du) = e^(−0.047b) at θ = 4/9 and e^(−0.050b) at θ = 2/5 (exact integral). At b = 2640, depth
12, this is e^(−100) or smaller, so the contributor's 17 of 17 failures are expected. Nothing here bears on these
further letters. Their count lies at depth s ≈ 3·log_b N, past the method's ceiling (4/3)·log_b N (C4-AP §2.4's
total-variation obstruction applies there).

## (b) NOTES §2: what of C4.36 is used, and what was verified

C4.36 as recorded: p ≥ p₀ (ineffective), R ≤ p⁷ prime to p (R ≥ p⁶ was found unused by both earlier referees:
`pr204/CHECK-A.md` item 5, `CHECK-B.md` (G2)). pr206 needs R ∈ [p^(3k−5), 10p^(3k−5)), k ≥ 5, i.e. R ≥ p^10, so
**the recorded theorem does not cover these bases; the argument uses the internals of C4.36's proof with new constants**:
O§3.1 (per-box projection error), O§3.2 (line/Parseval), O§3.3 (weights, cost 4^i·16^(2i)), O§3.4 (2) with ε_i,
O§4 (bins, ordinary and narrow classes, the continuation counts), O§5 (4) and O§5.1 (5), O§6 (6)–(8) and §6.2.
Both earlier referees verified these at n = 800, m = i/100, R ≤ p⁷, b ≤ p⁸. I recomputed the changed places.
- m₀ = ⌊i/(100(A+1))⌋: R^(m₀) ≤ p^(i/100); the number of boxes is b^(2m₀) ≤ p^(i/50) (since b ≤ p^(A+1)); the error sum is
  p^(m₀ − i/4 + i/50)(i log p)² ≤ p^(−i/20). With i ≥ d₀ ≥ 1000(A+1)(h+1) we get m₀ − l ≥ i/(200(A+1)) and
  (8p^(−i/20) + p^(l−m₀))^(1/2) ≤ p^(−i/(400(A+1))). Then 1024^i·p^(−i/(400(A+1))) ≤ ε_i = p^(−i/(1000(A+1))) once
  p ≥ 1024^(2000(A+1)/3). All hold.
- Patterns: with k₀ = A+1, t₀ = (A+1)k₀ + A + 2 and n = (A+1)t₀ + A + 10 we get
  p^n/(R·b^(t₀)) ≥ p^(n−A−(A+1)t₀) = p^10 and p^(t₀)/(R·b^(k₀)) ≥ p². So the "≤ 3/b^u" bounds hold (C4.36 had
  p^153). The number of classes is ≤ R + R^n + R^(n+1) = p^(O_A(1)).
- (3): this reads C4.36's potential bound (polynomial in p) by Markov at the threshold p^(−1/8), not 1/10. The
  potential parameter ≈ p^(1/4) gives exp(p^(1/8)) on the exceptional set. This is consistent with C4.36's
  e^(−p^(1/4)/10) at 1/10. The delayed factor exp(O_A(s log p/b)) = p^(O_A(1)) holds because s/b = 1/10.
- Not re-derived by me: the assertion that "the estimates just checked give O§5 (4) with constants depending only
  on A" with no other use of b ≤ p⁸. This is the reservation.
**(2), the fixed-letter lemma, is NEW (not a statement of C4.36).** I re-derived the deduction in §2.2. O§5.1 (5) is
stated for a deterministic value z and "a further fixed set of at most n letters". pr206 needs a set of size M = 4T
(= 4·10⁶ in its example, which can exceed n). The extension is the union bound O(2nM/p), with n and M fixed: valid.
The recurrence M_i − M_(i−1) = −(2a/(bλ_j))M_j + O(p^(−1/8)/b) has the continuous solution λ_i^a
(dM/di = −2aM/(b−2i)). The lag (h steps, O(b^(−2)) each) and the summed error O(p^(−1/8)) over ≤ b/10 steps are both
o(1). Through d₀: ≤ 2a/p per step over p^(2/5) steps, so o(1). Sound.

## (c) NOTES §3 [re-derived]

At distinct slots, the probability of a coincidence of two of the 2T digits at one point is O(b^(−1/2)). Hence
E C = λ_s^(2T) + o(1) and E C² = λ_s^(4T) + o(1) by (2) with M = 4T (the two points are disjoint w.p. 1 − o(1)), so
Var C = o(1). Also p_T = λ_s^(2T) + o(1) because z*/b = λ_s − 1/b, and p_T is bounded below for fixed T. So C/p_T = 1 + o(1)
on normalized mass 1 − o(1). Grid versus continuum at depth T: O(b^T/N), negligible. Each root has weight ≤ 9^s
(4^s suffices, `pr204/CHECK-B.md` (G3)), so at least p^(s−1)/(2·9^s) good roots.
**The union bound over ≈ b/5 letters is replaced by the second moment over the actual low classes**, with no union over
the residues. The same E₀ serves both sides because the head count depends on η only through Z = [1,b) ∖ E₀, and
TRANSFER is uniform in Z and in the offset ξ. Nothing is assumed independent.

## (d) TRANSFER §1–§2 [re-derived]

§1 is exactly what NOTES §4 applies: the grid t = (j+ξ)/N for class r₁, with ξ = (r₁M_x^(−1) mod (b−1))/(b−1) and
gcd(M_x, b−1) = 1; z* = b−1−2s ≥ 3b/4; T ≤ d ≤ b/10; N ≥ b^((1−c+6γ)d) follows from (1−c+6γ)θ < α_k.
The step parameters give β ≤ b^(−5γi) (r ≤ (1−c)i + 1, γi ≥ 1), Nw ≫ 1, Dw ≤ b^(−2γi), βKw ≤ 2b^(−7γi) (the phase
derivative varies by o(1) on J), and √Λ/N ≤ b^((c−1/2−5.5γ)i).
§2.1 is van der Corput (Kusmin–Landau and the second-derivative test). §2.2: for β ≤ K^(−1/3) the vertex values are
spaced ≫ β in u, giving O(1+βK) per v. For β > K^(−1/3), the Fejér majorant with H₀ = K^(1/3)/10 and the
second-derivative test in u (μ = hβ/K < K^(−2/3)) give K/H₀ + √(KH₀β) + √(K/(H₀β)) ≪ K^(2/3) per v; the total is
O(K^(5/3)). §2.3: the vertex derivative is β·t₀(2u+3vt₀) = −βu²/(3v); near t₀ it varies by O(βKw²) = o(δ); Λ^(−1/3) ≤ w
because 1 ≥ 4c + 9γ. Shells: K²·log/(w²Λ), K²·w·(K^(1/3)/(R_*w))², K^(5/3)·Λ^(−2/3)/w. At K = 2D their exponents
are 4c−1+7γ, (17c−6)/3 + 17γ/3 and (8c−2)/3 + 4γ, as stated; all are < −20γ when 100γ < 1−4c (the binding one needs
36γ < 1−4c). An unlisted term from the "+1" point per cut, K²/(Nw)², is smaller by K R_*/N² and harmless.
§2.4: Cauchy–Schwarz and Parseval give (4); the strip estimate with ∫_{‖x‖>ρ} F_D ≪ 1/(Dρ) = b^(−γi/2) is sound.
**The regime with fewer points than cells:** see (i). The estimate never counts cells of the full 2i-letter head. At
step i it needs only that z(t) = b^r(t², t³) mod 1 equidistributes at resolution b^(−m) on intervals J of length
w ≈ b^(−m−3γi), each of which holds Nw ≥ b^((1−2c+3γ)i) points against D² ≈ b^((2c+2γ)i) torus cells (c < 1/4).
The 2i letters enter one pair at a time through the induction. This is exactly why N < b^i is no obstacle up to
i < (4/3)log_b N.

## (e) TRANSFER §3–§4 [re-derived]

Where the gain over "O(1/b) per step summed over d ≈ θb/10 steps" comes from: the per-step error is
4^i·b^(−γi/2) absolute, i.e. ≤ 16^i·b^(−γi/2) relative (p_i ≥ 0.3025^i ≥ 4^(−i) since 2i ≤ b/5). It decays
exponentially in i, so Σ_(i>T) is ≤ 2(16·b^(−γ/2))^T → 0. A fixed T is essential here.
(5): the smoothing costs b^(−γi/2). The translation over H ≈ b^(−γi)/β steps changes the first r digits only within
4b^(−γi) of an integer. The Taylor error is D·b^(−2γi)/R_*. Freezing t costs DHβw = b^(−3γi). For the low modes,
Σ ≤ b^(2−2m/3) ≤ b^(−γi) needs (200/3 − 1)γi ≥ 8/3: true for i ≥ T. The high modes give O(a + (1+βK′)/(aβK′H)) = O(b^(−γi)).
§4: the sign identity (shared letters cannot carry both signs) and the refresh count (z*−2i+2)(z*−2i+1) are exact;
`check.mjs` checks both at b = 6, and I re-derived them. The endpoint step needs 4R_*b^(−s) ≤ ρ ⇔ 4b^(d−s) ≤ b^(−γd/2),
true since s ≥ 2d.
**4/9:** α_k = (2k−7)/(2(3k−4)) → 1/3, and the binding constraints are c < 1/4 (from the first and last shells), so
θ < (1/3)/(3/4) = 4/9. **This is where the proof stops, not where the truth stops** (programs below:
flat far past (4/3)log_b N).

## (f) NOTES §4 [re-derived exactly]

P₂ ≥ p^k, Q ≥ p^(2k−5) minimal ⇒ p^(3k−5) ≤ R < 10p^(3k−5) ≤ p^(3k−4) = p^A for p ≥ 10. The parts are pairwise coprime
and 20 ∣ b. log_b N = s(q/2 − π) + O(1), and log_b(b^(L/3)/((b−1)p^sM_y)) = s(1/6 − q/4 − π/2) + O(1). These give
α_k = (2k−7)/(2(3k−4)) and β_k = 1/(12(3k−4)) (checked: 2(3k−4) − 3(2k−5) − 6 = 1). Example θ = 2/5, k = 25: α = 43/142 =
0.30282 > 0.30224 = (1 − 49/200 + 6·10⁻⁴)·(2/5); 100γ = 0.01 < min(0.245, 0.02); T = 10⁶. All verified. TZ3 needs
π₁ = 1/(3k−4) < 1/6. Infinitely many bases (all large primes p). (1 + o(1)) is uniform in r₁ because TRANSFER is
uniform in ξ.

## (g) NOTES §5 [re-derived]

r₁ = r₂ = 0 ∈ R_b (b even: b(b−1)/2 ≡ 0). Prefixes: b^((α_k+o(1))s)·p_d with p_d ≥ 4^(−d) = b^(−o(s)). The 2d-letter
set has ≤ 2^b = 2^(10s) = b^(o(s)) values, so the largest part is still b^((α_k+o(1))s). Suffixes: by CRT one progression
of step (b−1)p^sM_y, of size b^((β_k+o(1))s), below B. E(y′) = E₀ (R^s ∣ M_y² and agreement mod p^s). Window: B ∣ M_x²M_y
and B² ∣ M_xM_y², so n³ ≡ y′³ < B² mod B³ and W = 0. Clauses (i)–(iv) of Lemma 1.1 hold with D_d in place of D.
**Not covered:** (iii) and (iv) for the common digits at depths d+1 … (≈ s) of each head of D(x), i.e. exactly the
untested part of (X).

## (h) The script (read, not run)

Which claims rest on it: none of the theorem. It gives the finite controls only: the sign/refresh identity at b = 6,
the vertex-resonance counts at K = 512, and two TZ3 rows at (3, 40, 11) and (3, 80, 11). These are TZ3 splits but not
NOTES §4 bases (P₂, Q are not powers of 2 and 5). The script's M_x agrees with the (X) formula there (α₂ = s, a₀ = s/2
at s = 132). **Consistency with my recomputation:**
- Base 1320: my count of points per class in the band is 107.1, against the script's 107.
- The script's single-class path 107, 55, 27, 15, 8 (ratios to p_d of 0.81, 0.62, 0.55, 0.46) lies inside my per-class
  range over all 1319 classes (my E₀ and classes, which may differ from the script's): d = 1: 0.805–1.054;
  d = 2: 0.60–1.27; d = 4: 0.29–1.61.
- My pooled ratio is 0.95, flat for d = 1…12.
- Base 2640: 17 at depth 12 against 4096·p_12 ≈ 15: consistent.

## (i) My programs (M4; outputs in `B/`)

What small computations can show: identities, the mechanism (grid count = continuum count, no class outliers, where
the sampling first visibly fails), and the shape of the mean square. What they cannot show: anything at T = 10⁶,
b ≥ 16^(2/γ), or large p. Every family base I can compute is far outside the theorem's range.
- **Exact per class, b = 300 = 3·4·25** (s = 30; all 299 classes; 1,130,844 points; log_b N = 1.69; d ≤ 10, up to
  5.9·log_b N; `b300_exact*.txt`). With my own (Y0) class: A_d/p_d = 1.152…1.162 for d = 1…10. The dense continuum
  control (`b300_dense_y0.txt`) gives 1.150…1.19, so the grid count equals the continuum count, and the factor 1.15
  is the start factor of this E₀. Pooled per-class χ²/df = 0.33…1.07: no residue class is far off at any depth.
  Random E₀: 0.985 → 0.946 (continuum 0.986 → 0.978; the gap is ≤ 1.8 sd).
  **Mutants (all fail as they must):**
  - E₀ packed into [b/4, 9b/16): ratio 0.44 at every d. This is why §3 must select the class.
  - Main term with zero allowed (z* + 1): drifts 1.142 → 1.065 against a flat measurement (about 6 sd at d = 10).
- **b = 11000 = 11·8·125** (s = 1100; 20 classes × 1334 points, exact; log_b N = 0.92, so fewer points than cells
  from depth 1 on; `b11000_y0.txt`): the pooled ratio is 0.967…1.000 for d = 1…8, and per-class spread is Poisson-sized.
- **TRANSFER on chosen grids** (`transfer_runs.txt`):
  - b = 200, N ≈ 2·10⁶: flat to i = 8 = 2.9·log_b N.
  - b = 60, generic N = 216007: flat.
  - **Mutant N = 60³ (terminating):** A_7 = 0 and A_6 is low by 12 % (≈ 3 sd). So it fails, but only at
    i ≥ 2r = 6, past the proof's 4r/3 = 4, where the hypothesis does not hold.
- **Mean square (2), per shell, on real grids** (`ms_runs*.txt`): the TZ3 grid of b = 300 and a grid with R_* = 10⁴,
  β = 0.032, w = 1/80. Q_K / (the three-term shell bound) ≤ 0.053 for K ≤ 64. The largest single terms sit at
  intervals near vertices t₀ = −u/(3v), and Q_K follows the square-root floor 12K²/(Nw).
  **Mutant β = 1 (N = R_*):** the dominant terms are exact vertex resonances (‖βu²/(3v)‖ = 0 at t₀ = 2/3, 1/2, 5/9,
  the cubic's inflection included), and the ratio grows ×2 per shell, from 0.022 (K = 1) through 1.70 (K = 64) to
  3.39 (K = 128). This happens once βKw is no longer small, which the proof excludes (β ≤ b^(−5γi)).
- **Fixed-letter law (2) at toy size** (`fl_runs.txt`, p = 11, R = 20 and p = 31, R = 8; Monte Carlo):
  - The per-bin normalized survival is 0.75–0.83 against λ = 0.80.
  - Bin 0 is lower, and the two level-0 letters D₀, which are fixed because y ≡ 2 mod p, explain this exactly: they are
    why (2) excludes D₀.
  - The total mass is 0.67 and 1.47 (heavy-tailed weights, ≈ 110 valid samples). Inconclusive, as expected far from
    the asymptotic regime.

## (j) The kill rules of issue 205 (as quoted in the assignment)

Met:
- positive normalized starting mass for one compatible E₀ (§3, mass 1 − o(1));
- uniform summable transfer errors after normalization (16^i·b^(−γi/2));
- explicit spacing (N ≥ b^((1−c+6γ)d));
- endpoint perturbation (TRANSFER §4);
- family sizes, residues and zero window (NOTES §4–§5);
- depth cut back at the first unsupported inequality (θ < 4/9; §5 says the method fails past 4s/9).

The only qualification is the reservation of §2.1.

## The sentence the record may state

"For every fixed 0 < θ < 4/9 and every sufficiently large prime p (ineffective threshold), with b = p·P₂·Q as in
`paired-heads/NOTES.md` §4 (P₂, Q the least powers of 2, 5 above p^k, p^(2k−5), k chosen from θ), at least
p^(s−1)/(2·9^s) classes η mod p^s satisfy (Y0) with a low set E₀ such that, in every residue class mod b−1, the proportion
of multiples x of M_x with x/B ∈ [1/2, 3/4) whose SHORTENED list D_d(x) (cap d = ⌊θs⌋ in each head, both heads of
length d) is repetition-free, nonzero and disjoint from E₀ equals (1+o(1))(b−1−2s)_(2d)/b^(2d). Consequently there are
single-mask rectangles, of sides b^((α_k+o(1))s) and b^((β_k+o(1))s), that pass Lemma 1.1 of C4-PROVE with D_d in place
of D." Level: written proof (contributed). Referee B rebuilt it from the foundations and found no error. It extends
C4.36 to R ≤ p^(3k−4), which is checked in outline only. Nothing is in Lean.

**It must not state:**
- (X), (Q), (b), or an all-pass rectangle for the pinned join;
- anything on conjecture 4;
- a prescribed E₀, small p (P = 3, item 8 as posed), an explicit base, or θ ≥ 4/9;
- that C4.36 as recorded covers these bases.

Item 8 gains a partial count: the first ⌊θs⌋ < 4s/9 digits of each head. The digits d+1 … s of each head stay open,
and so does (X) itself. Item 1(b) is unchanged.

## What I only read and did not re-derive

- C4.36 §4–§6 at the new constants (the reservation of (b));
- the implied constants of TRANSFER (I checked the exponents, not the absolute factors);
- issue 205 itself (I used the assignment's quotation).

## My slips

- The first run on the M4 stopped on my own assertion (s % 4); the traceback, which printed a path of that machine,
  went to a scratch file that the next run overwrote. Nothing of it is in my folder.
- `ms.c` was compiled in the same call as its first runs.
- Otherwise: the busy count was read in its own call before every start (values 0–1); every run was in the foreground,
  with its own timeout shorter than the call's and a memory bound inside the program; only Python under `timeout 20`
  ran on ivory, for edits; nothing was written under /tmp. Nothing of mine runs on the M4 or on ivory.

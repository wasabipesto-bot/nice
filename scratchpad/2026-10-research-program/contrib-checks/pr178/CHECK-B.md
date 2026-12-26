# PR 178 (twisted-slopes): check by referee B

**State (final, 14:14:31 UTC):** report final. No gap found. The search was cut after b = 24 and found no resonance. The lemma tests finished with 0 failures and all 3 mutants caught. Nothing of mine is running.

Contribution read at `origin/main` = `ab93406b` (`contrib/lumen/twisted-slopes/NOTES.md`, 358 lines; 176's notes at the
same commit). Scripts read, not run; Lean not compiled by me (referee A reads it).

## Verdict

**No gap and no counterexample found.** Statement (1): **PROVED AS STATED, conditional on seven elementary statements of
176 (list below), not on 176's theorem.** Digit consequence (§5): **PROVED AS STATED given (1)**. Every step of §§2–5
specific to 178 was re-derived by me; the seven cited statements were re-derived at the level of their
standard arguments (details §4).

**Consequence to weigh.** (1) with P = 0, B ≡ 1, c_j = 0 off S already gives (O1) for every S ⊂ [.01L, .99L] with
|S| ≥ τL (all such positions are ≥ 8k): through 178 §§2–4 alone (case |A| ≤ T³ with A = 0), without 176's §4. 178's
case 1 is the same four-corner step as 176 §2 "A four-corner count on the actual slopes" (with p = vq > 1, handled by
the gcd bound); so this report is also an independent reading of that step of 176.

## 1. The object and the quantifiers (assignment items (a), (b))

- Object. Average over one class r mod b − 1 of I_b = {n : len(n²) + len(n³) = b} (or A_b, a convex combination), of
  W(n)·e(P(n) + b⁻¹Σ_(8k≤j<L) c_j d_(L+j)(n³)²); L = ⌊(b+3)/5⌋ = ⌈b/5⌉ on admissible b (they differ only at b ≡ 1 mod 5).
  The positions j < 8k carry no phase; positions in [.01L, .99L] are all ≥ 8k (8k ≤ .008L), so Lemma Q's interior
  S is covered. c_j arbitrary integers; units needed on ≥ τL interior positions. Any admissible b, composite included.
- Order: τ fixed ⇒ λ, k, T; η = η(τ) and b₀ = b₀(τ); then everything else (class, c, P, B) is arbitrary. Nothing in the
  proof bounds P's coefficients or uses their arithmetic beyond the integer n (checked step by step below).
- W = B(n mod T, ⌊n²/(NT²)⌋, ⌊n³/(N²T²)⌋): an arbitrary function of the lowest k digits of n (hence of n² and n³) and
  of the positions ≥ L + 2k of n² and ≥ 2L + 2k of n³ jointly. Given W, n lies in a progression of difference b^k and
  about b^(k+δ)/2 terms (n ≈ b^(L−δ)): (1) is a statement about short progressions, so η ≲ λ/2 is forced if
  the phase is random-like inside the cells (a remark, not a defect: η is unnamed).
- Units of the bound: trivial 1; square-root cancellation over the class ≈ N^(−1/2); claimed N^(−η), η unnamed.
- Passages away from the actual average, each with its return: (i) class mod b − 1: exact convex combination;
  (ii) translates n + dr, d = (b − 1)T, r < R = T^(1/4): stay in the class and in n mod T, endpoint loss O(T^(102)/N);
  (iii) W(n + dr) → W(n): the two floors change O(N/T²) times, each change affects ≤ 1 + dR integers, ≤ T^(5/4+o(1))
  class members, total proportion T^(−3/4+o(1)) (re-derived); (iv) F((n + dr)³/N²) → F(x + rα), α = 3d(n/N)²: discarded
  terms 12d²R²/T⁸ = T^(−5.5+o(1)) grid units, exact off the boundary set of (2′) below; (v) Fejér smoothing of G_t at order
  QT^(1/20): error T^(−3/100) off the two boundary sets; (vi) branches j and subcells of t: whole subcells only, the clipped
  ones O(bN/(QT^(3/10))) samples, small ones N·T^(−0.05); (vii) Lebesgue measure in t: returned to integers by the
  spacing bound 2W₀n/N² ≥ 2W₀/(bN). No model slope is used: t = {hα(n)} is the actual one.

## 2. Section by section

**§2, reduction (re-derived, except the cited tools).**
- Boundary estimate at P = NT⁸ (2′): 176 states (2) only for P = N, NT; 178 says "the same proof gives" NT⁸. Re-derived:
  176's Weyl bound |S_j|⁴/N⁴ ≪ T^(o(1))(1/N + 1/q + q/N³) with q = P/gcd(P, 6j), j ≤ T, gives q ∈ [NT⁷/6, NT⁸], so
  1/q + q/N³ ≤ T^(−990) and |S_j|/N ≤ T^(−100); the Fejér-kernel step is unchanged; shifts |w| ≤ T² ≤ T^(102). Holds.
- Van der Corput in r with shifts h < H = T^(1/20); differenced phase e(P(n + d(r + h)) − P(n + dr))·G_t(x + rα),
  t = {hα}: re-derived (F has period 1).
- Linear coefficient in r of the difference of P: m(t)α + 6p₃d²hn + 3p₃d³h² + 2p₂d²h; quadratic coefficient 3p₃d³h.
  Re-derived by expansion. Only the linear conclusion of 176 (11) is used (‖qB‖ ≤ T^(o(1))/R); the quadratic
  coefficient may be anything, which is where uniformity in P comes from.
- (4): multiply by h; m(t) integer and hα = ⌊hα⌋ + t give ‖q m(t)t + γn + β‖ ≤ hT^(o(1))/R = T^(−1/5+o(1)),
  γ = 6qp₃d²h², β = q(3p₃d³h³ + 2p₂d²h²). Re-derived. The pigeonholes (one frequency pattern of weight T^(o(1)),
  one q ≤ T^(o(1)), one h ≥ T^(1/20−o(1))) are legitimate because the majorant's total mass is T^(o(1)).
- Carries and centres: the digit of z + t at i is z_i + t_i + δ_i − b·(carry out), and (x − b)² ≡ x² mod b, so the
  differenced digit factor is e(c(2z_i(t_i + δ_i) + (t_i + δ_i)²)/b): linear in z_i, centre 2c(t_i + δ_i). Re-derived.
  The majorant C/(1 + |l|)∏C/(1 + |u_i|) and the pattern count 2^(L−8k+1) are 176 §1 "A digit Fourier estimate" and
  §2 "Carries and Fourier centers" with L − 8k digits in place of L − k: re-derived (§4, items 5, 6).

**§3, discrete hits to continuous branches (re-derived).**
- Counts: T^(21/20+o(1)) branches × Q cells × T^(3/10) subcells = NT^(−6.65+o(1)); on a subcell m(t) is fixed and
  q m(t)t moves ≤ QT^(1/20)·T^(o(1))/(QT^(3/10)) = T^(−1/4+o(1)); intervals with < T^(6.6) integers hold ≤ NT^(−0.05).
- 176 (9) (re-derived: a hit density δ = T^(−o(1)) and tolerance Δ = T^(−1/5) on P ≥ T^(6.6) integers give
  v ≤ T^(o(1)) with ‖vγ‖ ≤ T^(o(1))Δ/P ≤ T^(−6.8+o(1)); the walking count q + Pσ + qΔ/σ + PΔ forces the last term).
- **Integrality step** (the reduction of the linear coefficient): vγ = a + A/N with a ∈ ℤ, so vγn ≡ An/N mod 1 for
  every integer n; |A| ≤ NT^(−6.8+o(1)) = QT^(1.2+o(1)). One v from one interval, applied to all hits with
  ‖v·x‖ ≤ v‖x‖. Correct; it uses that the samples are integers, as the text says.
- (5), (6): z_j(t) = √((j + t)/W₀), z′ = 1/(2W₀z), z″ = −1/(4W₀²z³) with z ∈ [1/b, 1): T^(−1.05+o(1)), T^(−2.10+o(1));
  variation of Az_j over a subcell QT^(1.2)·T^(−1.05)/(QT^(0.3)) = T^(−0.15); T^(−1/5) + T^(−1/4) + T^(−0.15) < T^(−0.13).
  Spacing: hits on branch j ≤ O(bN/W₀)|E_j| + O(1); summed over T^(1.05+o(1)) branches, some |E_j| ≥ T^(−o(1)). Re-derived.

**§4, two choices of blocks (re-derived).**
- Block expansion: with t = t₀ + b^(−i₀)X/D + b^(−i₁)Y/D and m = M₀ + b^(i₀)U(X) + b^(i₁)V(Y) (each digit of m
  depends on one digit of t once carries and w_i are fixed), the mixed difference of p·m·t is
  p b^(i₀−i₁)(U − U′)(Y − Y′)/D + p b^(i₁−i₀)(V − V′)(X − X′)/D; the second is an integer iff i₁ − i₀ ≥ ℓ. (7) holds.
- Curvature: the identity of §6 holds (derivation: b′ − a = x/(W₀(a + b′)), etc.); it gives (8) with no appeal to
  the intermediate range.
- Case |A| ≤ T³ (adjacent blocks, i₀ ≥ 4k): |AΔz| ≤ T^(3−2.10−8−0.02+o(1)); 1/D² = T^(−0.04) > 4T^(−0.13) + T^(−7), so
  D² | p(U − U′)(Y − Y′). Pr(U = U′) ≤ (2/b)^(τℓ/2) (2c·t + w mod b has ≤ 2 preimages, 2 exactly for even b);
  otherwise Y′ lies in one class of modulus ≥ D²/(p|U − U′|) > D/p, probability ≤ (1 + p)/D. The tiling: unavailable
  positions < 12k + 2ℓ < τL/2, so some first block has ≥ τℓ/2 units. All re-derived.
- Case T³ < |A| ≤ QT^(1.2): i₀ = ⌊.30k⌋, i₁ = ⌊log_b|A| − 2.35k⌋; i₁ − i₀ ≥ .35k − 2 ≥ ℓ; i₁ + ℓ ≤ L − 9.15k + o(k) + ℓ
  ≤ L − 8k; |(7)| ≤ pDb^(i₀−i₁) ≤ T^(−0.33+o(1)); |A|b^(−i₀−i₁) = T^(2.05) b^(O(1)), so |AΔz| ∈ [T^(−0.09−o(1)),
  T^(−0.05+o(1))] for X ≠ X′, Y ≠ Y′: neither within 4T^(−0.13) of 0 nor of ±1. Four hits ⇒ X = X′ or Y = Y′, ≤ 2/D.
  The two ranges meet at |A| = T³ with nothing between them. Both ends tested in exponent arithmetic (§3 below).
- Box inequality (E f)⁴ ≤ E f(X,Y)f(X′,Y)f(X,Y′)f(X′,Y′) for f ≥ 0, uniform in the frozen digits: standard.

**§5, free digit factors (re-derived).** What is expanded: the product of all prescribed factors on n³ (resp. n²),
with 1 at the unused positions, as a function on ℤ/b^(3L) (ℤ/b^(2L)): it factorises exactly over digits, and bounding
each digit of the frequency separately gives Σ_h|F̂(h)| ≤ ∏_j W(f_j), W(1) = O(log b), W(f) ≤ b. Each pair of
frequencies adds h n³/b^(3L) + h′n²/b^(2L) to P, a real cubic, so (1) applies termwise because it is uniform in P.
**ℓ¹ budget (EX.5):** u free factors cost ≤ b^u(C log b)^(5L) = b^u N^(o(1)) (the text uses b per factor; √b·log b
is the sharp size, √b attained by quadratic phases); u ≤ ηL/2 gives N^(−η/2+o(1)) ≤ N^(−η/3). The text says so
explicitly ("any ≤ ηL/2 positions", "no permission to fill all other positions"). The "fixed positive fraction" is η/2,
unknown and tiny. No conflict with EX.5: EX.5 concerns a positive proportion of flat factors with **all** other
positions arbitrary.

## 3. Against the record (item (c)) and the kill rules (item (d))

- EX.11: no cubic Weyl improvement is used. The only Weyl input is (2′): a saving T^(−100) = N^(−100λ), at most
  N^(−0.1), at modulus ≤ NT⁸, below EX.11's 1/3 barrier. The claim "does not assume an improvement" is correct.
- EX.5: avoided as above (u ≤ ηL/2). EX.10 (lowering the degree): the windows here are r < T^(1/4) with step d,
  length dR ≪ n, so EX.10's Lemma 5 regime (window longer than n) does not arise.
- EX.6: (1) gives more than C1 there in the range of S (interior, any size ≥ τL), with W and P, not with free factors at
  Θ(L) positions beyond ηL/2.
- Kill rules of #177: twist coefficients incl. near-rational — met (no step uses them); actual interval and sieve —
  met (one class of I_b, d ≡ 0 mod b − 1); units and carried digits incl. even bases — met (2 preimages); discrete
  spacing before continuous argument — met (whole subcells, spacing bound, §3); fixed positive fraction of free factors
  in a new range — met (ηL/2 anywhere, gaps of EX.6 included); no claim of O2 or H1 — met.

## 4. What 178 uses of 176 (at 7f275a52 per the text; identical statements at ab93406b)

1. §1 root measure: each class mod b − 1 of I_b is an interval progression of size N^(1−o(1)) — re-derived by my
   program's direct construction of I_b at b ≤ 29 and by the length formula.
2. §1 (2), extended to P = NT⁸ — re-derived (above).
3. §1 translation estimate and the interval van der Corput (3) — standard; re-derived.
4. §1 Fejér smoothing facts — re-derived (kernel ≤ min(M, C/(M‖x‖²)); error ≤ C/(Mu) at distance u from jumps).
5. §1 "A digit Fourier estimate" — re-derived: with m/b^i = M_i + φ, φ ∈ [0,1), digit M_i ≡ A_i + u_i, the factor is
   |b⁻¹Σ_(v∈J) e(−(u_i + φ)v/b)| ≤ C/(1 + |u_i|); the tail factor C/(1 + |l|) likewise (read, standard).
6. §2 "Carries and Fourier centers" — centre formula and the count 2^(L−8k+1) (one binary carry per digit, the tail
   carry and the overflow) re-derived, with L − 8k digits in place of L − k.
7. §3 (9) re-derived; (11) re-derived in outline (square, many v with ‖2vθ‖ ≤ T^(o(1))/P, then (9), then partial
   summation); only its linear conclusion is used.
176's theorem (1), its §2 four-corner count and its §4 (many active positions at the bottom) are **not** used.
So the verdict on (1) does not depend on the referees' verdict on 176's main argument, only on items 1–7, all elementary.

## 5. Data (own programs, M4, `B/tw.c`, `B/lemmas.py`; outputs `B/pure.out`, `B/full.out`, `B/lemmas.out`)

What can be tested at all. Every computable base has L < 1000, so k = 0 and T = 1: the theorem's W, its cells and its
exponents do not exist there, and with k = 0 the statement is false at small b (W = B(⌊n²/N⌋, ⌊n³/N²⌋) pins n to within
b^L/(2n) ≤ b/2 integers, exactly at the top of I_b; take B = conjugate phase). Only the B ≡ 1 case with twists, the
free-factor consequence and the finite lemmas can be tested; data can show a resonance or refute an identity, never
confirm (1).

Method (`tw.c`, from our definitions; I_b by the digit-length condition, A_b by the sieve, all classes): for S = the
interior positions 1..L − 1 (c = 1; random units; the unit vector maximising the pure average, exhaustively) and
S = all of [0, L) (c = 1), the maximum of |E_(A_b)| (and the maximum over classes) over twists P: every matched cube
frequency h/b^(2L) with |h| ≤ b^L (or a sample of 0.3 M), the frequencies h/b^(L+j+1) (h < b², each level), all or a
sample of (r₃, r₂, r₁)/q for q ∈ {2,…,10, 12, b − 1, b, b + 1, 2b, b²}, 20,000 random reals (exact dyadic, 2^(−128)),
then a coordinate ascent around the best (near-rational offsets down to 2^(−12) of the natural scale of each
coefficient). The same search on i.i.d. random phases on the same set (CONTROL) gives the noise level of a maximum
over that many twists. Free factors: the exact maximum over arbitrary bounded factors at u = 1, 2 positions of n², n³
outside S (the conditional L¹ norm), against the same CONTROL.

Results (`B/full.out`). The run was **cut**: bases 8 to 24 complete (8, 9, 10, 12, 13, 14, 17, 18, 20, 22, 24; |A_b|
from 2 to 98,707); b = 25 was in progress and 28, 29 were not reached. I stopped it (my recorded PID and its child)
to free the slot for the lemma tests. Per base and configuration: up to 0.3 M matched frequencies (all of them up to
b = 18), b² frequencies at each level, up to 0.2 M rational triples per modulus, 500 to 20,000 random reals, 378
ascent steps; free factors at every single position (≤ 22) and every pair (≤ 231) outside S.
- Twists. At b ≤ 14 every maximum is at the noise floor of the search (|A| ≤ 62; the CONTROL reaches 0.44 to 1).
  From b = 17 on, the largest twisted average lies within 0.8 to 1.3 times the CONTROL maximum on the same set:
  b = 17: 0.174 vs 0.183; 18: 0.123 vs 0.116; 20: 0.060 (adversarial units) vs 0.038; 22: 0.0136 vs 0.0107;
  24: 0.0148 vs 0.0101. Normalised by |A|^(−1/2): 3.8, 4.1, 6.2, 3.9, 4.7 (the CONTROL 4.0, 3.9, 3.9, 3.0, 3.2). The
  excess at b = 20 is already present untwisted (pure 0.032 to 0.059, at the model ∏F 0.040 to 0.052). It is the
  digit marginal at L = 4, not a twist resonance: the best twist adds 3 % to the adversarial value. No twist family
  (matched, rational, random, near-rational) stands out, and the twist values fall with L as the CONTROL does
  (0.17 → 0.012 from L = 4 to 5).
- Free factors. The best conditional L¹ with u = 1, 2 arbitrary factors equals the CONTROL's within 10 % at every
  b ≥ 17 (b = 24: 0.0166 vs 0.0168 and 0.0720 vs 0.0719). Its ratio to the pure average sits at or below b^(u/2),
  except where the pure average is itself tiny.
- **Nothing resonates.** What this can and cannot say: k = 0 at every base here, so neither W, nor T, nor η exists.
  The search finds no twist or few-factor family that beats the noise of a maximum. It cannot test (1), the size of
  η or any T-power step, and |A_b| ≤ 10⁵ limits the resolution to about 3·|A|^(−1/2).

Lemma tests (`B/lemmas.py`, output `B/lemmas.out`, finished; all three mutants were caught):
- Curvature identity (§6): 20,000 random cases at 80 digits, max relative error 1.1e−48. Block expansion, (7) mod 1:
  3,000 exact cases, 0 failures. Carry centre: 1,344,798 cases (b ≤ 40, all c, digits, carries), 0 failures.
  Preimages ≤ gcd(2, b) for units, b ≤ 60: no exception. Box inequality: 500 cases, 0 violations. Spacing
  ≥ 2W₀/(bN): 6,000 samples at three toy sizes, minimum ratio 1.0001.
- Linear recurrence (9): only 20 of 400 random cases met the density condition (weak test). Worst
  min_(v≤4/δ)‖vg‖·δP/Δ = 2.0, consistent with O(Δ/(δP)).
- Size windows of §4 with explicit constants (b = 1000; z″ range factor b³, h ≥ T^(1/20)/b, p ≤ b): case 1 holds at
  |A| = T³ for every k tested. Case 2 holds at both ends and in between for k ≥ 100, but **fails at k = 50 at the
  upper end** (|AΔz| can reach b^(0.48) > 1). This is a threshold effect, not a gap: the text claims only "sufficiently
  large" (k ≥ 50 already means L ≥ 50,000).
- Mutants, all caught: M1 ((7) without b^(i₀−i₁)) failed in 278 of 300 cases; M2 (curvature with W₀ instead of W₀²)
  in 300 of 300; M3 (centre without the carry δ) in 171,224 cases.

## 6. The record

May state: "Contributed, refereed once (B): for fixed τ > 0 there is η(τ) > 0 such that for all sufficiently large
admissible b (composite included), every class mod b − 1 of I_b (and A_b), all integers c_j (8k ≤ j < L) that are units
at ≥ τL positions of [.01L, .99L], every real polynomial twist of degree ≤ 3 and every bounded function of the lowest
k = ⌊λL⌋ digits of n and the top L − 2k positions of n² and n³, the twisted average is ≤ N^(−η); hence also with arbitrary
bounded factors at ≤ ηL/2 further positions, bound N^(−η/3). No η, no threshold." It must not state anything about H1,
full O2, Lemma Q with free factors at a positive fraction of positions beyond ηL/2, existence of a nice number, or a
numerical rate; and not that data support the bound (no computable base has k ≥ 1).

## 7. Own slips and rule notes

- §5 of the contribution holds its short proof next to its range statement; I read that proof before writing
  `B/FIRST.md` (said there). §§2–4 were read only after FIRST.md.
- The command that started the detached run contained a no-op `sleep 0` (a slip against "no sleep"; it waited for
  nothing).
- One draft of the state line carried a time not read in the same call; it was replaced at once by a time from
  `date -u` in the same call.
- Referee A's files were not opened. Nothing was computed on ivory; the M4 work was one process at a time at nice 19,
  with the busy count read in its own call before each start.

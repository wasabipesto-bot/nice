# PR 150 (`alphabet-entropy`, issue 149): referee B

Report written 2026-12-21, finished 05:26 UTC (from `date -u` at 05:26:41). Contribution read at
`~/projects/niceness-conjectures/contrib/lumen/alphabet-entropy/` (NOTES.md, Budget.lean, Labels.lean, check.py,
reproduce.sh; none run). Statement written down before the proof: `pr150/B/FIRST.md`.

## Verdicts

- **Claim 1 (code bound): PROVED AS STATED**, and for every b ≥ 1 (no asymptotics). The constant can be lowered
  to 0.2003 (slack in K, below).
- **Claim 2 (uniform-word model): PROVED AS STATED** (exp(−0.882·b + o(b)), more precisely −0.88218); the
  method gives −0.911 without the relaxation (L/b)^t, and −0.924 with both sharpenings.
- **Little-oh versions** (count exp(o(b)); probability exp(−1.095·b + o(b))): proved as stated.

## Statements that may be recorded

1. For every b ≥ 1, write ŝ(j) = (1/b)·Σ_{a∈S} e(−aj/b) and A(S) = Σ_j |ŝ(j)|. The family of all T ⊆ Z/b with
   |T Δ S| ≤ b/200 for some S with A(S) ≤ √b/100 has at most exp(0.213·b) members (in fact ≤ exp(0.2003·b)).
   Set sizes are unrestricted. If instead A(S) ≤ ε₁(b)√b and the distance is ≤ ε₂(b)·b with ε₁, ε₂ → 0, the
   family has exp(o(b)) members.
2. Take b independent uniform letters of Z/b, the first b − L "exterior" and the last L = ⌊(b+3)/5⌋ "middle".
   The probability that the exterior letters are distinct and some T in that family contains every middle
   letter and no exterior letter is at most exp(−0.882·b + o(b)). For any family of exp(o(b)) sets the bound
   is exp(−1.095·b + o(b)). This is a statement about the model. It says nothing about actual roots.

## My own argument (claim 1), and where the constants come from

Unitary coefficients û_j = √b·ŝ(j). The real vector u has the real and imaginary parts of the û_j, so m = 2b.
Fix one S per T. Each real coordinate gets two slots, p = ⌊2·max(u,0)⌋ and q = ⌊2·max(−u,0)⌋, with
v = (p − q)/2. Decode by scoring each a with Re[(1/√b)Σ_j v_j e(aj/b)] and thresholding at 1/2. Then flip one
bit per error against T, which takes one slot per label. In total there are 2m + b = 5b nonnegative integer slots.

- **Decoding is injective:** T is read back from the slots.
- **Errors:** by Parseval, Σ_a (1_S(a) − score_a)² ≤ Σ(u − v)². Each wrong bit against S costs ≥ 1/4, and
  passing from S to T adds ≤ |S Δ T| wrong bits.
- **Cost:** per coordinate, p + q + 4(u − v)² = ⌊2|u|⌋ + θ² ≤ 2|u| with θ ∈ [0,1). So the total cost is
  ≤ 2Σ|u| + |S Δ T| ≤ 2√2·√b·A(S) + b/200 ≤ (0.028284 + 0.005)·b = 0.033284·b < b/28.
- **Count:** Σ_T x^cost ≤ (1 − x)^(−5b) gives N ≤ x^(−⌊K⌋)(1 − x)^(−5b).
- **Constants:** at K/b = 1/28 and x = 1/141 the exponent is 0.212329. 1/141 is the optimum x = κ/(5 + κ).
  At the true K/b = 0.033284 the exponent is 0.200219.

The Lean statements `budget`, `approximate` and `encode` are exactly this abstract counting step. I read them
in full; the scan of both files finds only `#print axioms` (3 hits). I did not compile them (B does not
compile). The Fourier specialisation (Parseval, Σ|u_j| ≤ √(2b)·A(S)) is in writing only. I checked it above.
The side remark is also right: the envelope mass of `PUSH24/III/middle_fourier.py` evaluates at points that
include the lattice points, so it is ≥ A(S).

## My own argument (claim 2)

Let C be the complete event: exterior distinct and middle ⊆ unused set U. Then
P(C) = b!·L^L/(L!·b^b) = exp(−0.8b + ½ln 5 + o(1)). Conditional on C, the unused set U is a uniform L-set
(P(U = u, C) does not depend on u), and the middle letters are iid uniform on U.

For a fixed T with |T| = t ≤ L, the event in claim 2 is C ∩ {T ⊆ U, M ⊆ T}. Its conditional probability is
C(L,t)/C(b,t)·(t/L)^L ≤ (L/b)^t·(t/L)^L ≤ exp(L(−1 − ln ln(b/L))). Its limit per b is −(1 + ln ln 5)/5 = −0.295177.

The union bound over at most exp(0.213b) sets gives −0.8 − 0.295177 + 0.213 = **−0.882177**. The written
"0.295" is rounded in the safe direction.

Two sharpenings, neither needed for the claim:
- Without the relaxation (L/b)^t, the exact per-T maximum is −0.324426 at t/b = 0.0934. That gives
  −1.124 + 0.213 = −0.911, and −0.924 with the constant 0.2002.
- Finite b (exact log-gamma): the claimed exponent is −0.8742 at b = 100 and −0.8821 from b = 10⁴.

**Margin.** The gap to −0.85 is thin in the threshold. The conclusion "< −0.85" survives only for
A(S) ≤ 0.0132·√b with the written relaxation (0.0154·√b with the exact per-T term), at radius b/200. So √b/100
sits inside, with about a third to spare. This is not an error, but it matters for what the result covers.

## Computations (eventeo, `~/research/pr150-b/`, copies and outputs in `pr150/B/`)

**`exhaust.py`: all 2^b subsets for every even b from 6 to 22 (Gray code).**
- The minimum of A over nonempty S is exactly 1 at every b (Fourier inversion). So for b < 10⁴ the literal
  family is {∅} plus its b/200-ball, and the claim is trivial at every b that can be enumerated.
- With scaled thresholds c√b (c = 0.2 … 0.8) and radii r = 0, 1, 2, the counts never exceed the code bound.
  The bound itself is vacuous there (it exceeds 2^b), because the factor (1 − x)^(−5b) only becomes
  informative when K/b ≲ 0.15, that is c ≲ 0.05 with b ≥ 400.
- The encoding was checked directly on every member (all subsets at c = 0.8 for b ≤ 14; c = 0.3 above that):
  cost ≤ 2Σ|u| and flips ≤ 4·(squared error). No violation.

**`structured.py`: b = 2^14 and 2^16** (the FFT was checked against direct summation).
- Intervals already have A > √b/100 from length 3 at 2^14 (A = 1.436 against 1.28). Their A grows like
  (4/π²)·ln b, about 4–5 at full length; unions of k intervals grow roughly with k.
- Random m-sets have A ≈ 0.886·√m (the Rayleigh prediction matches to 3 digits). So generic qualifying sets
  have size ≲ 1.27·10⁻⁴·b.
- By Cauchy–Schwarz (A ≤ √|S|), every set of size ≤ b/10⁴ qualifies. So |family| ≥ C(b, ⌊b/10⁴⌋ + ⌊b/200⌋),
  with exponent → H(0.0051) = 0.0320 (0.0313 and 0.0319 at 2^14 and 2^16).
- **The true exponent is therefore in [0.032, 0.2003].** The evidence (sparse sets dominate, and structured
  families are e^(o(b))) puts it near 0.032. **The bound 0.213 is plausible and loose by a factor of about 6
  in the exponent; it is never violated.**

**`model.py`:**
- Brute force over all b^b words at b = 5, 6, 7. P(C) and every fixed-T formula are exact, and the union
  bound is exact for disjoint-witness families of one size.
- The exponents above.
- Exact P(E) for the scaled families at b = 10, 12, 14. The union bound overshoots by a factor of only
  1.0–2.0 there.

## What this changes for conjecture 3 (for the record)

In the uniform-word model, no rule that picks a leftover alphabet of Fourier ℓ¹ mass ≤ √b/100 (or within
b/200 of one) can capture more than exp(−0.882b) of the probability, even when it chooses after seeing the
word. That is short of the exp(−0.85b) conjecture 3 asks. So the restricted-digit/Weyl route of
`PUSH24/III/NOTES.md` §3.2, which needs mass ≲ b^(1/4) = o(√b) per digit, cannot by itself reach conjecture 3,
even with adaptive choice of the alphabet. This sharpens the C(b, L) objection of §3.2 (exponent 0.5004 for one
fixed set) into a bound over all cheap sets at once. It proves no upper bound on actual roots, does not disprove
conjecture 3, does not exclude methods without a witness set or with mass of order √b (beyond about 0.013·√b
the argument says nothing), and does not change C3.1.

## Not checked

- Lean not compiled (referee A's task); the scan only.
- The exhaustive range stops at b = 22, and nothing at b ≥ 10⁴ was enumerated (impossible). Structured sets
  were checked at 2^14 and 2^16 only; 2^18 was not run.
- The o(b) terms were not given explicit constants; exact finite-b values were computed for b = 100 … 10⁷.

## Rule breaches of my own

One. An ssh call that waited on the b = 20, 22 run on eventeo (`timeout 590 ssh …`) was given the default
tool limit of 120 s. The harness moved the wait to the background, and its output file was written under
`/tmp/claude-1000/…/tasks/` on ivory. The computation itself ran on eventeo (PID 4629, finished normally). No
computation ran on ivory. Nothing of mine is running on ivory or on eventeo (checked 05:26:39 UTC).

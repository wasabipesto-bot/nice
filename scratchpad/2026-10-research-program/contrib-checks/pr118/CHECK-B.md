# PR 118 (`cubic-cutoff`), referee B

Written 2026-12-20 (UTC clock read 05:30 just before writing). Working files: `contrib-checks/pr118/B/`. Computation
on the M4 in `~/claude/contrib-check-pr118-b/`, one niced process at a time. I did not run, read for reuse, or copy
`check.py` or `reproduce.sh`. Lean: read `Lift.lean` against §3 only; I did not compile it (referee A's job).

## Verdict

**PROVED AS STATED.** I re-derived §§2–6 from the foundations and found no gap and no slip that changes a
constant. This includes the three new ingredients:
- the short-block denominator and its lift (§3);
- the square row from the same denominator (§4);
- the weighted two-digit bound (§5).

The one tight inequality is (11), G^21.05 ≤ b. It holds at k = 125 and fails at k = 124, so 125 is exact for this
argument. The margin at 125 is 0.30 in ln b (86.64 against 86.34). No bound was exceeded in any numerical attack.

## Recordable statement

The statement covers every b = 2^k with k ≥ 125 and 4 ∤ k. Fix any residue class n₁ mod b − 1 of the
length interval (sieve classes and the others alike), and take n uniform on it. Then:
- |P(S = b/2) − P(S_mod = b/2)| < 2b⁻². Here S counts the digits below b/2 in the ordinary base-b words of n² and
  n³, leading digits included. S_mod keeps D = 2⁵⁴ (= 16·2⁵⁰) positions at each end of each word jointly and adds
  an independent Bin(b − 4D, 1/2).
- Hence √b·P(S = b/2) > 0.79 in every class, and so on the original sieve.

The margins at k = 125, from my own exact (Fraction) code in `B/exact.py`:
- (11): exact at 125 with ln 2 < .694, and also with a rigorous ln 2 interval; false at 118–124.
- §5: 2 + π/b + (1 + π/b)J ≤ G: 59.72 ≤ 60.45.
- The final constant is ≥ 0.79680.
- (3): exponent sums .18839 ≤ .19 and .09472 ≤ .095. These improve with k, since log₂T₀ = k·2⁵⁰.
- Everything else holds by powers of T or b.

Extension to k > 125:
- (11) by the derivative test: 21.05/k < ln 2.
- §5 because 2/π < .64.
- The interior bound because b/ln b increases.
- The final constant because D is fixed.

## What I re-derived

**§2 (4).** The chain |Σ|⁴ ≤ 2L² + 8LΣ|S_h|² and |S_h|² ≤ L + 2Σ_k F_L(hkξ) holds. The third difference of
γ₃m³ is 6hkγ₃·m + const, so the slope is hkξ on any translate. The term γ₂ only adds a constant. The constants 10
and 16 are right. (3) is right: a + 1 ≤ 45(j+1) ≤ 64·2^j gives τ(n) ≤ 2^(6·2⁴⁵)n^(1/45).

**§3, initial block.** Dirichlet with parameter ⌊L³/R⌋ gives r ≤ L³/R and |ξ − a/r| ≤ R/(rL³). Within a run of
⌈r/2⌉ integers the separation is ≥ 1/r − R/(2L³) ≥ 1/(2r), and the j-th nearest point is ≥ (j−1)/(4r) from 0. This
gives the bound T^.19(2L²/r + 1)(L + 2rΛ), valid also when r > L². If r > R, the bound becomes
10/R + 16T^.19(6Λ+3)/R ≤ 256ΛT^.19/R, a contradiction.

**§3, lifting. Why the same rational survives, and what growth costs.** For the fixed reduced a/r, write ν = rξ − a.
The parent hypothesis L³|ν| ≤ 27R (from the child, since the parent is at most 3× the child) is used for one thing
only: L²|ν| < 1/2. With that:
- for q ∤ k, ‖hkξ‖ ≥ s/q − 1/(2r) ≥ s/(2q), which gives (6);
- for k = qj, hkξ ≡ hjν/g exactly, with |hjν/g| < 1/2.

The conclusion L³|ν| ≤ 32τ(r)Λ²T⁴ ≤ R does not depend on the prior bound. So the factor 27 is not compounded: the
bound is re-derived from scratch at each level. Growth costs only:
- τ(r), through Σ_h (h,r)/h = Σ_{d|r} (φ(d)/d) Σ_i 1/i;
- one Λ for each harmonic sum.

The proof states τ(r)Λ²/|ν|; it is true with an extra factor 1/2.

The whole interval is large because |Z| ≥ 1/T, and a large child always exists by the triangle inequality. The
nearest numerator is coprime to r and fixed, since |ν| < 1/2. The error function in `Lift.lean` matches this: with
value 1 it cannot satisfy L³·err ≤ 27R, because H³ > 27R. The Lean `step` quantifies over every r, which is what the
written lifting proves.

**§4, square row.**
- (6) applies on the whole interval because M²|ν| ≤ R/M < 1/2. It gives d_h² ≤ 1/M + 8Λ/M + 2/q ≤ 16Λg/r.
- Good-shift weight is ≥ M/(4T²); pigeonhole over the τ(r) values of g = (h,r); the count is ≥ ηH', with
  qh = rj exactly.
- (8), with every step re-proved:
  - the shift identity f(x+2q) = e(2qB)(1+w_x)f(x);
  - the 4q boundary term;
  - Abel summation over the maximal prefix, giving 48M|ρ|Y;
  - 4‖t‖ ≤ |e(t) − 1|.
- The identity 4rjc³α₂ = c(2qB) − (ch + 2n₁)(2qA) checks by expansion.
- ε = 32b(rT² + V)/(gM) follows from 8qT²/M + 12V/(gM) and 9bV/(gM).
- Hypotheses of C10.3 (2), as checked in pr114: H' ≥ 16/η and ε ≤ η/32 (both with T^.01 to spare).
- The output bounds are u ≤ 512b³√Λ·T^4.1925 and b^{w₂}‖uα₂‖ ≤ 512b³·gMε/η ≤ T^6.30. The exponents 6.1925 and
  6.29 are right.
- Reducing the fraction only enlarges the permitted radius.

**§5.**
- The pairing: s and b−1−s have opposite parity (b is even), so the two sines sum to exactly P_{a'}.
- 1 ≤ P_a ≤ 1 + π(s+1)/(2b) by sin x + cos x ≤ 1 + x and symmetry about π/4.
- The J majorant checks term by term.
- The chain is first-order (factor i uses digits i+1 and i+2 only, with the remainder paid by π/(2b)). So
  Σ_{a₁…a_w} Π g ≤ G^w by transfer from P ≥ 1 and P₀ = 1, and an ℓ-string with a free follower costs ≤ 2G^ℓ.

**(9).**
- p = 2i+1; enlarged cell ≤ 2b^(−p) ≤ b^(−2i), holding at most two centres.
- Each arc is shorter than b^(s−w), so it meets at most two cells.
- This gives 16G^(p+s) per group; summing over groups with G ≥ 2 gives 32G^(5+log_b Q+log_b W).

**(10) slopes.**

| Range | Exponent |
|---|---|
| Both rows covered | 10 + 18.9λ |
| T^4.2 ≤ M < T^6.3 (w₂ ≤ 4 + 12.6λ) | 9 + 21λ |
| M < T^4.2 (w₂ + w₃ ≤ 8 + 21λ) | 8 + 21λ |

**§6.**
- Small sums: 2¹¹G¹⁰(2T)^(21 log_b G)/T ≤ 2¹²bT^(−1/421), summed with 1 − 2^(−1/421) > 1/1024.
- At T₀:
  - M ≥ b^((b−11)/5)/4 ≥ b^(6.3U);
  - prefixes ≤ 8.4U + 3 and suffixes ≤ 6.3U + 2, both < D;
  - edge mass ≤ 2¹⁰G^(10+18.9U) ≤ 2¹⁰b^U.
- Dyadic centres: u | b^(5U), and the interior phase is ≤ b^(−9U−1).
- Non-dyadic centres: distance ≥ 1/(2b) in every 5U + 1 indices, ≥ b/(20U) blocks, .96^(b/(20U)) ≤ e^(−b/(490U)).
  Also b ≥ 2000U² ln b at 125, with 2^7.6 to spare.
- Binomial: |2D − E| ≤ 2D ≤ (b−4D)/4. With C10 Lemmas 8.1–8.2 (as stated there) this gives
  √(2/(π(b+1)))(1 − 16D²/(b−4D)).

**Use of C10 and C10.3.** Taken unchanged:
- C10 §0 and Lemmas 1.1–1.2 (with (1) exactly as in C10.3 §1);
- the §2 expansion;
- Lemmas 3.2–3.3;
- Lemmas 8.1–8.2;
- C10.3 §2 (2), whose hypotheses are met as shown above;
- C10.3 §4 (6), the envelope.

Replaced: C10.3 §3 (by §§3–4 here), C10.3 (7) (by the weighted sum), and the arc widths (now Q, W).

## Numerical attacks (own C/Python on the M4; outputs in `B/`)

**Item (4): the weighted two-digit bound against the exact factor (`envelope.c`, `envelope.out`).**
- The exact factor's sup over θ equals F(t) = (2/b)|sin(πbt/2)/sin πt|. I verified this against a direct
  4096-point θ scan.
- F ≤ g(a,a') for every (a, a') at b = 4…2048, with 9 offsets per cell including the cell ends ±10⁻¹² and a random
  one. The maximum ratio is exactly 1, attained only at s = 0.
- max_{a'} Σ_a P_a g(a,a')/P_{a'} against G for k = 2…20 (all a' up to k = 12, then 4096 a' including the ends):
  - the ratio is ≤ 0.895 (k = 20);
  - the worst a' is 0;
  - the growth per unit of ln b is 0.6366 = 2/π, below .64.
- Σ_a P_a·sup g/2 ≤ 0.823·G.
- Exact full-word masses Σ_h Π_i F (b = 4…128, up to b^w ≈ 2·10⁶ frequencies) grow per digit at 2.5 to 4.8,
  against G = 5.9 to 8.1. Mass/G^w ≤ 0.57.
- Edge strings with a free tail: ≤ 0.43·2G^ℓ.

**Item (2): cubic sums over growing blocks (`cubic.c`).**
- (i) The per-h bound (6), the multiples bound, and the total double sum against ξ = a/r + ν/r:
  - setup: 252 adversarial cases with L ≤ 2000, r up to 997 (highly composite 360, 720, 840; powers of 2; random),
    and |ν| up to 0.49/L² (the hypothesis edge);
  - results (max ratios): 0.30 for (6); 0.49 for the multiples against τΛ²/(2|ν|), which is half the proof's
    allowance; 0.40 for the total.
  - My first run showed a ratio of 7.8. That was a units bug in my own script: I had used ξ − a/r where the proof
    has ν = rξ − a. I fixed it and re-ran; both outputs are kept.
- (ii) (4) on 300 actual blocks (exact rational phases, random γ₂ and γ₁) with the exact double sum: max ratio
  δ⁴/RHS = 1.6·10⁻³.
- (iii) 12 bisection chains on M = 2²² (planted r = 1, 5, 7, 12, 30, 60, 97; M³|ν| from 0 to 10⁶):
  - the Dirichlet denominator at the bottom (L ≈ 512) equals the planted r every time;
  - going up, the lifting inequality δ⁴ ≤ 10/L + 16L⁻³[Σ_h 2(L+q_h)Λ + τ(r)Λ²/(2|ν|)] holds at every level where
    its hypothesis L²|ν| < 1/2 holds;
  - max ratio 4·10⁻⁴, at δ₀ = 0.96.
  - At testable sizes the constants are far from sharp, so this confirms the mechanism, not the margins.

**§4 (8): 3,000 quadratic sums.** These had A near p/(2q₀), N ≪ M in a quarter of the cases, and all q ≤ min(M, 300).
The max of ‖2qB‖/(q/(dM) + 12M‖2qA‖) is 0.71.

**Item (7): the true proportion** (`prop.c` exhaustive, `propsample.py` sampled). The theorem claims nothing at
these k.

| b | Method | √b·P per class | Sieve classes |
|---|---|---|---|
| 8 | 7 values of n | too few values to read | – |
| 32 | exhaustive, 2.3·10⁹ values of n | 0.7443–0.7454 | 0.7446 overall |
| 64 | sampled | mean 0.770, min 0.739 (se 0.012) | – |
| 128 | sampled | mean 0.792, min 0.731 (se 0.02) | – |
| 512, 1024, 2048 | sampled | means 0.80, 0.80, 0.77 | – |

The means approach √(2/π) ≈ 0.798. The per-class minima at large b are within sampling noise.

## Not checked

- The Lean compile and axioms (`Lift.lean`, referee A).
- C10 Lemmas 1.1–1.2, §2, 3.2–3.3 and 8.1–8.2, and C10.3 §2 (2) and §4 (6): cited, and checked in earlier
  reports. Of these I only matched hypotheses and tested (6) numerically.
- The counting in (9) was re-derived but not tested by enumeration.

## Rule breaches

My FIRST.md was written after one continuous reading of PROOF.md, because statement and proof are in one file. It
says so. No other breach:
- nothing was written under `/tmp` or `/dev/shm`;
- all computation ran on the M4;
- the detached runs were recorded by PID and have finished;
- nothing of mine is left running on ivory or the M4.

# Brief for the referee of `W3/C4-M16.md` (conjecture 4, e = 1, prime bases: Theorem S2′, the two-column bound without the logarithm; Proposition I′, Corollary I′, Theorems L′ and MR′; Theorem M′: the size bound with constant 1000 for every block length above an explicit threshold, and at every pinned prime base with e = 1 from 193 on)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M16-REFEREE.md`; your files: `W3/c4m16-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M15-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most
two processes of yours, the busy count read first in a call of its own and no start at five or more; the
PIDs of the programs themselves recorded at the start; no computation on ivory; nothing under `/tmp` or `/dev/shm`
on ivory; no waiting call: runs detached with a marker and a due time; one look when due; keep the runs to
minutes; nothing copied to the M4 from outside the program directory; every tool call under ten minutes with an
explicit timeout).

For your information: your report on leg 15 is recorded and public (entry C4.18), with the audit. This leg
follows your §5 opinion (ii): it removes the logarithm of Theorem S2. The brief of the leg is `W3/BRIEF-C4M16.md`
(you may read it; its sketch is mine). **If Theorem M′ stands, the size bound holds with an absolute constant
at an infinite family of pinned bases at e = 1: the heaviest claim of the line. Read every step as if it
were wrong.** An independent audit runs beside you; do not look for its report before yours is written.

## What is claimed (the report is the authority; read it whole)

- **[P] Theorem S2′:** prime base, s ≥ 2, two columns of a (W\*) rectangle at difference δ, q = pB/gcd(3δ, pB):
  |X| ≤ 3.085·γ_p·N_x/√q + C_b(p)·√(pB) + 6.169·p, C_b(p) = 24.36·√g_p·p/(p − 1) (g₂ = 2, else 1). Four steps: a
  trapezoid weight with |ŵ(ξ)| ≤ min(W, 1/(4R‖ξ‖²)); the Fejér majorant; for each h the identity
  T_h = (1/q′)·Σ_k ŵ(β + k/q′)·G(a, −k; q′) with |G| ≤ √(gcd(2, q′)·q′) and Σ_k |ŵ| ≤ W + π²q′²/(4R); the sum over h
  with Lemma G of leg 11 and a partial summation; ρ = 1/4.
- **[P] Proposition I′, Corollary I′, Theorem L′, Theorem MR′:** the statements of legs 14 and 15 with
  m₀′ = 2(C_b√(pB) + 6.169p) ≤ 150.2·√(pB) for (π²/2)A₀ and c′_p = (6.17γ_p(p − 1)/p)² (c′₃ = (12.34γ₃)²/3) for c_p;
  Theorem L′ with 10.1·p^(1/3).
- **[P] Theorem M′:** p prime, s ≥ 2, K = 1000, B = p^s ≥ 53.27^14·p^(19/3): every (W\*) rectangle at e = 1 with
  |Y| ≥ 2 has |X||Y| ≤ 1000·p^(s+1/3). Proof by the inequalities (U1) to (U4). No upper end in s.
- **[P] §5:** every pinned prime base p ≥ 193 with e = 1 satisfies the condition.
- **[C]:** Theorem S2′ at 475,329 column pairs of 14 prime sets, 0 failures, largest 0.0235; the identity of
  step 3 to 1.2·10⁻⁸; the per-h bound with ratio up to 0.997; the scan `thr16` (s₀ by scan against s₀ by proof).

## What you do

1. **Every [P] statement, step by step**, with verdict and the sentence the record may state. Attend to:
   - **Theorem S2′.** The starting fact ‖f(x) − θ₀‖ < 1/B for every x ∈ X, with α₂ = 3δ/(pB), α₁ = 3δσ/(pB²):
     derive it yourself from the window. Step 1: w = 1 on I, W, the transform as a product, the bound. Step
     2: the Fejér inequality with K = ⌊B/2⌋ (K ≥ 2 needs B ≥ 4: what at p = 2, s = 2 or p = 3?), the passage from
     X to the weighted sum over all integers. Step 3: q′ = q/gcd(h, q) and gcd(a, q′) = 1; the identity; the
     Gauss-sum modulus for q′ even, odd, and q′ = 1; the grid count ("one point within 1/(2q′), at most two
     at distance ≥ (j − 1/2)/q′ for each j") and the sum π²q′²/(4R). Step 4: c_h, the case p = 2
     (g′_h·gcd(h, q) ≤ gcd(2h, q)), Lemma G as used (reread its proof in `W3/C4-M11.md` §2), the partial
     summation, the three final terms, the use of q ≤ pB, N/K ≤ 2p, and every rounding (direction!).
     **Write the constants you get yourself.** Where exactly primality enters.
   - **Proposition I′, Corollary I′, Theorem L′, Theorem MR′.** Do the earlier proofs use Theorem S2 ONLY
     through the two quantities replaced here? Reread the proofs of Proposition I, Corollary I, Theorem L
     (`W3/C4-M14.md` §3) and Theorem MR (`W3/C4-M15.md` §4 with its dated notes) for every other place where A₀,
     c_p, the old threshold or the bound |X| ≤ 30B enters, and say whether each survives. The values of c′_p.
     Theorem L′'s constant for p = 2, 3 and p ≥ 5.
   - **Theorem M′.** Each inequality of (U1) to (U4) recomputed (with bc on the M4, input from a file); that
     "lo′ ≤ 150.2√(pB) ≤ M_SX and hi′ ≥ T₀′" suffices for the three ranges; the hypotheses of Theorems SX, MR′,
     L′ at B ≥ B\*(p); the cases |Y| ≤ 1, |X| ≤ 11, |Y| = 2; that the worst constants over p were taken (C_b at
     p = 2, c′ at p = 3). The rounding of 53.27 and of 1.49·10²⁴.
   - **§5.** The inequality s ≥ (p − 6)/10 for the pinned s; the monotonicity; the value at 193; e = 1.
2. **Your own programs:** (a) Theorem S2′ at every column pair of sets of your choice (not only the
   author's), the count from the definition of the window; a mutant each for C_a and C_b that fails
   somewhere, or the plain statement that none is in reach; (b) the identity of step 3 and the per-h bound
   in exact or high-precision arithmetic at a few (p, s, δ, h), including p = 2 and p = 3 and cases with
   q′ = 1, 2; (c) your own scan of the exact conditions for p ≤ 101 and the pinned list up to 3000, against
   the author's table entry by entry, and the proved s₀ against the scan.
3. **What Theorem M′ means inside the line** (as in your §4 of the last report, from the public entries C4.5
   to C4.7, C4.10, C4.18): what now follows at the pinned prime bases with e = 1 from 193 on, what the
   restriction |Y| ≥ 2 means there (was (M) stated for both sides at least 2?), what is still missing (the
   pinned prime bases below 193; composite bases; e = 1 only) and that nothing about conjecture 4 itself
   follows unless a file of the line says so with a proof. Do not claim more than the files say.
4. **Is "(MF) at prime bases for long blocks, for rectangles with at least two columns" a fair name?** Check
   against the line's definition of (MF) (file and line).
5. **Your opinion, labelled:** what is the next statement to aim at (composite bases; the lower end; e ≥ 2;
   the least K).

**A failing step, a counterexample on exact data, or a disagreement with the table: report it first.**

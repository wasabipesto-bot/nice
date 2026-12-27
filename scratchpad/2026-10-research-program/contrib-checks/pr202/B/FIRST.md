# PR 202, referee B: FIRST (written before reading `linear-guard/`)

Sources read: `Z12/N12-LARGE-COMPONENTS.md`, `Z12/N10-ASSEMBLY.md`, `band-ratio/NOTES.md`,
`joint-retention/NOTES.md`; for the bridge's parameters the lines of `Z12/N12-CROSS-B.md` §1 and
`Z12/N9-REFEREE.md` §A that state `guard`, `height`, `rootLen`, `choose_cut`.

## The claim as I expect it (all quantifiers)

∃ K ∃ N ∀ b ≥ N: (b mod 4 ≠ 3 ∧ b mod 5 ≠ 1 ∧ ∀ p^e ∥ b, p^e ≥ K) → ∃ n, Nice b n; conditional on
the 25-step census (G1 included) and on uncompiled restatements. Refuted by: a single place below whose
proof needs a component bound growing with b (or with ω(b)), at bases the hypothesis admits.

## The four places and what each needs of a component A = p^e

1. **`clear_dyadic` (row 24, the bridge).** For every 0 < q ≤ H and every p | b: v_p(q) ≤ a·e_p, at the
   bridge's own a = guard − w. Parameters (cited): guard = ⌊3η·⌊(b+3)/5⌋⌋, w < guard/2 + 1, so a ≥ guard/2;
   H = ⌊e^(C₀b)⌋, C₀ = 100000001, 0 < η ≤ 1/20. Sufficient: A^a > H, i.e. a·ln A ≥ C₀b.
   N12.1 used H⁴⁰ ≤ b^a and A⁴⁰ ≥ b; that is a convenience, not the need.
   **Constant?** Yes on paper: a ≥ guard/2 ≥ (3η(b−1)/5 − 1)/2 gives 4a ≥ ηb once ηb ≥ 10 + 6η,
   so ln A ≥ 4C₀/η suffices, independent of b (K₁ = exp(4C₀/η) ≥ exp(8·10⁹), astronomically large but
   constant). To check: that the consumers can carry a and η (they carry "height ≤ b^a"-type hypotheses).
2. **`eventual_exterior` (rows 14–16).**
   - Start (row 14): a scale Λ with Λ·failures ≤ 2·b^k·startCost and 2000·startCost(1152) ≤ Λ (≈ 5.4·10⁹).
     joint-retention §3 counts modulo ONE component (Q = p^⌈e/3⌉, Λ = ⌊Q/4⌋), so one component with
     A ≳ (2.2·10¹⁰)³ ≈ 2^103 serves. **Constant: yes**, if the per-component count lifts to b (factor b/A).
     Weak spot: several components with tiny primes (2, 3) and the regularity notion.
   - Transfer (rows 15–16): per step i (m = ⌊i/6⌋) the mode-survival probability is ≤ 7/L,
     L = p^⌈β/2⌉ ≥ A^((m−1)/2); per-step error ≲ 16^i·64·(A^(−(m−1)/4) + b^(−m/32)). With A constant this
     is geometric in i iff A > 16^24 = 2^96 (worst i = 6m+5). The sum over i ≥ 1152 is then a constant
     (≈ 2^(4600)·A^(−47.75)), not b^(−something), and the consumer (weights ≥ 0, total ≤ 2|A_b|, budget
     0.035) accepts a sum. **Constant: yes in N12.3's form.** NOT in the form "per step ≤ b^(−c), times
     ≤ b steps" (joint-retention, band-ratio), and not in any form that keeps a rate condition comparing
     the per-step saving with a power of b. **This is where I expect the proof to be weakest**: a hidden
     factor b, τ(b), ω(b) or "number of components" in the survival bound, the TV divisor term or the
     normalisation by p_i.
3. **`Core.band` (row 18, `separateAG`).** band-ratio §2 (second comparison at R²⁸, the r^27 − t^27
   trick) needs NO component condition. **Constant: yes** (none needed), given the producer's two
   comparisons (Band.lean) and the rewiring through `ratiosAH` … `quadAG`.
4. **`upper_estimate` (row 19, R17; rows 20–21 N12.4).** joint-retention §2's test K(t) is base-free
   (R = b^g); N12.4 with the complementary product is base-free. The "at most nine components" there came
   from the family ((p^e)^10 > b) and the TV divisor bound (1+rs)^9 in the transfer, not from R17.
   **Constant: yes** (none needed).

## Half-page attempt: can a component of constant size serve each place?

On my reading yes at places 1, 3, 4, and at place 2 under two conditions: (i) the start counts modulo
one component and lifts; (ii) the transfer is summed as a geometric series in depth against an absolute
budget, with the survival bound depending only on the component that kills the mode (Parseval over modes
carries no factor ω) and the TV divisor bound charged per component: τ(b^r) = Π(r·e_q + 1) ≤ Π A_q^(m/16)
= b^(m/16) as soon as r·e_q + 1 ≤ A_q^(m/16) for every q, which holds for every A_q ≥ 2 at m ≥ 192,
r ≤ 6m (e_q ≤ log₂ A_q). Then ω(b) never enters. The binding constant is the clearing one,
exp(4C₀/η), with η the proof's η₀ (an ∃, so K is not effective).

**What would refute it:** a factor growing with b or ω in the transfer sum; a cut with a < ηb/4; a
consumer of the clearing that needs "height ≤ b^a" with the a of a different cut; a start that needs the
unit condition at every component (with ω → ∞ components, the share of irregular x₀ tends to 1:
Π(1 − 3/q) over many primes q ≥ 5 tends to 0); admissibility of every multiple of M.

**Tests planned (own programs, M4):** exact toy model of the one-step survival estimate at bases with
many components near K, summed over depth against the budget, with mutants (survival bound with a
factor ω; per-step b-power form; K just below 2^96) that must fail; the guard inequality at every cut
of small (η, b) with a mutant window; the divisor charge per component; M and the density.

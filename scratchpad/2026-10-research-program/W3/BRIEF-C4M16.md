# Brief for leg 16 of the line `W3/C4-M*.md` (conjecture 4, e = 1, prime bases: Theorem S2 without the logarithm, by complete Gauss sums and a smooth weight; the size bound for every block length above a threshold; every pinned prime base from 193 on)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 15 is refereed (no failing step), independently audited (PROVED AFTER REPAIR, statements unchanged) and
public as entry C4.18. Read first: the final `W3/C4-M15-REFEREE.md` §5 (its opinion: at the pinned parameters the
ONE obstruction to the bound at every pinned prime base with e = 1 is the logarithm of Theorem S2) and
`W3/C4-M15-AUDIT.md` §4 (the upper ends are sharp; margins 10⁻⁴).

**Your report for this leg: `W3/C4-M16.md`; your files: `W3/c4m16/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M15.md` (at most two processes of yours on the M4, the busy count read first in a call of its
own and no start at five or more; PIDs of the programs themselves recorded at the start; runs detached with a
marker and a due time; one look when due; no waiting call; nothing computed on ivory; nothing under `/tmp` or
`/dev/shm` on ivory, drafts included; every tool call under ten minutes with an explicit timeout; times only
from `date -u` in the same call; `bc` only with its input given on the command line or from a file).

## The aim

**Theorem S2′: the two-column bound of Theorem S2 (`W3/C4-M11.md` §2, second form) with the term
2√(N_x(9 + 6 ln(pB))) replaced by C·√(pB), C absolute and explicit.** Then carry it through Proposition I,
Corollary I, Theorem L (leg 14) and Theorem MR, Theorem M (leg 15): the window between Theorem SX and Theorem MR
then closes for EVERY block length above the lower end, and the size bound |X||Y| ≤ K·p^(s+1/3) with one
absolute K holds at a prime base p for every s ≥ s₀(p). **If s₀(p) is below the pinned block length for
every prime p ≥ 193 with e = 1, that is the size bound at every pinned prime base with e = 1 from 193 on:
the first infinite family at e = 1.** Everything below is my sketch; I checked none of the constants. Verify,
correct, or discard with the reason.

## The sketch (no differencing; complete Gauss sums; a trapezoid weight)

The logarithm of Theorem S2 enters in Lemma Q (complete blocks of Σ_d min(N_x, 1/(2‖da′/q′‖))), i.e. through
the sharp cut-off of the sum over prefixes after one differencing. For a QUADRATIC phase no differencing is
needed:

1. **A weight.** Let I = [B, pB) (N = N_x integers), R ≥ 1 an integer, and w := 1_J ∗ (1/R)·1_[0,R) with J an
   interval of N + R − 1 integers placed so that w = 1 on I, 0 ≤ w ≤ 1, Σ_x w(x) = N + R − 1 =: W. Its transform
   ŵ(ξ) = Σ_x w(x)e(ξx) is a product of two Dirichlet kernels over R, so |ŵ(ξ)| ≤ min(W, 1/(4R‖ξ‖²)).
2. **The count.** With the Fejér majorant you used in Step 1 of `W3/C4-M11.md` §2 (non-negative), sums over
   x ∈ I are at most sums with the weight w: #X ≤ (π²/(4K))·Σ_{|h|<K}(1 − |h|/K)·T_h, T_h := Σ_x w(x)e(h·f(x)),
   f(x) = α₂x² + α₁x + α₀ with α₂ = 3δ/(pB) (as there). The term h = 0 is W.
3. **One weighted sum, exactly.** Write hα₂ = a/q′ in lowest terms (q′ = q′_h divides pB) and β := hα₁ (any
   real). Since e(a x²/q′) depends only on x mod q′, and 1[x ≡ r (q′)] = (1/q′)Σ_{k mod q′} e(k(x − r)/q′),
   T_h = (1/q′)·Σ_{k mod q′} ŵ(β + k/q′)·G(a, −k; q′), with the complete Gauss sum G(a, k; q′) = Σ_{r mod q′}
   e((ar² + kr)/q′), |G| ≤ √(gcd(2, q′)·q′) (elementary: square it out). The q′ points β + k/q′ are spaced 1/q′
   apart, so Σ_k |ŵ(β + k/q′)| ≤ 2W + 2·Σ_{j≥1} q′²/(4Rj²) = 2W + (π²/12)·q′²/R. Hence
   **|T_h| ≤ √(g/q′)·(2W + (π²/12)·q′²/R), g = gcd(2, q′): no logarithm.**
4. **The sum over h.** As in your Step 4 (Σ_h √gcd(·, q) ≤ γ_p·H): Σ_{0<h<K}(1 − h/K)/√q′_h ≤ γ_p·K/(2√q)-type and
   q′_h ≤ q ≤ pB. With R of order N (say R = ⌈N/2⌉, W ≈ 1.5N) and K = ⌊B/2⌋ I get, roughly,
   #X ≤ (π²/4)·[W/K + c₁·√g·γ_p·N/√q + c₂·√g·q^(3/2)/N] with c₁ ≈ 6, c₂ ≈ 3.3, and q^(3/2)/N ≤ (p/(p − 1))·√(pB):
   **#X ≤ C_a·γ_p·N_x/√q + C_b·√(pB) + C_c·p, all constants explicit.** Choose R (and, if it helps, a
   better weight: a Fejér weight, or a longer ramp) to make C_b small; say what you chose and why.
5. **Carry it through.** Proposition I′ (|X| ≥ 2·(the terms without 1/√q) forces q small: the new threshold
   is C′·√(pB), and the new c_p′ in "p^(s−1−v_p(δ)) ≤ c_p′·(B/|X|)²"), Corollary I′, Theorem L′ (T₀′), Theorem MR′
   (lo′, hi′; the same proof with the new constants; use the unrounded constants of Corollary PC as in your
   dated notes of leg 15), and the window: Theorem SX's first cap K^(3/2)·√(pB)/36 against C′·√(pB): closed
   for every s iff K^(3/2)/36 ≥ C′, with no logarithm left. **Theorem M′: for a prime p and every s ≥ s₀(p, K),
   every (W\*) rectangle at e = 1 has |X||Y| ≤ K·p^(s+1/3).** Give s₀ by PROOF, not by a scan: an explicit
   sufficient condition (of the kind B ≥ C·p^κ) under which every condition of SX, MR′, L′ and the three
   ranges holds, each condition checked as an inequality in p and B; then a program only confirms the table
   and shows how sharp the condition is.
6. **The pinned bases.** Prove that the pinned block length (L = ⌊(b + 3)/5⌋ odd, s = ⌊L/2⌋) satisfies s ≥ s₀(p)
   for EVERY prime p ≥ 193 with e = 1 (an inequality for all p, proved; plus the program for p ≤ 3000 as a
   check). State exactly which pinned prime bases with e = 1 below 193 are not covered.

## What I ask

1. **[P] Theorem S2′** with explicit constants, every step (the weight and its transform; the identity of
   step 3 with the exact Gauss-sum bound for q′ even, q′ odd, and p = 3 where 3δ shares a factor with pB; the
   sum over h). Say where primality enters. **If the route fails, say exactly where**, and give what does
   come out (for instance a bound with √(ln) replaced by something smaller); that alone is a result.
2. **[C] Tests of Theorem S2′ on exact data:** at every pair of columns of the sets you used for Theorem S2
   in leg 11 (and more if cheap), the true count against the new bound and against the old one; the largest
   ratio; a mutant that fails (for instance C_b halved, or the Gauss bound without g); the identity of step
   3 itself checked numerically at a few (p, s, δ, h) to 10⁻⁹.
3. **[P] Steps 5 and 6** with every constant, or the exact point where a step fails. The value of K: keep
   1000 if it works; if a smaller K works for all s ≥ s₀, say the least you can prove.
4. **[C]** The table of s₀(p, K) for p ≤ 101 by the proved condition and by a scan of the exact conditions
   (how much the proved condition loses); the pinned list up to 3000.
5. **What the record may state and must not state**, in your words, for the referee to check: in
   particular whether "(MF) at prime bases for long blocks" is now a fair description (it needs: no window,
   no loss, no restriction beyond s ≥ s₀(p)), and that nothing about conjecture 4 itself follows.

Start any run early and write while it runs. If Theorem S2′ comes out but the carrying-through is not finished
in this leg, hand back the theorem with its tests and say which of steps 5 and 6 remain.

## Standards

As in `W3/BRIEF-C4M15.md`. Label [P], [C], [J] strictly; test with the constants you prove; round every constant
in the SAFE direction and say which way (three unsafe roundings were found in leg 15); every mutant strong
enough to fail somewhere, or the plain statement that none is in reach. A claimed proof goes to the referee
and, for a statement of this weight, to an independent audit before it is recorded. Do not claim anything
about conjecture 4 itself. No model names, login names or home paths in the report or the files. **A failure
of a proved statement on exact data: report it first.**

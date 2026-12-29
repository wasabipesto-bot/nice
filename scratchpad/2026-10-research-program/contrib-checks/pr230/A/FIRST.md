# FIRST (referee A, pull request 230), written before the contribution's proofs were read

**The step, from the record.** O §3.3/§3.4/§6 (N = 1, n = 800, h = 801, m = ⌊i/100⌋, p^6 ≤ R, read on R ≤ p^(15/2)
by R1), C4.37 §2.1 at A = 9 (N = 10, n = 1129, m = ⌊i/1000⌋, R ≤ p^9, R2) and C4.44 §3.1/§3.3 (N = A+1 growing,
A = O((log log p)^(1/10)), n = (A+1)^3+(A+1)(A+2)+A+10, m = ⌊i/(100(A+1))⌋, p^6 ≤ Q ≤ p^A, R4 with
log p ≥ 4621(A+1)). For every sufficiently large prime p (the range above), every unit class of the root, every
depth i with d ≤ i ≤ s (d = ⌈p^(2/5)⌉; s ≈ b/10, so 2i ≤ b), every refresh length l ∈ {n, n+1} used in (6), and
every temperature 0 ≤ t ≤ t_i ≤ e^K·p^(1/4) (O: t ≤ C_*·p^(1/4); C4.44: t ≤ p^(.26)):
Σ over all tests H of the family and both signs σ of |ν_i f_{H,σ} − (redrawn score)_{H,σ}| ≤ ε_i = p^(−i/(1000N)),
with f_{H,σ} = exp(σ·t·(H_i − u_i)) times the cutoff weight, H_i the mass of the tuples whose coordinates are in
S_min(i, d_q) (nonzero unused letters), u_i = λ_i^a (O, first centre) or w·∏λ_min(i,d_q) (C4.44), λ_j = 1 − 2j/b.
The family: O §4: R bins + R^n ordinary + R^(n+1) narrow classes; C4.44 adds every bin at every deadline 0..s
(R(s+1)) and at most b^40 tests of length ≤ 3. Summed over 2|H| signed tests. Then (2) replaces the redrawn side by
the draw (pull request 228).

**What would refute the Lean form as a replacement.** (1) A family type that is smaller (e.g. bins at deadlines
1..s only, or R^n classes without the narrow ones, or one sign); (2) a `Test` that cannot express the class tests
with repeats discarded (weight zero on repeated tuples) or tuples containing zero; (3) a centre without w, or
λ_j = 1 − j/b; (4) a depth cutoff not reached at i = d or at i − 1 = d (the first step of (6)), or 2i ≤ b failing
where the record goes; (5) t bounded by less than e^K·p^(1/4) at the depths used, or t ≥ 0 only; (6) a size
condition left as a hypothesis (C4.46's budget) rather than derived; (7) an exponent weaker than 1/(1000N);
(8) a threshold on log p that fails in C4.44's regime (n ~ A^3, so log p must beat ~10^4·(A+1)^5); (9) the
sum being |Σ Δ| for a single sign rather than Σ|Δ|, or the bound for one fixed test only.

**Small exact cases.** The count of `Slot` for small (R, n, s); the arithmetic chain (count ≤ 10·b^(n+40) ≤
b^(n+46) ≤ p^D, the `room` and `pays` inequalities) in exact integers/rationals at and below the thresholds; the
centres on a grid (empty tuple, w = 0, deadline 0); the block length n(A) against C4.44's recursion.

**Where I expect a formal statement of this shape to fall short.** In the growing regime (`sufficient`: whether
its hypotheses are implied by A = O(X^(1/10)) and K ≤ exp(O(n^2)), and whether log p ≥ 10000·N·D, which is far
above R4's 4621(A+1), is still met); in the hidden hypotheses (prime p ≥ 5, a₀ < p, j ≥ 1, 2i ≤ b) and whether
the record's ranges meet them at both depths of (6); in whether the theorem fixes n = 800 (original) and hence
cannot serve C4.37 at A = 9 except through `growing`; and in whether `term` is C4.46's `timed` with U = ∅ (so
mass f = 1 is NOT among the slots; mass is 228's `fixed*`).

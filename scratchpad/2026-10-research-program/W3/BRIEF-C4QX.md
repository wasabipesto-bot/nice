# Brief C4QX: conjecture 4, the size bound for rectangles that contain a carry

Written by the director, 2026-12-24, for the author of `W3/C4-QT.md` and `W3/C4-QW.md`. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program`. **New report: `W3/C4-QX.md`; new files: `W3/c4qx/`**; M4
folder `~/claude/w3-c4qx/`. `W3/C4-QW.md` is with the referee now (unrefereed: if the referee finds a defect in
Lemma A, Theorem T\* or Corollary D, I tell you): do not change it; cite it.

## The statement

**(T′_carry):** there is an absolute C with |X|·|Y| ≤ C·b^(s + e/3) for every (W\*) rectangle with both sides ≥ 2
that contains a carry. With Theorem T\* this closes the size bound for every rectangle on which the reduction
of Theorem P applies. Your (J2) (C·b^((s+e)/2)) is stronger; any bound C·b^(s + e/3 − η) or C·b^(s + e/3) will do.
Either a proof, or a family of carry rectangles that beats b^(s + e/3): both are results.

## Leads of the director (derived quickly, NOT checked; on this line my leads were wrong more often than right:
verify each on data first and say early where one is wrong)

1. **The condition for one pair is "integer points close to a parabola".** By your Lemma A, for a carry pair
   (x, x′) at y the residue of T(x, y) − T(x′, y) = d·(3y² + 3Bσy + B²q) mod N (d = x − x′, σ = x + x′,
   q = x² + xx′ + x′², N = b^(2s+e)) has size below U, so ‖g(y)‖ < U/N = 1/B for the real polynomial
   g(y) = d·(3y² + 3Bσy + B²q)/N, which has constant second derivative λ = 6d/N. The classical second-derivative
   bound for points close to a curve (van der Corput; e.g. Huxley's or Branton–Sargos' elementary form:
   #{y ∈ I : ‖g(y)‖ < δ} ≪ |I|·λ^(1/3) + |I|·δ + (δ/λ)^(1/2) + 1 for g″ ≍ λ on I) gives, with |I| = B, δ = 1/B,
   |Y| ≪ (d·B³/N)^(1/3) + (N/(d·B))^(1/2) + 1. Check the exact statement and constants of the lemma you use
   (prove the elementary form yourself if it is short: three points of Y close together give a small nonzero
   second difference) and what it gives at e = 0 and e = 1. For non-carry pairs the residue is 0, the same
   inequality with a stronger conclusion.
2. **Every pair of X constrains Y, and every pair of Y constrains X.** The second difference in y of T(x, y) −
   T(x′, y) is 6d·(y₁ − y₂)(…): three suffixes, or two suffixes and the symmetry in the roles (T is a cubic in
   x for fixed y with leading coefficient B²), give the dual bound for |X| in terms of the gaps of Y. Combine
   the two (smallest gap of X against |Y|, smallest gap of Y against |X|) before anything deeper.
3. **Classes.** Corollary D loses the factor m. A rectangle with m classes has m prefixes that pairwise carry at
   some suffix: lead 1 applies to each such pair at the suffixes where it carries, and the congruence (your
   Theorem C after translation) at the others. Your data says large m only comes with |Y| = 2 and one-prefix
   classes: prove that regime first (|Y| = 2: how many x can share both windows?), then |Y| ≥ 3.
4. **Arithmetic against real-variable bounds.** When 3d shares a large factor with N the curve bound is weak but
   the congruence structure is strong (your Theorem C); when gcd is small the curve bound should be near the
   truth. Split by gcd(3d, N).

## How to work

Data first for each lead (your search program gives the extremal carry rectangles: tabulate for them d, σ,
gcd(3d, N), |Y|, the gaps, against the bound of lead 1). A complete proof of a weaker bound (a worse exponent
that still beats the trivial one; the case |Y| = 2; e = 0 only; X inside one residue class) is worth more than
a sketch of the whole: state exactly what is proved and what the missing inequality is. Labels [P], [C], [J],
[L]; every [P] statement tested at its smallest instances and by one mutation test. Nothing here is to be
called a proof or a refutation of conjecture 4.

## Rules (binding)

Those of `W3/BRIEF-C4QW.md`, section "Rules", word for word, with the folder names above (the referee may run
up to two processes on the M4: read the busy count in a call of its own before every start, do not start at
five or more; at most three processes of yours; record the PIDs of ALL processes of a job when you start it).

## Hand back

One message, full sentences, under 400 words: what is proved (each statement in full, range, constants), what
is computed, what is judgement, where you stop and the exact inequality missing there, where a lead was wrong,
what was not covered, your slips, what still runs and where.

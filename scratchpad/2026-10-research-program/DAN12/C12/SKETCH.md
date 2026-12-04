# Conjecture 12 (roots made of two constant runs): a reduction to the two ends, and a plan

> **Correction, 2026-12-04 07:08 UTC, after the fast run (`NOTES.md`, `EXPERIMENTS.md` C12.1).** The reduction below stands
> (re-derived by the engineer, and the forced digits were confirmed on 279 real words). **Lemmas A and B are
> false**, and so is the sentence that max J is of the size √(b ln b): that holds for the median base only. Digits
> whose cube is nearly a simple fraction of m = b − 1 are slow at both ends: for c³ ≡ −8 (mod m), for example
> c = b − 3 in 439 of the 6,400 bases between 1,000 and 9,000 (all with b ≡ 1 mod 4), J(c) = (b − 1)/8 − 2 or − 2.5,
> which is 0.625·L, and K the same. A pair a ≠ c of such digits passes both ends in 2.5–6.6 % of bases and is
> removed only by the digit-sum congruence or the full check. **So the plan "two one-digit lemmas plus a
> computation" cannot prove the conjecture**; a proof needs these families' middle digits or a collision between
> the ends. By the kill criterion written below (the extreme digits are not small-denominator fractions of m),
> **the proof is not attempted**. The result of this line is the reduction and the computation: every base
> ≤ 100,000.

Director's notes, 2026-12-04 06:09 UTC. Not a proof. One reduction (proved below), one probe, a plan with kill criteria.

## Statement

Dan Stoyell's conjecture 12 (his page at `68f8d8c`): if the base-b digits of n are u ≥ 1 copies of a followed by
v ≥ 1 copies of c (a ≠ c, a ≠ 0), then n is nice only for n = 69 in base 10. Known before today: repdigits are
excluded in every base (his computer-assisted proof); every two-digit root is checked through base 128 (his
search); D. Zelenskii's brute force covers two-run roots in bases ≤ 256 and base 512. His page expects that "long
runs should yield to the repdigit carry-period method; short runs are the real work".

## The reduction: each run fixes digits of both powers on its own

Write m = b − 1 and L = u + v = ⌈b/5⌉ (the only length a nice root can have; none exists when b ≡ 1 mod 5).

**Low end (exact).** n ≡ c(bᵛ − 1)/m (mod bᵛ), so the low v digits of n² and of n³ depend on (c, v) only: they are
the first v digits of the carry sequences with coefficients c²(j + 1) and c³·C(j + 2, 2) at position j. Let J(c)
be the largest v for which these 2v digits are distinct. A nice root needs v ≤ J(c).

**High end (forced digits).** n/bᴸ = a/m − δ with |δ| ≤ b⁻ᵘ. For a < m the number bᵏ(a/m)² is not an integer and
its distance from the integers is at least 1/m², while |(n/bᴸ)² − (a/m)²| ≤ 3b⁻ᵘ; so the first u − 3 base-b digits
after the point of (n/bᴸ)² are those of (a/m)². In the same way the first u − 4 digits of (n/bᴸ)³ are those of
(a/m)³ (distance ≥ 1/m³, perturbation ≤ 4b⁻ᵘ). Leading zeros of the two expansions are not digits of n² and n³
(at most one for the square, two for the cube) and are forced as well once u ≥ 7. Let K(a) be the largest u for
which these forced digits are distinct (K(a) ≥ 7 by convention; for a = m the two leading digits of n² are both m
as soon as u ≥ 3). A nice root needs u ≤ K(a).

**Consequence.** A two-run root can be nice only if J(c) + K(a) ≥ L. Both quantities are properties of a single
digit: of the repdigit of c at its low end, and of the repdigit of a at its high end. **So there is no short-run
problem:** when one run is short the other is long, and a long run dies at its own end.

## What the probe shows (`probe.py`, `probe_10_400.out`, `probe_big.out`)

The probe uses exact big integers and four filters that never lose a nice root: the digit-sum congruence, the low
end, the high end (digits forced on the interval of n given (a, u)), and disjointness of the two ends' digits;
survivors get a full check.

- Every base from 10 to 400 (313 with a possible length; 1.0×10⁹ two-run words) and bases 500, 512, 600, 640, 700,
  800, 900: the only nice two-run root is 69 in base 10 (found by the probe).
- **The last base in which any word survives the four cheap filters is 148.** From 150 on, nothing reaches the
  full check.
- max over c of J(c): 17 of L = 20 at base 100, 34 of 50 at 250, 50 of 100 at 500, 54 of 160 at 800. This is the
  size of the largest of b first-collision times of random sequences, √(b·ln b/2)·(1.1–1.3), far below L = b/5
  for large b.

## What a proof for every base needs

**Lemma A.** For b ≥ B₀ and every c: J(c) < L/2. **Lemma B.** For b ≥ B₀ and every a: K(a) ≤ L/2. Together with a
computation below B₀ they give the conjecture, and with v = L (resp. u = L) they give the repdigit theorem again.

Both are statements about sequences ⌊b·{P(k)}⌋ with P a polynomial of degree 1 (the square: slope c²/m) and of
degree 2 (the cube: leading coefficient c³/m): a collision between square position i and cube position j means
{P₁(i)} and {P₂(j)} lie in the same cell of width 1/b. Expected collisions among the first L/2 positions: b/100.
- **Minor arcs** (c/m not a fraction of small denominator after reduction): two-dimensional equidistribution with
  a Weyl bound for the quadratic sum; my rough count puts an explicit threshold B₀ between 10⁶ and 10⁸, which is
  the difficulty: the computation below B₀ costs about B₀^2.5 digit steps.
- **Major arcs** (c = p·m/q with q small, exactly: c/m has denominator m, so "near" a small fraction means equal
  to it): finitely many fractions, each needing collision certificates on residue classes of b, as in Dan's
  repdigit proof (his ten fractions came from the digit-sum equation; here there is no such equation for a single
  run, so the list is longer).

## Plan and kill criteria

1. **Today:** a rigorous fast version of the reduction (carry recurrences and exact remainders, no big integers)
   run over every base up to 10⁵, validated against the probe on bases ≤ 400 (`BRIEF-FAST.md`). Its result is
   an unconditional computation: "conjecture 12 holds in every base ≤ B".
2. **Next:** the growth of max J and max K with b from that run (does √(b ln b) hold, which c and a are extreme:
   are they the small-denominator fractions?). **Kill criterion for the proof attempt:** if the extreme c are
   not small-denominator fractions and an explicit minor-arc bound cannot be brought under B₀ = 10⁷, the proof is
   not attempted; the computation and the reduction are the result.
3. Only then a prover for Lemmas A and B.

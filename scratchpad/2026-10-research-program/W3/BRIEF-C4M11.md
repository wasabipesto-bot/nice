# Brief for leg 11 of the line `W3/C4-M*.md` (conjecture 4, e = 1, prime bases: prove the two-column count (S2p) by an exponential-sum count; then the columns of a pair)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 10 is refereed and recorded (entry C4.13). Read first, whole: `W3/C4-M10-REFEREE.md` (files
`W3/c4m10-ref/`). Every [P] statement of `W3/C4-M10.md` is confirmed; no finding; its exact search (every |Y| ≥ 2,
20 sets up to b = 168) confirms that nothing with columns in (B/t)ℤ beats the t = 3 family.

**Your report for this leg: `W3/C4-M11.md`; your files: `W3/c4m11/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M.md`.

## Part 1: dated notes in `W3/C4-M10.md` (nothing else of the refereed text changes)

1. Lemma T3's proof: the sign of Σλ_ik_i² (the referee's remark; harmless).
2. "(MF) needs C ≥ 0.4602": the argument gives C ≥ 0.46027 (the referee).
3. The two counterexamples to (MC): the referee's groups are one larger (15 × 2 at b = 14, 16 × 2 at b = 21).
4. Theorem F3 (d): "for B < 27b the maximality is data only" where the text could be read otherwise.

## Part 2: prove (S2p). This is the aim of the leg

(S2p): at a prime base, every (W\*) rectangle at e = 1 meeting two fibres with |Y| ≥ 2 has |X| ≤ C·b^(s+1/3). By
Proposition R9 it is one of the two statements to which (MF) at prime bases is reduced. In `W3/C4-M9.md` §4 you
write that the two-column count S₂ would give it and that you cannot bound S₂ because the one-class chain works
class by class. **A lead of mine, unchecked: verify every step and say where it is wrong.** Do not go class by
class; count directly.

- By Lemma 2C (or your S₂), for two columns with difference δ and sum σ every x of X has the quadratic
  3δx(Bx + σ) within bB of one fixed residue modulo bB². Dividing by bB²: the real number
  f(x) = (3δ/(bB))·x² + (3δσ/(bB²))·x lies in one arc of length 2/B modulo 1, for all x ∈ X, where x runs over an
  interval of N = (b − 1)B integers.
- The leading coefficient is a/q in lowest terms with q = bB/gcd(3δ, bB). At a prime base p ≠ 3: q = p^(s+1−v),
  v = v_p(δ) ≤ s − 1, so q ≥ p².
- Majorise the indicator of the arc by an explicit non-negative trigonometric polynomial of degree H ≈ B (the
  Fejér kernel is enough; Selberg's majorant gives better constants): the count is at most
  (2/B + 1/H)·(N + Σ_{0<|h|≤H} |S_h|), S_h = Σ_x e(h·f(x)).
- For each h, Weyl differencing: |S_h|² ≤ N + 2Σ_{1≤d<N} min(N, 1/(2‖2h·(a/q)·d‖)), and with q_h = q/gcd(h, q) this
  gives |S_h| ≤ C·(N/√q_h + √(N·log N)) or better (do it exactly; the linear term of f does not matter after
  differencing).
- Sum over h: for q a prime power, Σ_{h≤H} √gcd(h, q) ≤ H·Σ_j p^(−j/2) ≤ 3.5·H. So there is **no logarithm on the main
  term**: |X| ≤ C₁·b + C₂·N/√q + C₃·√(N·log N), and N/√q ≤ p^((s+1+v)/2) ≤ b^s.

Wanted:

1. **Theorem S2** (if the lead holds): at a prime base, s ≥ 2, every (W\*) rectangle at e = 1 with |Y| ≥ 2 has
   |X| ≤ C·b^s, with an explicit C valid for every prime b and every s ≥ 2 (the base 3 apart, if it needs its own
   constant); fibres are not needed. Every inequality written out; the dependence on v = v_p(δ) kept (the bound
   should be p^((s+1+v)/2) up to constants, so only δ with v = s − 1 reach b^s: is that what your data on S₂ show?).
2. **The corollary:** (S2p) holds, and by Proposition R9 (MF) at prime bases with s ≥ 2 follows from (NF) alone;
   with Theorem F1, the size bound for whole rectangles at e = 1 at prime bases follows from (NF) alone. State it
   exactly with its constants.
3. **Tests with the constants you prove**, against your exact S₂ data and the rectangles' true |X| at the prime
   sets you have; one mutation test.

## Part 3: the same count in the other direction (if Part 2 holds)

1. **The columns of a pair.** For two prefixes x, x′ (any fibres), Lemma P puts the quadratic 3d·y(Bm + y) of a
   common column y in an arc of length 2bB modulo bB²: the same count over y ∈ [0, B), with leading coefficient
   3d/(bB²). Prove |Y(x, x′)| ≤ C·√(B·log B) or what the method gives exactly (your data: the largest is 1 to
   1.7·√B), at prime bases first, then for which composite bases the same proof works.
2. **What follows without (NF):** from |X| ≤ C·b^s for |Y| ≥ 2 and the pair bound, the best unconditional
   bound on |X||Y| for whole rectangles at a prime base that you can PROVE (three columns: does the count with
   two phases give |X| ≤ C·b^((s+1)/2) for every triple of columns, or only for triples satisfying a condition,
   and which?). State the exponent reached and exactly where the argument stops short of s + 1/3. This is a
   partial result, to be labelled as such.
3. Short, [J] allowed: for composite bases the same count covers the pairs of columns with gcd(3δ, bB) small;
   say which pairs are left (they should be the differences that are multiples of B/t with t small, i.e. the
   families of leg 10), and whether one column kB/t in lowest terms already confines X modulo about t²b/3 up
   to the cube roots of unity at the primes of b outside t (your [J] of `W3/C4-M10.md` §4 suggests it): a bound
   |X||Y| ≤ C·3^ℓ·b^s/t for rectangles with all columns in (B/t)ℤ, uniform in t, would close leg 10's gap.

## Standards

As in `W3/BRIEF-C4M10.md`. A classical inequality you use (Weyl differencing, the Fejér or Selberg majorant, the
sum of min(N, 1/‖αd‖) over d for α = a/q) is stated with its exact form and constant and proved or cited
precisely; the referee will check each. Test with the constants you prove. Record the PIDs of the programs
themselves at the start. One look at a run when it is due; no repeated looks and no waiting call. No
computation on ivory. A claimed proof goes to the referee before it is recorded.

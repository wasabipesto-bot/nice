# Brief for the referee of `W3/C4-M2.md` (conjecture 4, e = 0: Lemma K, Theorem NB1, Corollary NB1′, where hard triples can occur, the statement (M0-hard))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You refereed `W3/C4-M.md` (`W3/C4-M-REFEREE.md`); `W3/C4-M2.md` is the same author's second leg, written after your
finding that blocks never occur in the searched ranges. **Your report: `W3/C4-M2-REFEREE.md`; your files:
`W3/c4m2-ref/`** (names fixed). You edit nothing else. Rules, coverage statement and hand-back exactly as in
`W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two processes; record the PIDs of everything
you start, at the start, and stop only those).

## What is claimed (the report is the authority; read it whole)

All at e = 0. A triple of prefixes has gaps hα and hβ with gcd(α, β) = 1; P = α + β, D = h·max(α, β),
g = gcd(3h²αβP, b^s), A = gcd(3h, g²).

- **Lemma K [P]:** for any triple with g ≥ P, every suffix at which its three windows agree is y = (b^s/g)·z
  with z ∈ [0, g); its slope is Λ = (b^s/g)²·ν with ν ≡ 3h·z(z + cg) (mod g²), |ν| < g²/(P·b^s), where
  c = (2x₁ + hK) mod g, K = uα² + vP², uα + vP = 1. Hence |Y(triple)| ≤ kub(c), the number of such z.
- **Theorem NB1 [P]:** a triple with g < P, or with g² ≤ P·b^s·A, is never a block triple: it has no carry
  column and |Y(triple)| ≤ 3^(2/3)·h + 1 < 6D.
- **Corollary NB1′ [P]:** if no three consecutive prefixes of X with gaps at most |Y|/6 form a hard triple
  (g² > P·b^s·A), then |X||Y| < 12·b^s + 2|Y| ≤ 14·b^s.
- **Where hard triples can occur [P]:** a hard triple needs h·(αβP)_b > P, (αβP)_b the largest divisor of αβP
  made of primes of b; for a prime-power base this forces p | h.
- **[C]** (`W3/c4m2/blk.c`): no block triple for b = 2 (s ≤ 20), 3 (s ≤ 13), 4 (s ≤ 10), 6 (s ≤ 8), and b = 5,
  7, 8, 9, 10, 12 (s up to 5 to 8), all gap shapes with α + β ≤ 10 (to 40 at two sets), all h, all x₁, "through
  the exact kub bound"; largest kub/(6D) = 1/6 (trivial shapes), at most 0.056 on 37,384 hard shapes.
- **Where it stops:** (M0-hard): for every hard shape with g ≥ 6D, max over c of kub(c) is below 6D. Then (M)
  at e = 0 with constant 14. The author's diagnosis of e = 1: the block argument fails at Theorem S0 (a).
- The author's cautions: some foreground runs were not saved ("unsaved" in the report); `runS`, `runT` used
  earlier binaries of `blk.c`.

## What you do (the slow reading; no deadline)

1. Every [P] statement step by step, with your verdict and the sentence the record may state. Attend to:
   Lemma K's reduction y = (b^s/g)·z (is it forced for EVERY common suffix, or only in a block; y = 0; g ≥ P
   versus g > P); the definition and well-definedness of c (does it depend on the choice of u, v; on x₁ mod
   g); the strict bound on |ν|; whether kub(c) is an upper bound or an exact count; NB1 at g < P, at
   g² = P·b^s·A exactly, at h divisible by 3, at p = 2 and 3; NB1′'s constants 12 and 2|Y| and its use of S0,
   G0; the statement on prime-power bases.
2. Your own programs from the pinned definitions: Lemma K and NB1 on every triple at parameter sets of your
   choice (windows computed directly), including sets with hard triples; an independent recount of kub for
   a sample of hard shapes against `blk.c`'s numbers; one mutation test per statement that fails in range.
3. **Is "(M0-hard)" stronger than needed?** Check this claim of the director (unchecked): if for some absolute
   constant C₀ every triple has |Y(triple)| ≤ C₀·D, then repeating Theorem S0 with closeness |Y|/C₀ in place
   of |Y|/6 leaves no block of three prefixes and gives |X||Y| ≤ (2 + 2C₀)·b^s. Say whether this is right,
   with the exact constant, or where it fails.
4. Not your task: proving (M0-hard); e = 1.

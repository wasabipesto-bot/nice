# PR 148 (`contrib/lumen/pair-rigidity/`, issue 147): referee A

**Verdict: PROVED AS STATED** (in Lean; compiled here, standard axioms only). The cutoffs are **not sharp**: the
same proof gives rigidity with both cutoffs one position higher (L − 1 for the square, 2L − 2 for the cube), and
raising either of those by one more fails at many bases (exact collisions found). The written consequence follows
(and is now a two-line Lean corollary here); it is a statement about the (n², n³) pair records only.

Working copy `d6fdf73`. Working files: `contrib-checks/pr148/A/` (`FIRST.md`, `lean/`, `probe.py`, `part*.out`).
Eventeo directory: `~/research/pr148-a/`.

## Recordable statement

For every base b ≥ 64 with 5 ∤ b, L = ⌊(b+3)/5⌋, and x, y ∈ I_b (Dan's `I b`: x < b^L and
ℓ(x²) + ℓ(x³) = b): if ⌊dig_i(x²)/2⌋ = ⌊dig_i(y²)/2⌋ for every i ≥ L − 2 and ⌊dig_i(x³)/2⌋ = ⌊dig_i(y³)/2⌋ for every
i ≥ 2L − 3 (digits zero-padded above the top), then x = y (`Lumen.Leading.rigid`); with both cutoffs raised by
r ≥ 0, |x − y| < b^r (`diameter`); `family` is `rigid` restricted to A_b ⊆ I_b for b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k},
b ≥ 64. ⌊d/2⌋ is the index of Dan's label pair {2i, 2i+1}. No condition on parity, pair balance or digit sum.
Proved in Lean (Mathlib v4.36.0, axioms propext, Classical.choice, Quot.sound). Stronger, in writing here (and
in the sampled data): the same holds with cutoffs L − 1 and 2L − 2 (and `diameter` with k + r, 2k + r).

## Lean

- **Imports.** `Leading.lean` imports `Root`; `Rigid.lean` imports `Leading` and `Mathlib.Data.Nat.Prime.Basic`.
  `Root` is not in the contribution: the contributor's `reproduce.sh` generates it as six narrowed Mathlib
  imports plus the lines of Dan's `Basic.lean` from `namespace Niceness` through `abbrev A`. So the files need
  **Mathlib alone** plus that slice, not Dan's package as a dependency and not ours. I built `Root.lean` myself
  with the same `sed` range from `F6FULL/conj6full-audit/upstream-2c578d2/NicenessConjectures/Basic.lean`
  (sha256 7070df0c…; identical to `2026-11-external/dan-1214/…/Basic.lean`); the pinned package on eventeo
  (`leanc/conj10/.lake/packages/niceness-conjectures`, rev 7eb2feab) differs from it in one docstring only (the
  I_b comment, line 81): every definition used (`len`, `dig`, `rootLen`, `rootBound`, `lengthRoots`,
  `DigitSumOK`, `sieveRoots`, `I`, `A`, `powTwoFamily`) is token for token Dan's. Caveat: these are textual
  copies in a separate module, not the constants of his compiled package.
- **Scan** (every token of the brief): no hits except `by decide` on four closed numeric facts
  (`1 < 2`, `1 < 3`, `¬ 5 ∣ 2`, `Nat.Prime 5`); no `native_decide`, `sorry`, `axiom`, `#eval`, `set_option`.
- **Compile** (eventeo, `~/research/pr148-a/`, LEAN_PATH = `f12s-int/leanpath.txt` (Mathlib fc4f59e, matching
  the contributor's) + `build/`; `flock ~/research/pr-lean.lock`, systemd scope MemoryMax 7500M, `nice -n 15`,
  `-DwarningAsError=true`; `lean/build.sh`), 2026-12-21 05:20–05:22 UTC (from `date -u` in the build log):
  `Root` exit 0, `Leading` (sha256 89fd6180…) exit 0, `Rigid` (c7205c0e…) exit 0, my `CheckA.lean` exit 0
  (first attempt exit 1 on my own `simp` for the membership lemma; fixed to `unfold … ; rw [Finset.mem_filter,
  Finset.mem_range]`, recompiled CheckA alone). The contributed files were compiled once, unmodified.
- **Axioms**: `diameter`, `rigid`, `family`, and my `rigid_explicit`, `same_pairs_everywhere`: each
  `[propext, Classical.choice, Quot.sound]`.
- **CheckA** proves by `Iff.rfl`/unfolding that `Same b c x y` is "∀ i ≥ c, (x/b^i % b)/2 = (y/b^i % b)/2", that
  `x ∈ I b ↔ x < b^((b−2)/5+1) ∧ ℓ(x²) + ℓ(x³) = b`, `x ∈ A b ↔ x ∈ I b ∧ DigitSumOK b 2 3 x`; restates `rigid`
  with the cutoffs written as (b+3)/5 − 2 and 2((b+3)/5) − 3; and derives the consequence (below).
- `reproduce.sh` (read, not run) only rebuilds this slice and runs `recover.py`; nothing else depends on it.

## The objects against conjecture 1

Dan's `conj1`: ∃ B, ∀ b ∈ ℬ, B ≤ b → Q b 2 3 1 ≤ (b/2)(b/2 − 1)·Q b 2 3 0, where Q b 2 3 j counts n ∈ A_b whose
word digits(n²) ++ digits(n³) is pair-balanced at level j (j pairs with the even label doubled, j with the odd).
I_b, A_b, `dig`, ℬ, L are his. "Ordinary length" = `(Nat.digits b ·).length`, his `len`. The records are the
pair indices of his `PairBalanced`/`evenDoubled`. So the objects are those of conjecture 1 as pinned, i.e. the
(n², n³) problem. (The measured C1.1 count at base 32 is for the (n, n²) analogue; nothing here is about (n, n²),
and base 32 < 64.)

## The proof (checked line by line; Lean confirms it)

1. Size: b^(L−1) ≤ x < b^L/4 on I_b. Lower: x < b^(L−1) gives total length ≤ 5L − 5 ≤ b − 2. Upper: x ≥ b^L/4
   gives x² ≥ b^(2L)/16 ≥ b^(2L−1) (b ≥ 16) and x³ ≥ b^(3L)/64 ≥ b^(3L−1) (needs b ≥ 64), so total = 5L = b,
   impossible for 5 ∤ b; x < b^L from the range (`rootBound` = L). **Exact check** (`part1.out`, all
   16 ≤ b ≤ 400): I_b is empty for b ≡ 1 (mod 5); the size lemma fails exactly at b = 19, 24, …, 59 (b ≡ 4 mod 5,
   upper bound) and holds for every other base tested; so 64 is sharp for the lemma in the class b ≡ 4 (mod 5).
2. Halving the digits is harmless because the argument does not claim the leading digits fix the number to
   b^c (they do not: equal half-digits allow a difference up to about Y/(b−1)). It uses that the highest
   differing digit, if at a position ≥ c + 1, changes by exactly +1 and every lower recorded digit by at most 1,
   so Y − X = b^j(1 + θ) with |θ| ≤ 1/(b−1) + 1/b < 1/8 (`first`, `gap`; Lean proves 7b^j ≤ 8(Y−X) ≤ 9b^j
   whenever Y − X > 2b^c, b ≥ 16).
3. With Δ = y − x ≥ b^r, the square and cube gaps exceed 2b^(k−1+r) and 2b^(2k−1+r) (k = L − 1), so both are
   b^p(1 ± 1/8), b^q(1 ± 1/8), while their ratio (x² + xy + y²)/(x + y) lies in [3D/2, bD/2] (D = b^k, by size);
   q ≤ k + p gives ratio ≤ 9D/7 < 3D/2, q ≥ k + p + 1 gives ratio ≥ 7bD/9 > bD/2. Recomputed exactly; correct.
   "No cancellation modulo b" is right: nothing uses residues.

**Sharpness (my addition).** Step 3 has a spare factor b in both gap thresholds: for x < y in I_b,
y² − x² ≥ x + y ≥ 2D + 1 > 2b^k and y³ − x³ > 3x² ≥ 3D² > 2b^(2k), so the gap lemma applies already at
c = k = L − 1 (square) and c = 2k = 2L − 2 (cube), and the ratio step is unchanged. So rigidity holds with
cutoffs (L − 1, 2L − 2), and `diameter` with (k + r, 2k + r) (Δ ≥ b^r gives b^r(x + y) > 2b^(k+r) and
b^r·3x² > 2b^(2k+r)). Not compiled in Lean (one compile attempt per the rules; this is a three-line change).
**Exact search** (`probe.py`, own code, eventeo; `part2a/b/c.out`): pairs x < x + Δ in I_b, Δ = 1…300, 60–80 x
per base (endpoints, random, the points 3x² ≈ b^(2L−1), x ≈ b^L/2, /6, /8), all bases 64 ≤ b ≤ 300 with
b mod 5 ∉ {0, 1} plus 512 and 2048; offsets (square, cube) from (L − 2, 2L − 3):
(0, 0) and (1, 1): **no collision** in 144 bases; (1, 0), (0, 1): none; (2, 1): collisions at 90 of 144 bases
(first b = 67); (1, 2): 48 of 144; (2, 2): 96; (2, 0): 30 of 82 (b ≤ 200); (0, 2): 27 of 82; (3, 0), (0, 3),
(3, −1), (−1, 3), (4, −2): 54–62 of 82 (from b = 64). So (L − 1, 2L − 2) is the largest pair of this form, and
the claimed (L − 2, 2L − 3) is one below it in each coordinate. Search is sampled, not exhaustive.

## The written consequence

A level-one root n₁ ∈ A_b and a level-zero root n₀ ∈ A_b whose words carry the same pair index at every
position would agree on every record; on I_b both ℓ(n²) and ℓ(n³) are nondecreasing in n with constant sum, hence
constant, so word positions are the same power positions and Nat.digits vs zero-padded `dig` agree. `family` then
gives n₀ = n₁, contradicting evenDoubled 0 ≠ 1. Lean: `same_pairs_everywhere` in `CheckA.lean` (equal pair
indices at every position of both powers ⇒ equal roots, b ∈ ℬ, b ≥ 64). The deduction is correct; it even holds
with all positions below L − 1 (square) and 2L − 2 (cube) free.

**For the record:** For b = 2^k ≥ 64 (and every b ≥ 64 with 5 ∤ b), the ordered label-pair indices of the top
≈ L + 1 digits of n² and ≈ L + 2 digits of n³ determine n in I_b, so no level-one root of conjecture 1 can be turned
into a level-zero root (nor into any other root) by changing labels within their pairs at fixed positions, and no
model that resamples the low bit of each digit independently given the pair record describes the roots; this
closes local "within-pair switching" routes from Q₁ to Q₀. It says nothing about the counts Q₀ and Q₁ or their
ratio (no comparison between records, no bound either way), does not touch aggregate or probabilistic models of
Q₀/Q₁ such as the frozen model behind C1.1, does not exclude switchings that move pair indices between positions,
and concerns only the (n², n³) problem at b ≥ 64 (not the (n, n²) data at bases 30 and 32); conjecture 1 stays
open.

## Not checked

- The decoder (§"A decoder": O(L) stages, ≤ 31 live intervals): read only, not verified; `recover.py` not run
  (rule). Its "Measured only" claims are not reproduced.
- Rigidity at the improved cutoffs is proved in writing here, not in Lean; the failure side is by sampled exact
  search, not exhaustive.

## Rule breaches of my own

None known. One minor: my third probe run on eventeo was started without `python3 -I` (my own script, in my own
directory). All computation ran on eventeo, one process at a time, niced; nothing written under /tmp on ivory;
nothing of mine left running (checked with `ps` on eventeo at 05:30 UTC per `date -u`). I did not write into the
plan file (the assignment overrides the brief there).

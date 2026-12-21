# PR 148 (`pair-rigidity`, issue 147): referee B

Working files: `contrib-checks/pr148/B/` (`FIRST.md` written before reading the proof; `rig_small.py`,
`rig_large.py`, `bound.py` and their outputs). Computation on eventeo in `~/research/pr148-b/`, one niced process
at a time. No contributed script was run or copied; no Lean compiled (B).

## Verdict

**PROVED AS STATED** (in writing, by my own independent proof, which is a different and slightly sharper version
of the contributor's; the Lean is referee A's). No counterexample anywhere: not at the stated cutoffs, at any base
tested, including all bases 2 … 24 exhaustively and bases 5 | b ≤ 20, which the theorem excludes.
The consequence for conjecture 1 follows, and is as weak as the notes say.

## 1. The statement in ordinary mathematics (Dan's definitions, pinned `NicenessConjectures/Basic.lean`)

Base b, L = ⌊(b+3)/5⌋ (`rootLen`), I_b = {n : len_b(n²) + len_b(n³) = b} (`lengthRoots b 2 3`; its range
bound b^((b−2)/5+1) = b^L cuts nothing off), A_b = the n ∈ I_b with n² + n³ ≡ b(b−1)/2 (mod b−1). Dan's label pairs
are {2i, 2i+1}; ⌊d/2⌋ is the pair of the digit d. For an integer y write d_i(y) = ⌊y/bⁱ⌋ mod b (zero above the top).

**rigid.** Let b ≥ 64, 5 ∤ b. If n, n' ∈ I_b satisfy ⌊d_i(n²)/2⌋ = ⌊d_i(n'²)/2⌋ for every i ≥ L−2 and
⌊d_i(n³)/2⌋ = ⌊d_i(n'³)/2⌋ for every i ≥ 2L−3, then n = n'.
**diameter.** With the cutoffs L−2+r and 2L−3+r (r ≥ 0) instead: |n − n'| < b^r.
**family.** rigid restricted to A_b for b = 2^k (k ≥ 3, 4 ∤ k), b ≥ 64 (immediate: A_b ⊆ I_b, 5 ∤ 2^k).

These are exactly the Lean statements (`Same b c x y := ∀ i ≥ c, dig b x i / 2 = dig b y i / 2`, `dig` is Dan's,
cutoffs `rootLen b − 2`, `2*rootLen b − 3`, `k−1+r`, `2k−1+r` with `rootLen b = k+1`; natural subtraction is
harmless since L ≥ 13). Within I_b with 5 ∤ b all roots have the same pair of lengths (the length sum is
nondecreasing in n and each length is too), so "positions" in the concatenated word and in each power agree.

## 2. My own proof (written before reading the contributor's)

Let n > n' in I_b, D = n − n', x = n + n', A = n² − n'² = Dx, B = n³ − n'³ = D(3x² + D²)/4.
Equal records give A = Σ_{i ≥ c} δ_i bⁱ + t with δ_i ∈ {−1, 0, 1}, |t| < b^c, c = L−2 (and B likewise with
c' = 2L−3). Length classes: b = 5L − 3 + s, s = (b+3) mod 5; s = 0, 1, 2 give I_b ⊆ [b^(L−1), b^(L−1/3)); s = 4
(b ≡ 1 mod 5) gives I_b = ∅; only s = 3 (5 | b) reaches b^L. Hence 2b^(L−1) < x < 2b^(L−1/3).
(i) A ≥ x > 2b^c, so the top nonzero δ_j is at j ≥ c+1, it is +1 (a −1 would make A negative), and
|A − b^j| ≤ (b^j − b^c)/(b−1) + b^c − 1 < (2/b)·b^j. Same for B (B ≥ 3x²/4 > 2b^(c')), |B − b^k| < (2/b) b^k.
(ii) (4/3)·B/A = x + D²/(3x) ∈ [x, 4x/3), and B/A ∈ (b^u (b−2)/(b+2), b^u (b+2)/(b−2)), u = k − j.
(iii) u ≤ L−1 gives x ≤ (4/3) b^(L−1) (b+2)/(b−2) < 2b^(L−1) for b > 10: impossible.
u ≥ L gives x > B/A > b^L (b−2)/(b+2) ≥ 2b^(L−1/3) once b^(1/3)(b−2)/(b+2) ≥ 2: impossible.
The same with D ≥ b^r and both cutoffs raised by r (A ≥ b^r x, B ≥ b^r·3x²/4) gives diameter.
Exact per-base check of the four inequalities used, in integers (`B/bound.py`, output `B/bound_400.txt`): they
hold for every b with 5 ∤ b, I_b ≠ ∅, 12 ≤ b ≤ 400 except b = 14 (and fail at 4, 7, 8, 9); since b^(1/3)(b−2)/(b+2)
increases, they hold for every b ≥ 15. With the exhaustive search below (every b ≤ 24), **rigid and diameter hold
for every base b ≥ 2 with 5 ∤ b**, not only b ≥ 64; in particular for b = 8 and b = 32 of Dan's family, which
`family` does not cover.

**The cutoffs are not sharp: they can both be raised by one.** Step (i) only needs A > 2b^c and B > 2b^(c'); with
c = L−1, c' = 2L−2 this still holds (A ≥ x > 2b^(L−1), B > 3b^(2L−2)), and (ii)–(iii) do not involve c. So the
records at positions ≥ L−1 of n² and ≥ 2L−2 of n³ already determine n (b ≥ 15 or b ∈ {12, 13}, 5 ∤ b, by this
proof; b ≤ 24 by exhaustion), and diameter holds with cutoffs L−1+r, 2L−2+r and bound b^r. The data below show
this is the edge: raising both by two, or one by two, fails.

The 5 ∤ b hypothesis is used exactly where it should be: for 5 | b the class s = 3 lets x reach (4/3)b^L.

**The contributor's proof** (NOTES "Proof guide", `Leading.lean`, `Rigid.lean`), read as a hostile reader: the
same mechanism in a cruder form. `size` (b^(L−1) ≤ n and 4n < b^L) is where b ≥ 64 enters: 4n ≥ b^L forces
n² ≥ b^(2L−1) (needs b ≥ 16) and n³ ≥ b^(3L−1) (needs b ≥ 64), so the length sum is 5L and 5 | b. `gap`: a
difference of two integers with equal records from c up that exceeds 2b^c lies in [(7/8)b^j, (9/8)b^j] for some
j ≥ c+1 (b ≥ 16; my (i) with 2/b ≤ 1/8). `compare`: 3D/2 ≤ (y³−x³)/(y²−x²) ≤ bD/2 with D = b^(L−1) (that is
(x²+xy+y²)/(x+y) between (3/4)(x+y) and x+y). Then the ratio of the two gaps lies in [(7/9)b^(q−p), (9/7)b^(q−p)];
q ≤ k+p gives at most 9D/7 < 3D/2, q > k+p gives at least 7bD/9 > bD/2. I recomputed each of these constants;
all hold. The gaps exceed the thresholds: y² − x² ≥ 2x b^r ≥ b^(L−1+r) > 2b^(L−2+r) and
y³ − x³ ≥ 3x² b^r > 2b^(2L−3+r). No gap, no slip found. The "decoder" section (31 live intervals, O(L) stages) is
marked "proved in writing, proposed" and is not part of the claim; I did not check it.

## 3. Counterexample search (own code)

Shift (r2, r3) means cutoffs L−2+r2 for n² and 2L−3+r3 for n³; (0,0) is the theorem.

- **Exhaustive, b = 2 … 24** (every root of I_b hashed by its record; `B/rig_small.py`, outputs
  `B/small_2_21.txt`, `B/small_shifts.txt`; |I_b| up to 1,135,124 at b = 24; I_b empty at b ≡ 1 mod 5):
  shift (0,0): **no collision at any base, including 5 | b (5, 10, 15, 20)**. Shift (1,1): none at any base with
  5 ∤ b; one class at b = 20 (5 | b, spread 15 < 20). Shift (2,2): collisions from b = 7 on, every spread < b²
  (diameter holds). Mixed shifts (0,2), (2,0), (0,3), (3,0), (1,2), (2,1): collisions at many bases, e.g. b = 8
  (0,3), b = 12 (0,2), (2,0), (2,1), (1,2).
- **b = 64 … 200, 5 ∤ b, b ≢ 1 mod 5** (82 bases; `B/rig_large.py`, output `B/large_64_200.txt`): (W) in each
  base five windows of 20,000 consecutive roots (start of I_b, end, three random), records hashed: shift (0,0),
  (1,1), (0,1), (1,0): **0 collisions in all 82 bases**; (2,2): collisions in 54 bases (the classes b ≡ 2, 3 mod 5),
  882,191 classes, largest spread 131 < b²; (0,2) and (1,2): 27 bases; (2,0), (2,1): 27 bases; (3,3): all 82.
  (P) 30 random roots per base, each against partners n ± D for D = 1 … 3b, c·b^r (c = 1, 2, 3, b/2, 3b/4, b−1),
  b^r ± 1 and ⌊3b^r/4⌋ ± 0…2, r < L: 3,497,368 pairs, records compared at every shift (r, r) with b^r ≤ D:
  **0 violations** of rigid or diameter; also 0 collisions at the next shift up.
- **Collisions at the stated cutoffs: none anywhere.** Examples just below them (`B/ex.py`, verified to lie in
  I_b): b = 67, shift (2,2) (cutoffs 14, 27): n = 548242166610401428685587 and n + 1; b = 67, shift (0,2) (cutoffs
  12, 27): the same n and n + 34; b = 67, shift (2,0) (cutoffs 14, 25): 548242166610401428685588 and n + 22;
  b = 128, shift (2,2) (cutoffs 26, 51): 241352923850870274173319637657953310062784074373803108 and n + 1.
- **Size lemma** (4·max I_b < b^L, the only place b ≥ 64 enters the contributor's proof; `B/bound_400.txt`): fails
  at b = 4, 7, 8, 9, 13, 14, 19, 24, 29, 34, 39, 44, 49, 54, 59 (5 ∤ b), last failure 59, holds at 64 (64^(1/3) = 4
  exactly). So 64 is sharp for that lemma but not for rigidity.

## 4. The consequence for conjecture 1

Dan's conj1 (`Statements.lean`) is Q b 2 3 1 ≤ (b/2)(b/2−1)·Q b 2 3 0 for large b = 2^k, 4 ∤ k: the setting
(n², n³) of this PR (not the (n, n²) analogue counted in C1.1). Two roots of I_b at levels one and zero whose words
differ only by switching labels within their pairs at the same positions (positions agree, since the length split
is the same on I_b) have equal records, so they are equal by rigid, which contradicts their different levels;
the deduction is correct, and holds at every base with 5 ∤ b (my §2), not only from 64.

**Paragraph for the record.** On I_b (5 ∤ b) the pair-index word of a root, and even only its part at positions
≥ L−1 of n² and ≥ 2L−2 of n³, determines the root; so no level-one root becomes a level-zero root (or any other
root) by relabelling within pairs at fixed positions, and a proof of conjecture 1 by such local switching has
nothing to switch. It says nothing about the sizes of Q₀ and Q₁, about the ratio m(m−1)Q₀/Q₁, about switchings that
move letters between positions or pairs, or about aggregate models (in which the last labels are drawn as fresh
choices); conjecture 1 is as open as before.

## 5. Not checked; rule breaches

- Not checked: the Lean compile and axioms (referee A); the "decoder" section (31 live intervals) and
  `recover.py`'s measurements; bases above 200 by computation (covered by my proof); exhaustive search above b = 24;
  5 | b above 24 (the theorem excludes it; at 5 | b ≤ 20 there were no collisions at the stated cutoffs, and my
  proof does not cover 5 | b).
- Rule breach: the first detached launch wrote its PID file to `~/large.pid` on eventeo (outside
  `~/research/pr148-b/`) because `echo $!` ran outside the `cd`; I moved it into my directory within a minute and
  recorded the real PIDs (python 7401). The process finished normally. Nothing of mine is running on eventeo or
  ivory. Per the assignment, nothing written to the plan file.

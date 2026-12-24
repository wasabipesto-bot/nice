# Brief PE: the parity-equidistribution statement (PE) behind the tail law at b = 2q

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your report: `W3/TL-2Q-PE.md`; working files `W3/tl2q-pe/` (these names are fixed: they keep the files out of the
public copy). Rules: `TOOLS/IVORY-RULES.md` binds, and the section "Rules (all assignments)" of `W3/BRIEF.md` holds
word for word, with your id `tl2q-pe` (M4 folder `~/claude/w3-tl2q-pe/`, eventeo folder `~/research/w3-tl2q-pe/`,
hold file `~/research/keep-up.w3-tl2q-pe`). eventeo is full of Lean builds today: compute on the M4 if you can
(read the busy count in a call of its own before every start). Keep the report's "State and next step" section
current from the first half hour. Labels [P], [C], [J], [L] as in that section.

## Where this stands

Read `W3/TL-2Q.md` first (459 lines; unrefereed; a referee is reading it in parallel, and you do not wait for it).
Its notation is yours. In short: b = 2q, q ≥ 5 prime; T_k(2q) is the number of residues mod b^k whose square and
cube have 2k distinct low digits; M_k the model count. The outside paper's section 3 ("S3", steps as numbered in
`Z3/REFEREE-P2.md` §2.1; the paper's reading is `Z3/READING-PAPER.md`) proves T_k ≈ M_k for prime powers and fails
at 2q because frequencies with 2-power denominators survive the average over the free top block (Lemma F there).
Theorem R there conditions also on the 2-adic class of the new block and reduces the tail law at 2q to

  (PE)  Γ_{j,n} = ḡ_{j,n}·(1 + η_{j,n}),  η_{j,n} = o(1/log b) along the recursion,

where Γ_{j,n} averages, over the depth-j nodes v and their lifts s mod 2^n, the probability g_n(U(v); cl_n(v, s))
that a uniform pair of n-digit blocks IN THE 2-ADIC CLASS cl_n(v, s) continues the node, and ḡ_{j,n} is the same
without the class. (PE) is not proved. The author stopped at two routes (§3.4 the twin recursion, no contraction
estimate; §3.5 the z-average one scale down). In the data |η| is 10⁻³ to 10⁻⁴ from depth 3 on at n = 1, 2.

Why it matters: the tail law at b = 2q is the first step of an existence proof of nice numbers in bases that are
not prime powers (`Z12/CONSEQUENCES.md` §3, problem N3). Nothing of this kind is known.

## The assignment

Prove (PE), or the strongest part of it you can prove completely, or reduce it to one explicit inequality that is
strictly simpler than (PE) and say exactly why you stop there. A complete proof of a weaker but real statement
(for instance (PE) for every fixed n; or for n ≤ c·log b; or under a balance hypothesis on the letter sets that
you then prove for all but a negligible share of nodes at depths ≤ b^(1/2); or the tail law at 2q for k ≤ k₀(b)
with k₀ → ∞) is worth more than a sketch of the whole. You may re-choose S3's parameters (block lengths) if a
shorter block helps: S3 only needs the Fourier saving b^(−cm) to beat 4^d·e^(2d), so m of order d/log b may be
enough at large b; check it before you rely on it.

## Leads of the director (derived quickly, NOT checked: verify each before use, and say where one is wrong)

1. **The class is a binary residue of the previous block.** Let Z := ⌊N²/b^(j−M)⌋ and let V := Z mod b^M be the
   block of M square digits below depth j, as an integer in [0, b^M). Put κ := Z mod 2^(M+n). Then κ depends only
   on the node at depth j − M and on the 2-adic residue of the root; V ≡ κ (mod 2^M), so V = (κ mod 2^M) + 2^M·w
   with w ∈ [0, q^M); and the class of the next block is
     cl ≡ q^(−M)·(⌊κ/2^M⌋ − w)  (mod 2^n).
   The same for the cube. So, given the 2-adic data, the class at depth j is an affine function of w mod 2^n,
   where w is the "q-adic free part" of the previous block taken as an INTEGER. (Check: Z = V + b^M·c, and
   Z ≡ κ mod 2^(M+n).) Equivalently the extended block Ẑ := Z mod (b^M·2^n) is an affine function
   C(x) + (2x, 3x²)·ẑ of a free variable ẑ uniform in the same group, and (letters, class) = (digits of
   Ẑ mod b^M, ⌊Ẑ/b^M⌋).
2. **A two-block form without the tree.** Apply the proof of Theorem R to the extended block Ẑ (test function:
   the block's letters are admissible, times g_n of the enlarged letter set at the class ⌊Ẑ/b^M⌋; after the
   random-sign identity it is bounded by 1 for every sign pattern and every value of the auxiliary block). If the
   total-variation steps of S3 go through for the modulus b^M·2^n (they should: it divides a power of b), the main
   term becomes an average over the nodes x of depth j − M and their 2-adic classes κ of
     G(U; κ) := E_w [ 1(the digits of V₂, V₃ are distinct and outside U) · g_n(U ∪ digits; cl(κ, w)) ],
   w uniform in [0, q^M)², U = U(x). This is a statement about uniform integers and a FIXED letter set U: the
   joint law of the base-b digits of κ₀ + 2^M·w and of w mod 2^n. It is a "digits in two coprime bases" question
   (base q digits against binary digits of one integer).
3. **PE*(U): what should be true, and for which U.** For U adversarial modulo powers of 2 (say all used letters
   even and structured mod 4) the class is biased and G(U; κ) ≠ (class-free value): so the statement needs a
   balance hypothesis B(U) on the Fourier coefficients of U at frequencies a/2^h (and, for fine phases, at the
   real frequencies {b^t·a/2^(M+n)}). Expanding in characters of the class, the phase e(ζ·w/2^n) is e(θV) with
   θ = a/2^(M+n), and digit t of V sees the phase {b^t·θ} = a·q^t/2^(M+n−t): the orbit of θ under ×b mod 1. Changing
   the top digit alone within its parity class keeps V in its class mod 2^M and moves the phase by a 2-power root
   of unity of order ≥ 2. A free set of density ≥ 3/5 (depth ≤ b/5) has every such normalised coefficient
   ≤ (2j + O(2^h))/(b − 2j) ≤ 2/3 + small for 2^h ≤ b/10, and far smaller for a balanced U. The dependence of g_n
   on single letters is the difficulty (it is not a product over digits).
4. **Where the balance could come from.** Counts of nodes avoiding a prescribed set A (the tail law "with
   exclusions", the paper's section 4 at the low end; Theorem R covers a forbidden list verbatim) give, by
   averaging over random A inside a residue class S mod 2^h, the Laplace transform of |U(v) ∩ S| over the nodes.
   So a tail law with exclusions at lower depth with relative error o(1) gives concentration of every such count
   to about √b: an induction on depth in which the inductive statement is the tail law with exclusions (and with
   the 2-adic class). Whether the errors close over the O(log b) steps of the recursion is the question.
5. An invariant that may help with the unit nodes: on the dual line of §3.4 the surviving character is a function
   of I(v) := (R³ − 3R·ρ₂ + 2ρ₃)/b^j mod 2^n, with ρ₂ = R² mod b^j, ρ₃ = R³ mod b^j the integers formed by the
   letters (3R·⌊R²/b^j⌋ − 2⌊R³/b^j⌋; it does not depend on the lift).

These are leads, not results. If lead 1 or 2 is wrong the plan changes: say so early in the report.

## Computation (cheap, optional, to guide the proof)

The programs of `W3/tl2q/` (`tl.c`, `tlpe.c`) may be read and reused (say so). Useful tests: lead 1 on the exact
tree at b = 22, 26 (the class from the previous block's integer); G(U; κ) against its class-free value for random
balanced U and for adversarial U at small M, n; η_{j,n} for n = 3, 4 at b = 22, 26, 34.

## Hand back

One message in full sentences: what is proved (with the statement in full), what is computed, what is judgement,
the exact place where you stop and the inequality that is missing there, what was not covered, any slip against
the rules, what still runs and where. A claimed proof goes to an independent referee before anything is recorded.

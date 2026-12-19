# PR 100 (`contrib/lumen/box-descent/`), referee B (2026-12-19)

**Verdict: NOT REFUTED.** The structural steps (1)–(4) of the assignment were re-derived from scratch and hold; the
finite calculation that produces the table (`descent.py`, `offset.cpp`, `cap.py`: the margins μ*−O against μ₀,
the off-line cost, the group charges, the 7×5 table of left sides of (4), the equality cases of §5) was NOT
recomputed by me (referee A's part). No control contradicts the claim: every non-unit long end in the complete
data below 16,000,000 has its quadruple in the table, and 62,685 digits built above 16,000,000 to satisfy (1)
have no long end.

**Recordable statement (if A confirms the computation):** for every m ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4),
every digit x with g = gcd(m, x²) > 1, d = gcd(m, x³), J(x) or K(x) ≥ ⌈m/10⌉, and Q·x³/g = m·A + u with gcd(A, Q) = 1,
1 ≤ Q ≤ 64, 1 ≤ |u| ≤ 300: (g, d, Q, |u|) is in the table at the head of `PROOF.md` (175 triples (g, Q, t) after
forgetting d, including (4, 6, 12) for both d). For m > 38,400 the pair (Q, u) of a digit is unique (two pairs give
Q₂u₁ = Q₁u₂ exactly, then gcd(A, Q) = 1 forces Q₁ = Q₂), so the quadruple of a digit is well defined.

## Re-derivations (structural)

1. **Origin bound (2).** c: m/(3T) ≤ (20/3)·m/(m − 60) < 6.6670 < 6.68 for m ≥ M. C: H(ξ) ≤ 1/(π²aξ²) =
   0.20264…(1 + O(1/M)) ≤ .203. For j ≤ 4096: j|u|/(Qm) ≤ .0768/Q < 1/(2Q), so a non-multiple of Q has
   ‖jβ‖ ≥ 1/(2Q) and kernel ≤ (Q/T₀)²; a multiple j = lQ has ‖jβ‖ = lt/m ≤ .0768 ≤ 1/6, and sin(πz) ≥ 3z on [0, 1/6]
   (concavity, equality at 1/6) gives kernel ≤ (c/(lt))². The mass Σ_j H(j/g)²/g = 2a/3 = y₀ exactly (Poisson:
   the autocorrelation of the tent has support 2a < 1 < g), so w·y₀(Q/T₀)² covers all non-multiples (over-counts
   multiples and j = 0: safe); tail |j| > 4096: 2wC²g³Σj⁻⁴ ≤ 2wC²g³/(3·4096³). Min after summation is valid
   (Σ min ≤ min Σ). **Reuse of NB:** in `nonunit-box/PROOF.md` the failure of branch (i) and β enter only through
   `loss` in (1) (grep of §§2–5: no other use of β, 300 or the linear phase; §4 says so explicitly). Replacing `loss`
   by O is a drop-in; caps computed with μ₀ ≤ μ* − O are valid by monotonicity. Exceptional condition
   1/√r > ((L²+N²)d/M)^(1/4) is NB's α > A(i²+j²)^(1/4) with A = (d/M)^(1/4). Not rechecked: NB's own constants
   (cited from the reports of pull request 96 as stated there).
2. **Elimination.** U = X/g, B = x²/g: U² = x⁶/g² = gB³ (identity). F = Z/r | Z | m/g (g | d), so F | RB − 1 and
   F | L + nR give F | LB + n ((L + nR)B ≡ LB + n); Q²U² ≡ u² (F | m), so L³t² ≡ gQ²L³B³ ≡ −gQ²n³. (4) with M =
   16,000,000 ≤ m: dr·V < m means 0 < V < F = m/(dr) for n = +N, impossible; for n = −N, |V| < F forces V = 0. Also
   valid (needs m, not M/g). Tested on 4,001 real long-end digits (data below 10⁶), all coprime (L, n), 1 ≤ L ≤ 7,
   1 ≤ |n| ≤ 8: 309,582 tests, 3,422 with F > 1, 0 failures (`B/elim.py`). `Descent.lean` statements match the uses
   (`square` = F | LB + n; `eliminate` with signed t; `evenStep` for Q odd); not compiled by me.
3. **Groups.** Membership is defined from (Q, t) alone: in the group of (q₀, t₀), Q > q₀ or t > t₀ gives
   ‖jβ‖ > t₀/m for 1 ≤ j ≤ q₀ directly from (1) (non-multiples ≥ 1/(2Q); multiples lt/m); the upper bounds
   (Q, t ≤ previous q₀, t₀) are the definition of not being in an earlier group. **No circularity.** Separation
   argument re-derived: P′ − P = eDj with 1 ≤ |j| ≤ q₀/2; PV₁ − P′U₁ is an integer of size < 4B₁λ ≤ 1, hence 0;
   gcd(P, D) = 1 and P′ ≡ P (mod D) give D | V₁ − U₁, so ‖2jβ‖ < 4λ/D ≤ t₀/m with 1 ≤ 2|j| ≤ q₀: contradiction.
   Correct. The 35 table entries decompose as d·r·(L³t² + gN³Q²) at the group maxima with t rounded down to the
   step, all at L = N = 1 except (3,3) group 3 (L = 2); **14,617,908 = 27·108·(57² + 9·14²)**, (g, d) = (9, 27),
   group 5, L = N = 1, r = 108; next worst 7,873,200 = 27·9·(144² + 9·36²) ((9, 27), group 2). The caps r were not
   recomputed (A).
4. **§5.** Off-resonance distance ≥ 1/(2eQ) − |P|t/(eQm) ≥ 1/(4eQ) needs |P|t ≤ m/4: holds (≤ M/6). Q | σP from
   (7) with gcd(A, Q) = 1. "Drop 5 | gcd(Q, t)": 5 | Q, 5 | u, 5 ∤ m force 5 | A. Parity sieve at (4, 8), L = N = 1,
   t = 2Q: Q even ⇒ A, P (even D) odd, PA ≡ Q (mod 2Q) impossible; odd D: 2Q | PA ⇒ 2Q | P. Q odd: 2||x, 2^(a₀−1) |
   y³ ∓ 1 ⇒ y ≡ ±1 (mod 2^(a₀−1)) ⇒ y² ≡ 1 (mod 2^a₀) ⇒ R ≡ 1 (mod 2^(a₀−2)), v₂(F) ≤ a₀ − 3 ⇒ v even ⇒ P even ⇒
   2Q | P. Correct; tested on all 13,104 (4, 8, 1, 2) long-end digits below 10⁶ (R ≡ 1 mod 2^(a₀−2): 0 failures,
   `B/parity.py`). The zero-polynomial family at g = 4 is t = 2Q (L = N = 1): (5, 10) is dropped by 5 | gcd; (6, 12)
   is the one the charge does not exclude; I did not recompute why (7, 14), (8, 16), … are excluded (A).

## Controls from the definitions (item 6)

Own program `B/ends.c` (J, K from the [C12] definitions: long division for the high digits, b-adic recursion
for the low digits, 128-bit). Validated against `elines_1001_1e6.txt`: 45 bases with ALL digits (40 random
b ≤ 40,000 and 1005, 1294, 1757, 1865, 1965): the set of long ends identical; 3,000 random listed values: equal.

**Below 16,000,000.** `elines_1001_1e6.txt`: 46,319 distinct digits; 528 at m ≡ 2 (mod 4) set aside; every other
one has exactly one pair (Q, u) and **all quadruples are in the table**: (4,4,1,2) 27,315; (4,8,1,2) 13,104;
(3,3,1,3) 2,156; (4,4,1,4) 2,116; (9,9,2,3) 1,073; (9,27,1,3) 12; (9,9,1,3) 10; (4,8,2,4) 1; and four non-class
ends, all at m < 2,000: (3,3,1,6) at m = 1293 (x = 81), (4,4,1,6) at 1756 (954) and 1964 (1930), (4,8,1,6) at 1864
(1794) (these are residual triples of pull request 102). Exact run 10⁶ < b ≤ 1.6·10⁷: only the class summary is on
ivory (`ends_by_class.txt`, per-digit E lines not available): five classes (4;1;8), (3;1;9), (4;1;16), (9;2;27),
(9;1;27) = (g, Q, t) (4,1,2), (3,1,3), (4,1,4), (9,2,3), (9,1,3), all in the table for every admissible d (by
uniqueness of (Q, u) the class is the digit's pair). Caveat: that run lists ends ≥ ⌈L/2⌉, which can exceed
⌈m/10⌉ by 1.

**Above 16,000,000** (M4, `B/gen.py`: digits solving Q·x³ ≡ g·u (mod g·m) by Hensel lifting at 2, 3, 7 and cube
roots mod P, at m = h·P (P prime; h ∈ {3,12,21,24,48; 4,12,28,36,44; 8,16,24,32,56,72; 7,21,28,56,63; 8,24,56,72,88;
9,36,63,72,99; 27,81,108,189,243}) and smooth m = 2^a3^b7^c; 70 % of moduli in [1.6·10⁷, 4·10⁷], 20 % to 2·10⁸,
10 % to 10⁹; both signs of u; gcd conditions and gcd(A, Q) = 1 checked exactly). Positive control: class triples
give long ends at 4P and 8P (4 of 371, up to .125m), so the construction reaches the resonant digits.
- **Outside the table:** 30,014 digits at 6,556 bases, 202 quadruples (first t beyond each row bound and the next;
  Q beyond the row length; Q = 16, 32, 64; zero-polynomial lines L³t² = gN³Q² outside the table): **0 long ends**;
  longest end .02351m ((8,8,1,32), m = 34,354,808 = 8·4,294,351).
- **Inside, non-class:** 32,671 digits at 11,731 bases, 130 quadruples (106 of the 164 non-class triples, plus
  (4,6,12) at both d): **0 long ends**. Longest .08316m: **(4,4,1,6), m = 30,245,636 = 4·7,561,409, x = 24,798,050,
  K = 2,515,216**; next (9,2,9) .0618m, (8,2,8) .0617m, (7,2,7) .0613m, (4,1,8) .0613m, (3,1,6) .0555m; (9,4,3)
  .0368m (468 digits). (4,6,12): longest .0004m.
- The targets with no constructed digit (107 outside, 58 inside, e.g. (4,8,1,8), (9,27,1,9), (7,7,4,14), (8,8,2,16))
  are, in every case I worked out, impossible by a congruence (u ≡ 2Q·y³ mod 8 at (4, 8); u ≡ ±3Q mod 27 at
  (9, 27); A even when Q is even at g = 7, 8) — not proved for all of them.

## Not checked

The whole finite computation (A); NB's constants and caps; §3's bound (6) and the weight bounds E(z), p; why (7,14),
(8,16), … at g = 4 fall below (5). `Descent.lean` not compiled (B does not compile). Per-digit data of the exact run
above 10⁶ (not on ivory). Contributed programs read in part, not run.

Rule breaches: none. Machines: ivory only for writing and three runs of a few seconds (niced, capped); M4 in
`~/claude/contrib-check-pr100-b/`, at most two processes at `nice -n 19`; nothing of mine left running on either.

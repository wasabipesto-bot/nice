# C4AP-REF: first derivation, written before reading `W3/C4-AP.md` (directory created 2026-12-27 15:29 UTC by `date -u`; this page written right after)

Sources read for this page only: the pinned `Statements.lean` (lines 63–122), `W3/C4-PROVE.md` §1 (Lemma 1.1),
`W3/C4-Q.md` §1 and §3 (Lemma S, families, Theorem P, Proposition F, the twins remark), the author's brief.

## The objects, in my words

b ≥ 7, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋ ≥ 1, e = L − 2s ∈ {0,1}, B = b^s, U = b^(s+e). Valid lists: X, Y without repeats,
U/b ≤ x < U, 0 ≤ y < B. n = xB + y has exactly L digits.

- E(y): the s lowest digits of y², then the s lowest digits of y³ (zeros included; 2s labels). They equal those of n²,
  n³ because n ≡ y (mod B).
- D(x): `commonTop` of (xB)², (xB+B−1)² (at most s digits, top first, none if the lengths differ), then the same for
  the cubes. Depends on x alone.
- Window: the s digits of n³ at positions L, …, L+s−1, i.e. the base-b digits of W = ⌊n³/b^L⌋ mod B.
- `JoinPasses b x y`: n ∈ A_b (λ(n) = len n² + len n³ = b, and n² + n³ ≡ b(b−1)/2 mod b−1, n < b^L), the list
  E(y) ++ D(x) has no repeat, and no label of it is a window digit. By Lemma 1.1 of C4-PROVE: (i) n in the length band,
  (ii) (x+y) mod (b−1) ∈ R_b, (iii) D, E without repeats and disjoint, (iv) no forced label in the window.
- Separated family (C4-Q §3): x ≡ 0 mod Mx, y ≡ 0 mod My with the valuation conditions; then the window is win(y), the
  digits L.. of y³, which is ⌊y³/b^L⌋ (y³ < b^(3s) ≤ b^(L+s)). "Zero window": y³ < b^L, i.e. win(y) = 0^s.

## Lemma FZ, my own attempt

Claim: if s ≥ 1, U/b ≤ x < U and b^a | x with 2a ≥ s+e+2, then 0 ∈ D(x) (in the square part).
Write x = b^a·x′, 1 ≤ x′ < b^(s+e−a). (xB)² = x′²·b^(2a+2s) has zeros at positions < 2a+2s. The increment
d = (xB+B−1)² − (xB)² = (B−1)(2xB+B−1) < B²(2x+1) ≤ 2B²U = 2b^(3s+e) < b^(3s+e+1). Since 2a ≥ s+e+1,
d < b^(2a+2s): adding d makes no carry into position 2a+2s, so the two squares have the same length and the same
digits at every position ≥ 3s+e+1 (d has zero digits there); at positions 3s+e+1, …, 2a+2s−1 both digits are 0, a
nonempty range iff 2a ≥ s+e+2. The common prefix therefore reaches position 2a+2s−1. It lies among the top s digits
iff len(x′²) ≤ s−1; len(x′²) ≤ 2(s+e−a) ≤ s+e−2 ≤ s−1. So digit 0 is in the square part of D(x). ∎ (my proof)

Boundary 2a = s+e+1: the zero range above is empty; position 3s+e of d is 0 or 1 (d ≈ 2x·B², so ≈ 2x/U), so a zero
may still be forced for x < U/2 roughly (when e = 0, len x′² ≤ s−1 still puts it in the cap). So FZ is sufficient,
not sharp; I expect counterexamples at 2a = s+e+1 for x near U and none at 2a = s+e+2.

## Can a suffix class have window 0^s and one common E-list?

"Class" = twins: y, y′ with y² ≡ y′², y³ ≡ y′³ (mod B), hence one E-list. In a family with My = ∏ p^γ_p, if every prime
of b except those of one factor P₁ has 2γ_p ≥ s·a_p, then y², y³ ≡ 0 modulo the complementary part of B and E(y)
depends only on y mod P₁^s, i.e. on η = y/My modulo P₁^s (when gcd(My, P₁) = 1). The class meets the zero window
y < b^(L/3) = b^((2s+e)/3) in about b^((2s+e)/3)/(My·P₁^s) points. Two-part b = PQ: the separation conditions force
γ_Q ≳ 3s/4 if x keeps a small Q-power (and x must keep one: by FZ, b^a | x with 2a ≥ s+e+2 kills every prefix), so
My·P^s ≥ Q^(3s/4)P^s > b^(2s/3): at most one suffix per class in the window (expected content of Lemma 2P). Three
parts b = P₁P₂Q: let Q carry the small x-exponent (α_Q ≈ (s+e+1)/2, γ_Q ≈ 3s/4), P₂ carry γ = ⌈s/2⌉ and α ≥ s+e,
P₁ carry γ = 0, α = 2s+e. Then My·P₁^s ≈ Q^(3s/4)P₂^(s/2)P₁^s, below b^(2s/3) iff roughly P₁²·Q^(1/2) < P₂: so yes,
when P₂ is the large part and P₁ < b^(1/6)-ish. Inside the zero window the pair condition is then
0 ∉ D(x) and set(D(x)) ∩ E₀ = ∅ with ONE list E₀ for all of Y: Y needs only (Y0)-type facts (E₀ has 2s distinct
nonzero labels; residue, aliveness), and X needs a count of prefixes with D(x) duplicate-free avoiding E₀ ∪ {0}, in
the band I, in one residue class mod b−1. The X side has U/Mx ≈ Q^(s/2+e)/P₁^s entries: needs Q > P₁².

Points I will check against the report: (1) the residue clause: Y's members differ by multiples of My·P₁^s, so their
residues mod b−1 vary; Y must be cut to one residue (or X's residue set must fit all of Y's). (2) Aliveness of y: 0 ∉
E(y) needs P₁ ∤ y (bottom digit of y² is a multiple of P₂Q), and higher digits nonzero is a real condition, not
automatic. (3) A forced 0 or repeat in D(x) from the large P₁, P₂ powers in x: positions of x³ below 3a are zero, but
D's cube part sits near positions ≥ 2(s+e), so for large s it should not be hit; this needs a test, not faith.
(4) The window being 0^s needs y³ < b^L exactly, and Lemma S's conditions for the pair, not only for y.

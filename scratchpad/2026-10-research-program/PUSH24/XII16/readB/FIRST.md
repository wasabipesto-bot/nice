# XII-16 reading B: first notes, from the statements alone (§0–§2 of PROOF.md read; nothing after)

## What Corollary 12 needs logically

Claim: m = b − 1 ≥ 2·10¹⁷, m₆ := m/(2^{v₂}3^{v₃}) > 31,886 ⇒ base b has no nice [a]^u[c]^v (u, v ≥ 1, a ≠ c, a ≠ 0).

Chain I expect:
1. **[V]**: 5 | m or m ≡ 2 (mod 4) ⇒ no nice number at all. Unconditional on size; removes these m entirely.
2. **[C12] ⇒ end-passing pair needs a long end.** If nice, u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c), so
   K(a) + J(c) ≥ L, hence max(K(a), J(c)) ≥ ⌈L/2⌉ ≥ (m + 1)/10 > m/10, i.e. ≥ ⌊m/10⌋ + 1 ≥ ⌈m/10⌉.
   So the bar ⌈m/10⌉ is enough (my own derivation; no slack needed). The long-end digit can be a (K) or c (J).
   Edge digits: c = 0 (J = 0 ⇒ K(a) ≥ L, impossible since K ≤ L − 1); c = m (J ≤ 1 ⇒ K(a) ≥ L − 1 — still a long
   end of a, handled by the general case); a = m (K = 2 ⇒ J(c) ≥ L − 2 long). So x ∈ {1, …, m − 1} suffices for
   the digit carrying the long end, provided the long-end theorems cover all such x.
3. **[S](b)**: gcd(x, m) = 1 ⇒ no long end (m ≥ 2·10¹⁷). **[S](a)**: otherwise g = gcd(x², m) ≥ 2 and x lies in one
   of 15 classes (needs m ≥ 10¹⁶).
4. **Theorem L** (5 ∤ m, m ≢ 2 mod 4): a long-end class digit forces m ∈ {3P, 4P, 8P, 9P} (P prime) or m heavy-smooth.
5. **Cofactor theorems** [C3], [C4], [C8], [C9]: no nice two-run number at m = 3P, 4P, 8P, 9P, P ≥ their thresholds
   (P ≥ 2.2·10¹⁶ here, far above 4.8·10⁶ etc.).

Complete case split of all m ≥ 2·10¹⁷:
- 5 | m or m ≡ 2 (mod 4): [V].
- else m ∈ {3P, 4P, 8P, 9P}: cofactor theorem (no nice two-run number, whatever the ends).
- else m heavy-smooth: excluded from the statement.
- else: Theorem L ⇒ no long end ⇒ by step 2 no end-passing pair ⇒ no nice two-run number.

## Where it is likely to leak

- **Theorem L's list vs. the cofactor theorems**: e.g. m = 3P with 3P ≡ 2 (mod 4)? 3P is odd, fine. 4P: 4 | m, 4P ≢ 2.
  8P, 9P fine. Is Theorem L's "P prime" exactly the cofactor theorems' "P prime"? Shapes like m = 3·P with P = 3·P′
  (i.e. 9P′) or 4P with P = 2 (impossible at size): check that G·P with G not in the list but m also equal to G′·P′
  is covered.
- **A cofactor theorem with an extra hypothesis**: [C3] = C12.16 Theorem C needs (H); (H) from C12.15 Theorem E
  "for every prime M ≥ 631": must check the statement covers 𝒦₃(3M) as used in (H) and the inequality
  ⌈13m/100⌉ − 1 ≤ L − ⌈7m/100⌉ (L ≈ 0.2m: 0.2m − 0.07m = 0.13m — tight! Must check the rounding exactly).
  [C4], [C8], [C9]: check they are about all two-run numbers, not only class digits or one end.
- **Digits with an end just below ⌈m/10⌉**: not an issue by step 2 (one end must reach ⌈m/10⌉).
- **The one-run case**: not a two-run number (a ≠ c); not in conjecture 12's scope. a = 0 excluded (leading digit).
- **5 | m, m ≡ 2 (mod 4)**: [V] — check its statement is unconditional on size and on run shape.
- **"P not prime but almost"**: m = 3·P₁P₂ with P₁P₂ semiprime: must have no long end by Theorem L. This is the
  most likely place for Theorem L to be wrong (walls for a composite N; Proposition 6 claims no size condition).
- **Heavy-smooth cut-offs**: m = 2^e·3^f·H with H just above the cut-off — the statement claims no long end from
  2·10¹⁷. At computable sizes such m could have long ends; the argument must explain why that stops.
- **[S](a) needs m ≥ 10¹⁶ and [S](b) 2·10¹⁷**: fine at the threshold 2·10¹⁷.
- Digits x with gcd(x, m) > 1 but g = gcd(x², m) giving a class with Q, τ where the walls' parity condition fails
  (q·D even ⇒ no type H; N₀ not prime to 2u ⇒ variant).

## What a counterexample to each layer would look like

- Prop 4 / Cor 5 / Prop 6: an integer wall s (meeting the hypotheses: N | E(s), size condition) with the promised pairs
  of positions all carrying distinct cube digits.
- Theorem B′: a class digit at some m with J(x) or K(x) above the bound N₀·(½ or 1) + 6(4|τ|+1)QD (+6), for an
  admissible D.
- Theorem L: m ≥ 2·10¹⁷ outside the list with a long-end digit — not computable; at computable sizes test the shape:
  long ends at m outside the list where the argument should already bite (Theorem L₀ from 1.02·10¹⁰).
- Theorem P / Corollary 12: a nice two-run number at such m — not computable; logical gaps only.

# X3 notes: carries as a finite machine (2026-12-12, 02:41–02:50 UTC)

Labels: **[P]** proved or plain computation, **[M]** measured, **[J]** judged, **[L]** literature from memory
(no network in this round; not re-checked). Scripts and outputs are in this directory.

## 0. What the lens could still mean

The exact carry state is closed: two suffixes never share an exact future (the cross term 2·a·N), so an exact
DP over positions is the enumeration (`2026-08-carry-ladder/RESULTS.md`: live/dsig ≈ 1.00). Truncated
inclusion–exclusion is closed by the identity of A2 I3. What remains is a **relaxed** machine: a compressed
state from which a sound bound U(T) ≥ #nice(T) for a subtree T can be computed, with U(T) = 0 on subtrees the
tree has not yet killed. A relaxation of "the output digits are a permutation of 0…b−1" with a finite state is
of one of two kinds, and I tested both.

## 1. Set-valued domains + Hall (E1, E2, E3)

**The one piece of structure [P].** By the digit recursion (BLUEPRINT-6 D4.10), for a low-tree node N (k digits)
and n = N + d·b^k + …, digit k of n² is (c₂ + 2a₀d) mod b and digit k of n³ is (c₃ + 3a₀²d) mod b. Over the
subtree they therefore range over the cosets c₂ + g₂ℤ_b and c₃ + g₃ℤ_b, g₂ = gcd(2a₀, b), g₃ = gcd(3a₀², b): a
partial certificate one position beyond the node, fixed by N alone. It is not a repeat among certified digits,
so the view model of ROUND3 does not count it: a node (or a pair) dies when a coset lies inside the certified
set. Checked against direct enumeration of all b children on every node at b ≤ 24 (E2: 0 failures). One
position further (digit k + 1) the domains are full: b = 10, 16, 18, 20, 22 every node; b = 64 6/6 sampled
nodes; b = 65 11/12 (one cube domain of 25). Coset size 1 (b | 2a₀ or b | 3a₀²) is a ramified extra certified
digit, the BX.1 exception (seen at b = 12, 21, 24; impossible at b = 64, 65 for live a₀).

**Small bases, exact walk of the low tree [M]** (`e1_domains.py`, `e2_breakdown.py`, `out_e1.txt`,
`out_e2_exact.txt`). Fraction of surviving nodes killed at depth k by the coset test (HALL1), by adding the
digit-(k+1) domains (HALL2), and by the exact one-level look-ahead (LOOK1, the best any relaxation of position k
can do; it costs b child evaluations):

| b | k | nodes | HALL1 | HALL2 | LOOK1 | kind |
|---|---|---|---|---|---|---|
| 12 | 2 | 45 | 0.133 | 0.178 | 0.133 | coset |
| 16 | 4 | 5,155 | 0.044 | 0.044 | 0.119 | coset (4,4) |
| 18 | 5 | 46,424 | 0.089 (E2) | – | – | coset (9,3) |
| 20 | 4 | 25,118 | 0.030 | 0.030 | 0.086 | coset (5,5) |
| 21 | 4 | 36,900 | 0.031 (E2) | – | – | 0.030 ramified |
| 22 | 3 | 4,171 | 0.000 | 0.000 | 0.004 | none (cosets 11, 22) |
| 24 | 3 | 4,883 | 0.074 | 0.075 | 0.085 | 0.022 ramified + 0.053 coset |

HALL2 adds nothing over HALL1 beyond b = 12: the second position's domain is full. The kill rate is
≈ (certified density)^(coset size) × (share of nodes with that coset), so it depends on the small prime powers
of b and vanishes for bases whose a₀-classes have only large cosets (b = 22).

**Production bases [M under the uniform model for the high side]** (`e3_b64.py`, `out_e3.txt`; 2×10⁵ draws,
k = 5 and 8). Coset classes of live low nodes: b = 64: (8, 4) for a₀ ≡ 4 (mod 8), share 0.15; (16, 16) share
0.29; (32, 64) share 0.56. b = 65: (5, 5) for 13 | a₀, share 0.055; (13, 13) share 0.18; full otherwise.
Kill rate on low-list nodes alone: 1.2×10⁻⁴ (b64, k = 5), 5×10⁻⁴ (k = 8); 2×10⁻⁵ / 2×10⁻⁴ (b65). Kill rate on
surviving pairs, with 37 certified digits per pair (ROUND3) modelled as the node's 2k digits plus uniform
others: **0.018 at b = 64, 0.0063–0.0069 at b = 65.** That is ×1.02 on the pair term at best, and the test is a
subset test (coset ⊆ mask_low ∪ mask_high), not the join's AND, so it costs about as much as it saves.
Not checked whether the search already applies it; at this size it does not matter.

## 2. Moment / class-count states (E4)

**Certified digits [P].** If the certified digits are distinct, every statistic Σf(d) of the remaining digits
of a nice member is fixed (they are the complement), so a moment state of certified digits is implied by
distinctness and prunes nothing extra.

**Uncertified digits, statistic given for free [M]** (`e4_moments.py`, `out_e4.txt`, every n with
ℓ(n²) + ℓ(n³) = b; bases 16 and 21 have no such n). A moment machine can prune a node only if no member's
uncertified digits attain the required Σd, Σd², #odd. Computed by brute force, i.e. as if the machine were
free:

| b, k | nodes | members | prunable by Σd | by #odd | by Σd² | joint | members passing joint |
|---|---|---|---|---|---|---|---|
| 20, 2 | 229 | 57,856 | 0 | 0 | 182 | 219 | 10 (1.7×10⁻⁴) |
| 22, 2 | 302 | 263,402 | 0 | 0 | 191 | 261 | 45 (1.7×10⁻⁴) |
| 20, 3 | 2,740 | 34,627 | 1,819 | 253 | 2,706 | 2,733 | 7 |

The coarse statistics (Σd, #odd) prune no node once nodes hold a few hundred members; Σd² prunes only because it
is a point constraint with spread ≫ members per node, i.e. it acts as a hash of the complete n, and it stops
pruning as subtrees grow (at b = 64 a subtree holds 10¹⁰ and more members). Its selectivity (≈ 2×10⁻⁴ per n)
is real but is a test on complete n, not a subtree certificate: getting the attained set of Σd² over a subtree
without listing it is a restricted-digit-statistic count, the Gelfond/Ryser problem of BX.3 and X4.

**No finite machine carries these statistics [P/L].** The only digit functionals of n² that a finite automaton
reading the digits of n computes are functions of n modulo a fixed m (the b^r ± 1 families: Σd mod b − 1,
alternating sums mod b + 1), already used and closed (A2, ledger "b^r ± 1 invariants"). Already the parity of
the binary digit sum along squares, t(n²), is normal [L: Drmota–Mauduit–Rivat, normality along squares], hence
not the output of any finite automaton; the integer Σd or Σd² of n²'s digits cannot be either.

## 3. Verdict: **fails**

Kill criterion (SKETCH): coset/class Hall < 5 % of the surviving nodes at every base, shrinking with b, and
domains full past one position. Met: 0–9 % of nodes at bases 12–24 depending on b's small prime powers, 0 % at
b = 22, ≤ 5×10⁻⁴ of low-list nodes and 1.8 % (b64) / 0.7 % (b65) of surviving pairs under the model.

**For the dead-ends file:**

> **Carries as a finite machine, relaxed** (PUSH24 X3, 2026-12-12): a compressed state for a subtree (output
> digit domains + Hall, or moment/class counts) instead of the exact carry state. [P/M] The only domain
> information beyond a tree node is that the next digit of n² (n³) lies in a coset of gcd(2a₀, b) (gcd(3a₀², b))
> fixed by the node; one position further the domains are full; coset kills remove 1.8 % of surviving pairs at
> base 64 and 0.7 % at 65 (model) and nothing at squarefree bases with large factors. Moments of certified
> digits are implied by distinctness, and moments of uncertified digits have no finite machine (already t(n²) is
> normal): given for free they act as a hash of the complete n, not as a subtree certificate.

What stays proved and possibly useful elsewhere: the coset statement (exact, any depth), and the per-class
shares above (b64: a₀ ≡ 4 mod 8 carries 15 % of live low nodes with cube cosets of size 4).

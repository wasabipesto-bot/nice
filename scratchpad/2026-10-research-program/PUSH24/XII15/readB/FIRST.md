# XII-15 reading B: first notes, written from the statement alone (before reading §2–§13)

## The statement in my words

b ≥ 3, m = b − 1, L = ⌈b/5⌉, h = ⌈m/10⌉. For a digit 1 ≤ x ≤ m − 1: g = gcd(x², m), so v_p(g) = min(2v_p(x), v_p(m))
for every p. J(x) = largest v ≤ L − 1 with the low v b-adic digits of x²/m² and of −x³/m³ all 2v distinct;
K(x) = max(7, largest u ≤ L − 1 with the forced high digits (z₂+1 … u−3 of (x/m)², z₃+1 … u−4 of (x/m)³) distinct).

(a) ∀ m ≥ 10¹⁶ ∀ x with g ≥ 2 and max(J, K) ≥ h: g ≤ 9, ∃ Q ≥ 1, A, τ ≠ 0 with Qx³ = gmA + τ, gcd(Q, A) = 1,
2Q + |τ|/g ≤ 10, and (g; Q; |τ|) in the 15-class table.
(b) ∀ m ≥ 2·10¹⁷ ∀ x with g = 1: J, K < h.
(c) ∀ m ≥ 10²⁰ ∀ x with g ≥ 2 and an end ≥ ⌈3m/40⌉: g ≤ 12, 2Q + |τ|/g ≤ 13, one of 25 classes.

## What the theorem must control

- The low square digits are y_k = N_k + [N_k ≥ s], N_k = [(k+1)s − q₂ − 1]_m: an arithmetic progression of step s
  mod m, period M = m/g in k. So the square digits alone allow an end up to about M + 1 (low) or M + 4 (high).
  **Hence g ≤ 9 cannot come from the squares alone at g = 10**: M + 1 = m/10 + 1 ≥ ⌈m/10⌉. g = 10 is possible
  exactly when v₂(m) = v₅(m) = 1 (m ≡ 10 mod 20 with 25 ∤ m), x = 10y. g ≥ 11 is excluded by the squares alone
  (m/11 + 5 < m/10 for m > 550). So the first thing to look for: where is g = 10 excluded, and is it?
- Then 2v ≈ m/5 values among b must be distinct; random digits collide after ~√b positions. So a long end needs
  the cube sequence D(k) (a quadratic phase X·C(k,2)/m plus a linear drift) to avoid the square progression for
  m/10 steps: this is an equidistribution statement for the pair (square address, cube address) on a torus, uniform
  in m and x. The proof must show that unless x³ is close (mod g·m) to a small rational multiple, the cube digits
  hit the square progression's values inside m/10 steps.

## Where I expect a proof of this shape to be fragile

1. Quadratic Gauss sums with denominator r where gcd(r, m) > 1, r ≡ 2 mod 4 (the sum vanishes) or 4 | r (half-
   integer shifts η): a bound |c_t| = r^(−1/2) asserted for every r is right for the shifted expansion, but the
   *number* of modes and the location of the frequencies (t + η)/r can be off by a factor 2.
2. "All small-denominator modes on one line": a 2-D lattice argument (determinant) – if there are zero or one
   small modes the line is undefined; if the line's direction has large entries the projection is useless.
3. Projection as an averaging: the weight must be non-negative and of total mass 1; a Fejér kernel is, a
   Dirichlet kernel is not.
4. Linear phases "for free": a linear phase in k changes the frequency of every mode; fine for a sup over shifts,
   not fine if a specific frequency (zero) is needed.
5. x sharing factors with m: R·s ≡ g (mod m), M = m/g; when g is not squarefree (4, 8, 9) the lift from M to m
   and the factor g in τ need care (Lemma G: g·rad(g) | τ — test).
6. Boundary of windows: the digit cells ⌊b z⌋ with b = m + 1 (one cell has width 1/b too much); the digit m
   itself; carries at y₁ when b | x²; z₂, z₃ leading zeros.
7. Unit digits: the claimed exceptional set 𝔈(m) of ≤ 18 digits; a finite table "17,656 classes" whose
   correctness must be re-derived.
8. Ledger: thresholds 10¹⁶, 2·10¹⁷ with "margin 5 %": any factor-2 slip in a Gauss sum or kernel norm moves them.

## What a counterexample would look like

- (a) at small m (thresholds are far above computable m, so a small-m failure is only evidence, not a refutation):
  a long end with g = 10, or with g ≤ 9 but no (Q, τ) with 2Q + |τ|/g ≤ 10, or a class outside the 15.
  If small-m data show such ends with a frequency that does not decay with m, that is a real warning.
- (b): a unit digit with a long end at large m: candidates are digits with x³ ≡ small (mod m), x ≡ ±1 + a·m/h,
  cube roots of ±1, ±8 mod m, digits with x² ≡ small. A family whose end grows like c·m would refute (b).
- Statement-level: a digit in one of the 15 classes with a SHORT end is not a counterexample (the theorem is only
  necessary) but measures how sharp it is.

## Tests planned

T1 own exact J/K from definitions (long division, b-adic iteration), cross-checked on the data file.
T2 every line of `XII11/data/elines_1001_1e6.txt`: g, minimal (Q, τ) search over Q ≤ 6, class membership;
   g = 10 lines; unit-digit lines.
T3 adversarial m beyond 10⁶ (exact, C): all non-unit digits of selected m (highly composite, 2^e, 3^e, m ≡ 10 mod 20).
T4 the 𝔈(m) digits and other structured unit digits at m up to ~10¹²: first collision position.
T5 the ledger lines, recomputed.

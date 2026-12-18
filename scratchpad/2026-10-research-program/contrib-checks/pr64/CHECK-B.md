# PR 64 (`four-sixteenth`, issue 63, XII16 O2): referee B (written 2026-12-18 05:47 UTC)

## Verdict

**PROVED AS STATED** (on the analytic side, provided XII15's Lemmas A, B, C, D, H, R′, Proposition 2 and the
proofs of Propositions 3 and 7 are correct as checked in `XII15/READING-A.md`, `READING-B.md`; the R = 1, 7 interval
table I did NOT recompute: that is referee A's line; I checked why a finite table covers every m). No gap found.
Two remarks on presentation, none affecting the result.

## Recordable statement

For every m = b − 1 ≥ 10¹⁶ and every digit 1 ≤ x < m with gcd(x², m) = 4 and x³ = 2mA + 8ε, A odd, ε = ±1
(the class (4; 2; 16)), J(x) < m/16 + 100√m and K(x) < m/16 + 100√m. No condition on the odd part of m, on
v₂(m), or on 5 | m. Hence this class has no end ≥ ⌈m/10⌉ for m ≥ 10¹⁶ (XII16 O2 closed from 10¹⁶; it removes
(4; 2; 16) from Theorem L's table). The √m term is necessary in this form (controls below), the constant 100 is not
sharp (data: ≤ 2.34).

## What I derived myself, then compared

1. **Shape.** 4 | m; v₂(m) = 2 ⟹ v₂(x) ≥ 2, v₂(m) ≥ 3 ⟹ v₂(x) = 1; with M = m/4, x = 2y the class is
   y³ ≡ M + ε (mod 2M), gcd(y, M) = 1 (I enumerate this way); x = m/2 + 2ε is ALWAYS a class digit (A = M² ± 3M + 3
   odd). In the proof's terms this is R = 1, h = 1; it is the digit that really reaches m/16.
2. **§1.2 arithmetic** (all re-derived): v₂(y − ε) = v₂(M) because y² + εy + 1 is odd, so R, h odd;
   m | 4r(X − 4x) ⟺ M | 8r(y³ − y) ⟺ M | 8r(y − ε) (y³ ≡ ε mod M), so R | r; RA = h(y² + εy + 1) with
   y² + εy + 1 = h²P² + 3εhP + 3; 9 ∤ z² + z + 1 and z² + z + 1 has no root mod 5, so R ∈ {1, 3, 7} ∪ {R ≥ 13};
   R = 3 forces 3 | P (so 18 | m). IX ≡ 4x (mod m) ✓. Resultant: Q³τ(l³τ² + n³Q²g³) = 2¹⁵(l³ + n³), bound
   4.5·10⁸ < m ⟹ l = −n ✓; r ≤ N₀² (I get N₀ = 17.33 at 10¹⁶, so r ≤ 300; the text's 361 is safe).
3. **Fourier step at the bar 1/16.** The bar enters only through ι (U's support inside the address arc of Lemma B(d),
   length g(E − 5)/m ≥ g(1/16 − 5/m)), α₁ (Prop. 2's proof: (k₂ − k₁)/m ≥ α − 2ρ − 9/m) and Lemma H (g·t̄₀ =
   1 − 4α₁ + 8/m); I checked those three places in XII15's proofs. No classification at m/10 is used: the class is
   a hypothesis and passes 1–2 are not needed. Using 1 − P as a trapezoid of integral 1 − p (valid: v ≤ 1 − p) and
   a + S₀ ≤ √(a/v), the ledger holds. Own exact recomputation (`B/ledger.py`, `ledger.out`): all conditions hold,
   μ′ ≥ 0.0305 at 10¹⁶ (S_{1/2} ≤ 11.10), N₀ < 19 still at 5.5·10¹⁵. The threshold 10¹⁶ is in fact bound by the
   sweep (H/N < 1/380 with H = 2·361²: m ≥ 9.8·10¹⁵), not by the Fourier step.
4. **§2 sweep, (2), (3).** Identity F(k) ≡ U(k) + {f} + δ(k) re-derived (2A/m = h²(hP + 3ε)/(2R²) + 6h/(Rm));
   increments, their sign ε, the bounds 8iH² ≤ |Δ| < 9HN and the span 4(N − H)(N − 2H) > m checked; U mod 4R is
   constant on k ≡ k₀ (mod H) (depends on k mod 2R only). Window membership for κ = 0 and κ = λ/16 ✓.
5. **§3 two cubes** (R = 3 with T = 9, R ≥ 13 with T = R): F(k + d) − F(k) ≡ 2d(2ε(2k + d − 1) + A) + 8εd/m
   (mod m), so a digit shift 4εb/(Tm) ≤ 0.445 and the [.47, .53] target suffices; 9H/N ≤ 0.0235. **Exact test**
   (`B/gaptest.py`, own digits, high end by long division via b^k mod m³): 103,309 pairs (k, k + d) with the
   congruence and phase in [.47, .53], both orientations, R = 3 and every R from 13 to 1,693 occurring at
   m ∈ [10⁵, 1.16·10⁵]: **0 failures**.
6. **§4 squares** (R = 1, 7): s = 4(w₀P + 1), off, cut, start, |B − m(h/2R)²| ≤ 5 and "N_p advances by 4R per R
   steps" re-derived from XII5 Lemma 1. **Why the table covers every m:** every quantity in the arc test (start,
   cut₀, {f}, U(k₀) mod 4R, off + p₀s mod 4R) depends only on (R, h, ε, λ, P mod 8R³) — I checked B, s, A, ⌊f⌋
   mod 4R are invariant under P → P + 8R³ — and the remaining terms are O(1/√m), absorbed by the 0.01 length and
   the 400/√m subinterval; 16 and 9,408 triples are the right counts (R = 7: two roots of z² + z + 1 mod 7).

## Controls by exact digits (own C program `B/ends.c`, J and K from the definitions of [C12])

- Agrees with the one class line of `XII11/data/elines_1001_1e6.txt` (m = 1096, x = 546, K = 110).
- Every class digit of every m = 4M, 3 ≤ M ≤ 25,000 (`sweep_25000.out.gz`, 189,424 digits): for m ≥ 4,000 only
  R = 1 digits (x = m/2 ± 2) reach m/16; largest (end − m/16)/√m = **2.335** (m = 34,792, x = m/2 − 2, K); it
  stabilises at ≈ 2.3 for (ε = −1, K, M ≡ 2 mod 8), ≤ 0.46 elsewhere.
- 16 moduli up to 2.5·10⁹ (`large.out`; 4P, 8P, 2³⁰, 2³¹, 28P, 36P, 2^e·3·7·13·19·31·37·43 with 1,458 class digits):
  m = 1,000,000,052 (4P): J = m/16 + 11.75; m = 2³¹: J = m/16 + 23; m = 2,400,000,712 (8P): **K = m/16 + 1.715√m**;
  all R ≠ 1 digits ≤ 0.027m. So the law m/16 is sharp and the excess is really of order √m in the 8P shape.

## Remarks (no gap)

1. §1.1 cites "μ′ > .029" via B₁ ≤ 2·12·2.3; true (mine 11.10 for 12). The text says r ≤ 361 and H ≤ 260,642;
   the true bounds are smaller, the argument is unchanged.
2. The proof needs XII15 as a parameter change, not its statements: a reader must accept that Props. 2/3/7's proofs
   go through word for word with the new ι, α₁; I checked the three places but did not re-read XII15 in full.

## Not checked

The 18,848-case interval table (A recomputes it); `sweep.py`'s extra bisection tests (read, not run); XII15 beyond
the lemmas named. Lean (`Sweep.lean`, read): scan hits only `#print axioms` (2 lines); it proves the lift identity
and the two-cube phase step only. B does not compile.

## Rule breaches

None. Computation on the M4 in `~/claude/contrib-check-pr64-b/`, one process at a time, nice 19; on ivory only
short niced analysis scripts; nothing under /tmp. Nothing of mine is running (checked 05:46 UTC).

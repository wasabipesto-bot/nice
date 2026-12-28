# PR 223, referee B: FIRST (written 12:39 UTC 2026-12-28 by `date -u`, before any contributed proof or Lean file was opened)

Read so far: O (`offset-words/NOTES.md`) §1 to §3.3, R1, R2, R4 (`pr220/CHECK-C.md`), the assignment.

## The step of C4.36 to be formalised, in my words (O §3.1, §3.2 (1))

Objects. p prime, p ≥ 5 (O: p "sufficiently large"); R ≥ 1 with gcd(R, p) = 1; b = pR; depth i ≥ 1;
m = ⌊i/100⌋ (O; R2/C4.37: ⌊i/1000⌋ at A = 9; C4.44: ⌊i/(100(A+1))⌋), r = i − m, so r ≥ m and 2r ≥ i.
Law: y uniform among residues mod p^i with y ≡ 2 (mod p) (p^(i−1) values). For e = 2, 3:
V_e = R^i·((R^(−i)·y^e) mod p^i) ∈ [0, b^i), the unique integer ≡ 0 mod R^i and ≡ y^e mod p^i;
W_e = ⌊V_e / b^r⌋ ∈ [0, b^m) (the top m base-b digits of the low i digits). x = y mod p^r (the WHOLE lower root);
a = y mod p^m. Π_l: average of φ(W₂ + t₂, W₃ + t₃) over t₂, t₃ independently in T = p^(m−l)R^m·ℤ mod b^m
(p^l elements each; equivalently, refresh the top l digits of each word within its class mod R^l). 1 ≤ l ≤ h
(O: h = 801; R2: 1130; C4.44: h = n + 1 with n = (A+1)³ + (A+1)(A+2) + A + 10).

(1): for all G: ℤ/p^r → ℂ, φ: (ℤ/b^m)² → ℂ with |G|, |φ| ≤ 1:
|E_y G(x)·(φ − Π_l φ)(W(y))| ≤ p^(−i/400) (O, R ≤ p⁷; R1: R ≤ p^(15/2)); p^(−i/4000) (R2, R ≤ p⁹, m = ⌊i/1000⌋);
p^(−i/(400(A+1))) (C4.44/R4, R ≤ p^A, m = ⌊i/(100(A+1))⌋). O states it for i ≥ d = ⌈p^(2/5)⌉ ("p sufficiently
large"), R1 needs i ≥ 160,600, R4 i ≥ 200(A+1)(h+2) (or h+4).

§3.1 (used inside the proof of (1), and possibly elsewhere): TV distance between law of (a, W₂, W₃) and
(uniform a ≡ 2 mod p) × uniform × uniform words is ≤ p^(−i/20).

## What would refute a formal version

- `original` not equal to (1): the refresh joint (j₂ = j₃) instead of independent; the shift added without
  reduction mod b^m (f then read outside [0, b^m)); the lower variable a function of less than x = y mod p^r
  (e.g. only y mod p^m) or of more (y itself: then G can see z and the bound fails trivially); y not conditioned
  mod p, or conditioned to an arbitrary class a₀ where O fixes 2 (a₀ = 2 must be an instance: needs p ∤ 2, fine);
  word without the factor R^i (i.e. ⌊(R^(−i)y^e mod p^i)/p^r⌋ instead), or c any inverse not reduced.
- A hypothesis the application does not meet: R ≤ p^A in a different form (R² ≤ p^15 is R ≤ p^7.5, equal);
  a lower bound on p (p ≥ 5 is fine; anything larger must be met by "sufficiently large"); an upper bound on i
  (O needs i up to s ~ b/10); l ranging only to a fixed number below the h of the application (C4.44's h grows with A).
- `rateA` with m ≥ 2l + 7 as hypothesis: C4.44 has m0 = ⌊i/(100(A+1))⌋, l ≤ h; met for i ≥ 100(A+1)(2h+8).
- Exponent weaker than recorded (e.g. |C|^E ≤ p^(−i) with E larger than 400(A+1)).

## Small exact tests possible

p = 5, 7; R ∈ {1, 2, 3, 4, 6}; i ≤ 6 or so, m ∈ {1, 2, 3}, l = 1: enumerate p^(i−1) roots, build V, W from CRT,
compute C for characters, indicators, random signs, a searched worst φ, and Δ_a (TV of the two words given a);
compare |C|² with p^(−k) + 4 E_a Δ_a. Every named bound with an exponent i/400 or a cutoff i ≥ 160900 is vacuous
at reachable sizes (p^(−i/400) > 1/2 for i small; the statement is "for i ≥ cutoff"): those are untested by me.

## Where I expect a formal statement to fall short

1. The refresh: Lean's shift probably `W + b^k R^l j` — is it mod b^m, and independent per coordinate?
2. The lower variable: G may be stated on y mod p^m (a) only; or the conditioning on a₀ arbitrary (stronger, fine).
3. §3.1's exponent 1/20 is replaced by a different estimate (Δ_a ≤ 22/p^g with B·p^g ≤ p^d): every other use of
   §3.1 in O §3.3/§3.4/§4 and C4.37/C4.38/C4.44 then still rests on the written §3.1.
4. Ranges: depth cutoffs 160900 / 2267000 and m = ⌊i/N⌋ fixed; whether every (i, l) used by O is covered; whether
   the R ≤ p⁹ rate uses m = ⌊i/1000⌋ and l ≤ 1130 as R2; whether rateA's exponent is 400(A+1) (= R4's) or weaker.
5. "Proved in Lean" of the projection must not be read as the weights (§3.3), the projected law (§3.4), the drift,
   or the chain to conjecture 4.

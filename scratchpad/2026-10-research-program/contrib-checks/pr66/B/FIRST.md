# PR 66 (heavy-nine), referee B: first notes, written before reading the proof

## Statement in my words
For every integer m ≥ 10¹⁶ (base b = m + 1) whose part prime to 6, H = m/(2^v₂(m)·3^v₃(m)), satisfies
7 ≤ H ≤ 31,886, and for every digit 1 ≤ x < m with gcd(x², m) = 9: both ends of [C12] are short,
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. (No hypothesis 5 ∤ m or m ≢ 2 mod 4 in the statement itself.)

## What would refute it
One such m and x with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, i.e. Z(−1), …, Z(−E) distinct or
Z(2), …, Z(E−5) distinct, E = ⌈m/10⌉. Out of reach directly at 10¹⁶; the mechanism can be tested at smaller m.

## My own route (derived before reading)
g = 9 forces 9 | m, so m = 9RH with R = 2^e·3^(f−2); R ≥ 10¹⁶/(9·31,886) > 1, so 2 | R or 3 | R.
3 | x, X = 27y³, gcd(y, H) = 1. By [S](a) a long end puts x in a class Q·X = 9mA + τ, |τ| = 27t.
Then X/m = 9A/Q + τ/(Qm), and for Δ = 2R:
  φ(l+Δ) − φ(l) ≡ c₀ + [±3t(2l+2R−1) + 2A]/(QH) + 2τ/(9QHm)  (mod 1), c₀ = 9AR(2l+2R−1)/Q mod 1.
Congruences mod 3, 9, 2 should kill some classes outright ((9;3;27) by 27Qy³ ≡ τ mod 81; (9;1;54) and (9;2;27) when
R > 1). In the survivors one class l ≡ l₀ (mod H) makes the main part 0 and leaves the exact shift
ε = 2τ/(9QHm), |ε|·b ≈ 6t/(QH); a collision Z(l) = Z(l+2R) then needs {bφ(l)} in an arc of length 1 − |ε|b,
which is 1/7 at H = 7 (the hard case). The phase {bφ} along l₀ + nH (or l₀ + 2nH when the second difference has a
half) is a quadratic with tiny curvature ~27H²/m whose step sweeps several full turns over the window: a step in
[ℓ/2, ℓ) held for ≥ 2/ℓ steps forces a hit.

## Small exact tests
- class emptiness by brute force over all x at moduli 9RH (m up to ~10⁶);
- the exact shift ε at real m (exact rationals) for many l;
- collision positions at m = 9RH up to ~10⁹ in every shape: v₂ = 0, 1, 2, ≥3; v₃ = 2, 3, ≥4; H = 7, 11, 13, 35, …;
  digits including nontrivial cube roots of ±1; both end windows (negative positions for J).

## Where I expect a proof of this shape to be weakest
H = 7 and H = 11 (arc 1 − 6t/(QH) small or negative); the class bookkeeping (which classes exist for which parity of
R); the window bookkeeping (cube positions of the low end are negative); uniformity of the phase sweep in H
(R ≥ 50,000·H); the passage "long end ⇒ one of the five classes" uses [S](a) at its own bar 1/10 and m ≥ 10¹⁶ only.

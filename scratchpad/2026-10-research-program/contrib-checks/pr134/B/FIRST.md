# PR 134 (dyadic-row), referee B: statement before reading the proof

Statement (`Lumen.Dyadic.no_long`, `c12_37`): let `I : Given` bundle six propositions with exactly the types of the
`Remaining9` fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`. Then for every e ≥ 24, with
m = 2^e and b = m + 1, and every integer x with 0 ≤ x ≤ m: neither J(x) ≥ ⌈m/10⌉ nor K(x) ≥ ⌈m/10⌉, with J, K the
concrete ends of `F12S/Defs.lean` (J: largest v ≤ ⌈b/5⌉ − 1 with LowOK; K: largest u ≤ ⌈b/5⌉ − 1 with HighOK,
K ≥ 7 by convention). Consequently (via the package's reduction `long_digit`) base 2^e + 1 has no nice two-run
number, for every e ≥ 24: exactly the type of `Remaining9.c12_37`.

What refutes it: a single e ≥ 24 and digit x with a long end (the theorem is conditional, so a counterexample
would also refute one of the six fields). A gap: the case split (unit / non-unit with g = gcd(m, x²) > 1) leaving a
digit uncovered, or a use of a field outside its range (c12_67–c12_69 need 16,000,000 ≤ m < 10⁹ for c12_69;
c12_63i needs m ≥ 10⁹), so the row must be split at e = 29/30 (2^29 = 536,870,912 < 10⁹ < 2^30).

Small exact tests: at m = 2^e every non-unit x is even, g = gcd(2^e, x²) ∈ {4, 16, 64, …} (powers of 4, capped);
only g = 4 (x ≡ 2 mod 4) or g = 8? (g is a power of two dividing x², so g = 4^k or 2^e). Only g ∈ {4, 8} occur in the
tables (g = 8 only if x² has 2-adic valuation exactly 3, impossible: v₂(x²) even, so g = 8 never, except g = 2^e
with e odd and v₂(x) ≥ (e+1)/2). So the table rows reduce to g = 4, d = gcd(m, x³) = 8, and the classes (4,1,8),
(4,1,16), (4,2,16) (ElevenT) and residual (4,1,24) / ResidU (4,1,6); hence digits x = 2x', x' odd with
Q x³ ≡ ±τ (mod 4m): plausibly x³ ≡ ±8 (x ≡ ±2 · cube roots of 1 mod m/... ) i.e. x ∈ {2, m − 2} and x³ ≡ ±16,
2x³ ≡ ±16 i.e. x = 2y, y³ ≡ ±1 or ±2 (mod m/2) ... — I expect the four digits 2, m − 2, m/2 ± 2 to be the
solutions. Test: enumerate, for e = 24..29 and some larger e, all x ≡ 2 (mod 4) satisfying each class relation, and
compute J, K exactly for those; at e = 24 compute both ends of every non-unit digit if affordable (8.4M digits with
g = 4; each end needs ~m/10 digits of an expansion: not affordable naively; a filter is needed).

Weakest point expected: the residual class (4,1,24)/(4,1,6) (ResidU) which C12.70 excludes except at powers of
two (Exc70 includes IsPow2 at g = 4): the proof must deal with it directly; and the gap between "x satisfies the
class relation" and "x is one of four digits" (cube roots of unity mod 2^k: x³ ≡ 1 mod 2^k has the unique root 1,
but x³ ≡ 3·… roots are unique too since cubing is a bijection on odd residues mod 2^k).

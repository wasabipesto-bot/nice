# PR 134 (dyadic-row), referee A: before reading the proof

## Statement in my words

`Lumen.Dyadic.c12_37 (I : Given) : ∀ e, 24 ≤ e → NoTwoRun (2^e + 1)`: for every e ≥ 24, writing b = 2^e + 1
and m = 2^e, there is no n and no u, v ≥ 1, digits a ≠ c, a ≠ 0, a, c < b, with base-b digits of n equal to
v copies of c followed (high side) by u copies of a, and n nice in base b. `Given` packs six hypotheses
(the fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i` of `F12S.Remaining9`, verbatim types
expected). Via `no_long`: for every x ≤ m, ¬ Long (m+1) x (neither end J(x), K(x) ≥ ⌈m/10⌉).

## What would refute it

A nice two-run number in some base 2^e + 1, e ≥ 24; or (for the Lean statement) a mismatch between `Given`
and the six recorded field types (a strengthened hypothesis), or an axiom beyond propext/Classical.choice/
Quot.sound (+ Lean.ofReduceBool would be a breach; `decide +kernel` adds none).

## Small exact cases

The Lean proof is kernel-checked, so the mathematics is settled by the compile, conditional on `Given`.
What can still go wrong: (i) `Given` differs from the fields (field check settles it); (ii) the cone uses
`c12_37` itself or `c12_55f`/`In55`/`c12_70_holds`, or an axiom/`sorry`; (iii) a field used outside its
recorded range: `c12_67`–`c12_69` at m ≥ 16·10⁶ (c12_69 only m < 10⁹), `c12_63i` at m ≥ 10⁹. With e ≥ 24,
m = 2^e ≥ 16,777,216 > 16·10⁶; 2^29 < 10⁹ < 2^30, so e ≤ 29 should use c12_69 and e ≥ 30 c12_63i.
Exact recomputation: the four digits 2, m−2, m/2±2 at e = 24…29; Six.lean witnesses (y³ ≡ ±3 mod m/2).

## Where a proof of this shape is weakest

The exception column for g = 4 (Exc70 includes IsPow2 m): the C12.70 step is unavailable for powers of
two, so the non-unit classification must be handled from the table directly; and the residual (1, 24) for
24 ≤ e ≤ 29 which rests on finite witnesses.

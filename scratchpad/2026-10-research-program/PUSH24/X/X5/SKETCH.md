# X5 — where the odds are: sketch (2026-12-12, started 02:51 UTC)

## The idea

Under the uniform-middle model (the middle digits are uniform and independent given the certified edge digits;
measured to 1e-4 per digit, N5.1), an n whose certified edge set C (the top's certified leading digits of n², n³
plus the bottom's certified low digits) is distinct has conditional odds (b−|C|)!/b^(b−|C|), which grows by
b/(b−|C|) per extra certified digit (≈ ×1.36 per top digit at base 64 with 20 bottom digits and ~17 top digits), and
by the low-digit law's compatibility F(S) with the top's digit set S (the low law is far from uniform at b = 64 = 2⁶:
squares mod 64 take 12 values). The search's cost per tested top is roughly constant. So the odds per unit of work
are not constant: they vary with K = |S| and with F(S). The question is whether that variation survives aggregation
to a **work unit**, and how large the gain of doing the best units first would be.

**First structural observation (read, not yet measured):** production at bases 64/65 is the middle-out join, whose
field is a set of quanta fixing digits 5–7 of n (coordinate (4, 8, 5)): every field spans the whole leading range
and every low residue. So per-field odds can differ only through the dependence of the edge laws on three middle
digits. I expect that to be nearly flat. The lens then becomes: how much would a unit that fixes **leading**
digits (the old contiguous fields, or a coordinate including h) concentrate odds per unit of work.

## Plan

1. Exact, small bases (20–29, every admissible n): units = (a) blocks of leading digits, (b) blocks fixing middle
   digits (the midout analogue). Per unit: model odds per unit of work from a pre-search statistic (top/bottom
   certificates only), and the realized count of near-nice n (D(n) ≥ b − m). Check that realized per-unit counts
   follow the model's predictions (χ² against Poisson), and that the realized Lorenz/ordering gain for the proxy
   equals the model's. Then the model's gain for niceness itself.
2. Bases 64 and 65 (model only, Monte Carlo over tops/n with exact big-integer arithmetic): distribution of odds per
   unit of work across (i) production fields (digits 5–7 fixed), (ii) leading-digit units; Lorenz shares at 10 % and
   30 % of work; odds-per-work gain of the best-first order.

## Success

An ordering, computable before a unit is searched, that puts ≥ 1.3× the average odds per unit of work in the first
30 % of the work at base 65 (or 64), by a statistic validated at small bases (realized proxy gain within noise of the
predicted one).

## Kill criterion

If the predicted gain in the first 30 % of work is below ×1.10 for every unit definition the search could adopt at
reasonable overhead, or the small-base test shows the model's per-unit predictions are not borne out (realized
ordering gain not distinguishable from 1 where the model predicts > 1.2), the lens fails.

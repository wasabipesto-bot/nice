# Referee B, PR 194: the statement before the proof

Claim: for every b >= 2, X in [b, b^2), Y in [0, b), n = |Y| >= 2, digit floor((x + y/b)^3) mod b constant on X for
each y: mn <= 10000 b^(4/3). Already recorded (C4.23, C4.31): every b < 2162160, and above that every case except
the open range: b >= 2162160 failing (A); 161 <= n < 10 b^(1/3); some t_y > sqrt b and every such t_y has
H(t_y) > 249 (so t_y >= 2162160); 1000 b sqrt(b/T) < m <= b min(4 + 4H(t_y)); mn > 10000 b^(4/3).
So the new content is only that range. Refutation would need b >= 2162160: b^2 ~ 4.7e12 prefixes, no enumeration.
Small exact tests can only reach the lemmas (error vectors of shifts, determinant divisibility, class structure).
Expected weak points: a cited estimate used outside its hypotheses (C4.31 (9) on a subset of columns, with its own
J, T0, and the (5)-type condition); a bound "per class" summed over classes without control of the number of
classes (gcd of shift with T: tau(T) classes); uniformity in the exponents of b's prime factors (the old loss
(1 + H)^(2/3) must disappear somewhere explicit).

# Referee B, pull request 354: FIRST.md (written from the record and the assignment's statement only, before any proof of the contribution was read)

## What the record says (C4.38 §2.1 and the middle of §2.2)

On a piece, F the fast power, S the slow one, g = S∘F^(-1), slope a = g'(x) = q·x^(q-1) at x = k/b
(q = 3/2 on the left piece, a = 3t/2 in [3/4, 1]; q = 2/3 on the right, a = 2/(3t) in (0.67, 1]).
d(a) = (3/10)(1 + 1/a) + 1/100, p(a) = 1 + a - 2a·d(a) = 2/5 + (19/50)a.

My own derivation of the straight-line test: on a full fast unit the slow coordinate is s0 + a·x, x in [0, 1),
u = {s0}. Since a <= 1 there is at most one slow integer crossing, at x = (1 - u)/a when u + a > 1. A piece
of length >= d lies in one slow unit iff (1 - u)/a >= d or 1 - (1 - u)/a >= d, i.e.

    u <= L(a) := 1 - a·d(a) = 7/10 - (31/100)a     or     u >= U(a) := 1 - a(1 - d(a)) = 13/10 - (69/100)a

(the no-crossing case u <= 1 - a is inside the first since d <= 1). U - L = 3/5 - (19/50)a >= 11/50 > 0 on
[2/3, 1] (so d > 1/2 there), and the set has length L + 1 - U = p(a). As a circular set it is ONE closed arc,
from U to 1 + L, of length p(a), both endpoints included. L ranges over [0.39, 0.4933], U over [0.61, 0.84];
both decrease in a.

§2.2 then says: at fast left endpoints k/b the phases {b g(k/b)} are uniformly distributed on each fixed
subinterval; subdivide into fixed small intervals (the slope nearly constant there), use continuity of the
thresholds, take the mesh to zero: #long/b -> ∫ F' p_a dt.

## What a finite statement must contain (my own derivation, my constants)

Claim to test: K >= 1, b >= (700K^8)^2, window b/8 <= A, A + n - 1 <= b, q in {3/2, 2/3}, u_i = {b((A+i)/b)^q},
a_i ANY monotone (either direction) sequence in [2/3, 1]; N = #{i < n : u_i <= L(a_i) or u_i >= U(a_i)}.
Then |N - Σ p(a_i)| <= C·b/K.

My proof sketch: cut [2/3, 1] into K level intervals of width 1/(3K). By monotonicity the indices with a_i in one
level interval are consecutive (a band; at most K bands, or K + 1 if the cuts are closed on both sides or the
bands are defined by index). On a band with level interval [α, β]: the test set is contained in the arc
[U(β), 1 + L(α)] and contains the arc [U(α), 1 + L(β)]; lengths differ by (0.31 + 0.69)(β - α) = 1/(3K).
first_level (C4.110) applied to the sub-window (A + start, band length), T = K^2, gives each arc count within
E = 12b/K^2 of its length times the band length; Σ p(a_i) on the band lies between the two. So per band
|N_band - Σ_band p| <= E + n_band/(3K); total <= (#bands)·E + n/(3K) <= (K+1)·12b/K^2 + b/(3K) <= 25b/K
(K >= 1, n <= b + 1). The assignment's (K+1)E + n/K <= 50b/K is consistent with room.

Shifted form: cuts L + z and U - z (my reading of "shifted by z"; must be checked against Lean), |z| <= 1/10:
arc of length p + 2z; needs L + z < U - z, true since U - L >= 0.22 > 0.2; and p + 2z in [0.45, 0.98] inside [0, 1].

## What would refute it; small exact tests; expected weak points

- Refutation: a monotone a_i and window with |N - Σp| > 50b/K at b >= (700K^8)^2 — beyond any computation
  (b >= 2.4·10^17 at K = 1). No content unless 50b/K < n (K > 50; b about 10^33 or more): the end statement is
  untestable at reachable sizes. Testable: the combinatorial lemmas (bands consecutive, sandwich, arc
  containment, disjointness of the two tests, length p, the shift) on exact rationals, and the inequality
  bookkeeping with a mock per-band error in place of first_level.
- A nonmonotone sequence must be able to break the statement (choose a_i per phase): a control.
- Weak points to attack: (1) band consecutiveness at level-interval ends (ties a_i exactly at a cut, plateaus,
  decreasing direction); (2) whether each band's sub-window meets Window (b/8 <= A', A' + n' - 1 <= b, with
  natural subtraction at n' = 0); (3) endpoint classes: the test uses <= and >= (closed), Arc allows any value at
  the endpoint classes, so the sandwich must use the closed arc as an Arc instance with value 1 at both ends —
  check the Lean f; (4) whether the shifted test keeps the arc inside [0, 1] and disjoint halves for all |z| <= 1/10;
  (5) the count of bands (K or K + 1) and the constant 50; (6) whether "monotone" is stated in Lean as Monotone or
  Antitone on the index range, and whether the a_i are required in [2/3, 1] on the whole range or only for i < n;
  (7) whether the Lean test is the record's (d(a) at the left endpoint slope; a_i free, so the statement is wider
  than the record's a_i = q((A+i)/b)^(q-1)); (8) the rule "the mesh costs order b": at fixed K the error 50b/K is of
  order b; only K -> infinity with b makes it o(b), i.e. the record's "take the mesh to zero".

(Correction added after the computations, not a change of the derivation: "b >= 2.4·10^17 at K = 1" above is a
slip of mine; (700·1^8)^2 = 490,000. The thresholds as computed are in `quick.out`, section S7.)

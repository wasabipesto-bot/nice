# Check B of pull request 240 (`contrib/lumen/final-hits/`, namespace `Lumen.Hits`)

Referee B. Method of B: the objects rebuilt from the recorded definitions with programs of my own (exact rationals),
both sides of each named statement evaluated on small cases, mutants that must fail. Lean not compiled by me; the
five modules read in full as statements. `FIRST.md` written before the Lean files and `check.py` were read.
Files: `contrib-checks/pr240/B/` (`FIRST.md`, `b240.py`, `ranges.py`, outputs `*.out`).

## Verdict

**PROVED AS STATED (as Lean statements, given a clean compile and given that 234 and 236 stand); no error, no gap
in what is claimed, no counterexample, no hypothesis that nothing satisfies, no difference between a Lean statement
and the recorded sentence it replaces.** What it replaces is narrower than "the hits of the last pair": the coarse
upper bounds only (the 3^(2n) density as an upper bound, the single hit O(1/b), the double hit), not the relative
density, (5), §5.2 or the last bound of (4) at low discrepancy. Two slips outside the Lean (below, "Slips").

## The sentence the record may state

Given a clean compile and that C4.50 (234) and C4.51 (236) stand: for positive coprime p, R, b = pR, any lower
letters x and any two starting words w of m letters, any k with k + l ≤ m, from a start whose 2r + 2k earlier letters
are nonzero and distinct with at most ⌊p/2⌋ per bin, and with 3(⌊p/2⌋ + 2l) ≤ 2p: the continued draw of C4.51 through
l pairs has total mass 1 and equals, for every complex terminal payoff, C4.49's independent proposal average weighted
by the product of the 2l rates along the endpoint path (that identity with no hypothesis at all); that weight is at
most 3^(2l), so for every nonnegative payoff of the two l-letter blocks read at position k the continued expectation is
at most 3^(2l) times the expectation under two independent uniform words of the ordinary classes
{v < b^l : v ≡ ⌊w_i/b^k⌋ mod R^l} (the density bound 3^(2n) of C4.36 §5.1 and C4.44 §3.2, as an upper bound); and,
with l = h = n + 1 and R ≤ p^n, the last square letter X and last cube letter Y (position k + n of each word) satisfy
Pr(X = z), Pr(Y = y) ≤ 2·9^(n+1)/b and Pr(X = z, Y = y) ≤ 4·9^(n+1)/b² for all letters z, y. The hypotheses hold on
the recorded ranges (n = 800: p ≥ 9611; n = 1129: p ≥ 13559; both far below the recorded p) and the single bound is
below 1 there.

**Must not state:** the relative density λ_j^(−2n)(1 + O(D + 1/p)) (the density with both bounds), the offset
probability under the draw, the avoidance estimate (5), §5.2, the drift (4) (its first and last bounds; only the
middle bound's probabilistic input, and its D ≥ 1/10 case of the last bound, follow in writing), the bound on T, (6),
the chain, conjecture 4.

## Slips (none in a Lean statement)

1. Issue 239's title says "OPEN B(3)"; the notes say "OPEN B(1)"; the step is part of target B step (1) of
   `PUBLIC/OPEN.md`. A label only.
2. NOTES line 87 says `compare_blocks` and `product_bound` "include the case l = n of §5.1": true for the run over n
   pairs; that the n-pair marginal of the h-pair run is the n-pair run is C4.51's normalisation of the last pair, a
   written step here (or take l = h with a payoff of the first n letters, at the cost 9^h in place of 9^n).

## (a) Statement audit, each statement beside the recorded sentence

Imports: `Across` (C4.51, hence C4.47 and C4.49) and `Completion` (C4.50). Used as imported, not copied:
`Law.path`, `Law.digit`, `shift`, `value`, `freeze`, `turn`, `turn_step`, `legal`, `legal_succ`, `used_eq`,
`legal_eq`; `Adjacent.roll`, `agree`; `Continue.run`, `rate`, `rate_eq`, `rate_nonneg`, `density`, `under`,
`retained`, `at_most_three`; `Narrow.words`, `digit`, `residue`, `counts`, `ordinary`, `mem_band`, `mem_shift`,
`place`. New definitions (5): `likelihood d j t` = Π_(i<t) rate(d, j+i, d_(j+i)); `start w k` = ⌊w.val/b^k⌋ (canonical
representative in [0, b^m)); `block w k l` = start mod b^l; `readBlock w k l a` = block of `shift w k a`;
`hit n z x` = 1 if ⌊x/b^n⌋ mod b = z else 0. 24 theorems, as the notes count. Scan of rule 5 over the five files: no
hit (`#eval`, `IO`, `unsafe`, `native_decide`, `sorry`, `axiom`, `opaque`, … none).

| statement | ordinary mathematics (hypotheses) | recorded sentence it serves |
|---|---|---|
| `positive_or_zero` | L ≥ 0 | – |
| `extend_legal` | legal at j and L_t ≠ 0 ⇒ legal at j + t | "draws without replacement" |
| `coarse` | legal and under at j, 3(⌊p/2⌋+2l) ≤ 2p, t ≤ 2l ⇒ L_t ≤ 3^t | §5.1 "lower bound p/3 on choices" |
| `agree_likelihood`, `pair_step` | L depends on the first j + t letters; one turn multiplies L by C4.51's pair density | – |
| `weighted_roll`, `endpoint` | run_l(f) = roll_l(L_2l·f), every complex f, k + l ≤ m, no other hypothesis | C4.36 §3.4 (2) "density relative to uniform choices" |
| `unroll` | roll over l pairs = average over a, b < p^l of f(turn w k a b) | – |
| `actual` | block of shift(w, k, a) = (⌊w/b^k⌋ + R^(m−k)a) mod b^l, k + l ≤ m | §3.4 / §4 exposure |
| `inject`, `image_words` | a ↦ block injective on [0, p^l), image = W_l(⌊w/b^k⌋), p ⟂ R | §3.4 "a class modulo R^l has p^l words" |
| `uniform_blocks` | roll of any f(block₁, block₂) = average over W_l(A₁) × W_l(A₂) | §5.1 "two independent ordinary words" |
| `last_digit`, `read_hit` | digit n of block(v, k, n+1) = digit k + n of v | "the final letter" of each slot |
| `exact_hit` | #{v ∈ W_(n+1)(C): P(v mod b^n), digit n = z} = #{u ∈ W_n^R(C − b^n z): P(u)}, any P | C4.50's offset count, refined to the letter |
| `hit_nonneg`, `hit_mean` | proposal Pr(digit n = z) = N/p^(n+1), N = #narrow class | – |
| `hit_bound` | R ≤ p^n ⇒ N/p^(n+1) ≤ 2/b | §5.1 "O(1/R)·3/p", C4.44 "C_n/b" |
| `total` | run of 1 = 1 (start legal, under, 3(⌊p/2⌋+2l) ≤ 2p, p ⟂ R) | §3.4 "probability law" |
| `dominate` | Re run(f) ≤ 3^(2l) roll(f), f ≥ 0 real | §5.1 first sentence, upper bound |
| `compare_blocks`, `product_bound` | the same against W_l(A₁) × W_l(A₂); product payoffs with A, B bounds | §5.1 first sentence |
| `unit_mean` | average of 1 over a nonempty class ≤ 1 | – |
| `final_hits` | hypotheses of the verdict's sentence with l = n + 1, R ≤ p^n | §5.1 middle bound's input and the double-hit sentence; C4.44 §3.2 "a specified letter costs C_n/b", "a double hit costs C_n/(bp)" |

`run` is the record's draw continued without killing, square before cube, the cube with the square removed (C4.51,
and here re-measured: my written draw W equals C4.51's `run` and the weighted `roll` on every case, below). `roll`
is not itself the reference law; on payoffs of the blocks it IS the law of two independent uniform ordinary words
(`uniform_blocks`, re-measured), which is the reference law of C4.36 §5.1 and C4.44 §3.2. X, Y are the letters at
path index 2r + 2(k + n) and 2r + 2(k + n) + 1: the square and the cube of the last of the h pairs, read in the
endpoint after all carries. A test coordinate with value z is lost at the last pair exactly when X = z or Y = z, so
"X = z" is the record's single hit; the record's (5) is the sub-event "X = z and the first n pairs avoid a fixed set
containing z" with a two-sided relative error, which this does not state.

## (b) The likelihood

Re-derived. `run` multiplies, at each pair, C4.51's density evaluated on the path AFTER the turn; `pair_step`: a
turn at k changes no letter below 2r + 2k (C4.47 `freeze`), so the rates already accumulated (which read only
letters below 2r + 2k) are unchanged and the two new rates are the density; `weighted_roll` carries the product
forward and `turn_step` composes the shifts, so the product at the end is L_2l on the endpoint path. Nothing uses
legality, the cap or the room: an identity of measures, also where mass is lost. Measured: RUN = ROLL as measures on
endpoints in [ID] cases without any hypothesis ([IDILL] with illegal histories, zeros and repeats; [IDCAP] above
the cap; totals 0, 1/2, 3/4, 5/6, 7/8, 1, 89/60, 10/3; C4.51's boundary example p = 3, R = 2, history (2, 1): both
sides mass 0), and W = RUN = ROLL on every draw case below.

The rates: p/(available − used) for a nonzero letter not in the history, 0 otherwise, available = p − 1 in bin 0 and
p elsewhere; for a legal history available − used is exactly the number of spare letters (C4.47 `remaining`), and
the cube's count includes the square (`rate d (j+1)`). **Bin 0:** at the i-th letter of the block (0 ≤ i < 2l) at most
⌊p/2⌋ + i letters of the bin are used, so spare ≥ p − 1 − ⌊p/2⌋ − (2l − 1) = p − ⌊p/2⌋ − 2l, and 3·spare ≥ p ⇔
3⌊p/2⌋ + 6l ≤ 2p, the hypothesis exactly; in the other bins one more spare. So the rate is at most 3 through the
whole block in bin 0 too, and the bound is attained: [RATE3]. `extend_legal`: a nonzero likelihood means each
letter was fresh, hence the extended path is legal; `coarse` then applies C4.51's `at_most_three`, whose cap
hypothesis is at the start index only and whose count bound q_c(n) ≤ q_c(j) + (n − j) holds after the cap is passed.
"Under" = every bin count ≤ ⌊p/2⌋ (a count equal to ⌊p/2⌋ passes); "legal" = nonzero and distinct.

## (c) The uniform blocks

Re-derived. shift(w, k, a) adds b^k R^(m−k) a; reading ⌊·/b^k⌋ mod b^l, the reduction mod b^m drops out because
b^(k+l) | b^m, and ⌊(w + b^k X)/b^k⌋ = ⌊w/b^k⌋ + X: the block is (A + R^(m−k) a) mod b^l, A = ⌊w.val/b^k⌋. With
l ≤ m − k, R^l | R^(m−k) a, so the block ≡ A mod R^l (R^l | b^l); equal blocks give R^(m−k)(a − a′) ≡ 0 mod p^l,
so a ≡ a′ mod p^l by coprimality; p^l values in a class of p^l elements (C4.50 `ordinary`). Independence of the
slots holds under the proposal (product of two independent indices) only. The frozen prefix: digits below k are
untouched (C4.47 `old`; asserted at every value in my program) and enter only through A (A mod R^l is the class the
record calls the continuation's class, "by cancelling R^u and inverting p^u", §4); carries go upward only, into
letters above k + l − 1, which the block does not read. Measured: [BLK].

## (d) The exact count

Re-derived: for u < b^n and z < b, u + b^n z < b^(n+1) has lower part u and top digit z (`place`), and lies in the
class C mod R^(n+1) iff u ≡ C − b^n z mod R^(n+1); so the full-letter event is the narrow class itself, with no
factor p (C4.50's offset event, with letters s + R·i, i < p, is the union of p such classes: count p·N). With D = R in
C4.50's `counts`: N·R < p^n + R and p^n < (N + 1)R; mean N/p^(n+1) since the ordinary class has p^(n+1) words;
N·R ≤ p^n + R − 1 ≤ 2p^n − 1 when R ≤ p^n, so N/p^(n+1) < 2/b. The factor 2 is needed whenever R > 1 (rounding up);
for R = 1 the mean is exactly 1/b. n = 0 with R ≤ p^0 forces R = 1. Without the width condition the count and the
mean stay exact and the bound fails. Measured: [CNT].

## (e) The final bounds

Hypotheses of `final_hits`, in order: p ⟂ R (with p, R ≥ 1 by `NeZero`); k + n + 1 ≤ m; legal at 2r + 2k (all
earlier letters nonzero, distinct); under at 2r + 2k (≤ ⌊p/2⌋ per bin, the bin of 0 included); 3(⌊p/2⌋ + 2(n+1)) ≤ 2p;
R ≤ p^n; any letters z, y (equal, or equal offsets, allowed). Conclusions: total 1; the two marginals ≤ 9^(n+1)·2/b;
the joint ≤ 9^(n+1)·4/b². Proof: `product_bound` with (hit, 1), (1, hit), (hit, hit) and `hit_bound`, `unit_mean`.
The spare condition implies C4.51's room condition ⌊p/2⌋ + 2l + 1 ≤ p for every p ≥ 1 (for l ≥ 1 it forces p ≥ 3;
in fact p ∈ {9, 11, 12, 13, …} at n = 0 and p ∈ {21, 23, 24, …} at n = 1). Jointly satisfiable: all my draw cases
below meet every hypothesis. Equal offsets and a start at the cap occur in them.

Record ranges (`ranges.py`, exact integers and rigorous decimal logarithms): n = 800 needs p = 9609 or p ≥ 9611,
n = 1129 needs p = 13557 or p ≥ 13559 (C4.51 recorded "from 9611 and 13559"); R ≤ p^n is trivial for R ≤ p^(15/2)
and R ≤ p^A ≤ p^n; the single bound is below 1 iff b > 2·9^(n+1), i.e. log10 b > 764.65 at n = 800 and > 1078.60 at
n = 1129; the record's explicit size condition 100^(2000N) ≤ p³ (C4.49) gives log10 p ≥ 1333.3 (N = 1) and
13333.3 (A = 9), so the bound is below 1 there; on C4.44's range 9^h = (log p)^(o(1)), below 1 for large p. (On
C4.49's explicit condition with N = A + 1 alone, b ≥ p guarantees it only up to A = 35; C4.44's Q ≥ p^6 gives more.
Not a defect: no recorded step uses a threshold here.)

Against the record: §5.1's double hit is O(1/(bp)) = O(1/(R p²)); this gives 4·9^h/b² = 4·9^h/(R² p²), smaller by the
factor R/(4·9^h·const); since b ≥ p it is in any case O_n(1/(bp)), which is all §5.2 uses ("the double-hit error is
covered by the preceding estimate"). The single bound 2·9^h/b is the record's O(1/b) "either last letter hits a
specified value", with the constant 2·9^(n+1) in place of 3^(2n)·O(1)·3. The record's (4) also needs a density of
the first n pairs relative to the reference words with BOTH bounds and a relative error λ_j^(−2n)(1 + O(D + 1/p));
this is an upper bound with 9^h. Replaced: §5.1 sentences 1 ("density bounded by 3^(2n) relative to two independent
ordinary words", upper bound, with l = n), 2 ("lower bound p/3"), 3–5 (offset probability O(1/R) and the 3/p
conditional bound, bypassed: the whole letter is counted directly), 5 ("either last letter hits a specified value
with probability O(1/b)") and the last sentence (double hit); in C4.44 §3.2 the corresponding sentences of the second
paragraph ("density at most 3^(2n)", "a specified letter costs at most C_n/b") and "a specified double hit costs
C_n/(bp)". Not replaced: "the deterministic change of λ^a" and the union bound over a positions (written lines that
turn this into the middle bound of (4)); everything from "Assume henceforth D < 1/10" on (the relative density, the
offset probability under the draw, avoidance, (5)); §5.2; C4.44's "change of target O(n/b)", the low-D density and the
sandwich with deadlines.

## (f) Delivered and left of target B step (1)

Delivered (upper bounds only, every start legal and under the cap, any discrepancy): the identity of the continued
draw with the weighted proposal average; the density bound 3^(2l) relative to two independent ordinary words (this
closes C4.51's point (ii) for the UPPER bound); the single hit and the double hit of the last pair with constants
2·9^h and 4·9^h. Left, in the order a formalisation would proceed: (1) the lower bound and relative error of the
density at low discrepancy, λ_j^(−2n)(1 + O(D + 1/p)) (claimed, issue 241); (2) its product with the offset mass
under the reference law (C4.50 `offset_mass`, `fibres`) and the product loss (C4.50 `product_loss`), giving the
offset probability R^(−1)(1 + O(D + 1/p)) under the draw with avoidance; (3) the last letter given the offset and
(5); (4) the union bound turning the hits into the middle bound of (4), and §5.2 with the double hit (this pull
request's joint bound serves there); (5) the Taylor step and the bound on T under λ_j ≥ 3/4 with the deadlines
beyond the step (C4.52). This rests on C4.50 (234), C4.51 (236), and through them C4.47 (228) and C4.49 (232),
standing as recorded.

## (g) Issue 239's kill rules (quoted from the issue, read with `gh issue view`, read only)

| rule | met? |
|---|---|
| actual shifts, carries, frozen prefix | yes: C4.47's `shift`/`turn`, `start` of the canonical representative; carries upward |
| arbitrary retained histories with room for p/3 | yes: any legal start under the cap with 3(⌊p/2⌋ + 2h) ≤ 2p |
| square-first order | yes: C4.51's `density` (square at j, cube at j + 1 with the square in the history) |
| equal offsets, composite R, continuation past the cap | yes: no hypothesis excludes them; all three measured |
| all rounding and width assumptions exposed | yes: R ≤ p^n named; the strict windows of `counts` used; n = 0 forces R = 1 |
| explicit constant at most exponential in block length | yes: 2·9^(n+1), 4·9^(n+1) |
| single and simultaneous hits against exact enumeration, nonzero freeze | yes in `check.py` (cases with k = 1, 2); see (i) |
| missing link isolated if comparison or identification fails | not needed: neither fails |

## (h) My programs (`B/b240.py`; exact `Fraction`; on the M4, nice 19, one process)

[HRES]

## (i) The contributed `check.py` (read, not run)

It builds, per case, (1) the image of the l-letter block under all p^l shifts of each root and asserts it is the
ordinary class (coverage) and that each top digit z occurs N(z) times with |N·R − p^n| < R; (2) a "reference" law:
over pairs of shifted blocks, legal endpoints weighted 1/Π falling factorials of the bin sizes, which is L/p^(2l),
i.e. the right side of `endpoint`; (3) a "direct" law grown letter by letter with the offset solved from the residue
and uniform choice among spares; it asserts (2) = (3) exactly, total 1, X ≠ Y, and the bounds when R ≤ p^n. This is a
real test of `endpoint` restricted to block payoffs and of `uniform_blocks`/`exact_hit` (unrestricted P only). Weak
or vacuous parts: the single bound C·q is ≥ 1 in all four cases (2, (vacuous by width), 81·2/92, 81·2/150), so the
marginal assertion cannot fail; the joint bound is asserted in three cases, non-trivially (4/9, 0.0383, 0.0144) but
with room [ROOMJ]; `den·3^(2l) ≥ p^(2l)` is `coarse` on endpoints, a real check; `exact_hit` with a predicate P and
`hit_bound` itself (2/b) are not tested; case 1 has no history (both roots 0, m = 1), so the cap is not reached
there. The "crossed" flag uses the used count after the choice, correct. Nothing circular: the two laws share only
the definition of the bins. Its four numbers of positive ordered pairs: [PAIRS].

## (j) The record

The sentence under "The sentence the record may state" above; the entry's limits: proved in Lean, contributed,
compiled here unmodified (if the compile is clean), statements audited twice; coarse upper bounds only; conjecture 4
decided by nothing.

## What I did not check

Lean not compiled by me. I did not verify the Lean proofs line by line beyond reading them as statements (A's
part). h ≥ 3 is out of reach of exact enumeration (p ≥ 33, p^6 proposals); the bounds 2·9^h/b at h ≥ 2 are only
tested where they are below 1 at h = 2 with b ∈ {168, 175, 184}. [COMPILE]

## Rule slips of my own

One clock reading (`date -u`, 07:10 UTC) shortly after starting the detached run, before the look; no other. No
computation on ivory beyond a syntax parse and `ranges.py` (under a second, `timeout 20`, `nice -n 19`). Nothing
under `/tmp`. One process at a time on the M4, busy count 0 before each start.

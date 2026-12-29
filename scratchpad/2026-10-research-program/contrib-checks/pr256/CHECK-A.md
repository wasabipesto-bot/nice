# CHECK-A: pull request 256 (`contrib/lumen/absolute-drift/`, claim 255), referee A

Method A: I followed NOTES.md and the three Lean modules line by line, read every cited definition in the working
copy at `5d3d4780` (= `56703413` for this folder), and recomputed the constants in exact arithmetic. **Lean not
compiled by me.** Sources hash as in the compile report. My files: `pr256/A/FIRST.md`, `sizes.py`/`.out`
(constants), `pathwise.py`/`.out` (pathwise statements and mutants on exact data). All ran on ivory, a few
seconds each; nothing ran on the M4.

## Verdict

**The three estimates of `four`: PROVED AS STATED. The three further bounds (`range_change`, `earlier_block`,
`second_moment`): PROVED AS STATED.** Both verdicts assume the clean compile, which I compared below. I found no
error and no gap in any derivation. The estimate |E[JZ]| for D < 1/10 is exactly `Tuple.uniform_drift` of pull
request 250. That request is compiled but not refereed, so this branch stands only as far as 250 does.
Differences between the notes and the Lean statements (none is an error):

1. **`four` assumes `ChargeBound` for all three conclusions.** The notes say the second estimate "drops the
   coordinate mass bound". That is true of the stand-alone `absolute_mean` (and `large_drift`), not of `four`.
   The record should cite those two theorems for the forms without M.
2. **Several inputs are hypotheses here, not derived:** `ChargeBound`, `Balanced`, `WordTests`, `Windows`,
   `distinct` and `aligned`. For the record's tests they are the indexed family that the notes leave open.
3. **How much the estimates say** (§g). At n = a = 800, E|Z| ≤ C/b says something only for b > C > 10^767. The
   third bound improves on the trivial |E[JZ]| ≤ E|Z| ≤ C/b only when D + 1/p < C/G (= 1/800 at n = a = 800). For
   D ≥ 1/10 it is a consequence of the second and adds nothing.
4. **`earlier_block` has its own range hypothesis** 2(j+n) ≤ b, which the notes do not list. It follows from
   2(i+1) ≤ b when j + n = i, so it is harmless.

## (a) Statement audit

**The record's (4).** C4.36 §5 has |Z| ≤ C/p, E|Z| ≤ C/b and |E[JZ]| ≤ C(D+1/p)/b, with
Z = δ_{H,i}(S₊) − δ_{H,i−1}(S₋), δ_{H,l} = H − λ_l^{a_H}, D = max_H |δ_{H,j}(S)|, and J = survival through the
first n of h = n+1 pairs. C4.44 §3.2 states the same three bounds, (4) there, with
Z′ = (H_i − u_i) − (H_{i−1} − u_{i−1}), the weighted target u_l = w·∏_q λ_{min(l,j_q)}, the constant C_n and the
maximum D_j over all tests. The draw is continued across the cap.

**Indices.** The papers' longer depth i is Lean's i + 1, with Lean i = r+k+n = j+n = paper i−1. Lean's
`change z i d` is (centre_i − centre_{i+1}) − lost_i. By `exact_loss` and `actual_change` (LastHits, read) it
equals dev_{i+1} − dev_i, which is the record's Z.

**The mask.** `mask x (k+n)` tests `under (path x v) (2r+2(k+n))`: the cap count over the first 2(j+n) letters,
frozen history included, against ⌊p/2⌋, with equality passing. Use counts only grow (`previous`), so passing at
2(j+n) is passing at every earlier time. This is the record's J (survival through n pairs) and that of C4.44
§3.2. The last pair is not tested.

**Deadlines.** `hit` needs Lean i < due_q, i.e. deadline ≥ paper i: exactly C4.44's "coordinates with deadline
≥ i can be lost at the last pair". `aligned z (r+k+n)` asks every deadline of an ordinary-centred test to be
> Lean i. The O tests (deadline s) meet this. For a weighted centre `aligned` is vacuous, as the notes say.

**The draw.** `run x · (n+1) k w` is the continued draw from frozen words w (k pairs) on the lower root x. `av`
(TupleMean) is the real part of `run` on a real payoff; `expand` writes it as a proposal average with weight
`Hits.likelihood` ≥ 0. Its identification with the record's draw (2) is C4.50/C4.51 and pull request 236
(recorded), not new here.

**Which statement carries which inequality.** `pointwise` carries the first (C ↦ P = 2a(M+1)); `absolute_mean`
the second (C ↦ C = (2 + 4·9^(n+1))a); `large_drift` (D ≥ 1/10) and `uniform_drift` (D < 1/10) the third
(C ↦ G = max(F_n, 10C)). `four` bundles the two branches.

**The rest, in ordinary mathematics** (checked against the compile report). `marginal q y` = Σ_{v: d_vq = y} w_v;
`charge y` = Σ_q marginal; `ChargeBound` is M ≥ 0 with marginal ≤ M/p for all q, y; `charge_bound`: charge ≤ aM/p.
`charge_loss`: 0 ≤ lost_i ≤ charge(d_{2i}) + charge(d_{2i+1}) on every path, with no hypothesis (zero, repeats,
illegal paths allowed). `center_step`: 0 ≤ centre_i − centre_{i+1} ≤ 2a/b if 2(i+1) ≤ b. `expected_charge`:
E[charge(Y)] ≤ a·c if Pr(Y = y) ≤ c for all y, using only Σw ≤ 1. `abs_mask`: |E[J·f]| ≤ E|f|. `normalized`:
E[const] = const, without R ≤ p^n. `expected_lost`: E[lost_i] ≤ 4·9^(n+1)·a/b. `coarse n a` =
(2 + 4·3^(2(n+1)))a and `constant n a` = max(rateK n, 10·coarse n a).

## (b) The mass hypothesis

**`ChargeBound` is the record's hypothesis**, not an addition. C4.44 §3 says "each coordinate assigning at most
C/p mass to any one letter", and C4.36's first bound "follows from §4" by atom bounds, i.e. per coordinate and per
letter, summed over atoms. M for the record's tests, not derived in Lean here: a bin 1 (uniform on p letters); an
ordinary class 1 (pull request 234's `ordinary_tests`, C = 1, each atom of weight 1/#W); a narrow class 4 (234's
`narrow_tests`/`conditioned_tests`, under `Windows`); C4.44's extra tests its C. So P ≤ 10a for every test of the
record.

**A bound per atom is not enough.** Constructed case (2) in `pathwise.out`: p = 101, R = 1, 50 atoms of weight
1/50 share letter 4 in coordinate 0, and the square draws 4. Then Z = −9801/10201, while the per-atom version
2a(M_atom+1)/p = 302/2525 ≈ 0.12. With the per-coordinate M = 101, P/p = 408/101 holds.

**The +1 in P.** Constructed case (1): M = 0, ordinary centre, arity 1, R = 1, p = 13, no atoms. Then
Z = λ_i − λ_{i+1} = 2/13 = P/p exactly, so P = 2aM would fail. The +1 pays for the centre's move, which no mass
hypothesis controls.

## (c) The pathwise bounds: re-derived

**`charge_loss`.** A lost atom is alive at i and has a coordinate q with i < due_q equal to d_{2i} or d_{2i+1}.
Its weight is one summand of marginal(q, ·) at that letter, and all other summands are ≥ 0. So no disjointness is
needed; repeats or an atom hit twice only over-count.

**`center_step`.** Centre = amp·∏_q coord_q, with amp ∈ [0,1] (Σw ≤ 1, or 1 for the ordinary centre). Each coord
is λ at age min(l, due) (weighted) or l (ordinary), lies in [0,1] for 2l ≤ b and drops by 0 or 2/b. The
`variation` lemma gives 0 ≤ drop ≤ #moving·2/b ≤ 2a/b. 2(i+1) ≤ b keeps λ_{i+1} ≥ 0. Without it, b = 4, i = 2 and
the ordinary arity-2 centre goes 0 → 1/4, a negative drop.

**`range_change`, `pointwise`.** Z = drop − lost lies in [−2aM/p, 2a/b], and 2a/b ≤ 2a/p gives |Z| ≤ 2a(M+1)/p.

**`earlier_block`.** It telescopes along path d over the steps j, …, j+n−1, using `pointwise` at depth l with
2(l+1) ≤ 2(j+n) ≤ b. `dev_eq` then replaces dev_j(d) by dev_j(e) for any e agreeing with d on the first 2j
letters. So it holds for every continuation of the frozen history, including the frozen path x w itself.

**Exact data (`pathwise.out`).** 3500 random tests over (p, R) ∈ {(5,1), (7,1), (5,2), (7,2), (5,3), (11,1),
(7,3)}, with arity 0 to 3, repeated letters, zero, deadlines 0 to L+1, both centres and arbitrary paths (12 506
depth checks): no failure of `charge_loss`, `center_step`, `range_change`, `pointwise` or `earlier_block`, and the
identity Z = drop − lost at every checked depth.

**Mutants.** Every one failed: P without +1 (959 failures), upper end a/b (3455), lower end −aM/p (44),
`earlier_block` with (n−1)P/p (7876), per-atom mass bound (3). Constructed case (3) (p = 101, four atoms of
weight 2/p, path 1, 2, 3, 4) shows two concretely: Z = −388/10201 against the lower end −404/10201 (reached up to
the centre term w·2/b), and |δ_2 − δ_0| = 776/10201 > (n−1)P/p = 606/10201.

## (d) The mean: re-derived

1. |Z| ≤ drop + lost, and the drop is ≤ 2a/b by `center_step`.
2. E[drop] is that constant, by `normalized`, which rests on C4.53's `Hits.total`, not on `const_av` or
   `Balanced`.
3. lost ≤ charge(square letter) + charge(cube letter) by `charge_loss`, rewritten through `Law.square` and
   `Law.cube` at 2(r+k+n). Lean checks the rewrite.
4. `expected_charge` with c = 9^(n+1)·2/b comes from C4.53's `final_hits`, conjuncts 2 and 3: one per slot, for
   every letter y, equal offsets included.
5. Summing: (2 + 4·9^(n+1))a/b = C/b. Exact.

`final_hits` is called with exactly its own hypotheses: hc, hk, legal, under, 3(⌊p/2⌋ + 2(n+1)) ≤ 2p and
R ≤ p^n; nothing added or dropped. `absolute_mean` adds 2(i+1) ≤ b for the centre. It needs no balance, no word
test and no `ChargeBound`.

## (e) The masked drift

**`abs_mask`.** Both signs, by monotonicity of the nonnegative-weight average (`Tuple.mono`, `Tuple.scale`),
whatever the correlation between J and Z.

**`large_drift`.** For D ≥ 1/10 (equality included) and any p, 1 ≤ 10(D + 1/p), so C/b ≤ 10C(D+1/p)/b.

**`four`, case D < 1/10.** It calls `Tuple.uniform_drift hc x w hk hwin hb ht z hz hin ha rfl hi he`. As the
compile report of the last batch (29h) prints it, `uniform_drift` needs:
- `Windows p R n l t`, with l, t existential in `four`;
- `Balanced (path x w) (2r+2k) (2(n+1)) u D`: legal, 3/4 ≤ u ≤ 1, D ≤ 1/10, 40(n+1) ≤ 3p, every bin's spare
  fraction within D of u;
- `WordTests p R n (alphabet …) u D`;
- arity ≤ n, `distinct`, `aligned z (r+k+n)`, u = λ_{r+k} (by `rfl`), 2(r+k+n+1) ≤ b and |dev_{r+k}| ≤ D.

`four`'s `fine` package is exactly these, with the same u, depth, mask (k+n) and Z; nothing is weakened in
passing. In `four`, D is a free real; for D < 1/10, |δ_j| ≤ D forces D ≥ 0. The record's D (a maximum over all
tests) is at least |δ_j|, so the extra per-test hypothesis costs nothing.

**The constant.** `constant n a` = max(rateK n, 10·coarse n a), with rateK n = 3n(K_n + 1) + 4n²(9^(n+1) + n + 1)
and K_n = `Avoid.constant n`: the notes' F_n and G.

## (f) What the Taylor step needs

The exponential argument of C4.36 §6, per test and sign, uses four absolute inputs. This pull request supplies
each in the right form, at the right depths, under the same draw:
- |tZ| = O(t/p): `pointwise`;
- the prefactor's exponent at depth i−1 (Lean i) against depth j, O(t/p): `earlier_block`, between dev_{j+n} and
  dev_j on continuations of the frozen prefix;
- E[Z²] = O(1/(pb)): `second_moment`, E[Z²] ≤ PC/(pb);
- (t²/p)·E|Z|: `absolute_mean`.

The signed first-order term is the third estimate with J; the mask enters the remainders only through J ≤ 1.
Still missing for the bound on T: (1) the inequality e^x − 1 − x ≤ x²e^{|x|} per test, under the mask;
(2) `ChargeBound`, `Balanced`, `WordTests` and `Windows` derived for every test of the indexed family, with D the
maximum over it (issue 257); (3) the sum over tests and signs into (6), with the projection errors ε; (4) (7) and
(8), then the summation of §6.2.

## (g) Sizes, exact (`sizes.out`)

At n = a = 800: C = (2 + 4·9^801)·800 has 768 digits; K_800 ∈ [10^486, 10^487); F_800 ∈ [10^770, 10^771);
10C < F_800, so G = F_800; C/F_800 = 1.25·10^(−3) = a/n² to the printed precision. The share of 3n(K+1) in F_800
is 7·10^(−282), so 4n²·9^(n+1) dominates. At a = n, G = 10C for 1 ≤ n ≤ 9 and G = F_n for n ≥ 10. The notes' K
formula agrees with Lean's, since cost(n, n) = 6n² + 2n + 1.

When each estimate says something: |Z| ≤ P/p needs p > 2a(M+1), i.e. p > 10a for the record's tests;
E|Z| ≤ C/b needs b > C; |E[JZ]| needs b > G(D + 1/p), and beats the mean bound only if D + 1/p < C/G (≈ a/n² for
large n). All three are asymptotic in p at fixed n. The 1/800 threshold for D at n = a = 800 is far above what
C4.44 needs (D = O(p^(−1/10))).

## (h) The claim's rules (issue 255)

- **Met:** the actual continued square-first draw (`run`, C4.53's `final_hits`); the earlier survival mask
  (`mask x (k+n)`); both centre conventions (`Family.center`); deadlines in the block (`alive`, `hit` and `age`
  use min(l, due)); no balance or word-test estimate in the coarse case (`normalized` uses `Hits.total`, not
  `const_av`); the test-family derivation and the Taylor step kept separate (hypotheses and notes).
- **Claimed only:** boundary cases, cap crossings and equal offsets by exact enumeration (`check.py`; not re-run
  by me, method B).
- **Stated:** the combined statement depends on pull request 250 (the small branch; also `av` and its linearity
  rules).

## (i) Own programs

Covered in (b) and (c); I did not enumerate the continued draw itself (method B's work). **The one-slot C mutant**
(2·9^(n+1) for 4·9^(n+1)) cannot fail on any reachable case: E[lost] is about 2a·(3/p) at most in small cases,
while 2·9^(n+1)a/b is already 18a/b at n = 0 (room ≈ 9^(n+1)/3). **The mask through the last pair** is not a
mutant of a bound: it changes E[JZ] (check.py's −1171/1646568 against −5011/388773); I recomputed neither.

## (j) The contributed `check.py` (read, not run)

It enumerates the first n pairs through the word shifts (R > 1), then groups the last pair by tracked letters
x, y, z = b−1, b−2, b−3 and untracked letters with multiplicity. It asserts total mass 1, the survival regimes,
the pathwise `range_change`, `pointwise` and `earlier_block`, E|Z| ≤ C/b, E[Z²] ≤ (P/p)(C/b), the large-branch
bound, and the small-branch bound with D computed exactly at R = 1.

**What is vacuous.** At n = 0 (p = 9) C/b = 76/9 > 1; at p = 53, n = 2, C/b = 5836/53; at p = 73 the
small-branch bound exceeds 1. So every expectation assertion there is vacuous; only the pathwise assertions and
the p = 10^9+7 row (bound < E|Z|/100) have content.

**What I reproduced.** The starting discrepancy 1836/14045 > 1/10 at p = 53 (weighted centre (9/10)(49/53)², my
own arithmetic); its K formula is Lean's. Not reproduced (they need the draw enumeration): 5/21, 13/216, 9/38,
E[JZ] = −5011/388773 against −1171/1646568. The rows' hypothesis arithmetic holds: 3·22 = 66 at p = 33, n = 2 (the
boundary), 3·14 = 42 at p = 21, n = 1, and bin counts ≤ 16 at j = 13 and 14.

## The compile (report 29i)

I read the report after my own reading of the sources and before writing this report. All 15 theorems are on the
three standard axioms, with exit 0 and no warnings. Its statements of `four`, `uniform_drift`, `range_change`,
`earlier_block`, `absolute_mean` and `second_moment` agree with my reading, and it makes the same two remarks as
my differences 1 and 4. The scan of rule 5 is clean in both its run and mine (no hit, and no `set_option`).

## (k) The record

**Statement the record may make** (Lean, compiled, both referees permitting). For coprime p, R, b = pR, k+n+1 ≤ m,
j = r+k, i = j+n, a frozen legal history with at most ⌊p/2⌋ uses per bin, 3(⌊p/2⌋ + 2(n+1)) ≤ 2p, R ≤ p^n and
2(i+1) ≤ b, and for any test (arity a, Σw ≤ 1, either centre, any deadlines), Z = δ_{i+1} − δ_i along the
continued draw of n+1 pairs satisfies:
- −2aM/p ≤ Z ≤ 2a/b and |Z| ≤ 2a(M+1)/p pathwise, under `ChargeBound` M;
- E|Z| ≤ (2 + 4·9^(n+1))a/b, and E[Z²] ≤ PC/(pb);
- |δ_{j+n} − δ_j| ≤ nP/p on every continuation;
- |E[JZ]| ≤ G(D + 1/p)/b with J the cap test after n new pairs, for D ≥ 1/10 unconditionally, and for D < 1/10
  under `Windows`, `Balanced`, `WordTests`, |δ_j| ≤ D, a ≤ n, distinct letters per positive atom and ordinary
  deadlines > i. Sizes: at n = a = 800, C has 768 digits and 10^770 < G = F_800 < 10^771.

**What rests on the unrefereed pull request 250.** The D < 1/10 branch rests entirely on `uniform_drift` (with
`rateK`, `distinct`, `aligned`). Everything else uses from 250 only `av` and `mono`, `add`, `scale`, `sum_av`
(read: elementary statements on a nonnegative-weight average). `pointwise`, `range_change` and `earlier_block`
use nothing from 250. If `uniform_drift` were withdrawn, the first two estimates and the third for D ≥ 1/10
would stand, and the third for D < 1/10 would not.

**What the record must not state:** the indexed family (`ChargeBound`, `Balanced`, `WordTests`, `Windows` for
every test), the Taylor step, (6), the bound on T, or the chain. Conjecture 4 is OPEN. C4.55 is on paper,
conditional and asymptotic, and was read here only; nothing here bears on it.

**Target B step (1) after this.** The three bounds of (4) are in Lean for one test. Next come the indexed family
(issue 257), then the exponential Taylor estimate per test, then (6) and the bound on T.

## Rule slips of my own

- **`FIRST.md` was not written before I read the proof sketch.** I read NOTES.md in one pass before writing it,
  so the notes' short proof paragraph had been seen; `FIRST.md` says so. It was written before any Lean source
  was read.
- **The clock time in `FIRST.md` came from an earlier call.** "18:30 UTC" was read by `date -u` in the call
  before the write (18:29:57), not in the same call.
- **One Python edit on ivory ran without `nice -n 19` and `timeout 20`.** It was the heredoc that edited
  `pathwise.py`, under a second.

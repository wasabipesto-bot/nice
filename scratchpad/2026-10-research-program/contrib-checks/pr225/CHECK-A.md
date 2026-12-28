# Pull request 225 (`bin-signs`), referee A: statement audit against C4.36 §3.3 and C4.44 §3.1

Referee A, alone. Lean not compiled by me. `A/FIRST.md` was written (12:39 UTC by `date -u`) before any file of
`bin-signs/` was opened. Report written 12:45 UTC (`date -u`). The compile report
(`compile-2026-12-28c/REPORT.md`) did not exist when this was written: no comparison with it. Markers:
**[D]** derived or recomputed here, **[R]** only read.

## Verdict

**PROVED AS STATED (as a reading of statements; Lean not compiled by me).** No error, gap or counterexample. The
kernel K_U of the Lean files (`paired`) is, letter by letter, O's weight ∏_c F_c(k_c) on retained prefixes times
the avoidance of U; the difference `delta` is exactly the quantity O §3.3 must bound (actual depth-i score minus
the score with the top l pairs refreshed, lower string kept). No string-dependent factor, no constant. Two
wording points and one wrong pointer (below), none changing a statement.

First (the verdict line of the assignment): **none**. Closest to a difference: for 0 ∈ U, `paired` means
"avoid U ∪ {0}", while O's literal test U ⊆ S is identically 0 (zero is never in S). The notes say so (lines
37-40); O never needs such a U except through the exponential path, where `respects` requires each tuple letter
nonzero, i.e. the literal test. The record must state the fixed-set theorem for U not containing 0.

## (a) Statement audit [D]

O's weight, recorded text (O lines 71-90; C4.44 lines 129-136): digits split into bins by residue mod R; zero
deleted, so m_0 = p - 1, m_c = p; a prefix of 2i digits is retained iff its digits are distinct, nonzero and
every bin count k_c ≤ ⌊p/2⌋; weight ∏_c p^(k_c)/(m_c)_(k_c), zero elsewhere; ν_i = uniform root times weight
(not normalised). O §3.3 adds 1[U ⊆ S], S = nonzero letters unused.

Lean, hypothesis by hypothesis:
- `weight p m k` = p^k / m(m-1)…(m-k+1) if k ≤ ⌊p/2⌋ (ℕ division), else 0. Same threshold, same side (≤),
  per bin.
- `offset p R d` = d mod R on Fin (pR); `available p R c` = p - 1 if c = 0 else p. Bin of zero = {0, R, …,
  (p-1)R}, the one holding the digit 0: matches m_0 = p - 1.
- `weights` = ∏ over all c ∈ Fin R of weight(p, avail c, count_x(c) + count_y(c)): the count is over the union
  of both strings, as O's k_c (total count in the 2i digits). Empty bins give factor weight(·,·,0) = 1.
- `score U x y` = weights if x injective, y injective, x and y share no digit (`apart`), and no digit of either
  is in U; else 0. `paired U` = score with U ∪ {0}. So `paired U (A, B)` = [no zero, no digit of U, no repeat
  within or across the strings] · ∏_c F_c(a_c + b_c) = O's weight · 1[U avoided]. **K_U is O's weight exactly**
  (zero excluded, repeats across the cut, per-bin cap, availability p - 1 in the bin of zero, no normaliser).
- `separate`: Sep(score/10^(n+m)) for strings of lengths n, m, any p > 0, any avail ≥ p - 1, any bins, any
  finite digit type. `Sep` = finite binary tree of midpoints whose leaves are g(x)·f(y) with real |g|, |f| ≤ 1.
  So score/10^(n+m) is a dyadic average of such products, exactly. `fixedSet` (Offsets) specialises n = 2r,
  m' = 2m: 10^(2r+2m) = 100^(r+m).
- `transfer`/`Sep.transfer`: for an ℝ-linear map T into ℂ, if ‖T(g⊗f)‖^E ≤ ε for all real unit-bounded g, f,
  then ‖T(K)‖^E ≤ ε for every Sep K. `Tests x y z E ε`: for all complex g, f with norm ≤ 1,
  ‖E_s g(x_s)(f(y_s) − E_j f(z_{s,j}))‖^E ≤ ε. `weighted`/`fixedSet`: under Tests,
  ‖E_s (K_U(lo x_s, hi y_s) − E_j K_U(lo x_s, hi z_{s,j}))‖^E ≤ (100^i)^E ε, for arbitrary decoders lo, hi.
  Real tests suffice, so the hypothesis is weaker than Tests; Tests is what 223 supplies.
- `delta p R r m k c a₀ U` (Bridge): y = a₀ + p h, h uniform on [0, p^(r+m-1)), i.e. y uniform on the class
  a₀ mod p in [0, p^i); `rep` = R^i (c y^e mod p^i) (223's `Projection.lean`), the CRT representative ≡ 0 mod
  R^i, ≡ y^e mod p^i, whatever representative c of R^(-i) is chosen (any c with R^i c ≡ 1 mod p^i: c y^e mod p^i
  is the same residue); `low` = digits of rep mod b^r (r digits of each word); `high` = m digits of each
  W_e = ⌊V_e / b^r⌋ (`words`, cast to ZMod(b^m), faithful as V_e < b^i). `digits b n u v j` reads position j as
  digit ⌊j/2⌋ of u (j even) or v (j odd): units first, square before cube, leading zeros kept (O line 68-69:
  "from the units upward, including zeros"). `step` adds (b^k R^(m-k) j₂, b^k R^(m-k) j₃) mod b^m with
  j₂, j₃ independent uniform on [0, p^(m-k)); at k = m - l this is O's T = b^(m-l) R^l ℤ mod b^m, refreshing
  the top l digits of each word in its class mod R^l, the two coordinates independent (O lines 175-178).
  Δ = E_y[K_U(low, high(W)) − E_{j₂,j₃} K_U(low, high(W + step))]: the lower string is kept, the redraw is
  scored with fresh counts, fresh repeat and zero checks. **This is ν_i f − (O's Π_l applied to the weighted
  functional), f = 1[U ⊆ S], the quantity O's (2) needs before §3.4 identifies the second term with the draw.**
- Reading order: K_U is invariant under permutations within each string (counts, injectivity, avoidance), so
  the order matters only for deadlines; there it is C4.44's (pair d = position d of both words).
- `weighted400`: p prime ≥ 5, a₀ coprime to p and a₀ < p, R coprime to p, R² ≤ p^15, 1 ≤ l ≤ 801,
  i ≥ 160900, R^i c ≡ 1 mod p^i, any U: ‖Δ‖^400 ≤ (100^i)^400 / p^i with m = ⌊i/100⌋, r = i − m, refresh l.
  `weighted4000`: R ≤ p^9, 1 ≤ l ≤ 1130, i ≥ 2267000, m = ⌊i/1000⌋, exponent 4000. `weightedA`: R ≤ p^A,
  m = ⌊i/(100(A+1))⌋, 1 ≤ l, 2l + 7 ≤ m, exponent 400(A+1). O's a₀ = 2 is an instance (p ≥ 5). No hypothesis
  beyond 223's own; the ones present (prime, p ≥ 5, coprimality, inverse c) are met by O, C4.37 and C4.44.
- `absorb`: from ‖z‖^(400N) ≤ (100^i)^(400N)/p^i and 100^(2000N) ≤ p^3, ‖z‖^(1000N) ≤ 1/p^i.
- `exponential` (Deadlines): `tilt` = K_U · exp(t(Σ_{j∈s} w_j A_j − u)), A_j(a, b) = 1[L_j(a) ∧ H_j(b)] for
  arbitrary predicates L_j of the lower and H_j of the upper string; w_j ≥ 0, Σ w_j ≤ 1, t real, |u| ≤ 1;
  under Tests the bound is (100^i e^(2|t|))^E ε. O's f = exp(σt(H(S) − u)), 0 ≤ u ≤ 1, t ≥ 0 (O lines
  234-240) and C4.44's exp(±t(H_i − u_i)), u_i = w∏λ ∈ [0, 1] (L lines 144-150) are instances: H(S) = Σ_τ P(τ)
  1[τ ⊆ S] and 1[τ ⊆ S] = 1[τ nonzero and avoids the lower digits] · 1[τ avoids the upper digits].
- `respects tuple due d i v` = ∀q: tuple_q ≠ 0 and no position j of v with d + ⌊j/2⌋ < due_q holds tuple_q.
  `timed` uses d = 0 on the lower string, d = r on the upper, both re-evaluated on the redrawn upper string.
  Conjunction = "letter q nonzero and absent from pairs 0 … min(i, due_q) − 1" = letter q ∈ S_min(i, j_q) of
  C4.44 line 147 (S_e = nonzero letters not in pairs 0..e−1, CHECK-C A1). Deadline 0 still rejects zero (S_0
  omits zero, L line 147). A deadline beyond the cut splits as (avoid all r lower pairs) ∧ (avoid upper pairs
  r..due−1): each A_j is a product of a lower and an upper predicate, so it is a Sep atom (`gate`).
  `deadline400` (R² ≤ p^15 row), `deadlineA` (R ≤ p^A row; at A = 9 it covers the 4000 row, since i ≥ 2267000
  and l ≤ 1130 give m ≥ 2267 = 2·1130 + 7): ‖Δ_t‖^(400N) ≤ (100^i e^(2|t|))^(400N)/p^i.
- `budget`: L ≥ 0 and (L B)^(2000N) ≤ (p^i)^3 with ‖z‖^(400N) ≤ B^(400N)/p^i give (L‖z‖)^(1000N) ≤ 1/p^i.

Scan of the ten files for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax,
native_decide, decide, sorry, admit, axiom, opaque: **no hit**. Imports: Mathlib, the chain Split → … → Timed,
and 223's `Original` (in Bridge). Lean not compiled by me; `push Not` (Letters line 61) is a recent Mathlib
tactic name: the compile will show whether it elaborates.

## (b) Lower decoder [D]

`low_mod`: rep(y mod p^r) and rep(y) are both ≡ y^e mod p^i (`spec`), hence ≡ mod p^r, and (y mod p^r)^e ≡ y^e
mod p^r; both are multiples of R^i, hence ≡ 0 mod R^r; p^r, R^r coprime (needs p coprime to R, a hypothesis):
congruent mod (pR)^r. So the first string is a function of x = y mod p^r. `compose` feeds x_t = y_t mod p^r,
matching 223's `original`, whose lower test is G(y mod p^r) with G arbitrary on ℕ (223 point (a)). Sound.

## (c) Cost and absorption against the record [D]

Where the record uses 4^i 16^(2i) = 1024^i: O §3.3 lines 207, 230, then line 245-248 (ε_i = p^(−i/1000),
"i ≥ d absorbs the Taylor costs and log p grows past the fixed separation constants"), used in (2) line 278
and in (6)/(8) (2ε_(i−1) ≤ 1/b). C4.37 §2.1 (paired-heads lines 118-122): ε_i = p^(−i/(1000(A+1))).
C4.44 line 226-236 and R4 A5. In each place the inequality needed is |Δ| ≤ cost·p^(−i/(400N)) ≤ p^(−i/(1000N))
summed over the tests; Lean gives the first with cost 100^i (resp. 100^i e^(2|t|)), stronger than 1024^i.
- Threshold: 100^(2000N) ≤ p^3 ⇔ ln p ≥ (2000/3) N ln 100 ∈ [3070.11345, 3070.11346]·N (rigorous series
  bounds, `A/consts.out`); the record's own condition with 1024 is (2000/3) N ln 1024 = 4620.98·N. Base-free
  as stated (a power inequality); R4's 4621 is natural log (10 ln 2 · 2000/3).
- O (N = 1), R1 (N = 1), C4.37 at fixed A (N = A + 1; R2 at A = 9: N = 10): p → ∞ in each ("sufficiently
  large p"), so `absorb`'s condition holds eventually. Depth cutoffs: O and R1 use (1) only at i ≥ d =
  ⌈p^(2/5)⌉ (O line 111), and i ≥ 160900 then holds for p ≥ 160900^(5/2) ≈ 1.04·10^13; at A = 9, i ≥ 2267000
  holds for p^(2/5) ≥ 2267000. Both are far below p ≥ 100^(2000/3) that `absorb` already needs.
- C4.44 (N = A + 1, A growing): R4's ln p ≥ 4621(A+1) implies ln p ≥ 3070.12(A+1), so `absorb` holds there.
  `weightedA`/`deadlineA` need 2l' + 7 ≤ ⌊i/(100(A+1))⌋ for l' ≤ h = n + 1 = O((A+1)^3) at i ≥ d0 = ⌈p^(2/5)⌉:
  true eventually since A = O((log log p)^(1/10)) (the same margin as CHECK-C B3).
- Summed tests (O "polynomially many", C4.44 e^L signed tests, t ≤ p^0.26): `budget` with L = number of tests
  needs 2000(A+1)(ln L + i ln 100 + 2t) ≤ 3 i ln p. Under ln p ≥ 4621(A+1) it suffices that
  ln L + 2t ≤ ((3·4621 − 2000 ln 100)/2000)·i = 2.3263·i [D, exact bounds]; with i ≥ p^(2/5), t ≤ p^0.26,
  ln L = O((n+41)(A+1) ln p) this holds for large p. **So C4.44's family meets `budget` under R4's
  hypothesis, eventually, with an ineffective threshold (the O in L).** This is my derivation; the notes do
  not assert it and it is not a Lean statement. For O, N_* = p^(O(1)) tests, t ≤ e^K p^(1/4): same, N = 1.
- Per application, the Lean statements together give: the written inequality with 100^i in place of 1024^i
  (stronger) on the three ranges, `absorb` turning it into |Δ| ≤ p^(−i/(1000N)) under 100^(2000N) ≤ p^3,
  which the record's own hypotheses (p → ∞, or R4's condition) imply. The step "count of tests × per-test
  bound ≤ ε_i" stays written (one line per application, given above).

## (d) The proof, exact arithmetic [D]

- Rows: averaging (f(x) + σ(3/5)1[x=t])(f(y) + σ(5/3)2^t C(t,y)) over σ gives f(x)f(y) + 2^t 1[x=t] C(t,y);
  with weight 2^(−t) on row t and 2^(−n) on all-tails, the sum is f(x)f(y) + 1[1 ≤ x ≤ n] C(x,y) = f(x+y)
  (x = 0: f(0) = 1). `rows` recursion checked by hand (half of row t+1 and rows from t+1). Bounds: first
  factor ≤ 2/5 + 3/5 = 1 at x = t ≥ 1; second: y = 0 gives C = 0; y ≥ 1: |C| ≤ (2/5)^(t+y) (both terms in
  [0, (2/5)^(t+y)]), correction ≤ (5/3)(4/5)^t(2/5)^y ≤ 8/15, plus f(y) ≤ 2/5: ≤ 14/15. Exact on
  p ≤ 39 and 97, 101, both availabilities, t, x, y < 25: largest leaf factor 1 (attained only by f(0)); the
  identity exact for p ∈ {2,3,5,7,11}, a ≤ 6, b < 12 (`A/consts.py` items 2, 3).
- `falling`: for k + 1 ≤ ⌊p/2⌋ and m ≥ p − 1, 2(m − k) ≥ 2(p − ⌊p/2⌋) ≥ p, so F ≤ 2^k, bin of zero included;
  p = 2: F_0(1) = 2; p = 3: F_0(1) = 3/2. Exact for every p ≤ 400, both bins (item 1). Beyond the cutoff
  f = 0, so f = F/5^k satisfies 0 ≤ f ≤ (2/5)^k everywhere, f(0) = 1.
- Product over bins: ∏_c 5^(a_c+b_c) = 5^(n+m') (`total_two`), empty bins factor 1; letter coin: mean
  (pass(a)miss(b) + miss(a)pass(b))/2 = 0 if a, b > 0, else 2^(−(a+b)) (exact, item 4); product over digits
  2^(−(n+m')) times 1[apart]; internal repeats and U ∪ {0} by the separate indicator atom `allowed`.
  10^(2r+2m) = 100^i < 1024^i.
- Exponential: exp(t(Σ w_j A_j − u)) = e^(−tu) ∏(1 + (e^(t w_j) − 1)A_j) for A_j ∈ {0,1}; `combine`:
  ‖z + a u‖ ≤ (1 + |a|) max; `exp_cost`: if e^(tw) ≤ 1, 1 + 1 − e^(tw) ≤ 1 − tw ≤ 1 + |t|w ≤ e^(|t|w); else
  e^(tw) ≤ e^(|t|w). Product e^(|t| Σw) ≤ e^(|t|), times e^(−tu) ≤ e^(|t|): e^(2|t|). Sound, both signs.
- `absorb`/`budget`: raise to the 5th power: ‖z‖^(2000N) ≤ (100^i)^(2000N)/p^(5i) ≤ p^(3i)/p^(5i); square root
  of p^(−2i) is p^(−i). Sound. `Sep.transfer`: ‖T((P+Q)/2)‖ ≤ max(‖TP‖, ‖TQ‖). Sound.

## (e) Deadlines against C4.44 §3.1 and R4 [D]

Events: `respects`/`timed` = C4.44's "letter q ∈ S_min(i, j_q)" (shown in (a)), deadlines on either side of
the cut, a forbidden set per position (pair d forbids {tuple_q : due_q > d}), fixed before the root, re-read on
the redrawn pairs (R4 A5: "deadlines inside the block are read on the drawn pairs"). Lean is more general
(deadlines per tuple, not per test; arbitrary predicates in `exponential`). R4 on paper → Lean: A1/A2
(per-position factors, cost 2^(10i)) → `gate`, `separate`, `exponential` (cost 100^i); A3/A4 (products,
Taylor e^(2t)) → `mixture`/`centered` (exact product, no Taylor, e^(2|t|)); the arithmetic of A5 → `budget`
given its condition. Still written: the law and the centre u_i (C4.44 §2), the identity "weighted redraw =
draw from remaining letters, killed at the cap" (O §3.4, (2)), the count of tests and t ≤ p^0.26 (hence the
budget condition, decided in (c) above), the drift (4), §3.2-§3.3 of C4.44 and everything after.

## (f) Kill rules [D]

224: exact equality for the weighted test (Sep is an identity, cross repeats, empty bins on either side) —
met; factors real, bounded by one — met; cost 100^i ≤ 4^i 16^(2i), independent of the number of bins — met;
the functional (`difference`) compares actual and refreshed words with the same tree — met. 226: both signs,
arbitrary finite nonnegative masses of total ≤ 1, arbitrary per-position forbidden sets across the cut, loss
e^(2|t|) with no support or bin factor — met. Formal connection to the deadline law: only through `timed`
(events and functional); the law itself is not formal.

## (g) Use of pull request 223 [R statements, D instantiation]

Used: `rep`, `spec`, `words`, `Words`, `offsetStep`, `redraw`, `original`, `rate400`, `rate4000`, `rateA`
(statements as the 223 section lists them). `compose`/`schedule` instantiate G = g, f arbitrary complex
unit-bounded; Tests follows by unfolding `original` and `redraw` and `expect_product` over Fin(p^l) × Fin(p^l)
(the iterated double average of `redraw` equals the average over pairs): the two refreshes stay independent.
I did not compare the merged `line-energy/` with revision cd54962 myself (the assignment records no
difference); the statements I read in `Original.lean` match the 223 section's list.

## (i) The contributed check.py [R]

Row identity with bound asserts on 1,200 count pairs (non-vacuous); `direct` (sequential ratios p/(m_c − k + 1),
an independent computation of the weight) against the separated product for 4-digit base-10 strings at
(p, R) = (5, 2) (non-vacuous); `words` at three tiny (p, R, r, m, l) with a₀ = 2 (tests definitions, far
from every cutoff); `deadlines` checks a Python split against the Python direct set, not Lean's ⌊j/2⌋ indexing
(so it does not test `respects`); the exponential check is an identity in powers of 2. Not run by me.

## Wording and pointer slips

- W1 (notes lines 37-40 vs `weighted*` table, line 158 "For every U"): for 0 ∈ U the Lean quantity is not
  O's U ⊆ S (which is 0). Record "for U not containing 0".
- W2 (assignment pointer): `W3/C4-QS.md` §1 contains no weight and no cutoff of a weight (it is Proposition E
  and Theorem I; its "simulation" is the machine run cut at T₀). The record of the weight is O §2 and C4.44 §2.
- W3 (notes line 169-170): "This threshold is large" — 100^(2000N) ≤ p^3 is ln p ≥ 3070.11·N, below the
  record's own 4620.98·N; the record's hypotheses imply it.

## What the record may state

Given a clean compile: **C4.36 §3.3 (the passage of the weights through (1)) is proved in Lean for the
fixed-set tests (U a set of nonzero digits; U = ∅ for mass) and for exponential tests K_∅·exp(t(H − u)),
H = Σ w_j A_j with w_j ≥ 0, Σ w_j ≤ 1, each A_j an indicator of a lower-string predicate and an upper-string
predicate (C4.44's deadline tests included), any real t, |u| ≤ 1: the depth-i weighted score minus its
refresh of the top l pairs is bounded by the product-test bound times 100^i (resp. 100^i e^(2|t|)), uniformly
in the bins; with pull request 223, |Δ| ≤ 100^i p^(−i/(400N)) for R² ≤ p^15, l ≤ 801, i ≥ 160900 (N = 1);
R ≤ p^9, l ≤ 1130, i ≥ 2267000 (N = 10); R ≤ p^A, m = ⌊i/(100(A+1))⌋, 2l + 7 ≤ m (N = A + 1); and
|Δ| ≤ p^(−i/(1000N)) when 100^(2000N) ≤ p^3.** The cost 4^i 16^(2i) of O becomes 100^i. Written still: §3.1
beyond 223's statements, the identification (2) (§3.4), the count of tests and the budget condition for
O's 𝓗 and C4.44's family (holds for large p, shown in (c)), §4 to §7, C4.44 §2 (law, centre), (4), the chain.
C4.36, C4.37, C4.44 may say their §3.3 step is in Lean as above; their conclusions remain written.

**Must not state:** that (2), §3.4, the drift, C4.36, C4.37 or C4.44 is proved in Lean; that the Lean
theorems cover U ∋ 0 as O's test; that the budget condition for C4.44's family is a Lean statement or has an
effective threshold; anything about conjecture 4 (decided by nothing here).

**Target B after this:** next, O §3.4 and (2) (class structure of the refreshed words and the draw identity),
then the summation over tests (§6 charge exists in `Potential`), then the drift (4) and C4.44 §3.2-§3.3.

## Recomputed / only read

Re-derived: (a) every named statement against O §2/§3.3 and C4.44 §2/§3.1 (by reading the Lean sources);
(b); (c) thresholds and the budget condition under R4; (d) all arithmetic, with exact checks in
`A/consts.py` → `A/consts.out` (M4, one niced process, about a minute); (e); (f). Only read: 223's proofs
(not checked; statements only used), CHECK-C's derivations, check.py. Not done: compile, B's programs.

## Rule slips

None known. Nothing under /tmp or /dev/shm; no computation on ivory; one M4 process (busy count 0 read before,
in a call of its own); the memory bound is set inside the script via RLIMIT_DATA (macOS may not enforce it).
I read the bodies of 223's `Original.lean` rate theorems as well as their statements.

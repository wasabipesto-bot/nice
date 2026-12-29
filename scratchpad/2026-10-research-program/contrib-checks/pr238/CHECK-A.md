# Check A of pull request 238 (`contrib/lumen/moving-centres/`, claim 237; target B step (2))

Referee A. Read in full: `NOTES.md` (210 lines), the six Lean modules (580 lines), `check.py` (102) and `reproduce.sh`
(58), read, not run. Inputs read as Lean sources: `signed-sums/Terms`, `Centers`, `Slack`, `Records` (parts),
`ViaDraw`; `adjacent-draws/Shared`, `RootPair` (`rootPath`), `Couple` (`agree`); `continued-draw/Across`, `Cap`
(`mask`), `FreeRun` (`run`); `projected-draw/Equation` (`observed`, `drawn`, `gap`), `Readout` (`path`),
`TestsLaw` (`leftAt`, `statistic`, `exponentialTest`), `PathMass` (`fresh`). Recorded texts set beside them:
C4.36 = `offset-words/NOTES.md` §4, §5, §5.1, §5.2, §6, §6.1; C4.44 = `low-sampler/NOTES.md` "Notation for
simultaneous tests", §3.1, §3.2; issue 237 (read with a read-only `gh issue view`). Reports read: `pr236/CHECK-A.md`
(verdict, L1–L3, (g)), `pr230/CHECK-A.md` (verdict, statements, (e)). **Lean not compiled by me.** `A/FIRST.md`
was written at about 06:13 UTC, after reading only the notes' §1 statement and the record, before any proof. sha256 of the
six modules (first 16 hex): Variation 25866759…, Coordinates f41119c2…, CentreStep e5005d25…, LastHits 0049e100…,
DrawStep 79f7799b…, SignedStep 779c0afe…; they equal the compile report's.

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded sentence it is to replace, for the sentences listed in
(j). Four limits the record must carry (none a defect of the files):
- **(M1)** T, the signed continued-draw term (2), is not bounded: (3) and the two estimates reduce the record's (6)
  to a bound on T; the hits (4), (5), the Taylor step and (6) itself are not delivered (the notes say so).
- **(M2)** The ordinary centre ignores deadlines while `hit`/`alive` use them (C4.48's convention, used unchanged).
  The record's O tests have deadline s, and the record only steps to i+1 ≤ s (notes' index), where every coordinate
  of an ordinary test is active on both sides. No Lean statement here assumes i+1 ≤ s or restricts which tests of
  `Z` carry the ordinary centre. Harmless for (1), §2 and (3), which hold for every family; a later bound on T must
  assume that every ordinary-centred test has all deadlines > i (else its δ drifts by ≈2k/b per step with no
  compensating loss), and that the bins-with-deadline slots carry the weighted centre.
- **(M3)** The division bound in (1) is λ_j ≥ λ_i ≥ 2/b (from 2(i+1) ≤ b). It suffices for (1), whose error has no
  division loss; it does not suffice where (4), (5) divide by bλ_j: there the record uses λ_j ≥ 3/4 (C4.36 §5) or
  ≥ 0.8 (C4.44 §3.2) from i ≤ s, which no hypothesis here supplies.
- **(M4)** `check.py`'s "7,680 wrong updates" counts each of the 1,960 wrong test rows once per lower depth j; its
  signed identity is exp(a+b) − exp(a) = exp(a)(exp(b) − 1), algebraic once `value(i) − value(i+1) = lost` holds.

## Index convention

Notes and Lean: i = SHORTER depth, step i → i+1, j = i − n, long draw n+1 pairs. Record (C4.36 §5–6, C4.44 §3.2):
step i−1 → i, j = i − h, h = n+1. Below "N:" is the notes' index and "R:" the record's; N:i = R:i−1, N:i+1 = R:i,
N:(i+1−j) = R:(i−j) = h.

## (a) Statement audit (each re-derived from the source unless marked "read")

`Family.Test`, `Family.center`, `density`, `pairedGap`, `Tests`, `Slot`, `temperature` are imported from C4.48
(`import Terms`, `import ViaDraw`), not copied; `payoff z i t` is literally the `exponentialTest ∅ univ z.w z.digits
(fun _ => z.due) t (center i z)` inside `pairedGap`. `amp`, `age`, `coord` are new names with `factored`:
center i z = amp·∏ coord (both rows). Active rule: `moves z i q` ⟺ ordinary ∨ i < d_q (N); record C4.44 §3.2
"only the k′ coordinates with deadline ≥ i can be lost at the last pair" (R: step i−1 → i) is d_q ≥ N:i+1 ⟺
d_q > N:i: **same set, same side** (my program: 0 mismatches against the record's formulas in 1,262,745 cases).
The ordinary centre ignores deadlines; membership uses them; C4.36 §5 has no deadlines for O tests (C4.44: all s);
see (M2).

| Lean (N index) | hypotheses | conclusion | recorded sentence it replaces (R index) |
|---|---|---|---|
| `variation` | 0 ≤ g ≤ f ≤ 1 | ∏f − ∏g ∈ [0, Σ(f−g)] | (tool) |
| `remainder` | 0≤g≤f≤h≤1, h−g ≤ e, c·h = f−g | (Σc)∏h − (∏f − ∏g) ∈ [0, Σ(f−g)(#s−1)e] | "by telescoping its product" (C4.44 §3.2) |
| `ratio` | 2i < b | u_{i+1} = u_i(λ_{i+1}/λ_i)^a | exact target update (R: u_i from u_{i−1}) |
| `first_step` | 2(i+1) ≤ b | 0 ≤ u_i − u_{i+1} ≤ 2Wa/b | "the change of target is O(n/b)" (C4.44 §3.2) |
| `block_bound` | j ≤ i, 2i ≤ b | 0 ≤ u_j − u_i ≤ 2Wk(i−j)/b | (R: u_j − u_{i−1}) |
| `correction` (1) | j ≤ i, 2(i+1) ≤ b | 2a u_j/(bλ_j) − (u_i − u_{i+1}) ∈ [0, 4Wa(k−1)(i+1−j)/b²] | "target loss is 2k′u_j/(bλ_j) + O(n²h/b²)" (C4.44); "λ_{i−1}^a − λ_i^a = 2aλ_j^{a−1}/b + O(b^−2)" (C4.36 §5.2) |
| `letter_step` | none | x ∈ S_{min(i+1,t)} ⟺ x ∈ S_{min(i,t)} ∧ ¬(i<t ∧ x ∈ {d_{2i}, d_{2i+1}}) | S_{min(i,j_q)} (C4.44 notation) |
| `alive_step` | none | alive_{i+1} ⟺ alive_i ∧ ¬hit_i | "a tuple already lost at j cannot return" |
| `exact_loss` | none | H_i − H_{i+1} = L_i (tuple once) | "subtract double hits" / §5.2 "lost just at the last pair" |
| `actual_change` | none | δ_i + Z = δ_{i+1}, Z = (u_i − u_{i+1}) − L_i | C4.36 Z = δ_{H,i}(S_+) − δ_{H,i−1}(S_−) |
| `sandwich` | j ≤ i, 2(i+1) ≤ b | 2au_j/(bλ_j) − L_i − Z ∈ [0, budget] | (1) carried to Z |
| `payoff_eq` | none | `payoff z (r+m) t` at x, v = exp(t·δ_{r+m}(path x v)) | e^{σtδ_{H,i}} on the projected side of (2) |
| `dev_eq` | d, e agree below 2i | δ_i(d) = δ_i(e) | "A sees only the shared letters" (236's `ha`) |
| `as_paid` | r+m = i, m−k = n, r+k = j | drawn(payoff_i) = 𝔼_{a<p^{j−1}} paid(a₀+pa, n, exp tδ_i) | pr236 (L2): root average |
| `one_root` | 236's hypotheses | paid_long(exp tδ_{i+1}) − paid_short(exp tδ_i) ≤ contribution | C4.36 §6 single exponential, per root |
| `draw_step` | same, any a₀ | drawn_{i+1} − drawn_i ≤ 𝔼_a contribution | (2) at (R:i,h) minus (2) at (R:i−1,n), projected sides |
| `slot_step`, `signed_step` | widths n+1≤m≤i+1, n≤m′≤i, inverses, spare | V_{i+1} − V_i ≤ T + Σ‖gap_{i+1}‖ + Σ‖gap_i‖ | first paragraph of the proof of (6), with 2ε_{i−1} |
| `space` | 0<p, 1≤N, n+1≤D, Ready p N D | ⌊p/2⌋+2(n+1)+1 ≤ p | 236's spare condition |
| `depth_succ` | Depth p i | Depth p (i+1) | — |
| `fixed_estimate`, `variable_estimate` | see (e) | ∃E ≥ 0, E^{1000N} ≤ p^{−i}, V_{i+1} ≤ V_i + T + 2E | (6) minus the bound on T, ε at the short depth |

Re-derived: every row (identities by hand, the side conditions from the definitions). In `ratio` the hypothesis is
2i < b (only λ_i ≠ 0 is needed); `block_bound` needs 2i ≤ b; the notes' blanket "2(i+1) ≤ b" is stronger. No
Lean hypothesis is missing from the notes, none from the record's range (below).

## (b) The deterministic estimate (1) — re-derived, and tested

Insertion identity: (c_a + C)(h_aH) − (f_aF − g_aG) = h_a(CH − (F−G)) + (h_a−f_a)(F−G) + (f_a−g_a)(H−G), expanded
by hand (both sides equal h_aCH − f_aF + f_aH − g_aH + g_aG, using c_ah_a = f_a − g_a). Bounds: h_aE ≤ D(s−1)e
(h_a ≤ 1, E ≥ 0), (h_a−f_a)(F−G) ≤ eD (h_a − f_a ≤ h_a − g_a ≤ e, `variation`), (f_a−g_a)(H−G) ≤ (f_a−g_a)se;
sum = D_new·s·e; nonnegativity: three nonnegative products. In `correction`: h, f, g = coord at j, i, i+1;
c_q = (f−g)/λ_j; for a moving q, coord_j = λ_j (deadline > i ≥ j), so c·h = f − g; for a frozen q, f = g, c = 0;
e = (i+1−j)·2/b from `coord_bound` (age difference ≤ i+1−j); D = a·2/b (`total_delta`); ×amp. Hence
budget = 4·W·a·(k−1)(i+1−j)/b². Arity 0: a = 0, budget 0 (k−1 = −1 is real). k = 1, all frozen, w = 0: right
side 0, and the error is 0. λ_{i+1} = 0 (2(i+1) = b) allowed: `strict` needs only 2j < b.
Independent route (mine, for the sign and the constant): error = (2a/b)(u_j/λ_j − u_i/λ_i) + u_i(a(1−x) − (1−x^a)),
x = λ_{i+1}/λ_i; first term ≥ 0 since u_i/u_j ≤ (λ_i/λ_j)^a ≤ λ_i/λ_j for a ≥ 1, and ≤ (2a/b)(k−1)·2(i−j)/b·W;
second in [0, W·a(a−1)·2/b²] (u_i/λ_i² ≤ Wλ_i^{a−2}). Sum ≤ 4Wa(k−1)(i−j)/b² + 2Wa(a−1)/b² ≤ budget.
**Sharpness:** for k ≥ 2 the ratio error/budget → (2(i−j)+1)/(2(i−j)+2): exact values 0.9995 (b = 10⁶, i = 1000,
j = 0, k = 2), 0.75 (i−j = 1), 0.5 (j = i); max 0.95 over my small grid. The constant 4 cannot be lowered; halving
it fails in 66,403 of my cases. Both signs hold in every case (lower side reversed fails in all 773,027 cases with
positive error).
**Scale.** With i+1−j = n+1 = h and a ≤ k ≤ n: error ≤ 4Wk²h/b² ≤ 4n²h/b², C4.44's O(n²h/b²), uniform in k
(variable A), absolute constant; C4.36's "O(b^−2) since h is fixed" is the k = a_H case. This is what §3.2 needs
(it is then absorbed into C_n/(bp) since b ≥ p). For λ_j ≥ 2/b against (4) see (M3).

## (c) The actual loss — re-derived, and tested on every path

`history i d t` = fresh(d, 2·min(i,t)): nonzero and not among path letters 0..2min(i,t)−1, the lower root
included (`path`: indices < 2r are the root, then square digit at even, cube digit at odd offsets), so index 2i
is the square and 2i+1 the cube of pair i, square before cube; S_0 omits zero: the record's S_{min(i,j_q)}.
`letter_step` checked case by case: t ≤ i (no change, and i < t false), t = i+1, t > i+1; it is a set identity,
valid on illegal paths. `hit` is an existential over coordinates, so two matches remove the weight once; atoms are
indexed by `Fin z.atoms`, so a repeated tuple is two atoms, each counted once. Deadlines 0, i (frozen at this step)
and i+1 (active) are on the record's side. `actual_change`: H_{i+1} − u_{i+1} = H_i − L_i − u_{i+1} = δ_i + Z.
`sandwich` is (1) after cancelling L_i. Z on the long path is the record's last change: δ_i is evaluated on the
long path clipped at 2i letters (= S_−), δ_{i+1} on 2i+2 letters (= S_+). `payoff_eq`: `test ∅ = 1`,
`statistic` = `value` at depth r+m since `leftAt x v t` = history (r+m) (path x v) t by definition, centre
`center (r+m) z`: exp(t·δ) with the centre of THAT depth. `dev_eq`: `history_eq` (C4.49).
Tested (exact, all 6^{2(i+1)} paths over letters 0..5, i ≤ 2, arity ≤ 3, deadlines {0..i, i+1, i+2, 50}, atom lists
with a repeated tuple, internal repeats and zeros): 531,828 path/deadline cases (511,408 illegal paths), alive_step
and exact_loss at every one, 54,216 double-hit atoms, actual_change for both centres, sandwich in 2,774,376 cases;
dev_eq on 20,736 cases.

## (d) The comparison (2), (3) — re-derived from the sources

`as_paid` is `drawn` unfolded (`rootPath` = `path (low …) (words …)`, n = m − k): it IS pr236's missing (L2)
statement for the payoffs used (history exponentials), with the average over a₀ + p·a, a < p^{j−1}, j = r+k. At
j = 0, p^{0−1} = 1 (one root a₀) under natural subtraction; `drawn` uses the same convention, so it is consistent,
and in both estimates j = i − n ≥ 15,228,000 − 800 > 0 (fixed; variable likewise), so j = 0 never occurs.
`slot_step` instantiates `draw_step` with r = i+1−m, k = m−(n+1), r′ = i−m′, k′ = m′−n: frozen depth r+k = r′+k′ =
i−n = j on both sides, widths m, m′ free, long refresh n+1, short n, long inverse c (mod p^{i+1}), short c′
(mod p^i). Both `pairedGap`s are C4.48's verbatim (gap = observed − drawn with `center (i+1)` resp. `center i`,
refresh n+1 resp. n). `with_errors`: Re a − Re b ≤ d + ‖a−u‖ + ‖b−v‖ (re ≤ norm). V_d = `originalSum` =
Σ over all Slot p R n s (Bool sign × [bins at every deadline 0..s, R^n ordinary, R^{n+1} narrow, (pR)^40 extra])
of Re `observed` of exp(±t δ_d) at depth d: C4.36 §6's ν_d V_d(t) through C4.47/C4.48's reading of `observed`
(read, from pr230). Same family Z, same t at both depths: this is (6) as stated ("V_i(t) … V_{i−1}(t)") and as used
in §6.1 (t = t_i at both); the depth dependence of t_i is paid later by B_{i−1} in (8), not here.
One-sidedness: (3) bounds V_{i+1} − V_i above only; (6) is an upper bound, so this is the direction it needs.
Chaining: each V_d is at width ⌊d/100⌋ (resp. ⌊d/(100(A+1))⌋) both as long and as short depth, and c, c′ are any
inverses, so consecutive steps can use the same object.

## (e) The two estimates — hypotheses and thresholds recomputed exactly

Common: p prime, p ≥ 5, a₀ coprime to p, a₀ < p, p coprime to R, s ≤ pR, 2(i+1) ≤ pR, Depth p i (i ≥ p^{2/5}),
R^{i+1}c ≡ 1 (mod p^{i+1}), R^i c′ ≡ 1 (mod p^i), 0 ≤ K ≤ ln p/100, t = temperature p (pR) s u K, any u, both depths.
Fixed: R² ≤ p^15, n = 800, Ready p 1 (9·846): 10⁴·7614 = 76,140,000 ≤ ln p ✓ (notes); `room`: i ≥ 2000·7614 =
15,228,000, so n+1 = 801 ≤ ⌊(i+1)/100⌋ and 800 ≤ ⌊i/100⌋; long gap uses l = 801 ≤ 801 (C4.48's hl′), short
l = 800; depth i+1 via `depth_succ`; 2(i+1) ≤ pR for the long one, 2i ≤ pR for the short. E^1000 ≤ p^{−i}.
Variable: R ≤ p^A, n = block A = (A+1)((A+1)²+A+2)+A+10 (block 9 = 1129 ✓), Ready p (A+1) ((A+1)(n+46)):
10⁴(A+1)²(n+46) ≤ ln p ✓; `large` gives 2l+7 ≤ ⌊d/(100(A+1))⌋ for l = n at d = i and l = n+1 at d = i+1;
E^{1000(A+1)} ≤ p^{−i}. `space`: 4D ≤ 10⁴ND ≤ ln p ≤ p − 1, so p ≥ 4D+1 and ⌈p/2⌉ ≥ 2D+1 ≥ 2(n+1)+1 ✓ (D = 7614,
resp. (A+1)(n+46) ≥ n+1). `combine` uses p^{−(i+1)} ≤ p^{−i}. All re-derived.
Non-empty: any prime p with ln p ≥ 76,140,000, R = 1, a₀ = 1, c = c′ = 1, K = 0, s = p, i = ⌈p^{2/5}⌉ (then
2(i+1) ≤ p). Relative to the record: Depth p i (short depth ≥ ⌈p^{2/5}⌉ = d_0) is C4.44's i > d_0; 2(i+1) ≤ b is
weaker than the record's i ≤ s with λ_s ≥ 3/4; R² ≤ p^15 contains C4.36's R ≤ p^7; R ≤ p^A with block A is
C4.37 §2.1 / C4.44 §3.1. The p-thresholds are explicit and enormous (inherited from C4.48, pr230 A's point W).

## (f) What is delivered, what is left

Lean statements now (given the compile and 228, 230, 232, 236 standing): C4.44 §3.2's "target loss
2k′u_j/(bλ_j) + O(n²h/b²)" with constant 4 and the exact update; the deterministic half of C4.36 §5.2 ("λ_{i−1}^a −
λ_i^a = 2aλ_j^{a−1}/b + O(b^−2)"); C4.44's "only the k′ coordinates with deadline ≥ i can be lost", "a tuple
already lost cannot return", double hits once (pathwise, `exact_loss`); C4.36's Z and δ_i + Z = δ_{i+1}; the first
paragraph of the proof of (6) down to "at most the expectation of J e^{σtδ_{i−1}(S_−)}(e^{σtZ} − 1)", root-averaged,
summed over slots and signs with the two ε, on the ranges of (e). Left of target B, in order: the bound on T —
|Z| ≤ C/p (§4 atom bounds, PR 234's tests), the Taylor step (prefactor e^{σtδ_i} → e^{σtδ_j}, O(t²/(pb))), E|Z| ≤
C/b and |E[JZ]| ≤ C(D+1/p)/b via the density λ_j^{−2n}(1+O(D+1/p)) (pr236 L1), the hits (5), the double hit
O(1/(bp)) and §5.2's expectation (with (M2), (M3)); then (6) itself, (7) (`charge`, in Lean), (8), §6.2, §7, and
C4.37's transfer.

## (g) Issue 237's rules, one by one

Active = weighted coordinates with deadline ≥ i at i−1 → i: **met** (`moves`, same side, tested). Ordinary centre
independent of deadlines: **met** (age = i). Subprobability weights incl. zero and the empty product: **met**
(every theorem quantifies over all `Test`s; w = 0 and k = 0 tested). Deadlines at j, inside, at either endpoint:
**met** (all deadlines; tested 0..i+2, 50, 1000). Explicit uniform quadratic remainder on arity²·block/b²: **met**
(4Wa(k−1)(i+1−j)/b²). Stated positive density bound for division: **met formally** (λ_j ≥ 2/b), see (M3).
Small rational examples with both signs: **met** (`check.py` s = ±1), but the signed part is an algebraic identity
(M4). Missing link isolated: **met** (T named, §3 Scope).

## (h) My programs (`A/centres_a.py`, `A/loss_a.py`, outputs `A/centres.out`, `A/loss.out`; M4, nice 19, exit 0)

Written from the Lean definitions, with the record's formulas (R index) beside them. b ∈ {4,5,6,7,8,10,12,13,20},
all i with 2(i+1) ≤ b (102,420 cases at λ_{i+1} = 0), all j ≤ i, k ≤ 4 (k ≤ 3 for b > 10), deadlines
{0..i+2, i+7, 1000}, w ∈ {0, 1/3, 2/3, 1} and the ordinary row: 1,262,745 (b, i, j, test) cases, every assertion
(ratio, first_step, block_bound, correction) held; 171,904 with a = 0; 773,027 with positive error; record
formulas agree in every case. Mutants: deadline = i counted active fails 52,062 times; a = k for the weighted
centre fails 107,937 times and **cannot fail** in 101,227 cases with a < k: exactly w = 0 (centre 0) or
λ_{i+1} = 0 with a ≥ 1 (both sides 0), since x^a = x^k with a < k forces x = λ_{i+1}/λ_i = 0; upper constant halved fails 66,403; lower side reversed fails 773,027; double hit
counted twice fails 49,194 times (of 531,828 loss cases); new centre used for the old membership test fails
809,460 times and cannot fail when u_i = u_{i+1} (a = 0 or w = 0; 254,196). **Ordinary centre made to respect
deadlines:** against the record's λ_i^k it fails in all 42,369 cases with a deadline < i; against the Lean
theorems it cannot fail when made consistently (it is then the weighted row with w = 1), and within the record's
family it cannot fail at all, since O tests have deadline s > i: the convention is invisible there, see (M2).
Signed increment: δ_i + Z = δ_{i+1} exactly for both centres (the exponential identity follows algebraically).

## (i) The contributed `check.py` (read, not run)

`centres()` re-implements the centre formulas in Python (not the Lean definitions) and checks ratio, first_step,
correction, block_bound on b ∈ {6, 10, 13}; sound but not independent of the notes. My own count over the same
parameter set reproduces **46,464** cases, **12,810** with a = 0, **21,222** with positive error, and **7,680** for
the deadline mutant — counted inside the j-loop: 1,960 distinct wrong rows (M4). `signed()` checks exact_loss
(substantive) and the exponential identity (circular given exact_loss; t = 6b^k ln 2 only makes powers rational).
My count: **13,392** signed cases, **16** double-hit atoms (430 paths with positive loss). Nothing vacuous beyond
that; no λ_j lower bound beyond 2/b is tested, as none is claimed.

## (j) The record

May state (given the clean compile of `compile-2026-12-29c`, and 236 standing), in the record's index (step i−1 →
i, h = n+1, j = i − h): for every C4.48 test (either centre, any arity, any subprobability weights including 0, any
deadlines) and 2i ≤ b: u_i = u_{i−1}(λ_i/λ_{i−1})^a with a = k (ordinary) or #{q: d_q ≥ i} (weighted);
0 ≤ u_{i−1} − u_i ≤ 2Wa/b; 0 ≤ 2au_j/(bλ_j) − (u_{i−1} − u_i) ≤ 4Wa(k−1)h/b² (W = 1 resp. w; constant 4 sharp);
pathwise, the test loses at the last pair exactly the weight of tuples alive before it with an active letter equal
to the new square or cube (once per tuple), and δ_i = δ_{i−1} + Z; for the C4.48 family at one temperature at
both depths, ν_iV_i − ν_{i−1}V_{i−1} ≤ T + two projection errors, T the slot sum of lower-root averages of
M·E_cont[J_n e^{σtδ_{i−1}}(e^{σtZ} − 1)]; and on C4.48's ranges (fixed n = 800, R² ≤ p^15, ln p ≥ 76,140,000;
variable R ≤ p^A, n = block A, ln p ≥ 10⁴(A+1)²(n+46)), short depth ≥ p^{2/5}, 2i ≤ b: V_i ≤ V_{i−1} + T + 2E,
E ≥ 0, E^{1000N} ≤ p^{−(i−1)}. With (M1)–(M3) attached. **Must not state:** any bound on T, (4), (5), (6), (8), the
chain to C4.36 §7 or C4.37, or anything about conjecture 4.

## Compile report

`compile-2026-12-29c/REPORT.md` existed when I looked (06:19 UTC), after my verdicts were formed; compared: exit 0
for the six modules, 37 theorems on the three standard axioms, scan clean (my scan: no hit), hashes equal to mine,
and its account of the statements agrees with (a) (including its remark that `ratio` needs only 2i < b).

## Rule slips of my own

None known. All computation on the M4 in my folder (one detached chain, both scripts, one look after it had ended);
on ivory only reading, writing and one `timeout 20 nice -n 19 python3 -I -B` edit of my own script. Nothing left
running on either machine.

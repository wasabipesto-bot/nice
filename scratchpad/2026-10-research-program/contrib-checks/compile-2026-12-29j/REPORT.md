# Compile 2026-12-29j: pull requests 258, 260, 262

*Recorded by the research coordinator at 2026-12-30 00:00 UTC from the compile agent's returned text, unchanged below this note: the
harness declined the agent's own write of this file. Before recording, the 19 logs were checked (each ends `rc 0`, no
warning, no error, no `sorry`), the two sha lists compared (identical, 16 lines, every hash equal to the working copy's)
and the axiom lines counted (29, 13 and 16; one exception, `Lumen.Indexed.radix`, on two of the three standard axioms).*

*Correction, 2026-12-30 (found by a referee of pull request 260 and confirmed against `logs/Check260.log`, lines 9 to
13): in the ordinary-mathematics lines below on `deltaPay` and on `masked_linear` the exponential stands at the shorter
depth i = r + k + n, that is e^{tδ_i}(e^{tZ} − 1), not at depth j; the factor E = e^{tδ_j} on the right is the frozen
one. In the ordinary-mathematics line on `nu` (pull request 262) the average is over the p^(j−1) roots a₀ + p·a (natural
subtraction: the source has `Fin (p^(j-1))`), not over p^j (found by a referee of pull request 262, confirmed against the
source). The Lean printouts in this report are right.*

Run on eventeo in `~/research/compile1228d/`, 2026-12-29 23:52–23:56 UTC (from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under flock, `-DwarningAsError=true`, foreground, timeout 540 s.
Public repository at `e3c506e3`; merges `87bcd883`, `61ee460b`, `5de676c3`.

## Setup

- The common folder had 110 contributed module oleans before this batch (as expected) and 126 after.
- None of the 16 module names or the three check names existed in `src/`, `build/`, `mine/`, `sep254/` or `pinned248/`. The common folder was used.
- The 110 sources in `src/` match the earlier sha lists byte for byte (one `cmp`).
- The imported built modules match the working copy: AbsoluteDrift e7f26790…08bc4, DrawStep 79f7799b…85f8, SignedStep 779c0afe…7567.
- The 16 sources were copied unmodified; `eventeo/local-sha.txt` = `eventeo/remote-sha.txt` (cmp).
- The three `reproduce.sh` files were read, not run. Each has a `GET_CACHE` branch that runs `lake exe cache get`; it was not used. The `git archive` step of 262 is not needed because the folders are merged.
- Rule-5 scan: no hits. Kernel `decide` appears in Schedules and DepthStep. There is no `set_option` and no `grind`.

## Per-file results

| file | exit | warnings/errors | wall |
|---|---|---|---|
| UniformTest | 0 | 0 | 13.2 s |
| BinTest | 0 | 0 | 1.9 s |
| WordTest | 0 | 0 | 2.0 s |
| IndexedFamily | 0 | 0 | 2.1 s |
| SlotInputs | 0 | 0 | 2.0 s |
| IndexedDrift | 0 | 0 | 2.3 s |
| ExpStep | 0 | 0 | 2.2 s |
| MaskedMean | 0 | 0 | 2.3 s |
| TaylorRate | 0 | 0 | 2.5 s |
| OneSlot | 0 | 0 | 2.6 s |
| RootBound | 0 | 0 | 3.2 s |
| RootAverage | 0 | 0 | 2.0 s |
| SumSlots | 0 | 0 | 2.1 s |
| SlotProof | 0 | 0 | 2.3 s |
| DepthStep | 0 | 0 | 2.1 s |
| Schedules | 0 | 0 | 3.3 s |
| Check258 | 0 | 0 | 2.0 s |
| Check260 | 0 | 0 | 1.9 s |
| Check262 | 0 | 0 | 2.0 s |

There is no `sorry` in any log. The sources total 1093 lines, so the short times are plausible; the 13 s of the first file includes loading Mathlib.

## Hashes (sha256)

The 16 sources are listed in full in `eventeo/local-sha.txt`. The check files are Check258 35122939…7a75, Check260 f18be76d…8942 and Check262 b530b2ed…6e8d, identical on both machines.

Notes and scripts:
- indexed-tests: NOTES 6a2fd902…34d4, reproduce f6d7a396…a61f, check.py fa117928…995f
- masked-taylor: NOTES 73c9bce0…e978, reproduce e219b1b6…0950, check.py 6ef8caa1…baf
- signed-average: NOTES 16e05672…eb49, reproduce 208317fd…a2f, check.py 7814fc01…5c95

## 258 indexed-tests (namespace Lumen.Indexed)

Axioms: 28 of the 29 theorems use [propext, Classical.choice, Quot.sound]; `radix` uses only [propext, Quot.sound]. There are no others.

The statements below are abbreviated: `Lumen.` prefixes are dropped and implicit arguments are omitted. The verbatim printouts are in `logs/Check258.log`, lines 4–189.

```
structure Ready (z : Family.Test p R) (n i : ℕ) (M : ℝ) : Prop
  charge : Absolute.ChargeBound z M; size : z.arity ≤ n
  separate : Tuple.distinct z;       deadlines : Tuple.aligned z i
def discrepancy : Family.Tests p R n s → ℕ → Law.Path p R → ℝ :=
  fun Z j d => Finset.univ.sup' ⋯ fun a => Family.sign (Moving.dev (Z a.2) j d) a.1
theorem bound_iff (Z) : discrepancy Z j d ≤ D ↔
  ∀ a : Fin R × Fin (s+1) ⊕ Fin (R^n) ⊕ Fin (R^(n+1)) ⊕ Fin ((p*R)^40), |Moving.dev (Z a) j d| ≤ D
theorem balance (extra) : j ≤ s → Law.legal d (2*j) → 3/4 ≤ Family.density (p*R) j →
  20*(2*(n+1)) ≤ 3*p → D ≤ 1/10 → discrepancy (family n s extra) j d ≤ D →
  Fine.Balanced d (2*j) (2*(n+1)) (Family.density (p*R) j) D
theorem word_tests (extra) : j ≤ s → discrepancy (family n s extra) j d ≤ D →
  Avoid.WordTests p R n (Avoid.alphabet d (2*j)) (Family.density (p*R) j) D
theorem inputs (extra) : p.Coprime R → Narrow.Windows p R n l t → 1 ≤ n → i < s → 4 ≤ M →
  (∀ a, Ready (extra a) n i M) → ∀ a : Index p R n s, Ready (family n s extra a) n i M
theorem indexed_four (extra) (x : Law.Lower p R r) (w : Energy.Words p R m) :
  k+(n+1) ≤ m → p.Coprime R → Law.legal (path x w) (2r+2k) → Continue.under (path x w) (2r+2k) →
  Narrow.Windows p R n l t → 1 ≤ n → 20*(2*(n+1)) ≤ 3*p → 8*(r+k) ≤ p*R → r+k+n < s → 4 ≤ M →
  (∀ a, Ready (extra a) n (r+k+n) M) → ∀ a : Family.Slot p R n s,
  let z := family n s extra a.2; D := discrepancy (family n s extra) (r+k) (path x w);
      Z v := Moving.change z (r+k+n) (path x v);
  (∀ v, |Z v| ≤ 2·z.arity·(M+1)/p) ∧ Tuple.av x w k n |Z| ≤ Absolute.coarse n z.arity/(pR) ∧
  |(Continue.run x (Continue.mask x (k+n) Z) (n+1) k w).re| ≤ Absolute.constant n z.arity·(D+1/p)/(pR)
```

In ordinary mathematics:
- **Ready:** a test z is ready at (n, i, M) if four things hold:
  - its coordinate mass on any letter is at most M/p;
  - its arity is at most n;
  - its coordinates are distinct on atoms of positive weight;
  - every deadline of an ordinary-centred test lies beyond i.
- **D_j(d):** the maximum, over all slots (a sign and a test), of the signed deviation ±δ_j at depth j. The family has four index ranges: bins with deadline at most s, the E=1 word classes, the E=R word classes, and (pR)^40 extra slots.
- **bound_iff:** D_j ≤ D exactly when every test has |δ_j| ≤ D.
- **balance:** suppose j ≤ s, the first 2j letters are legal, the density is at least 3/4, 40(n+1) ≤ 3p, D ≤ 1/10 and D_j ≤ D. Then the bin counts satisfy the fine balance condition with budget 2(n+1).
- **word_tests:** if j ≤ s and D_j ≤ D, then both word ranges satisfy WordTests at (λ_j, D). No legality and no bound on D is needed.
- **inputs:** under the windows, n ≥ 1, i < s, M ≥ 4 and ready extras, every member of the family is ready.
- **indexed_four:** the hypotheses are a frozen lower path x with words w, a legal prefix under the cap, the windows, n ≥ 1, 40(n+1) ≤ 3p, 8(r+k) ≤ b, r+k+n < s, M ≥ 4 and ready extras. Then for every slot the one-step change Z satisfies three bounds:
  - pointwise, |Z| ≤ 2a(M+1)/p;
  - in mean, E|Z| ≤ C_a/b;
  - for the masked mean, |E[JZ]| ≤ G_a(D_{r+k}+1/p)/b, where D is the family's own discrepancy.

Other public declarations, one line each:
- Definitions:
  - `item` and `weight`;
  - `uniform`: the uniform law on a finite set; removed atoms have weight 0 and the denominator stays |S|;
  - `bin`: the letters of bin c, with deadline t;
  - `letters`;
  - `word`: the residue class C modulo R^n·E, with repeated words deleted;
  - `Index`, `Extras`, `family`;
  - `vacant`: the empty test.
- Bin lemmas:
  - `bin_value`: the value is |spare at 2·min(j,t)|/p;
  - `bin_center`: the centre is λ_{min(j,t)};
  - `bin_mass`: ChargeBound 1;
  - `bin_distinct`.
- Lemmas on the uniform law:
  - `expand`, `fraction`, `mass`;
  - `subprob`: the total weight is at most 1;
  - `read_value`, `distinct`;
  - `compare`: ChargeBound is monotone in M;
  - `counted`: fibre counts give a ChargeBound.
- Word lemmas:
  - `word_value`: the fraction of good words, for j ≤ s;
  - `word_center`: the centre is λ_j^n;
  - `word_distinct`, `word_mass`;
  - `reduce`: C modulo R^n·E gives the same class;
  - `coverage`: every word class occurs in the family;
  - `word_ready`.
- Others:
  - `vacant_dev`: the deviation is 0;
  - `vacant_ready`: for M ≥ 0;
  - `radix`: Windows implies R ≤ p^n;
  - `depth`: 3/4 ≤ λ_j if and only if 8j ≤ b;
  - `attained`: the maximum is attained at some slot.

Against the notes: no difference found. These points match the notes:
- the constants 40(n+1) ≤ 3p, 8j ≤ b, i < s and M ≥ 4;
- `word_tests` needs no legality;
- only D_j < 1/10 needs the fine branch;
- the notes' count of 29 theorems.

## 260 masked-taylor (namespace Lumen.Taylor)

Axioms: all 13 theorems use [propext, Classical.choice, Quot.sound].

The statements below are abbreviated in the same way. The verbatim printouts are in `logs/Check260.log`, which also prints three helper definitions in full: `remainder` = (4n+1)t²B; `clip`, which zeroes the payoff off survival at l; and `deltaPay` = e^{tδ_j}(e^{tZ}−1).

```
def stepSize : ℕ → ℝ → ℝ := fun a M => 2*a*(M+1)
def Small : ℕ → ℕ → ℝ → ℝ → Prop :=
  fun p n t M => (n+1)*|t|*(stepSize n M / p) ≤ 1 ∧ |t| + t^2 ≤ p
def coeff : ℕ → ℝ → ℝ :=
  fun n M => Absolute.constant n n + (4n+1) * stepSize n M * Absolute.coarse n n
def FineInputs (z : Family.Test p R) (d : Law.Path p R) (j n : ℕ) (D : ℝ) : Prop :=
  let u := Family.density (p*R) j;
  (∃ l u, Narrow.Windows p R n l u) ∧ Fine.Balanced d (2j) (2(n+1)) u D ∧
  Avoid.WordTests p R n (Avoid.alphabet d (2j)) u D ∧ Tuple.distinct z ∧
  Tuple.aligned z (j+n) ∧ |Moving.dev z j d| ≤ D
theorem masked_linear (x w) : k+(n+1) ≤ m → ∀ z, Absolute.ChargeBound z M → 2(r+k+n+1) ≤ p*R →
  (n+1)*|t|*(2·z.arity·(M+1)/p) ≤ 1 →
  let Z v := Moving.change z (r+k+n) (path x v); E := exp(t·Moving.dev z (r+k) (path x w));
      L := remainder n t (2·z.arity·(M+1)/p);
  |Tuple.av x w k n (clip x (k+n) (deltaPay x z (r+k+n) t)) - E*(t*Tuple.av x w k n (clip x (k+n) Z))|
    ≤ E*(L*Tuple.av x w k n |Z|)
theorem weighted (x w) : k+(n+1) ≤ m → p.Coprime R → 3*(p/2+2(n+1)) ≤ 2p → R ≤ p^n →
  ∀ z, ChargeBound z M → z.arity ≤ n → 2(r+k+n+1) ≤ p*R → Small p n t M →
  (0 < W → D < 1/10 → FineInputs z (path x w) (r+k) n D) →        -- W := Law.mass (path x w) (2r+2k)
  |(W * Continue.run x (Continue.mask x (k+n) (deltaPay x z (r+k+n) t)) (n+1) k w).re|
    ≤ W*(exp(t·Moving.dev z (r+k) (path x w)) * (coeff n M*(1+|t|D)/(pR)))
theorem temperature : 8 ≤ p → |t|^3 ≤ p → ((n+1)*stepSize n M)^2 ≤ p → Small p n t M
theorem slot_bound (z) (r m k n c y) (b : Bool) : k+(n+1) ≤ m → p.Coprime R → 3*(p/2+2(n+1)) ≤ 2p →
  R ≤ p^n → ChargeBound z M → z.arity ≤ n → 2(r+k+n+1) ≤ p*R → Small p n t M →
  (0 < mass d (2r+2k) → D < 1/10 → FineInputs z d (r+k) n D) →   -- d := path (Bins.low …) (Energy.words …)
  |Moving.contribution z r m k n c y (sign t b)| ≤ mass d (2r+2k)*(exp(sign t b·dev z (r+k) d)*(coeff n M*(1+|t|D)/(pR)))
```

In ordinary mathematics:
- **stepSize:** P_a = 2a(M+1).
- **Small(p,n,t,M):** (n+1)|t|P_n/p ≤ 1 and |t|+t² ≤ p.
- **coeff:** K = G_n + (4n+1)P_n·C_n.
- **FineInputs:** the windows exist, the bins are fine-balanced, and the word tests hold at (λ_j, D). In addition, z has distinct coordinates, z is aligned at j+n, and |δ_j(z)| ≤ D.
- **masked_linear:** suppose (n+1)|t|P_a/p ≤ 1, where P_a uses the arity a of z. Then the masked mean of e^{tδ_j}(e^{tZ}−1) differs from E·t·E[JZ] by at most E·(4n+1)t²(P_a/p)·E|Z|. The second-order factor keeps the actual mean of |Z|.
- **weighted:** the hypotheses are:
  - coprimality, 3(⌊p/2⌋+2(n+1)) ≤ 2p and R ≤ p^n;
  - ChargeBound M and arity at most n;
  - 2(r+k+n+1) ≤ b and Small;
  - positive mass together with D < 1/10 implies FineInputs.

  Then the masked increment, weighted by W, is at most W·e^{tδ_j}·K(1+|t|D)/b. K does not depend on the slot.
- **temperature:** p ≥ 8, |t|³ ≤ p and ((n+1)P_n)² ≤ p together imply Small.
- **slot_bound:** the same bound for `Moving.contribution` at the actual root path, for either sign of the slot.

Other public declarations:
- `local_error`: |e^a(e^u−1)−u| ≤ (4|a|+|u|)|u| when |a|, |u| ≤ 1.
- `scalar`: the weighted form of that bound, with the remainder.
- `read_mask`: the real part of a masked run equals the average of the clipped payoff.
- `absorb`: the algebraic absorption into (G+(4n+1)PC)(1+|t|D)/b.
- `coarse_mono`, `constant_mono` and `coeff_le`: monotonicity in the arity a ≤ n, for M ≥ 0.
- `small_sign`: Small is invariant under the sign.
- `from_means`: the slot bound from the two mean estimates and D ≥ 0.

Against the notes: no difference found. P_n, K, Small, the trigger of FineInputs (W > 0 and D < 1/10) and the temperature range all match. FineInputs omits "arity ≤ n", which is a separate hypothesis of `weighted` and `slot_bound`; this agrees with the notes and is not a gap. The theorem count is 13, as the notes say.

## 262 signed-average (namespace Lumen.Average)

Axioms: all 16 theorems use [propext, Classical.choice, Quot.sound].

The statements below are abbreviated in the same way. The verbatim printouts are in `logs/Check262.log`, lines 4–250.

```
def nu (p R) (j c a₀ : ℕ) (f : Law.Path p R → ℝ) : ℝ :=
  Finset.univ.expect fun a => let d := Adjacent.rootPath p R j 0 c (a₀ + p*a); Law.mass d (2j) * f d
def potential (Z : Family.Tests p R n s) (j) (t) (d) : ℝ := ∑ a, exp(Family.sign t a.1 * Moving.dev (Z a.2) j d)
def PerSlot (Z) (i m c : ℕ) (t K : ℝ) : Prop := let r := i+1-m; k := m-(n+1);
  ∀ y (a : Family.Slot p R n s), let d := Adjacent.rootPath p R r m c y;
    Moving.contribution (Z a.2) r m k n c y (sign t a.1)
      ≤ mass d (2r+2k) * (exp(sign t a.1·dev (Z a.2) (r+k) d) * (K*(1+|t|·Indexed.discrepancy Z (r+k) d)/(pR)))
structure Conditions (extra) (i n s : ℕ) (t M : ℝ) : Prop
  windows : ∃ l u, Narrow.Windows p R n l u; length : 1 ≤ n; budget : 20*(2(n+1)) ≤ 3p
  depth : 8*(i-n) ≤ p*R; live : i < s; size : 4 ≤ M
  more : ∀ a, Indexed.Ready (extra a) n i M; small : Taylor.Small p n t M
def Step (Z) (i c c' c₀ a₀ N : ℕ) (t M : ℝ) : Prop := ∃ E, 0 ≤ E ∧ E^N ≤ 1/p^i ∧
  nu p R (i+1) c a₀ (potential Z (i+1) t)
    ≤ nu p R i c' a₀ (potential Z i t) + coeff n M/(pR) * nu p R (i-n) c₀ a₀ (integrand Z (i-n) t) + 2E
                                     -- integrand Z j t d := (1+|t|·discrepancy Z j d)·potential Z j t d
theorem original (Z t a₀) : p.Coprime R → m ≤ j → R^j c ≡ 1 [MOD p^j] → R^j c₀ ≡ 1 [MOD p^j] →
  Moving.originalSum j m c a₀ t Z = nu p R j c₀ a₀ (potential Z j t)
theorem sum_changes (Z) : p.Coprime R → n+1 ≤ m → m ≤ i+1 → R^(i+1) c ≡ 1 [MOD p^(i+1)] →
  R^(i-n) c₀ ≡ 1 [MOD p^(i-n)] → PerSlot Z i m c t K →
  ∀ a₀, Moving.changes i m c a₀ t Z ≤ K/(pR) * nu p R (i-n) c₀ a₀ (integrand Z (i-n) t)
theorem bound_T (extra) : p.Coprime R → Conditions extra i n s t M → n+1 ≤ m → m ≤ i+1 →
  R^(i+1) c ≡ 1 [MOD p^(i+1)] → R^(i-n) c₀ ≡ 1 [MOD p^(i-n)] → ∀ a₀,
  Moving.changes i m c a₀ t (family n s extra) ≤ coeff n M/(pR) * nu p R (i-n) c₀ a₀ (integrand (family n s extra) (i-n) t)
theorem six (extra) : p.Coprime R → Conditions extra i n s t M → n+1 ≤ m → m ≤ i+1 → m' ≤ i →
  R^(i+1) c ≡ 1 [MOD p^(i+1)] → R^i c' ≡ 1 [MOD p^i] → R^(i-n) c₀ ≡ 1 [MOD p^(i-n)] →
  Moving.Estimate i m m' c c' a₀ N t (family n s extra) → Step (family n s extra) i c c' c₀ a₀ N t M
structure Data (extra) (i n s : ℕ) (M : ℝ) : Prop
  stop : 8*s ≤ p*R; live : i < s; size : 4 ≤ M
  more : ∀ a, Indexed.Ready (extra a) n i M; scale : ((n+1)*Taylor.stepSize n M)^2 ≤ p
theorem fixed_record (extra) (u) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R^2 ≤ p^15 →
  Family.Depth p i → Family.Ready p 1 (9*(800+46)) → R^(i+1) c ≡ 1 [MOD p^(i+1)] → R^i c' ≡ 1 [MOD p^i] →
  R^(i-800) c₀ ≡ 1 [MOD p^(i-800)] → 0 ≤ K → K ≤ log p/100 → Data extra i 800 s M →
  Step (family 800 s extra) i c c' c₀ a₀ 1000 (Family.temperature p (p*R) s u K) M
theorem growing_record (extra) (u) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R ≤ p^A →
  Family.Depth p i → Family.Ready p (A+1) ((A+1)*(Family.block A+46)) → [the three inverse conditions,
  with i - block A] → 0 ≤ K → K ≤ log p/100 → Data extra i (block A) s M →
  Step (family (block A) s extra) i c c' c₀ a₀ (1000*(A+1)) (Family.temperature p (p*R) s u K) M
```

In ordinary mathematics:
- **ν_j f (`nu`):** the uniform average of mass·f over the p^j lower roots a₀+pa, whose high digits are zero.
- **V_j(t) (`potential`):** the sum over all slots of e^{±tδ_j}.
- **PerSlot:** at long width m, the contribution of each slot is at most mass·e^{±tδ}·K(1+|t|D_j)/b at the long root.
- **Conditions:** the windows, n ≥ 1, 40(n+1) ≤ 3p, 8(i−n) ≤ b, i < s, M ≥ 4, ready extras, and Small.
- **Step, which is (6):** with j = i−n, there is an E ≥ 0 with E^N ≤ p^{−i} and ν_{i+1}V_{i+1} ≤ ν_iV_i + (K/b)ν_j[(1+|t|D_j)V_j] + 2E.
- **original:** the original moving sum equals ν_jV_j, for any split width m ≤ j and any compatible inverse.
- **sum_changes:** PerSlot implies T ≤ (K/b)ν_j[(1+|t|D_j)V_j].
- **bound_T:** the same bound for the indexed family under Conditions, with K = coeff n M.
- **six:** under Conditions and the three inverse conditions, `Moving.Estimate` implies (6) with the same E.
- **Data:** 8s ≤ b, i < s, M ≥ 4, ready extras, and ((n+1)·2n(M+1))² ≤ p.
- **fixed_record:** the hypotheses are:
  - p prime, and a₀ coprime to p with a₀ < p;
  - R² ≤ p^15;
  - the depth threshold and the projection threshold;
  - the three inverse conditions;
  - 0 ≤ K ≤ (log p)/100.

  Then (6) holds with n = 800, N = 1000 and t = temperature(p, b, s, u, K).
- **growing_record:** the same, with R ≤ p^A, n = block A and N = 1000(A+1).

Other public declarations:
- `integrand`: the integrand (1+|t|D_j)V_j.
- `potential_eq` and `discrepancy_eq`: paths that agree through 2j have the same V_j and the same D_j.
- `lower_agree`: the long root path and the lower root path agree through 2j.
- `observed_slot`: the per-test form of `original`.
- `sum_root`: the slot bound summed at one root.
- `local_bound`: Conditions give PerSlot with K = coeff.
- `fixed` and `growing_step`: the same as the two records, but with Conditions as a hypothesis and 5 ≤ p, s ≤ b and 2(i+1) ≤ b stated explicitly.
- `schedule`: the temperature is Small when 8 ≤ p, 0 < b, s ≤ b, 0 ≤ K ≤ (log p)/100 and the square condition holds.
- `budget`: the projection threshold implies 40(n+1) ≤ 3p.

Against the notes: no difference in the statements. These match the notes:
- i < s, 8s ≤ b and 0 ≤ K ≤ (log p)/100;
- M ≥ 4, ((n+1)2n(M+1))² ≤ p and ready extras;
- fixed record: n = 800, N = 1000, R² ≤ p^15;
- growing record: n = block A, N = 1000(A+1), R ≤ p^A;
- the coefficient is exactly `Taylor.coeff n M`, with no multiplier for slots;
- the conditions of `bound_T`;
- the count of 16 theorems.

Two of the notes' finite assumptions appear in Lean only by name:
- i ≥ exp(2 log p/5) is `Family.Depth p i`;
- log p ≥ 10000·L is `Family.Ready p N L`.

Both definitions were compiled in earlier batches and were not printed in this batch. Neither record takes a hypothesis on T, on small discrepancy or on the projection error, as the notes say.

## Files

`logs/` holds the 19 logs. `eventeo/` holds Check258.lean, Check260.lean, Check262.lean, local-sha.txt and remote-sha.txt.
eventeo: the hold file was removed and `off_if_idle.sh` ran at 23:56:36 UTC ("powering off").

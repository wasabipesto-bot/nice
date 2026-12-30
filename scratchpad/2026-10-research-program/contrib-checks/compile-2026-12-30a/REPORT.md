# Compile 2026-12-30a: pull requests 264, 266, 268

*Recorded by the research coordinator at 2026-12-30 06:06 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 31 logs, each ending with exit code 0, no warning, no error and no `sorry` in any of them; 93 axiom lines in the three check logs (92 on the three standard axioms, 1 on two of them); the two hash lists identical; the 28 source hashes equal to the working copy.*

eventeo, `~/research/compile1228d/`, separate folder `sep264/`, 2026-12-30 05:57–06:01 UTC (from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under flock, `-DwarningAsError=true`, foreground, timeout 540 s.
Sources: the merge of pull request 268 at `6ed01ebf`. The working copy is at `c01fef2d`, and `git diff --stat 6ed01ebf c01fef2d -- contrib/lumen/` is empty (the later commit changed only `OPEN.md` and added the assignments file).

## Setup

- The common folder had 126 module oleans before and after this batch. Its `build/Growth.olean` had sha256 d6c52a76…d4e1 before and after. `find build -newer <hold file>` lists 0 files: nothing was written into the common `build/`.
- The 126 common sources match the earlier sha lists byte for byte (one `cmp`).
- Imported modules already built match the working copy: Schedules 18bf2031…a811a876, MassLoss 6499bb2b…0fdb680, Lifts 52322804…6a51, Lines e0ef6d55…c4772.
- Two imports were not in the common folder and were built first, unmodified, in `sep264/`: `Potential` (a41275ad…7769) and `Budget` (36673d15…1765), both of `offset-words`.
- The 28 sources were copied unmodified; `eventeo/local-sha.txt` = `eventeo/remote-sha.txt` (cmp).
- Rule-5 scan of the 26 files (`grep -nw` for the 15 patterns): no hits. There are 19 `by decide`, and no `set_option` or `grind`.
- The three `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch that runs `lake exe cache get`; it was not used. The `git archive` steps of 266 and 268 are not needed because the folders are merged.
- Search path for `sep264/`: `sep264/build`, then the common `build/` (read only), then `leanpath.txt`. The check files were compiled there too.

## The module-name collision

- **Three `Growth.lean` exist:**
  - `delayed-budget` (264): namespace `Lumen.Delayed`, 45856e25…c300;
  - `signed-sums`: namespace `Lumen.Family`, 0457461c…62a2bc; this is the one built in the common folder;
  - `run-growth`: namespace `Lumen.RunGrowth`, c7aba685…d257; not built.
- **Two `Budget.lean` exist:**
  - `offset-words`: namespace `Offset`, 36673d15…1765; built in `sep264/`;
  - `alphabet-entropy`: 3e729e96…eae; not built anywhere here.
- **Resolution in this build:**
  - `import Growth` (in `BinTail`) resolves to `sep264/build/Growth.olean`, the 264 module, which comes first on the search path. `BinTail` compiled against `Lumen.Delayed` names that the `signed-sums` module does not provide.
  - `import Budget` (in `SignedCharge`) resolves to the `offset-words` module, the only `Budget` built.
- **Why the shadowing is safe:**
  - I computed, in one call, the transitive import closure of the 28 `sep264` sources over the common `src/`. It reaches 116 common modules, and `Growth` is not among them.
  - `grep -l "^import Growth" src/*.lean` over the common folder lists 0 files.
  - So no module of the chain imports the `signed-sums` `Growth`.
- **The contributed `reproduce.sh` chain:**
  - It avoids the clash by building only `SignedSize Slack Centers Terms Records ViaDraw` of `signed-sums`, leaving its `Growth` out.
  - It builds the same 28 sources as here: `offset-words` `Potential` and `Budget`, then the 7, 9 and 10 new modules from the same folders.
  - It also rebuilds their dependencies from source. Here those are the prebuilt common modules, whose hashes match.

## Per-file results

All files: exit 0, 0 warnings or errors, no `sorry` in any log.

| file | wall | file | wall | file | wall |
|---|---|---|---|---|---|
| Potential | 11.5 s | BinTail | 2.3 s | ZeroLetter | 2.4 s |
| Budget | 2.2 s | OriginalLoss | 2.0 s | WordDeficit | 2.2 s |
| SignedCharge | 3.6 s | SumLoss | 2.4 s | EarlyDeviation | 2.4 s |
| AverageCharge | 2.4 s | MassRoom | 2.8 s | EarlyWeight | 2.5 s |
| ScheduleCost | 2.3 s | MassSteps | 3.6 s | DepthScale | 2.7 s |
| Recurrence | 2.2 s | MassRecords | 2.0 s | InitialAverage | 2.2 s |
| Iteration | 2.1 s | ExponentialCost | 2.9 s | MassBridge | 2.3 s |
| RecordsBound | 8.2 s | TotalCost | 4.3 s | ScaleInputs | 2.4 s |
| Growth | 2.2 s | RemainingMass | 4.9 s | InitialRecords | 2.0 s |
| Check264 | 2.0 s | Check266 | 2.0 s | OrdinaryEmpty | 2.6 s |
| | | | | Check268 | 2.0 s |

The 11.5 s of the first file includes loading Mathlib. `sep264/build` now holds 31 oleans: the 28 modules and the 3 check files.

## Hashes (sha256)

The 28 sources are listed in full in `eventeo/local-sha.txt`. The check files are Check264 97443974…f94c, Check266 06ad7e92…b047 and Check268 a63b404c…2fed0.

Notes and scripts:
- delayed-budget: NOTES 063e6127…0054, reproduce e0d06fb6…52ed, check.py 14f60e5f…7361
- exceptional-sum: NOTES 4c734ae7…50ec3, reproduce 1e426941…b650, check.py 4cda80a5…05bf
- initial-potential: NOTES cdcde64e…a2a7, reproduce 2d64edce…6c3e, check.py 27ab718a…cff

For context, the check files also print `Family.temperature`, `Depth`, `Ready`, `block` and `Adjacent.bad`, `exceptional`, `originalMass`.

## 264 delayed-budget (namespace Lumen.Delayed)

Axioms: 30 of the 31 theorems use [propext, Classical.choice, Quot.sound]; `enough` uses [propext, Quot.sound].

The statements below drop `Lumen.` and instance arguments, and some lines are joined. The verbatim text is in `logs/Check264.log`, lines 4–219. Notation: b = pR; `Data`, `Step`, `nu`, `potential` and `integrand` are those of `Average`; C = `Taylor.coeff n M`.

```
def logSlots p R n s := Real.log ↑(Fintype.card (Family.Slot p R n s))
def temp p R s K i := Family.temperature p (p*R) s i K    -- = exp(log p/4)*(1+K/b)^(s-i), ℕ subtraction
def ratio p R K := K/(p*R)          def rate p R n s K := ratio p R K * (logSlots p R n s + 2)
def level Z v a₀ i t := if i = 0 then 0 else nu p R i (v i) a₀ (potential Z i t)
def A Z v a₀ K i := level Z v a₀ i (temp p R s K i)
def B Z v a₀ K i := A Z v a₀ K i - level Z v a₀ i (temp p R s K (i+1))
seven (Z j x t) : 0 ≤ q → q*(t*discrepancy Z j x)*potential Z j t x ≤
  q*(logSlots p R n s + 1)*potential Z j t x + (potential Z j ((1+q)*t) x - potential Z j t x)
average (Z j c a₀) : 0 ≤ t → t ≤ u → 0 ≤ q → C ≤ q → C * nu p R j c a₀ (integrand Z j t) ≤
  q*(logSlots p R n s + 2) * nu p R j c a₀ (potential Z j ((1+q)*u)) +
  (nu p R j c a₀ (potential Z j ((1+q)*u)) - nu p R j c a₀ (potential Z j u))
error : 0 < N → (2*(p*R))^N ≤ p^i → E^N ≤ 1/↑p^i → 2*E ≤ 1/(↑p*↑R)
enough {p R i N A} : 2 ≤ p → R ≤ p^A → (A+2)*N ≤ i → (2*(p*R))^N ≤ p^i
eight (Z v a₀ K) : 1 ≤ K → coeff n M ≤ K → 0 < N → (2*(p*R))^N ≤ p^i → n+1 ≤ i → i < s →
  Step Z i (v (i+1)) (v i) (v (i-n)) a₀ N (temp p R s K (i+1)) M →
  A (i+1) ≤ A i - B i + B (i-n) + rate p R n s K * (A (i-n) + 1)
iterate (Z v a₀ K) : 1 ≤ K → coeff n M ≤ K → 0 < N → (2*(p*R))^N ≤ p^d → n+1 ≤ d → 0 ≤ U →
  (∀ i, 1 ≤ i → i ≤ d → A i ≤ U) → m ≤ s →
  (∀ i, d ≤ i → i < s → Step Z i (v (i+1)) (v i) (v (i-n)) a₀ N (temp p R s K (i+1)) M) →
  A m ≤ ((↑n+1)*U+1) * Real.exp (↑m * rate p R n s K)
fixed (extra v) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R^2 ≤ p^15 → Family.Depth p d →
  Family.Ready p 1 (9*(800+46)) → (∀ i, R^i*v i ≡ 1 [MOD p^i]) → 1 ≤ K → K ≤ log p/100 →
  coeff 800 M ≤ K → Data extra (s-1) 800 s M → 0 ≤ U → (∀ i, 1 ≤ i → i ≤ d → A (family 800 s extra) v a₀ K i ≤ U) →
  m ≤ s → A (family 800 s extra) v a₀ K m ≤ (801*U+1) * Real.exp (↑m * rate p R 800 s K)
growing (extra v) {a} : the same with R ≤ p^a, Family.Ready p (a+1) ((a+1)*(block a+46)),
  n = block a, and conclusion ≤ ((↑(block a)+1)*U+1) * Real.exp (↑m * rate p R (block a) s K)
exponent {a} : 5 ≤ p → R ≤ p^a → 8*s ≤ p*R → m ≤ s → 0 ≤ K →
  ↑m * rate p R n s K ≤ K/8 * (↑((a+1)*(n+46)) * Real.log ↑p + 2)
```

Context definitions:
- `Family.Depth p i` is exp(2 log p/5) ≤ i.
- `Family.Ready p N D` is 10000·N·D ≤ log p.
- `block A` = (A+1)((A+1)²+A+2)+A+10.

In ordinary mathematics (b = pR, q = K/b, N_* = |Slot|, L_* = log N_*, c = q(L_*+2)):
- **logSlots** = L_*, the logarithm of the number of signed slots, padding included.
- **temp:** t_i = p^{1/4}(1+q)^{max(s−i,0)}.
- **ratio** = q, and **rate** = c.
- **level, A, B:**
  - level_i(t) = ν_iV_i(t) for i ≥ 1, with inverse v_i, and 0 at i = 0;
  - A_i = level_i(t_i);
  - B_i = A_i − level_i(t_{i+1}).
- **seven:** at one path and depth j, for every real t (no sign condition on t) and q ≥ 0: q·tD_j·V_j(t) ≤ q(L_*+1)V_j(t) + V_j((1+q)t) − V_j(t).
- **average:** for 0 ≤ t ≤ u, q ≥ 0 and C ≤ q: C·ν_j[(1+|t|D_j)V_j(t)] ≤ q(L_*+2)·ν_jV_j((1+q)u) + ν_jV_j((1+q)u) − ν_jV_j(u). Every ν is at depth j with the same inverse c and the same a₀.
- **error:** N > 0, (2b)^N ≤ p^i and E^N ≤ p^{−i} imply 2E ≤ 1/b.
- **enough:** p ≥ 2, R ≤ p^A and (A+2)N ≤ i imply (2b)^N ≤ p^i.
- **eight:** i is the shorter depth, with n+1 ≤ i < s. Suppose (6) holds at depth i with temperature t_{i+1}, K ≥ 1, C ≤ K and (2b)^N ≤ p^i. Then A_{i+1} ≤ A_i − B_i + B_{i−n} + c(A_{i−n}+1).
- **iterate:** suppose A_i ≤ U for 1 ≤ i ≤ d, n+1 ≤ d, (2b)^N ≤ p^d, and (6) holds at every d ≤ i < s. Then A_m ≤ ((n+1)U+1)e^{mc} for every m ≤ s.
- **fixed:** the same conclusion with n = 800 and N = 1000, where (6) is supplied by `Average.fixed_record`. The hypotheses are:
  - p prime, a₀ a unit with a₀ < p, R coprime to p, R² ≤ p^15;
  - exp(2 log p/5) ≤ d;
  - 10000·9·846 ≤ log p;
  - inverses at every index;
  - 1 ≤ K ≤ log p/100 and C ≤ K;
  - `Data` at s−1;
  - U ≥ 0 and the initial bound.

  There is no hypothesis d ≤ s and none on 5 ≤ p.
- **growing:** the same with R ≤ p^a, n = block a, N = 1000(a+1) and 10000(a+1)²(n+46) ≤ log p.
- **exponent:** for m ≤ s, R ≤ p^a, p ≥ 5, 8s ≤ b and K ≥ 0: mc ≤ (K/8)((a+1)(n+46)·log p + 2).

Other public declarations:
- `log_nonneg`.
- `log_bound`: L_* ≤ (A+1)(n+46)·log p, for 5 ≤ p, R ≤ p^A and s ≤ b.
- `pair_mono`: e^{tx}+e^{−tx} is monotone in t ≥ 0.
- `pos`; `monotone` (V is monotone for 0 ≤ t ≤ u); `nonneg` (D ≥ 0); `witness` (e^{tD_j} ≤ V_j(t) for every real t).
- `nu_le`, `nu_nonneg`, `linear` (a pointwise inequality passes through ν); `point` (the pathwise form of `average`).
- `ratio_nn`, `temp_nn`; `cooling` (t_j ≤ t_i for i ≤ j); `next` (t_j = (1+q)t_{j+1} for j < s); `covers` (K ≥ 1 implies 1/b ≤ c).
- `level_nn`, `B_nonneg` (for K ≥ 0), `B_le`.
- `pay`: for 0 < j ≤ i < s, (C/b)·ν_j[(1+|t_{i+1}|D_j)V_j(t_{i+1})] ≤ cA_j + B_j.
- `start`: A_i + Σ_{k=i−n}^{i−1} B_k + 1 ≤ (n+1)U + 1 for i ≤ d. The sum is `Offset.bank` with lag n+1, its lower end clipped at 0.
- `earlier`: `Data` at s−1 gives `Data` at every i < s.

**Where max(1, C) ≤ K enters (264):**
- 1 ≤ K enters only through `covers` (1/b ≤ c). `eight` uses it to absorb 2E ≤ 1/b. `iterate` uses it for c ≥ 0, which `Offset.delayed` needs, and for K ≥ 0 in `B_nonneg`.
- C ≤ K enters only in `pay`, as C/b ≤ q; `eight` calls `pay`.
- `fixed` and `growing` take both as hypotheses and pass them on.

Against the notes: no difference.
- The notes' "s > 0" is not a separate hypothesis; it follows from `Data`'s field i < s at i = s−1.
- `seven` holds for every real t, not only t ≥ 0, and the notes' (7) states no range for t. Monotonicity uses t ≥ 0 only in `average` and `point`.

## 266 exceptional-sum (namespace Lumen.Tail)

Axioms: all 24 theorems use [propext, Classical.choice, Quot.sound].

Abbreviated as above; the verbatim text is in `logs/Check266.log`, lines 4–250. A = `Delayed.A (family n s extra) v a₀ K`.

```
def floorTemp p := Real.exp (Real.log ↑p / 4)
def total p R v a₀ i := Average.nu p R i (v i) a₀ fun x => 1
def Drop p R v a₀ n i N := ∃ E, 0 ≤ E ∧ E^N ≤ 1/↑p^i ∧
  total p R v a₀ i - Adjacent.exceptional p R (i-n) (v (i-n)) a₀ - 2*E ≤ total p R v a₀ (i+1)
def loss p R n s K U := ((↑n+1)*U+1) * Real.exp (↑s * Delayed.rate p R n s K) / Real.exp (floorTemp p / 10)
                        + 1/(↑p*(↑p*↑R))
-- context: Adjacent.bad d j := ∃ s, 1/10 ≤ Adjacent.density p R j - Adjacent.fraction d j s
--          Adjacent.exceptional p R j b a₀ := 𝔼 h, let d := rootPath p R j 0 b (a₀+p*h); if bad d j then mass d (2j) else 0
detect (extra x) : j ≤ s → Adjacent.bad x j → 1/10 ≤ discrepancy (family n s extra) j x
exceptional_le (extra v a₀ K n) : 0 ≤ K → 1 ≤ j → j ≤ s →
  Adjacent.exceptional p R j (v j) a₀ ≤ A j / Real.exp (floorTemp p / 10)
total_eq (a₀) : p.Coprime R → m ≤ j → R^j*c ≡ 1 [MOD p^j] → R^j*c' ≡ 1 [MOD p^j] →
  Adjacent.originalMass p R (j-m) m c a₀ = nu p R j c' a₀ fun x => 1
small {p R i N a E} : 2 ≤ p → 0 < R → R ≤ p^a → 0 < N → (a+3)*N ≤ i → E^N ≤ 1/↑p^i → 2*E ≤ 1/(↑p*(↑p*↑R))
sum_loss (extra v a₀) {a} : 2 ≤ p → R ≤ p^a → 0 < N → (a+3)*N ≤ d → n+1 ≤ d → d ≤ s →
  1 ≤ K → 0 ≤ U → (∀ j ≤ s, A j ≤ ((↑n+1)*U+1) * Real.exp (↑j * Delayed.rate p R n s K)) →
  (∀ i, d ≤ i → i < s → Drop p R v a₀ n i N) → total d - ↑(s-d) * loss p R n s K U ≤ total s
fixed_mass (extra v) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R^2 ≤ p^15 → Family.Depth p d →
  d ≤ s → Family.Ready p 1 (9*(800+46)) → (∀ i, R^i*v i ≡ 1 [MOD p^i]) → 1 ≤ K → K ≤ log p/100 →
  coeff 800 M ≤ K → Data extra (s-1) 800 s M → 0 ≤ U → (∀ i, 1 ≤ i → i ≤ d → A i ≤ U) →
  total d - ↑(s-d) * loss p R 800 s K U ≤ total s
growing_mass (extra v) {a} : the same with R ≤ p^a, Family.Ready p (a+1) ((a+1)*(block a+46)), n = block a
fixed_remaining (extra v) : the hypotheses of fixed_mass without U, with
  (∀ i, 1 ≤ i → i ≤ d → A i ≤ ↑p * ↑(Fintype.card (Family.Slot p R 800 s))) →
  total p R v a₀ d - 1/(4*↑p) ≤ total p R v a₀ s
growing_remaining (extra v) {a} : likewise for the growing row (Slot p R (block a) s)
```

In ordinary mathematics (b = pR, ν_j with inverse v_j, t_j as in 264):
- **floorTemp** = p^{1/4}.
- **total_i** = ν_i1, the unnormalised mass at depth i.
- **Drop at i:** for some E ≥ 0 with E^N ≤ p^{−i}, ν_i1 − Ex_{i−n} − 2E ≤ ν_{i+1}1. Here Ex_j is the exceptional mass of C4.49 at depth j.
- **loss** = ((n+1)U+1)e^{sc}/exp(p^{1/4}/10) + 1/(p·b).
- **detect:** for j ≤ s (no lower bound on j), a bad bin at depth j on path x implies D_j(x) ≥ 1/10.
- **exceptional_le:** for 1 ≤ j ≤ s and K ≥ 0, Ex_j ≤ A_j/exp(p^{1/4}/10). Both sides use the same inverse v_j and root a₀.
- **total_eq:** at any width m ≤ j and for any two inverses c, c' at depth j, the original mass of C4.49 equals ν_j1.
- **small:** R ≤ p^a, N > 0, (a+3)N ≤ i and E^N ≤ p^{−i} imply 2E ≤ 1/(p·b).
- **sum_loss:** if the delayed bound holds at every j ≤ s and Drop holds at every d ≤ i < s, then ν_d1 − (s−d)·loss ≤ ν_s1.
- **fixed_mass / growing_mass:** the same conclusion, from the 264 records and the steps of C4.49, under the listed hypotheses.
- **fixed_remaining / growing_remaining:** if A_i ≤ p·N_* for 1 ≤ i ≤ d, then ν_s1 ≥ ν_d1 − 1/(4p).

Other public declarations:
- `identify`: the step of C4.49 at widths m ≤ i and l ≤ i+1 implies Drop.
- `telescope`.
- `projection_cost`: (s−d)/(p·b) ≤ 1/(8p) when 8s ≤ b.
- `density_ok`: 8s ≤ b and j ≤ s give density at least 3/4.
- `inputs`: Ready p H L with n+1 ≤ L, H ≥ 1, L ≥ 46 and Depth give p ≥ 5, 20(n+1) ≤ p and 100^{2000H} ≤ p³.
- `ample`: (a+3)·1000(a+1) ≤ d and block a + 1 ≤ d.
- `fixed_drop`, `growing_drop`: Drop at every d ≤ i < s, from `Adjacent.fixed_step` and `variable_step`, with 8s ≤ b.
- `cubic`: 3X³ ≤ e^{X/4}/10 for X ≥ 10000.
- `three`.
- `room`: Ready gives 10000 ≤ log p and (a+1)(n+46) ≤ log p.
- `rate_cost`: sc ≤ (log p)³.
- `size_cost`: p·b ≤ exp((log p)³).
- `startup`: (n+1)U+1 ≤ exp((log p)³) for U ≤ p·N_*.
- `cost`: (s−d)·loss ≤ 1/(4p).

**Where max(1, C) ≤ K enters (266):**
- In this pull request's own proofs, 1 ≤ K is used only in `sum_loss`, for c ≥ 0 (through `Delayed.covers`) and for K ≥ 0.
- `cost` and `exceptional_le` need only 0 ≤ K, and `cost` also uses K ≤ log p/100.
- C ≤ K is not used in this pull request's own arguments. It is passed on to `Delayed.fixed` and `Delayed.growing` through `fixed_mass`, `growing_mass`, `fixed_remaining` and `growing_remaining`, which take both bounds as hypotheses.

Against the notes: no difference.
- `detect` needs only j ≤ s, while the notes state 1 ≤ j ≤ s. The Lean assumes less; `exceptional_le` has 1 ≤ j.
- The notes' "s > 0" again follows from `Data`.

## 268 initial-potential (namespace Lumen.Initial)

Axioms: all 38 theorems use [propext, Classical.choice, Quot.sound].

Abbreviated as above; the verbatim text is in `logs/Check268.log`, lines 4–257. A = `Delayed.A (family n s extra) v a₀ K`; |Slot| = `Fintype.card (Family.Slot p R n s)`.

```
def deficit z := Moving.amp z - ∑ a, z.w a
def Compatible extra n M := ∀ (a : Fin ((p*R)^40)), deficit (extra a) ≤ ↑n*↑n*M/↑p
def Short p d := ↑d ≤ 2 * Real.exp (2 * Real.log ↑p / 5)
def firstDepth p := ⌈Real.exp (2 * Real.log ↑p / 5)⌉₊
def emptyTest p R := { Indexed.vacant p R with weightedCenter := false }
uniform_dev (extra) : Compatible extra n M → p.Coprime R → Narrow.Windows p R n l r → 1 ≤ n →
  Data extra (s-1) n s M → coeff n M ≤ K → n+1 ≤ d → d ≤ s → i ≤ d →
  ∀ x (a : Indexed.Index p R n s), |Moving.dev (family n s extra a) i x| ≤ 2*↑d*(K/↑p)
early_mass (x) : 4*d ≤ p → i ≤ d → Law.mass x (2*i) ≤ Real.exp (8*↑d^2/↑p)
initial (extra v a₀) : Compatible extra n M → p.Coprime R → Narrow.Windows p R n l r → 1 ≤ n →
  Data extra (s-1) n s M → 0 ≤ K → K ≤ log p/100 → coeff n M ≤ K → 160 ≤ log p → Short p d →
  n+1 ≤ d → d ≤ s → 1 ≤ i → i ≤ d → A i ≤ Real.exp 2 * ↑|Slot|
for_tail (extra v a₀) : the same hypotheses, ∀ i, 1 ≤ i → i ≤ d → A i ≤ ↑p * ↑|Slot|
fixed_bridge (extra v) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R^2 ≤ p^15 → Family.Depth p d →
  Short p d → d ≤ s → Family.Ready p 1 (9*(800+46)) → (∀ i, R^i*v i ≡ 1 [MOD p^i]) → 1 ≤ K →
  K ≤ log p/100 → coeff 800 M ≤ K → Data extra (s-1) 800 s M → Compatible extra 800 M →
  Tail.total p R v a₀ d - 1/(4*↑p) ≤ Tail.total p R v a₀ s
growing_bridge (extra v) {a} : the same with R ≤ p^a, Family.Ready p (a+1) ((a+1)*(block a+46)), n = block a
fixed (v) : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R^2 ≤ p^15 → (∀ i, R^i*v i ≡ 1 [MOD p^i]) →
  Taylor.coeff 800 4 ≤ Real.log ↑p / 100 → 8*s ≤ p*R → firstDepth p ≤ s →
  Tail.total p R v a₀ (firstDepth p) - 1/(4*↑p) ≤ Tail.total p R v a₀ s
growing (v) {a} : Nat.Prime p → a₀.Coprime p → a₀ < p → p.Coprime R → R ≤ p^a → (∀ i, R^i*v i ≡ 1 [MOD p^i]) →
  Taylor.coeff (Family.block a) 4 ≤ Real.log ↑p / 100 → 8*s ≤ p*R → firstDepth p ≤ s →
  Tail.total p R v a₀ (firstDepth p) - 1/(4*↑p) ≤ Tail.total p R v a₀ s
obstruction (extra v a₀) {a} : 5 ≤ p → R ≤ p^a → 8*s ≤ p*R → 10000 ≤ log p → ↑((a+1)*(n+46)) ≤ log p →
  (∃ z, extra z = emptyTest p R) → 0 ≤ K → 1 ≤ i → i ≤ s → 1 ≤ Tail.total p R v a₀ i →
  ↑p * ↑|Slot| < A i
```

The `fixed` and `growing` lines above are complete apart from what Lean also prints: the implicit `{p R s a₀}` (and `{a}`) and the instances `[NeZero p] [NeZero R]`.

In ordinary mathematics (b = pR, N_* = |Slot|, X = log p):
- **deficit(z):** the depth-zero centre `amp z` minus the total weight before the freshness test. It is 0 for a weighted centre (`weighted`) and 1 − w for an ordinary one.
- **Compatible:** every extra has deficit at most n²M/p.
- **Short:** d ≤ 2p^{2/5}.
- **firstDepth:** d₀ = ⌈p^{2/5}⌉.
- **emptyTest:** the empty arity-zero test with the ordinary centre.
- **uniform_dev:** at every depth 0 ≤ i ≤ d, every test of the family (unsigned index) has |dev_i| ≤ 2dK/p on every path. The hypotheses are n ≥ 1, n+1 ≤ d ≤ s, C ≤ K, `Data` at s−1, the windows and Compatible.
- **early_mass:** for 4d ≤ p and i ≤ d, the mass through 2i letters is at most exp(8d²/p) on every path.
- **initial:** for 1 ≤ i ≤ d, A_i ≤ e²·N_*. The hypotheses are 0 ≤ K ≤ X/100, C ≤ K, X ≥ 160, Short, n+1 ≤ d ≤ s, n ≥ 1, the windows, `Data` and Compatible. Nothing is assumed on v or a₀.
- **for_tail:** the same with p·N_* in place of e²·N_*.
- **fixed_bridge / growing_bridge:** the 266 remaining-mass statements, with Short and Compatible in place of their starting bound A_i ≤ pN_*. They conclude ν_s1 ≥ ν_d1 − 1/(4p).
- **fixed (Initial):** ν_s1 ≥ ν_{d₀}1 − 1/(4p). The hypotheses are:
  - p prime, a₀ a unit with a₀ < p, R coprime to p, R² ≤ p^15;
  - inverses at every index;
  - 100·coeff(800, 4) ≤ X;
  - 8s ≤ b and d₀ ≤ s.

  It has no hypothesis on K, M, extras, U or the temperature. Inside the proof M = 4, K = coeff(n, 4), all extras are vacant, and 1 ≤ K comes from `coeff_one`.
- **growing (Initial):** the same with R ≤ p^a, n = block a and 100·coeff(block a, 4) ≤ X.
- **obstruction:** suppose one extra is the empty ordinary test, 1 ≤ i ≤ s, ν_i1 ≥ 1, K ≥ 0, p ≥ 5, R ≤ p^a, 8s ≤ b, X ≥ 10000 and (a+1)(n+46) ≤ X. Then A_i > p·N_*.

Other public declarations:
- `deficit_nn`.
- `zero_loss`: the depth-0 loss lies in [0, charge].
- `at_zero`: |dev_0| ≤ deficit + j·M/p.
- `later`: |dev_i| ≤ deficit + jM/p + i·2j(M+1)/p, for 2i ≤ b.
- `compatible_weighted`, `vacant`.
- `word_deficit`: at most n²M/p, for c ≤ M.
- `indexed_deficit`: every family member's deficit is at most n²M/p, for M ≥ 4.
- `step_le`: 2n(M+1) ≤ coeff(n, M), for n ≥ 1 and M ≥ 0.
- `collect`.
- `factor_upper`, `odds_upper`: a live factor is at most e^{4d/p} for letter index below 2d.
- `weight_growth`.
- `first`: Depth p d₀ and Short p d₀.
- `scale`: X ≥ 160 and Short give 4d ≤ p and 8d²/p ≤ 1.
- `scale_dev`: |t|·2dK/p ≤ 1 for |t| ≤ p^{0.26}.
- `initial_weight`: the mass is at most e.
- `signed`.
- `geometric`: 16n² ≤ 3^{2(n+1)}.
- `coeff_lower`: 640n³ ≤ coeff(n, 4).
- `ready`: 10 ≤ n, HL ≤ n²(n+46) and 100·coeff(n, 4) ≤ X give Ready p H L.
- `coeff_one`, `scale_input`.
- `plain_data`: vacant extras with M = 4 satisfy `Data`.
- `first_pos`.
- `empty_ready`: for M ≥ 0.
- `empty_dev`: −1 on every path.
- `empty_exp`: e^t ≤ V_i(t).

**Where max(1, C) ≤ K enters (268):**
- `initial` and `for_tail` use only 0 ≤ K and C ≤ K.
- The bridges take 1 ≤ K because they call the 266 statements.
- The end statements `fixed` and `growing` discharge both bounds internally.

Against the notes: no difference. The hypothesis lists of the end statements are exactly the notes' list. The hypotheses of `initial` match the notes word for word, and so do the conditions of `obstruction`.

## Files

`logs/` holds 31 logs: the 28 modules and the 3 check files. `eventeo/` holds Check264.lean, Check266.lean, Check268.lean, local-sha.txt and remote-sha.txt (28 lines each).

eventeo: the hold file was removed and `off_if_idle.sh` ran at 06:01:35 UTC ("powering off").

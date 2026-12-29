# Lean compile of pull request 238 (`moving-centres`), 2026-12-29

*Recorded by the research coordinator at 2026-12-29 06:17 UTC from the text the compile agent returned: the harness declined the agent's own write of this file. The text below is the agent's, unchanged except for the one line about this file near the end. The logs, the axiom list (37 theorems) and the two hash lists were checked by the coordinator against the files in `logs/` and `eventeo/` before recording.*


**Result.** The six modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 68 modules already built there. Our `Check238.lean` compiles too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only `warning|error|sorry` matches are the header word "warningAsError" and, in `Check238.log`, the name `with_errors`.
- This report judges no mathematics.

| file | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|
| Variation | 06:14:09 | 13.4 s | 2.35 | 0 | 0 |
| Coordinates | 06:14:24 | 2.4 s | 2.39 | 0 | 0 |
| CentreStep | 06:14:28 | 2.3 s | 2.38 | 0 | 0 |
| LastHits | 06:14:31 | 2.3 s | 2.39 | 0 | 0 |
| DrawStep | 06:14:35 | 2.2 s | 2.39 | 0 | 0 |
| SignedStep | 06:14:38 | 3.7 s | 2.41 | 0 | 0 |
| Check238 (ours) | 06:14:53 | 2.1 s | 2.37 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 06:12:34. `wake-eventeo` ran once, from 06:12:46 to 06:13:37 ("up after 44 s").
- **Hold file:** `keep-up.compile1229c` existed from 06:13:45 to 06:15:05.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T06:15:06" and exited 0.

## Sources, versions, set-up, scan

- **Working copy:** at `209f8130`, one commit after the merge `0e31e8e8`, and `git status` is clean. `git diff 0e31e8e8 HEAD -- contrib/lumen/` is empty. `git diff 547c87e9 HEAD` over the 68 earlier sources is also empty.
- **Name check:** before copying, `build/` held 68 module `.olean` files, and none of Variation, Coordinates, CentreStep, LastHits, DrawStep, SignedStep or Check238 existed in `src/`, `build/` or `mine/`.
- **Earlier hashes:** the 68 sources in `src/` hash exactly as the union of the local-sha lists of 28d, 29a and 29b (`cmp` finds them identical). The modules this pull request imports (`Terms`, `ViaDraw`, `Shared`, `Across` and their imports) were not recompiled.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; it is what `reproduce.sh` requires.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check file:** `eventeo/Check238.lean` (fb6ceb48…c47d); the copy on eventeo has the same hash. It runs `#print` on 21 definitions (including `Lumen.Family.center`), and `#check` and `#print axioms` on all 37 theorems.

| file | lines | sha256 |
|---|---|---|
| Variation | 74 | 258667598b01edd84c38300c34914697aeb55f5142074487bcf4b6f70105b2b4 |
| Coordinates | 125 | f41119c207a24716bab1d199bc991a77b7cda7a5f4746d9094d312ea087cd4e3 |
| CentreStep | 76 | e5005d252030d8beb4d77dccc749e6267a6fe9170edc7057ec859045bcb5cca9 |
| LastHits | 103 | 0049e100b126348ee1a03020fea6b532cbe3412bab6feeb45891ba72ad4abc5d |
| DrawStep | 65 | 79f7799b1ddaca7b27dffaf1a4d8636a59f8d58ce51353b80883cf05c9c485f8 |
| SignedStep | 137 | 779c0afe95c1536990b44b8d7bbb5348d4f179d21cad695f1ec214a5d3667567 |
| NOTES.md / check.py / reproduce.sh | 210 / 102 / 58 | 47890277…5b62d / 0dd67c1b…88ec / acfcaeab…feecc |

**`reproduce.sh`** (read, not run; `check.py` was not run). It differs from our set-up as follows.
- **Location and path:** it `cd`s into a Mathlib checkout and checks its revision and the Lean version. It takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. The notes' command sets it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **What it compiles:** 56 dependencies inside the contributed folders, including signed-sums without `Growth`, then the six in our order. We reused our builds of the same hashes.
- **Audit and controls:** its `Audit.lean` has 6 `#print`, 4 `#check`, and axiom reports for all 37 theorems. It then runs `python3 -B check.py`.

**Scan (rule 5).** All six files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`.
- **Hits outside the list:** kernel `decide` on numerals in SignedStep 110–116; `noncomputable section` and `open scoped BigOperators Classical` in all six; `omit … in`.
- **Imports:** only local modules (`Terms`, `Shared`, `Across`, `ViaDraw` and each other).

**Axioms:** all 37 theorems use [propext, Classical.choice, Quot.sound], with no exception.

## The definitions

Every requested name exists in `Lumen.Moving`; `center` is in `Lumen.Family`. Note that `Lumen.Moving.exponential` is a definition, while `Lumen.Continue.exponential` (236) is a theorem. Prefixes are dropped below.

| name | as Lean prints it | in ordinary mathematics |
|---|---|---|
| Family.center | `fun i z => if z.weightedCenter = true then (∑ a, z.w a) * ∏ q, density (p*R) (min i (z.due q)) else density (p*R) i ^ z.arity` | u_i = w·∏_q λ_min(i,d_q) (weighted) or λ_i^k (ordinary), with λ_j = 1 − 2j/b and b = pR |
| step | `fun b => 2 / ↑b` | 2/b |
| amp | `fun z => if z.weightedCenter = true then ∑ a, z.w a else 1` | W = w (weighted) or 1 |
| age | `fun z i q => if z.weightedCenter = true then min i (z.due q) else i` | the clipped depth of coordinate q |
| coord | `fun z i q => density (p*R) (age z i q)` | λ_age, one factor of the centre |
| moves | `fun z i q => z.weightedCenter = false ∨ i < z.due q` | factor q moves from i to i+1: always (ordinary), or if d_q > i |
| active | `fun z i => filter (moves z i) univ` | the moving coordinates; a = #active |
| linear | `fun z j i => 2 * ↑(active z i).card * center j z / (↑(p*R) * density (p*R) j)` | 2a·u_j/(b·λ_j) |
| budget | `fun z j i => 4 * amp z * ↑(active z i).card * (↑z.arity - 1) * ↑(i + 1 - j) / ↑(p*R) ^ 2` | 4W·a·(k−1)(i+1−j)/b² (real k − 1, so −1 at k = 0) |
| alive | `fun z i d a => ∀ q, z.digits a q ∈ history i d (z.due q)` | every coordinate of atom a is unused and nonzero at time min(i, d_q) pairs |
| hit | `fun z i d a => ∃ q, i < z.due q ∧ (d (2*i) = z.digits a q ∨ d (2*i+1) = z.digits a q)` | some coordinate with d_q > i equals the new square or cube |
| value | `fun z i d => ∑ a, z.w a * if alive z i d a then 1 else 0` | H_i, the alive mass |
| lost | `fun z i d => ∑ a, if alive z i d a ∧ hit z i d a then z.w a else 0` | L_i |
| dev | `fun z i d => value z i d - center i z` | δ_i = H_i − u_i |
| change | `fun z i d => center i z - center (i+1) z - lost z i d` | Z = (u_i − u_(i+1)) − L_i |
| payoff | `fun z i t => exponentialTest ∅ univ z.w z.digits (fun x => z.due) t (center i z)` | 228's test exp(t(H − u_i)), centre at depth i |
| exponential | `fun z i t d => ↑(Real.exp (t * dev z i d))` | exp(t·δ_i) on a path |
| contribution | `fun z r m k n c y t => (↑M * Continue.run x (Continue.mask x (k+n) fun v => ↑(exp (t * dev z (r+k+n) d) * (exp (t * change z (r+k+n) d) - 1))) (n+1) k w).re`, with x = low(r,m,c,y), w = words(r,m,c,y), M = mass(path x w, 2r+2k), d = path x v | Re(M·E_free[J_n·e^(tδ_i)(e^(tZ) − 1)]) at one root of the long depth (inverse c, width m), n+1 free pairs, cap checked after n |
| originalSum | `fun i m c a₀ t Z => ∑ x, (observed p R (i - m) m c a₀ (payoff (Z x.2) i (sign t x.1))).re` | V_i = Σ over all slots and both signs of Re ν_i(payoff), depth i, width m |
| changes | `fun i m c a₀ t Z => ∑ x, 𝔼 a : Fin (p^(i-n-1)), contribution (Z x.2) (i+1-m) m (m-(n+1)) n c (a₀ + p*a) (sign t x.1)` | T = Σ over slots of the root average (j = i−n) of contribution at depth i+1 |
| Estimate | `fun i m m' c c' a₀ N t Z => ∃ E, 0 ≤ E ∧ E ^ N ≤ 1/↑p^i ∧ originalSum (i+1) m c a₀ t Z ≤ originalSum i m' c' a₀ t Z + changes i m c a₀ t Z + 2*E` | there is E ≥ 0 with E^N ≤ p^(−i) and V_(i+1) ≤ V_i + T + 2E |

## The theorems

Statements are as Lean prints them, with prefixes dropped, `[NeZero p] [NeZero R]` (p, R ≥ 1) implicit, and b = pR. The ordinary-mathematics reading of each follows its statement.

- **variation** `(s) (hg : ∀ a, 0 ≤ g a) (hgf : ∀ a, g a ≤ f a) (hf : ∀ a, f a ≤ 1) : ∏ f − ∏ g ∈ Icc 0 (∑ (f − g))`.
  If 0 ≤ g ≤ f ≤ 1 on a finite set, then 0 ≤ ∏f − ∏g ≤ Σ(f − g).
- **remainder** `(s) (c) (e) (0 ≤ g ≤ f ≤ h ≤ 1) (he : ∀ a, h a − g a ≤ e) (hc : ∀ a, c a * h a = f a − g a) : (∑ c)·∏ h − (∏ f − ∏ g) ∈ Icc 0 ((∑ (f − g))·(#s − 1)·e)`.
  The same chain with h − g ≤ e and c·h = f − g everywhere gives 0 ≤ CH − (F − G) ≤ D(s − 1)e.
- **ratio** `(z : Test p R) (h : 2*i < p*R) : center (i+1) z = center i z * (density b (i+1) / density b i) ^ (active z i).card`.
  If 2i < b, then u_(i+1) = u_i·(λ_(i+1)/λ_i)^a.
- **first_step** `(z) (hi : 2*(i+1) ≤ p*R) : center i z − center (i+1) z ∈ Icc 0 (amp z * (#active * step b))`.
  If 2(i+1) ≤ b, then 0 ≤ u_i − u_(i+1) ≤ 2Wa/b.
- **block_bound** `(z) (hj : j ≤ i) (hi : 2*i ≤ p*R) : center j z − center i z ∈ Icc 0 (amp z * (z.arity * ((i − j) * step b)))`.
  If j ≤ i and 2i ≤ b, then 0 ≤ u_j − u_i ≤ 2Wk(i − j)/b.
- **correction** `(z) (hj : j ≤ i) (hi : 2*(i+1) ≤ p*R) : linear z j i − (center i z − center (i+1) z) ∈ Icc 0 (budget z j i)`.
  If j ≤ i and 2(i+1) ≤ b, then 0 ≤ 2a·u_j/(bλ_j) − (u_i − u_(i+1)) ≤ 4Wa(k − 1)(i + 1 − j)/b².
- **exact_loss** `(z) (i) (d) : value z i d − value z (i+1) d = lost z i d`.
  For every path, H_i − H_(i+1) = L_i, with no hypothesis.
- **actual_change** `(z) (i) (d) : dev z i d + change z i d = dev z (i+1) d`.
  δ_i + Z = δ_(i+1), with no hypothesis.
- **sandwich** `(z) (d) (hj : j ≤ i) (hi : 2*(i+1) ≤ p*R) : linear z j i − lost z i d − change z i d ∈ Icc 0 (budget z j i)`.
  Under the hypotheses of correction, 2a·u_j/(bλ_j) − L_i − Z ∈ [0, budget].
- **payoff_eq** `(z) (t) (x : Lower p R r) (v : Words p R m) : payoff z (r+m) t x v = ↑(exp (t * dev z (r+m) (path x v)))`.
  At its terminal depth r+m, the test is exp(t·δ_(r+m)) of the path.
- **dev_eq** `(z) (hd : agree d e (2*i)) : dev z i d = dev z i e`.
  δ_i depends only on the first 2i letters.
- **as_paid** `(z) (a₀ c) (t) (hi : r+m = i) (hk : m−k = n) (hj : r+k = j) : drawn p R r m k c a₀ (payoff z i t) = 𝔼 a : Fin (p^(j−1)), paid p R r m k c (a₀ + p*a) n (exponential z i t)`.
  228's `drawn` of the depth-i test equals the root average of 232's `paid` with n = m − k steps.
- **one_root** `(hc : p.Coprime R) (he : r+k = r'+k') (hk : k+n+1 = m) (hk' : k'+n = m') (hp : p/2 + 2(n+1) + 1 ≤ p) (hi : R^(r+m)·c ≡ 1 [MOD p^(r+m)]) (hi' : … c' …) (y) (z) (t) : (paid … c y (n+1) (exponential z (r+k+n+1) t) − paid … c' y n (exponential z (r+k+n) t)).re ≤ contribution z r m k n c y t`.
  At a fixed root y: long (depth i+1, inverse c, centre i+1) minus short (depth i, inverse c′, centre i), real part, ≤ contribution.
- **draw_step** has the hypotheses of one_root, with a₀ in place of y: `(drawn … c a₀ (payoff z (r+k+n+1) t) − drawn … c' a₀ (payoff z (r+k+n) t)).re ≤ 𝔼 a : Fin (p^(r+k−1)), contribution z r m k n c (a₀ + p*a) t`.
  It is one_root averaged over the roots below p^(j−1).
- **slot_step** `(hc) (hp) (hm : n+1 ≤ m) (hu : m ≤ i+1) (hm' : n ≤ m') (hu' : m' ≤ i) (hi : R^(i+1)·c ≡ 1 [MOD p^(i+1)]) (hi' : R^i·c' ≡ 1 [MOD p^i]) (a₀) (t) (Z) (x) : Re observed(i+1−m, m, c, payoff(i+1)) − Re observed(i−m', m', c', payoff(i)) ≤ 𝔼 contribution + ‖pairedGap (i+1) m (n+1) c a₀ t Z x‖ + ‖pairedGap i m' n c' a₀ t Z x‖`.
  Per slot, the original difference is at most the averaged contribution plus the two projection errors, each at its own depth and centre.
- **signed_step** has the hypotheses of slot_step, summed over all slots: `originalSum (i+1) m c … − originalSum i m' c' … ≤ changes i m c a₀ t Z + Σ‖pairedGap (i+1) …‖ + Σ‖pairedGap i …‖`.
  That is V_(i+1) − V_i ≤ T + (the two error sums).
- **space** `(hp : 0 < p) (hn : 1 ≤ N) (he : n+1 ≤ D) (h : Ready p N D) : p/2 + 2(n+1) + 1 ≤ p`.
  From 10⁴·N·D ≤ log p.
- **depth_succ** `(hd : Depth p i) : Depth p (i+1)`.
  p^(2/5) ≤ i implies p^(2/5) ≤ i+1.
- **fixed_estimate** `(hp : p.Prime) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R^2 ≤ p^15) (hs : s ≤ p*R) (hi : 2(i+1) ≤ p*R) (hd : Depth p i) (h : Ready p 1 (9*(800+46))) (hv : R^(i+1)·c ≡ 1 [MOD p^(i+1)]) (hv' : R^i·c' ≡ 1 [MOD p^i]) (hk : 0 ≤ K) (hk' : K ≤ log p/100) (Z : Tests p R 800 s) (u) : Estimate i ((i+1)/100) (i/100) c c' a₀ 1000 (temperature p (p*R) s u K) Z`.
  With n = 800, widths ⌊(i+1)/100⌋ and ⌊i/100⌋, log p ≥ 76,140,000 and the same temperature t_u at both depths: V_(i+1) ≤ V_i + T + 2E with E^1000 ≤ p^(−i).
- **variable_estimate** is fixed_estimate with these changes:
  - `hR : R ≤ p^A` in place of R² ≤ p^15;
  - `h : Ready p (A+1) ((A+1)*(block A + 46))`;
  - `Z : Tests p R (block A) s`;
  - widths `(i+1)/(100(A+1))` and `i/(100(A+1))`, and exponent `1000*(A+1)`.

  So n = block A, log p ≥ 10⁴(A+1)²(n+46), and E^(1000(A+1)) ≤ p^(−i).

## The other public declarations (one line each)

- **Coordinates.lean:** `step_nonneg`; `diff` (λ_j − λ_i = (i−j)·2/b); `decrease`; `strict` (λ_i > 0 if 2i < b); `amp_range`; `factored` (centre = W·∏ coord); `coord_le`; `coord_range`; `coord_bound`; `moving`; `fixed`; `delta`; `total_delta` (Σ factor drops = a·2/b).
- **LastHits.lean:** `letter_step`; `alive_step`.
- **SignedStep.lean:** `with_errors` (Re a − Re b ≤ d + ‖a−u‖ + ‖b−v‖ if Re(u−v) ≤ d); `combine` (Estimate from the two error bounds el and es, with the long bound p^(−(i+1)) used as p^(−i)).

## Against the notes (`moving-centres/NOTES.md`)

- **§1 (lines 15–51):** the table of a and W matches `moves`, `active` and `amp`. The formulas for ratio, first_step, block_bound and (1)/correction match.
  - The notes assume 2(i+1) ≤ b for "either row". `ratio` needs only 2i < b, and `block_bound` needs 2i ≤ b with j ≤ i.
  - `budget` uses real k − 1, so it is negative at arity 0. There a = 0, so the bound is 0, as the notes say.
- **§1 proof (lines 55–73):** `variation` and `remainder` are stated in the general form described.
- **§2 (lines 77–98):** `alive` uses 232's `history` at min(i, d_q). `hit` checks positions 2i and 2i+1 only for d_q > i. `exact_loss`, `actual_change`, `sandwich`, `payoff_eq` and `dev_eq` match with no further hypotheses.
- **§3 (lines 102–151):**
  - `contribution` is (2) at one root, with δ and Z at the short depth i (`r+k+n`), cap J_n at k+n, n+1 free pairs, the long inverse c and the long starting mass.
  - `changes` averages over p^(i−n−1) roots (j = i−n, truncated subtraction).
  - `signed_step` is (3), with both pairedGap sums at their own depths, inverses, widths and refresh lengths n+1 and n.
  - Each side's centre is at its own depth: `payoff (Z x.2) (i+1)` and `payoff (Z x.2) i`.
- **Lines 153–174:** fixed_estimate and variable_estimate carry exactly the listed common assumptions and the table. N in `Estimate` is the exponent itself (1000 and 1000(A+1)), consistent with the notes' E^(1000N). `space` and `depth_succ` match.
- **Hypotheses the notes omit:** none that restricts a range. The temperature index u is any natural, and the same index is used at both depths, as stated.
- **Quantifier order:** Z, t (or u and K) and a₀ come after the numeric parameters; E is existential last.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29c/logs/` holds 7 logs (6 modules and Check238), each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check238.lean`, `local-sha.txt` and `remote-sha.txt`; there is no scratch file.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.19 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there.
- Nothing of mine is left running on either machine.
- One action was declined: the write of `REPORT.md`. This text is the report instead.

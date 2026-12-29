# Lean compile of pull request 256 (absolute-drift), 2026-12-29

*Recorded by the research coordinator at 2026-12-29 18:33 UTC from the text the compile agent returned, word for word, because the harness declined the agent's own write of this file. Before recording: the four logs end in `rc 0`, hold no warning, error or `sorry` line; the check log holds 15 axiom reports, all on the three standard axioms; the two hash lists are identical and hold the hashes of the three sources in the working copy.*

**Result.** The three modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` (the common folder), and so does our `Check256.lean`. Every exit code is 0, with no `warning:` or `error:` line and no `sorry` or `sorryAx`. This report judges no mathematics.

| file | start (UTC) | wall | peak RSS | exit | warnings |
|---|---|---|---|---|---|
| AbsoluteStep | 18:31:16 | 13.9 s | 2.38 GiB | 0 | 0 |
| AbsoluteMean | 18:31:31 | 2.4 s | 2.40 GiB | 0 | 0 |
| AbsoluteDrift | 18:31:35 | 2.5 s | 2.41 GiB | 0 | 0 |
| Check256 (ours) | 18:31:51 | 2.0 s | 2.37 GiB | 0 | 0 |

- **Runs:** each compile had a foreground call of its own under flock on `~/research/pr-lean.lock`, inside `timeout 590` (the script runs `nice -n 10` and `timeout 540`).
- **Wake:** eventeo did not answer at 18:30:05. One `wake-eventeo` call ran from 18:30:13 to 18:31:03 ("up after 44 s").
- **Hold file:** `keep-up.compile1229i` existed from 18:31:03 to 18:31:55.
- **Power-off:** "eventeo powering off 2026-12-29T18:31:56", exit 0.
- **Load:** ivory's load1 was 0.10. Nothing was computed or written under `/tmp` there.

## Sources, versions, set-up, scan

- **Working copy:** at `5d3d4780`, and `git status` is clean. `git diff 56703413 HEAD -- contrib/lumen/` is empty.
- **Before building:**
  - The common `build/` held 107 contributed-module `.olean` files (as expected) and 13 check files.
  - The 107 sources in `src/` hash exactly as the earlier local-sha lists (28d, 29a to 29g, and the 250 and 252 lines of 29h).
  - None of the four new names existed in `src/`, `build/`, `mine/`, `sep254/build/` or `pinned248/`.
- **Imports:** `LastHits` 0049e100…bc5d, `TupleMean` 290f25fd…5367 and `TupleRate` b92a6dd8…c0ea are equal in `src/` and in the working copy. The built ones were used, not recompiled.
- **After:** 110 contributed modules in the common folder.
- **Search path:** `build/`, then `leanpath.txt`, via the unchanged `onew.sh`.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. There was no `lake update`, no cache get and no `lake build`.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Our check file:** `eventeo/Check256.lean` (b4d8580d…4c82), the same on eventeo. It has 5 `#print`, `#check Lumen.Tuple.uniform_drift`, and 15 `#check` plus `#print axioms`.

| file | lines | sha256 |
|---|---|---|
| AbsoluteStep | 106 | 902f3591a1d2b3560abc0ce7fff3172d750390ca30a3ca063b15033dbe3caf8b |
| AbsoluteMean | 110 | c68178970ae682811cebf0466816033435b2d0503ffda0a1fd20b4405cd1e02e |
| AbsoluteDrift | 81 | e7f267904d567885a76cf585e895d0cde4b72032860426c0f3b139bc1bd08bc4 |
| NOTES.md / check.py / reproduce.sh | 203 / 185 / 82 | f6491bca…8ef4 / 3289282d…16dd / 21f99573…02be |

- **`reproduce.sh`** (read, not run; `check.py` was not run):
  - It recompiles 68 dependencies in the contributed folders, including 4 of signed-sums, 4 of moving-centres and the 7 of tuple-loss, then the three.
  - It has a `GET_CACHE=1` branch with `lake exe cache get` (never used here) and no lock, `nice` or limits.
  - Its audit has 10 `#print`, 12 `#check` and 15 axiom reports.
- **Scan (rule 5):** all three files were read in full.
  - No hit for any rule-5 term, and no `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `decide` or `grind`.
  - `noncomputable section` and `open scoped BigOperators Classical` in all three.

**Axioms:** all 15 theorems use [propext, Classical.choice, Quot.sound].

## Named statements (namespace `Lumen.Absolute`; prefixes dropped, b = pR, i = r+k+n, av as in 250)

Each item gives the statement as Lean prints it, then its reading in ordinary mathematics.

- **ChargeBound** `z M := 0 ≤ M ∧ ∀ q y, marginal z q y ≤ M/p`, with `marginal z q y = ∑ a, z.w a * (if y = z.digits a q then 1 else 0)` and `charge z y = ∑ q, marginal z q y`.
  The total atom weight on any letter in any one coordinate is at most M/p.
- **charge_loss** `(z) (i) (d) : Moving.lost z i d ∈ Icc 0 (charge z (d (2i)) + charge z (d (2i+1)))`.
  It has no hypothesis: 0 ≤ L_i ≤ the charge of the square plus the charge of the cube.
- **range_change** `(z) (hm : ChargeBound z M) (hi : 2(i+1) ≤ pR) (d) : Moving.change z i d ∈ Icc (−(2·arity·M/p)) (2·arity/(pR))`.
  −2aM/p ≤ Z ≤ 2a/b on every path.
- **pointwise** has the hypotheses of range_change: `|change z i d| ≤ 2·arity·(M+1)/p`.
  |Z| ≤ P/p, with P = 2a(M+1).
- **earlier_block** `(z) (hm) (hi : 2(j+n) ≤ pR) {d e} (hd : agree d e (2j)) : |dev z (j+n) d − dev z j e| ≤ n·(2·arity·(M+1)/p)`.
- **absolute_mean** `(x w) (hk : k+(n+1) ≤ m) (hc : p.Coprime R) (hd : legal (path x w) (2r+2k)) (hs : under (path x w) (2r+2k)) (hp : 3(p/2 + 2(n+1)) ≤ 2p) (hw : R ≤ p^n) (z) (hi : 2(i+1) ≤ pR) : av(|change z i ∘ path x|) ≤ coarse n arity/(pR)`.
  E|Z| ≤ C/b, with C = (2 + 4·9^(n+1))·a. No `ChargeBound` and no discrepancy hypothesis.
- **large_drift** has the hypotheses of absolute_mean, plus `(hD : 1/10 ≤ D)`: `|Re run x (mask x (k+n) (change z i)) (n+1) k w| ≤ 10·coarse n arity·(D+1/p)/(pR)`.
- **second_moment** has the hypotheses of absolute_mean, plus `(hm : ChargeBound z M)`: `av((change z i)^2) ≤ 2·arity·(M+1)/p · (coarse n arity/(pR))`.
  E[Z²] ≤ PC/(pb).
- **constant** `n a := max (Tuple.rateK n) (10·coarse n a)`.
  G = max(F_n, 10C).
- **four** has the hypotheses of absolute_mean, plus `(hm : ChargeBound z M) (D : ℝ)` and `(fine : D < 1/10 → (∃ l t, Windows p R n l t) ∧ Fine.Balanced (path x w) (2r+2k) (2(n+1)) u D ∧ Avoid.WordTests p R n (alphabet …) u D ∧ arity ≤ n ∧ Tuple.distinct z ∧ Tuple.aligned z i ∧ |dev z (r+k) (path x w)| ≤ D)`, where u = `Family.density (pR) (r+k)`. Its conclusion, with Z = change z i ∘ path x, is: `(∀ v, |Z v| ≤ 2·arity·(M+1)/p) ∧ av(|Z|) ≤ coarse n arity/(pR) ∧ |Re run x (mask x (k+n) Z) (n+1) k w| ≤ constant n arity·(D+1/p)/(pR)`.
  The three bounds of (4). The fine inputs are needed only when D < 1/10.
- **Lumen.Tuple.uniform_drift**, as Lean prints it, for comparison with `four`: `(hc : p.Coprime R) (x) (w) (hk : k+(n+1) ≤ m) (hw : Narrow.Windows p R n l t) (h : Fine.Balanced (path x w) (2r+2k) (2(n+1)) u D) (ht : Avoid.WordTests p R n (Avoid.alphabet (path x w) (2r+2k)) u D) (z) (hz : z.arity ≤ n) (hin : Tuple.distinct z) (ha : Tuple.aligned z (r+k+n)) (hu : u = Family.density (pR) (r+k)) (hi : 2(r+k+n+1) ≤ pR) (hd : |Moving.dev z (r+k) (path x w)| ≤ D) : |(Continue.run x (Continue.mask x (k+n) fun v => ↑(Moving.change z (r+k+n) (path x v))) (n+1) k w).re| ≤ Tuple.rateK n·(D+1/p)/(pR)`.
  `four` uses it in the branch D < 1/10 with exactly these inputs (through `fine`), and `large_drift` in the branch D ≥ 1/10.

**Other public declarations (one line each):**
- `marginal`, `charge`, `coarse` (definitions);
- `marginal_nonneg`;
- `charge_bound` (charge ≤ arity·M/p);
- `center_step` (0 ≤ u_i − u_(i+1) ≤ 2a/b if 2(i+1) ≤ b);
- `expected_charge` (av of the charge of a random letter ≤ arity·c, if every single-letter probability is ≤ c);
- `abs_mask` (|Re run of mask f| ≤ av|f|);
- `normalized` (av of a constant is the constant, without `R ≤ p^n`);
- `expected_lost` (av(lost) ≤ 4·9^(n+1)·a/b).

## Against the notes (`absolute-drift/NOTES.md`)

- **Lines 14–33:** the coarse hypotheses match (`hk`, `hc`, `legal`, `under`, `hp`, `hw`, `hi`). The mask is at k+n inside a run of n+1 pairs.
- **Lines 44–76:** M, P, C, F_n = `Tuple.rateK n` and G = `constant` match.
  - "The first two need no discrepancy hypothesis; the second drops the coordinate mass bound" holds for `pointwise` and `absolute_mean`.
  - In `four` all three bounds sit under the full coarse hypotheses and `ChargeBound` together.
- **Lines 78–93:** the fine package of `four` is exactly the hypotheses of `uniform_drift`, with u = λ_j, and `Balanced` carries D ≤ 1/10 and 40(n+1) ≤ 3p.
- **Lines 95–99:** `range_change`, `earlier_block` and `second_moment` match. `earlier_block` additionally needs 2(j+n) ≤ b, which the notes do not state.
- **Quantifier order:** in `four`, D is an explicit real after z and `ChargeBound`. The fine package is an implication from D < 1/10.

## Files and conduct

- **Logs:** `logs/AbsoluteStep.log`, `AbsoluteMean.log`, `AbsoluteDrift.log` and `Check256.log`, each ending with its `rc` line.
- **Our files:** `eventeo/Check256.lean`, `local-sha.txt` and `remote-sha.txt`.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- Nothing of mine is left running on either machine.
- One action was declined: the single attempted write of `REPORT.md` by the compile agent.

# Lean compile of pull request 242 (`fine-density`), 2026-12-29

Recorded by the research coordinator at 07:15 UTC on 2026-12-29 from the text the compile agent returned: the harness declined the agent's own write of this file. The coordinator checked before recording: four logs, each ending `rc 0`; no `warning:` or `error:` line in any log, and `sorry` in none (the word "error" occurs only in the names `Balanced.error` and `error_nonneg`); 23 axiom reports in `logs/Check242.log`, all the three standard axioms; the two hash lists in `eventeo/` identical; the three hashes equal to those of the files in the public working copy. The assignment said "eighty-one modules"; the count of contributed modules built before this compile is 79, as this report says: the slip is the coordinator's. Nothing else in the text below was changed except the line on this file under "Files and conduct".

**Result.** All three modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 79 contributed modules already built there. Our `Check242.lean` compiles too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only `warning|error|sorry` matches are the header word "warningAsError" and, in `Check242.log`, the field `Balanced.error` and the theorem `error_nonneg`.
- This report judges no mathematics.

| file | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|
| BinRoom | 07:12:59 | 14.1 s | 2.35 | 0 | 0 |
| Ratios | 07:13:14 | 2.6 s | 2.37 | 0 | 0 |
| FineLaw | 07:13:19 | 2.6 s | 2.36 | 0 | 0 |
| Check242 (ours) | 07:13:32 | 2.0 s | 2.33 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 07:11:35. `wake-eventeo` ran once, from 07:11:43 to 07:12:38 ("up after 49 s").
- **Hold file:** `keep-up.compile1229e` existed from 07:12:41 to 07:13:44.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T07:13:44" and exited 0.

## Sources, versions, set-up, scan

- **Working copy:** at `d0e90599`, and `git status` is clean. `git diff e2221ebb HEAD -- contrib/lumen/` is empty. `git diff 5feb9d70 HEAD` over the earlier contributions is also empty.
- **Name check:** none of BinRoom, Ratios, FineLaw or Check242 existed in `src/`, `build/` or `mine/`.
  - `build/` held 79 contributed-module `.olean` files plus Check228 to Check240: 86 in all.
  - The assignment's "eighty-one" does not match that count. The 79 are the 44 of 28d and the 11 + 13 + 6 + 5 of the four later compiles.
- **Earlier hashes:** the 79 sources in `src/` hash exactly as the union of the local-sha lists of 28d, 29a, 29b, 29c and 29d. `Across` and its imports were not recompiled.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; it is what `reproduce.sh` requires.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check file:** `eventeo/Check242.lean` (65b2b747…8a15); the copy on eventeo has the same hash. It runs `#print` on the structure and 9 definitions, and `#check` and `#print axioms` on all 23 theorems.

| file | lines | sha256 |
|---|---|---|
| BinRoom | 95 | c618e20a51600beb935b6625cd13bc9eb8841781cf5cac86d549d9a1fb79828a |
| Ratios | 89 | 4d6a6d76631bac95102cc08cb4745e88b376cbf1fd6ce5b0b1b39706184c3f21 |
| FineLaw | 133 | bde73cafb39ce3066f699fb5ae8ab95915a2b17d4dd2ebf35c51efb207a597f0 |
| NOTES.md / check.py / reproduce.sh | 150 / 97 / 51 | 9590399a…7f13 / 4b6e9e6b…6ed1 / beb1a25c…07cf8 |

**`reproduce.sh`** (read, not run; `check.py` was not run). It differs from our set-up as follows.
- **Location and path:** it `cd`s into a Mathlib checkout and checks its revision and the Lean version. It takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. The notes' command does not set it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **What it compiles:** 50 dependencies inside the contributed folders (offset-words, line-energy, bin-signs, projected-draw, 6 of adjacent-draws, continued-draw), then the three in our order. We reused our builds of the same hashes.
- **Audit and controls:** its `Audit.lean` has 1 `#print`, 4 `#check`, and axiom reports for all 23 theorems. It then runs `python3 -B check.py`.

**Scan (rule 5).** All three files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque. The only grep match, "partial", is inside the identifier `partialWeight`.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `private`, `#print`, and kernel `decide`.
- **Hits outside the list:** `noncomputable section` and `open scoped BigOperators Classical` in all three; `omit … in`; the tactic `push Not` (Ratios 70).
- **Imports:** only `Across` and each other.

**Axioms:** all 23 theorems use [propext, Classical.choice, Quot.sound], with no exception.

## The structure and the definitions

`Balanced`, `quota`, `err`, `partialWeight` and `restrict` are in `Lumen.Fine`. The cited `rate` and `room` are in `Lumen.Continue`, `available` is in `Lumen.Bins`, and `used` and `fresh` are in `Lumen.Law`. Prefixes are dropped below.

**`structure Balanced {p R} [NeZero p] [NeZero R] (d : Path p R) (j t : ℕ) (u D : ℝ) : Prop`** has these fields:

| field | as Lean prints it | in ordinary mathematics |
|---|---|---|
| start | `legal d j` | the first j letters are nonzero and distinct |
| lo | `3 / 4 ≤ u` | u ≥ 3/4 |
| hi | `u ≤ 1` | u ≤ 1 |
| error | `D ≤ 1 / 10` | D ≤ 1/10 |
| budget | `20 * t ≤ 3 * p` | 20t ≤ 3p (t counts letters) |
| bins | `∀ (c : Fin R), \|↑(spare d j c).card / ↑p - u\| ≤ D` | for every bin c mod R: \|#spare_c(j)/p − u\| ≤ D (spare = unused, nonzero letters of bin c) |

| name | as Lean prints it | in ordinary mathematics |
|---|---|---|
| Fine.quota | `fun d a c => Bins.available p R c - used d a c` | q_c(a) = (p − [c = 0]) − uses of bin c among the first a letters (truncated subtraction) |
| Fine.err | `fun i a => 4 * ((3 / 2) ^ i - 1) * a` | E_i(a) = 4((3/2)^i − 1)·a |
| Fine.partialWeight | `fun d j i => ∏ a ∈ range i, Continue.rate d (j + a) (d (j + a))` | the product of the free rates of i letters from position j (the same as 240's likelihood) |
| Fine.restrict | `fun x a f v => if legal (path x v) a then f v else 0` | f, restricted to endpoints whose first a letters are legal |
| Continue.rate | `fun d n x => have c := offset p R x; if fresh d n x then ↑p / ↑(available p R c - used d n c) else 0` | ρ = p/(available − used) in the bin of x if x is fresh, else 0 (total division) |
| Continue.room | `fun d n h => legal d n ∧ ∀ c, used d n c + h ≤ available p R c` | legal, and every bin has room for h more letters |
| Bins.available | `fun p R c => if c = 0 then p - 1 else p` | p − 1 in bin 0, p elsewhere |
| Law.used | `fun d n c => ∑ j ∈ range n, if offset p R (d j) = c then 1 else 0` | the uses of bin c among the first n letters |
| Law.fresh | `fun d n x => x ≠ 0 ∧ ∀ j < n, d j ≠ x` | x is nonzero and not among the first n letters |

## The theorems

Statements are as Lean prints them, with prefixes dropped and `[NeZero p] [NeZero R]` (p, R ≥ 1) implicit; `h : Balanced d j t u D` throughout, and η := D + t/p. The ordinary-mathematics reading of each follows its statement.

- **fraction** `(h) (hi : i ≤ t) (c) : 1/2 ≤ ↑(quota d (j+i) c) / ↑p ∧ |↑(quota d (j+i) c) / ↑p - u| ≤ D + ↑t / ↑p`.
  For any extension of d and any i ≤ t: q_c(j+i)/p ≥ 1/2 and |q_c(j+i)/p − u| ≤ η.
- **half** `(h) (hi : i ≤ t) (c) : p ≤ 2 * quota d (j+i) c`.
  p ≤ 2·q_c(j+i).
- **no_cap** `(h) (hi : i ≤ t) : under d (j+i)`.
  No bin exceeds ⌊p/2⌋ through j+i letters, even on an illegal extension.
- **ample** `(h) : room d j t`.
  The start has room for t more letters in every bin.
- **small** `(h) : D + ↑t / ↑p ≤ 1/4`.
  η ≤ 1/4.
- **scaled_rate** `(h) (hi : i ≤ t) (hf : fresh d (j+i) (d (j+i))) : |u * rate d (j+i) (d (j+i)) - 1| ≤ 2 * (D + ↑t / ↑p)`.
  If the letter at j+i is fresh, |u·ρ − 1| ≤ 2η.
- **telescope** `{x y a} (hx : |x - 1| ≤ err i a) (hy : |y - 1| ≤ 2*a) (ha : a ≤ 1/4) : |x * y - 1| ≤ err (i+1) a`.
  Real arithmetic: the error recursion E_(i+1) = (3/2)E_i + 2a.
- **on_legal** `(h) (hi : i ≤ t) (hl : legal d (j+i)) : |u^i * ∏ a ∈ range i, rate d (j+a) (d (j+a)) - 1| ≤ err i (D + ↑t/↑p)`.
  On a legal extension, |u^i·L_i − 1| ≤ E_i(η).
- **off_legal** `(h) (hl : ¬legal d (j+i)) : ∏ a ∈ range i, rate d (j+a) (d (j+a)) = 0`.
  On an illegal extension, L_i = 0. It needs only `start` (and no i ≤ t).
- **relative** `(h) (hi : i ≤ t) : have I := if legal d (j+i) then 1 else 0; |u^i * ∏ … - I| ≤ err i (D + ↑t/↑p) * I`.
  |u^i·L_i − I_i| ≤ E_i(η)·I_i.
- **weighted** `(h) (y) (hy : 0 ≤ y) : have v := if legal d (j+t) then y else 0; |(u^t * ∏_(a<t) …) * y - v| ≤ err t (D + ↑t/↑p) * v`.
  relative at i = t, multiplied by any y ≥ 0.
- **advance** `(x) (w) (hk : k < m) (he : j + i = 2r + 2k) (a b) : partialWeight (path x (turn w k a b)) j (i+2) = partialWeight (path x w) j i * density x (turn w k a b) k`.
  One pair multiplies the partial product by the ordered pair density.
- **progress** `(x) (w) (hk : k + l ≤ m) (h : Balanced (path x w) j t u D) (he : j + i = 2r + 2k) (ht : i + 2l = t) (f) (hf : 0 ≤ f) : |u^t * partialWeight (path x w) j i * (run x f l k w).re - roll (restrict x (j+t) f) l k w| ≤ err t (D + ↑t/↑p) * roll (restrict x (j+t) f) l k w`.
  The inductive form, with i letters already drawn since j.
- **transfer** `(x) (w) (hk : k + l ≤ m) (h : Balanced (path x w) (2r+2k) (2l) u D) (f) (hf : 0 ≤ f) : have M := roll (restrict x (2r+2k+2l) f) l k w; |u^(2l) * (run x f l k w).re - M| ≤ err (2l) (D + ↑(2l)/↑p) * M`.
  With t = 2l and a Balanced start at 2r+2k: |u^t·Re P(f) − M| ≤ 4((3/2)^t − 1)(D + t/p)·M, where M = Q(I·f). No coprimality is needed.
- **certain** `(hc : p.Coprime R) (x) (w) (hk : k + l ≤ m) (h : Balanced (path x w) (2r+2k) (2l) u D) : run x (fun _ => 1) l k w = 1`.
  The free law is normalised.
- **unmask** `(x) (w) (hk : k + l ≤ m) (h : Balanced (path x w) (2r+2k) (2l) u D) (hn : n ≤ l) (f : Words → ℂ) : run x (mask x (k+n) f) l k w = run x f l k w`.
  The survival mask at any pair cut k+n with n ≤ l can be dropped.
- **unrestricted** has the hypotheses of unmask without n: `draw x f l k w = run x f l k w`.
  The killed draw (228) equals the free draw (236) for every complex payoff.

## The other public declarations (one line each)

- **BinRoom.lean:** `move` (Balanced passes to any path agreeing through j); `error_nonneg` (D ≥ 0); `used_mono` (counts grow with length).
- **Ratios.lean:** `err_succ`.
- **FineLaw.lean:** `average` (the pointwise relative bound passes to uniform averages); `unmask_aux` (the general form of unmask, with cut letter 2r+2n inside [j, j+t]).

## Against the notes (`fine-density/NOTES.md`)

- **Lines 12–39 (transfer):** the hypotheses match: a legal start, u ∈ [3/4, 1], every bin within D of u with spare counts (zero already deleted), D ≤ 1/10, t = 2l, 20t ≤ 3p, p, R ≥ 1, k + l ≤ m. The bound and M = Q(I·f) match.
  - P(f) is the real part of `run` of the cast f, as the notes say.
  - `transfer` needs no coprimality; `certain` does, as stated.
  - "Any pair cut inside the block" is n ≤ l in `unmask`. `unrestricted` is as stated.
- **Lines 60–74:** match. `fraction` and `half` hold for any extension d (illegal ones included). `no_cap`, `ample` and `move` are as stated.
- **Lines 76–97:** match. `on_legal` and `relative` allow any i ≤ t, as stated (e.g. i = 2n, t = 2(n+1)). `off_legal` needs only the legal start.
- **Lines 99–108:** match. The notes' "cap argument for arbitrary complex payoffs" is `unmask` and `unrestricted` with f : Words → ℂ.
- **Hypotheses the notes omit:** none that restricts a range.
- **Quantifier order:** the payoff comes after all numeric parameters and the Balanced hypothesis.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29e/logs/` holds 4 logs (3 modules and Check242), each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check242.lean`, `local-sha.txt` and `remote-sha.txt`; there is no scratch file.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.31 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there.
- Nothing of mine is left running on either machine.
- One action was declined: the single attempted write of `REPORT.md`. This text is the report instead.

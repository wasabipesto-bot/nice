# Lean compile of pull request 240 (`final-hits`), 2026-12-29

Recorded by the research coordinator at 07:05 UTC on 2026-12-29 from the text the compile agent returned: the harness declined the agent's own write of this file. The coordinator checked before recording: six logs, each ending `rc 0`; no `warning:` or `error:` line and no `sorry` in any log; 24 axiom reports in `logs/Check240.log`, all the three standard axioms; the two hash lists in `eventeo/` identical; the five hashes equal to those of the files in the public working copy. Nothing else in the text below was changed except the line on this file under "Files and conduct".

**Result.** All five modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 74 modules already built there. Our `Check240.lean` compiles too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only match of `warning|error|sorry` in each log is the header word "warningAsError".
- This report judges no mathematics.

| file | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|
| Likelihood | 07:03:09 | 13.3 s | 2.33 | 0 | 0 |
| Proposal | 07:03:24 | 2.1 s | 2.35 | 0 | 0 |
| ExactHit | 07:03:28 | 2.0 s | 2.35 | 0 | 0 |
| Comparison | 07:03:31 | 2.3 s | 2.35 | 0 | 0 |
| FinalHits | 07:03:35 | 2.1 s | 2.35 | 0 | 0 |
| Check240 (ours) | 07:03:47 | 1.9 s | 2.34 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 07:01:55. `wake-eventeo` ran once, from 07:02:03 to 07:02:53 ("up after 43 s").
- **Hold file:** `keep-up.compile1229d` existed from 07:02:55 to 07:03:58.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T07:03:58" and exited 0.

## Sources, versions, set-up, scan

- **Working copy:** at `5feb9d70`, and `git status` is clean. `git diff 180458e3 HEAD -- contrib/lumen/` is empty. `git diff 209f8130 HEAD` over the 74 earlier sources is also empty.
- **Name check:** before copying, `build/` held 74 module `.olean` files, and none of the six names existed in `src/`, `build/` or `mine/`.
- **Earlier hashes:** the 74 sources in `src/` hash exactly as the union of the local-sha lists of 28d, 29a, 29b and 29c. `Across` (236), `Completion` (234) and their imports were not recompiled.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; it is what `reproduce.sh` requires.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check file:** `eventeo/Check240.lean` (f6f197ca…9833); the copy on eventeo has the same hash. It runs `#print` on 9 definitions, and `#check` and `#print axioms` on all 24 theorems.

| file | lines | sha256 |
|---|---|---|
| Likelihood | 87 | 2aaf0999297e265c35c7f9b1836b5d997fb9147ed36f352513429edfa695a5f7 |
| Proposal | 98 | 76f92b06de2edc6fe5716f6468f244a6d9c0c13ab182d0d466881fea1789e383 |
| ExactHit | 88 | 2cfeb1b185e454578c15f9eb4726de9113f619fed7b35bac5362f49fda3d345e |
| Comparison | 60 | fe70cc1205a88dbb17ed56372a738ec77fb584c95b64038c7f9770a64a714923 |
| FinalHits | 53 | 57b06e323c1f3f8bbbd56ea152333f371af4dd22ce1bc07859e69df49d2547f7 |
| NOTES.md / check.py / reproduce.sh | 150 / 105 / 55 | be09ed04…2b97 / 3089f37a…c026 / 5178cf7c…4acb |

**`reproduce.sh`** (read, not run; `check.py` was not run). It differs from our set-up as follows.
- **Location and path:** it `cd`s into a Mathlib checkout and checks its revision and the Lean version. It takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. The notes' command does not set it ("set GET_CACHE=1 to request"); it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **What it compiles:** 56 dependencies inside the contributed folders (offset-words, line-energy, bin-signs, projected-draw, 6 of adjacent-draws, continued-draw, narrow-words), then the five in our order. We reused our builds of the same hashes.
- **Audit and controls:** its `Audit.lean` has 2 `#print`, 5 `#check`, and axiom reports for all 24 theorems. It then runs `python3 -B check.py`.

**Scan (rule 5).** All five files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`, and kernel `decide`.
- **Hits outside the list:** `noncomputable section` and `open scoped BigOperators Classical` in all five; `omit … in`; a section `variable … include hk hd hs hp` in Comparison.
- **Imports:** only `Across`, `Completion` and each other.

**Axioms:** all 24 theorems use [propext, Classical.choice, Quot.sound], with no exception.

## The definitions

`likelihood`, `start`, `block`, `readBlock` and `hit` are in `Lumen.Hits`. The cited `run` and `under` are in `Lumen.Continue` (236), `roll` is in `Lumen.Adjacent` (232), and `legal` is in `Lumen.Law` (228). Prefixes are dropped below.

| name | as Lean prints it | in ordinary mathematics |
|---|---|---|
| Hits.likelihood | `fun d j t => ∏ i ∈ Finset.range t, Continue.rate d (j + i) (d (j + i))` | L_t(d) = ∏_(i<t) ρ(d, j+i, d_(j+i)): the product of free rates of t letters from position j |
| Hits.start | `fun w k => ZMod.val w / (p * R) ^ k` | A = ⌊w/b^k⌋ (canonical representative of w) |
| Hits.block | `fun w k l => start w k % (p * R) ^ l` | the l digits of w from position k: ⌊w/b^k⌋ mod b^l |
| Hits.readBlock | `fun w k l a => block (shift w k ↑a) k l` (a : Fin (p^l)) | the block after adding b^k·R^(m−k)·a mod b^m |
| Hits.hit | `fun n z x => if Narrow.digit (p * R) n x = ↑z then 1 else 0` | the indicator that digit n of the natural x equals the letter z |
| Continue.run | `Nat.brecOn …` (source: `run x f 0 _ w = f w`; `run x f (l+1) k w = 𝔼 a b : Fin p, density x (turn w k a b) k * run x f l (k+1) (turn w k a b)`) | the free (uncapped) continued draw of l pairs |
| Adjacent.roll | `Nat.brecOn …` (source: `roll F 0 _ w = F w`; `roll F (n+1) k w = 𝔼 a b : Fin p, roll F n (k+1) (turn w k a b)`) | the unweighted uniform-proposal average over n pairs |
| Law.legal | `fun d n => ∀ j < n, fresh d j (d j)` | the first n letters are nonzero and distinct |
| Continue.under | `fun d n => ∀ (c : Fin R), used d n c ≤ p / 2` | every bin is used at most ⌊p/2⌋ times on the first n letters |

## The theorems

Statements are as Lean prints them, with prefixes dropped and `[NeZero p] [NeZero R]` (p, R ≥ 1) implicit unless omitted; b = pR. The ordinary-mathematics reading of each follows its statement.

- **extend_legal** `(hd : legal d j) (h : likelihood d j t ≠ 0) : legal d (j + t)`.
  A nonzero likelihood of t more letters keeps the path legal through j+t.
- **coarse** `(hd : legal d j) (hs : under d j) (hp : 3 * (p/2 + 2*l) ≤ 2*p) (ht : t ≤ 2*l) : likelihood d j t ≤ 3^t`.
  With a legal, under-cap start, 3(⌊p/2⌋+2l) ≤ 2p and t ≤ 2l: L_t ≤ 3^t.
- **endpoint** `(x) (w) (hk : k + l ≤ m) (f) : run x f l k w = roll (fun v => ↑(likelihood (path x v) (2*r + 2*k) (2*l)) * f v) l k w`.
  If k+l ≤ m (and nothing else), run(f) = roll(L_(2l)·f).
- **uniform_blocks** `(hc : p.Coprime R) (w : Words p R m) (hk : k + l ≤ m) (f : ℕ → ℕ → V) : roll (fun v => f (block v.1 k l) (block v.2 k l)) l k w = 𝔼 a ∈ words p R l 1 (start w.1 k), 𝔼 b ∈ words p R l 1 (start w.2 k), f a b`.
  With gcd(p,R) = 1 and k+l ≤ m, the proposal average of a block payoff equals the independent uniform averages over the ordinary classes W_l(A₁) × W_l(A₂).
- **exact_hit** `(n C) (z : Letter p R) (P : ℕ → Prop) : #{x ∈ words p R (n+1) 1 C | P (x % (p*R)^n) ∧ Narrow.digit (p*R) n x = ↑z} = #(filter P (words p R n R (residue p R n C ↑z)))`.
  It needs only R ≥ 1 (no coprimality, no p > 0). The words of the length-(n+1) ordinary class with top digit z and prefix in P correspond one-to-one with the narrow class of residue(C, z) filtered by P.
- **hit_mean** `(n C) (z) : 𝔼 v ∈ words p R (n+1) 1 C, hit n z v = ↑#(words p R n R (residue p R n C ↑z)) / ↑(p^(n+1))`.
  It needs only R ≥ 1. The exact mean is N/p^(n+1).
- **hit_bound** `(C) (z) (hw : R ≤ p^n) : 𝔼 v ∈ words p R (n+1) 1 C, hit n z v ≤ 2 / ↑(p*R)`.
  If R ≤ p^n, the mean is ≤ 2/b.
- **total** `(x) (w) (hk : k + l ≤ m) (hd : legal (path x w) (2r+2k)) (hs : under (path x w) (2r+2k)) (hp : 3(p/2 + 2l) ≤ 2p) (hc : p.Coprime R) : run x (fun _ => 1) l k w = 1`.
  Under these hypotheses the free law is normalised.
- **dominate** has the hypotheses of total without hc: `(f : Words → ℝ) (hf : ∀ v, 0 ≤ f v) : (run x (fun v => ↑(f v)) l k w).re ≤ 3^(2l) * roll f l k w`.
  For every nonnegative real payoff, the free law is at most 9^l times the proposal average.
- **compare_blocks** has the hypotheses of total: `(f : ℕ → ℕ → ℝ) (hf : 0 ≤ f) : (run x (fun v => ↑(f (block v.1 k l) (block v.2 k l))) l k w).re ≤ 3^(2l) * 𝔼_(W_l(A₁)) 𝔼_(W_l(A₂)) f`.
  It is dominate followed by uniform_blocks.
- **product_bound** has the hypotheses of total: `(f g : ℕ → ℝ) (hf, hg ≥ 0) {A B} (ha : 𝔼_(W_l(A₁)) f ≤ A) (hb : 𝔼_(W_l(A₂)) g ≤ B) : (run x (fun v => ↑(f (block v.1 k l) * g (block v.2 k l))) l k w).re ≤ 3^(2l) * (A*B)`.
  For a product payoff, the bound is 9^l·A·B.
- **last_digit** `(w) (k n) : Narrow.digit (p*R) n (block w k (n+1)) = ↑(Law.digit w (k+n))`.
  It has no hypothesis: digit n of the block is the word's digit k+n.
- **read_hit** `(v) (k n) (z) : hit n z (block v k (n+1)) = if Law.digit v (k+n) = z then 1 else 0`.
  It has no hypothesis.
- **final_hits** `(hc : p.Coprime R) (x) (w) (hk : k + (n+1) ≤ m) (hd : legal (path x w) (2r+2k)) (hs : under (path x w) (2r+2k)) (hp : 3(p/2 + 2(n+1)) ≤ 2p) (hw : R ≤ p^n) (z y : Letter p R) : run 1 = 1 ∧ (run [digit v.1 (k+n) = z]).re ≤ C·q ∧ (run [digit v.2 (k+n) = y]).re ≤ C·q ∧ (run [both]).re ≤ C·(q·q)`, with q = 2/↑(pR) and C = 3^(2(n+1)), every run over n+1 pairs from k.
  For h = n+1 free pairs from k: total mass 1, P(final square = z) ≤ 2C/b, P(final cube = y) ≤ 2C/b, and P(both) ≤ 4C/b², for any letters z and y.

## The other public declarations (one line each)

- **Likelihood.lean:** `positive_or_zero` (L ≥ 0); `agree_likelihood` (L depends only on the first j+t letters); `pair_step` (L_(t+2) on the turned path = L_t·density); `weighted_roll` (endpoint with an accumulated prefix factor).
- **Proposal.lean:** `unroll` (roll over l pairs = the uniform average over a, b < p^l of turn; needs p ≥ 1 only); `actual` (readBlock = (A + R^(m−k)·a) mod b^l); `inject` (readBlock is injective under gcd(p,R) = 1); `image_words` (its image is W_l(A)).
- **ExactHit.lean:** `hit_nonneg`.
- **FinalHits.lean:** `unit_mean` (the mean of 1 over a nonempty ordinary class is ≤ 1).

## Against the notes (`final-hits/NOTES.md`)

- **Lines 9–31 (final_hits):** the hypotheses match one to one: p, R ≥ 1 and coprime; k + h ≤ m; legal and `under` at 2r+2k; 3(⌊p/2⌋+2h) ≤ 2p; R ≤ p^n. The bounds 2C/b, 2C/b and 4C/b² match.
  - The Lean conclusions are on the real parts of complex-valued `run` values. Calling them probabilities rests on `total` and the nonnegativity of rates.
  - z and y are arbitrary letters, possibly equal or in one bin, as stated.
- **Lines 47–67:** `endpoint` needs only k+l ≤ m, as stated ("even without the cap and room assumptions").
  - `coarse` adds the explicit t ≤ 2l, which the notes fold into "for t ≤ 2l".
  - `total`, `compare_blocks` and `product_bound` need gcd(p,R) = 1; `dominate` does not.
- **Lines 69–88:** match (`unroll`, `actual`, `inject`, `image_words`, `uniform_blocks`).
- **Lines 92–112:** match. `exact_hit` and `hit_mean` need no coprimality, consistent with "the count and exact mean still apply when the width assumption fails". `hit_bound` needs R ≤ p^n.
- **Quantifier order:** the letters z and y, and the payoffs, come after all numeric parameters and hypotheses.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29d/logs/` holds 6 logs (5 modules and Check240), each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check240.lean`, `local-sha.txt` and `remote-sha.txt`; there is no scratch file.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.26 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there.
- Nothing of mine is left running on either machine.
- One action was declined: the write of `REPORT.md`. This text is the report instead.

# Lean compile of pull requests 250, 252 and 254, 2026-12-29

Recorded by the research coordinator at 17:56 UTC on 2026-12-29 from the text the compile agent returned: the harness
declined the agent's own write of this file. Before recording, the coordinator checked: 22 logs, each ending
`rc 0`; no `warning:` or `error:` line and no `sorry` in any log; 38, 7 and 16 axiom reports in the three check
logs (38 with the three standard axioms; 6 with three and 1 with two; 13 with three and 3 with two; no other
axiom); the two hash lists identical (15 lines) and equal to the merged files in the working copy.

**Result.** All 15 modules compile unmodified with `-DwarningAsError=true` on eventeo in `~/research/compile1228d/`. So do the rebuilt `Pinned`, `Join`, `Mass` and `Selected` that 254 needs, and our three check files. Every exit code is 0, with no warning, no error and no `sorry`. This report judges no mathematics.

| file | PR | start (UTC) | wall | RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|---|
| TupleMean / TupleEvents / TupleOverlap | 250 | 17:52:21 / :36 / :39 | 13.3 / 2.2 / 2.7 s | 2.36–2.41 | 0 | 0 |
| TupleHits / TupleLoss / TupleDrift / TupleRate | 250 | 17:52:43 / :47 / :51 / :54 | 2.4 / 2.7 / 2.5 / 4.8 s | 2.40–2.43 | 0 | 0 |
| Check250 (ours) | — | 17:53:13 | 2.1 s | 2.37 | 0 | 0 |
| EverySuffix / AllChoices / Check252 | 252 | 17:53:22 / :25 / :28 | 1.9 / 1.9 / 1.5 s | 1.75–1.77 | 0 | 0 |
| Pinned (81 lines) / Join / Mass / Selected | dep. of 254 | 17:54:00 / :03 / :06 / :10 | 1.5 / 1.7 / 2.9 / 2.6 s | 1.68–1.84 | 0 | 0 |
| Exposure / Counting / Bins / Sizes | 254 | 17:54:14 / :17 / :20 / :24 | 1.6 / 1.8 / 2.4 / 1.8 s | 1.75–1.76 | 0 | 0 |
| Grid / Joint / Check254 | 254 | 17:54:27 / :30 / :33 | 2.0 / 1.7 / 1.5 s | 1.64–1.81 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own under flock on `~/research/pr-lean.lock`, inside `timeout 590` (the script runs `nice -n 10` and `timeout 540`). There was no lock wait.
- **Wake:** eventeo did not answer at 17:50:43. One `wake-eventeo` call ran from 17:50:54 to 17:51:46 ("up after 46 s").
- **Hold file:** `keep-up.compile1229h` existed from 17:51:55 to 17:54:49.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T17:54:49" and exited 0.
- **Load:** ivory's load1 was 0.07. Nothing was computed or written under `/tmp` there.
- **Matches in the logs:** the only `warning|error|sorry` match in every log is the header word "warningAsError".

## Sources, versions, set-up, scan

- **Working copy:** at `026be8a9`, and `git status` is clean. `git diff 352068ec HEAD -- contrib/lumen/` is empty, so these are the merged files.
- **Module count:** 98 contributed-module `.olean` files in `build/` (109 with the check files). The 98 sources in `src/` hash exactly as the union of the local-sha lists of 28d and 29a to 29g.
- **Name checks:**
  - In the common folder: `Joint` exists (line-energy); `Grid`, `Exposure`, `Counting`, `Bins`, `Sizes`, `Pinned`, `Join`, `Mass` and `Selected` do not.
  - None of the 9 new names of 250 and 252, nor `Check250`/`Check252`/`Check254`, existed in `src/`, `build/` or `mine/`.
  - The search-path folders of `leanpath.txt` hold only these top-level `.olean` files: Aesop, Batteries, Init, Lake, LakeMain, Lean, LeanChecker, Leanc, LeanExport, LeanIR, LeanSearchClient, Mathlib, Plausible, Qq, Std. None clashes.
- **Transfer:** one tar stream each. The 9 modules of 250 and 252 went to `src/`. The 6 modules of 254, plus `Selected`, `Join` and `Mass`, went to the new `sep254/src/`.
  - `eventeo/local-sha.txt` and `remote-sha.txt` (15 modules each) are identical.
  - `Selected` (08e70d43…af11), `Join` (ff1d4156…2ff6) and `Mass` (d9d99760…b051) hash as in the earlier compile reports.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links.
- There was no `lake update`, no cache get and no `lake build`.
- **Search paths:**
  - **250:** `build/`, then `leanpath.txt` (the ten package library folders and the toolchain library), via `onew.sh`.
  - **252:** `build/`, then `pinned248/` (74-line `Pinned`, fde975f2…b436), then `leanpath.txt`, via `onew248.sh`.
  - **254:** `sep254/build/` only, then `leanpath.txt`, via `onew254.sh` (50d1baca…efea). This is `onew.sh` with base folder `sep254`, the common `build/` replaced by `sep254/build/`, and logs in `sep254/logs/`.
- **`Pinned` for 254:** 81 lines, made by hand from our read-only `Z12/src-df752ab` copies of `Basic.lean` and `Statements.lean`.
  - Contents: four import lines, `Basic` 15–26 and 58–85, `Statements` 67–95 and 104–110 (`JoinInput`), then `end Niceness`. These are the selected-masks `reproduce.sh` steps; I read that script and did not run it.
  - It was streamed straight to `sep254/src/Pinned.lean`; there is no copy on ivory or here.
  - sha256 `3a2f3fc8fc50411c72f650b0778f459133f09fc6b2e088e6410d782cb8a9c8f8`, byte-identical to the 81-line `Pinned` of the earlier Selected compile.
- **Our check files:**
  - `Check250.lean` (c719e578…2c78): 17 `#print`, 38 `#check` + axioms.
  - `Check252.lean` (d84fa226…8463): 3 `#print`, 7 `#check` + axioms.
  - `Check254.lean` (cd02e119…37ef): 5 `#print`, 16 `#check` + axioms.
  - The copies on eventeo have the same hashes.
- **The three `reproduce.sh`** (read, not run; no `check.py` was run). Each has a `GET_CACHE=1` branch with `lake exe cache get` (never used here); none has a lock, `nice` or limits; each uses a `mktemp -d` folder and recompiles its dependencies in the contributed folders.
  - **250:** compiles the chain through avoidance-law, 4 of signed-sums and 4 of moving-centres, then the seven. Its audit has 11 `#print`, 6 `#check` and 38 axiom reports.
  - **252:** compiles extract.sh's 74-line `Pinned`, the 7 deep-window modules, then the two. Its audit has 6 `#print`, 4 `#check` and 7 axiom reports.
  - **254:** compiles the 81-line `Pinned`, `Join`, `Mass`, `Selected`, then the six, all in one temporary folder. Its audit has 5 `#print`, 7 `#check` and 16 axiom reports.
- **Scan (rule 5):** all 15 files were read in full.
  - No hit for any rule-5 term, and no `notation`, `attribute`, `instance`, `partial` or `private`.
  - **Outside the list:**
    - `set_option exponentiation.threshold 5001 in` (Grid 57).
    - `grind` (TupleOverlap 67).
    - A `where` helper (TupleHits 36–38).
    - Kernel `decide` on numerals (Bins 33, 40; Grid 41, 70).
    - `noncomputable section` in 250 and `noncomputable def choices` in 252.
  - `Selected`, `Join` and `Mass` are unchanged files, scanned in their earlier compiles.

| file | lines | sha256 | file | lines | sha256 |
|---|---|---|---|---|---|
| TupleMean | 72 | 290f25fd…5367 | EverySuffix | 73 | 6ed8ae07…aebae |
| TupleEvents | 106 | b1338cc6…9a66 | AllChoices | 63 | e6b71224…42ce |
| TupleOverlap | 76 | 03b3e669…2813 | Exposure | 75 | 32d3408a…8197 |
| TupleHits | 108 | 475ae410…14cf | Counting | 68 | 81018bef…0d07 |
| TupleLoss | 105 | e625ad78…937a | Bins | 89 | c5d2bf93…f27b |
| TupleDrift | 78 | f0a54d54…8197 | Sizes | 33 | 2eb861f1…cf6 |
| TupleRate | 106 | b92a6dd8…c0ea | Grid / Joint | 76 / 66 | d6ec93dc…0056 / 949e52d2…5888 |

The full sha256 values are in `eventeo/local-sha.txt`. The notes, `check.py` and `reproduce.sh` hash as follows:
- 250: 70d2597b…1980 / db13e3a7…9d50 / baa0e7b0…b748.
- 252: fe2c6902…4414 / 0b5759ec…3e84 / 2c638561…6d2f.
- 254: 8ef4e64f…4950 / 69678d4f…c846 / 4d62a76d…3627.

## Pull request 250 (namespace `Lumen.Tuple`; every requested name exists there)

**Axioms:** all 38 theorems use [propext, Classical.choice, Quot.sound].

Below, j = r+k, i = r+k+n, b = pR, and av(f) = Re of `Continue.run` of f over n+1 pairs from k. The ordinary-mathematics reading of each item follows its statement.

**Definitions:**
- **live** `z i := {q | i < z.due q}`.
  The coordinates with deadline > i; A = #live.
- **firstLoss** `z a i d := if Moving.alive z i d a ∧ Moving.hit z i d a then 1 else 0`.
  The atom is alive at i and hit by the last pair.
- **slot** `z a i d second := ∑ q ∈ live z i, touched z a q i second d`.
  touched is [alive and the selected letter of pair i equals digit q].
- **pair** `z a i d q q' := if d (2i) = z.digits a q ∧ d (2i+1) = z.digits a q' then 1 else 0`.
  The square hits q and the cube hits q′.
- **leading** `p R A u := 2A/(p·R·u)`.
  M = 2A/(bu).
- **tolerance** `p R n A u D := 2A·singleErr + A²·pairErr`, with singleErr = `Avoid.constant n·(D+1/p)/(pRu)` and pairErr = `3^(2(n+1))·(2/b)·(2/b)`.
  E = 2A·K_n(D+1/p)/(bu) + 4A²·9^(n+1)/b².
- **distinct** `z := ∀ a, 0 < z.w a → Function.Injective (z.digits a)`.
  Every positive-weight atom has distinct letters.
- **aligned** `z i := z.weightedCenter = false → ∀ q, i < z.due q`.
  An ordinary centre needs every deadline > i.
- **rateK** `n := 3n(Avoid.constant n + 1) + 4n²(3^(2(n+1)) + (n+1))`.
  C_n.

**Theorems:**
- **single_hit** `(hc : p.Coprime R) (x w) (hk : k+(n+1) ≤ m) (hw : Windows p R n l t) (h : Fine.Balanced (path x w) (2r+2k) (2(n+1)) u D) (ht : Avoid.WordTests …) (z) (hz : z.arity ≤ n) (a) (ha : alive z j (path x w) a) (q) (hq : q ∈ live z i) (second) : |av(touched z a q i second) − 1/(pRu)| ≤ singleErr`.
  The 246 hypotheses, plus arity ≤ n, atom alive at j, and q live at i.
- **double_sum** has the hypotheses of single_hit up to h (no WordTests), and any z, a: `av(overlap z a i) ≤ #live²·pairErr`.
- **squeeze** `{b L y H E} (hb : 0 < b) (hl : |bL−1| ≤ E) (hh : |bH−1| ≤ E) (hy : L ≤ y) (hz : y ≤ H) : |y − 1/b| ≤ E/b`.
  Real arithmetic.
- **expected_loss** has the single_hit hypotheses through ht, then `(z) (hz : z.arity ≤ n) (hin : distinct z)`: `|av(Moving.lost z i) − leading·Moving.value z j (path x w)| ≤ tolerance p R n #live u D`.
  |E[H_i − H_(i+1)] − M·H_j| ≤ E.
- **restore** has the expected_loss hypotheses, plus `(ha : aligned z i) (hu : u = Family.density (pR) j) (hi : 2(i+1) ≤ pR)`: `av(Moving.change z i) + leading·Moving.dev z j (path x w) ∈ Icc (−E − Moving.budget z j i) E`.
  −E − B₀ ≤ E[Z] + M·δ_j ≤ E.
- **drift** has the restore hypotheses, plus `(hd : |dev z j (path x w)| ≤ D)`: `|Re run x (mask x (k+n) (change z i)) (n+1) k w| ≤ E + budget + leading·D`.
- **uniform_drift** has the hypotheses of drift: `|Re run x (mask x (k+n) (change z i)) (n+1) k w| ≤ rateK n·(D + 1/p)/(pR)`.
  |E[J·Z]| ≤ C_n(D + 1/p)/b.

**Other public declarations (one line each):**
- **TupleMean.lean:** `av` (definition); `expand`, `mono`, `add`, `sub`, `scale`, `sum_av`, `const_av` (av is a positive linear functional with av(c) = c).
- **TupleEvents.lean:** `allDigits`, `touched` (definitions); `live_iff`, `size_all`, `size_live`, `earlier`, `fresh_live`, `frozen`, `survives`, `one_letter`, `bounds`.
- **TupleOverlap.lean:** `two`, `overlap`, `meets` (definitions); `slot_eq`, `pair_pos`, `caught`, `once` (firstLoss ≤ two ≤ firstLoss + overlap).
- **TupleHits.lean:** `singleErr`, `pairErr` (definitions); `positive`, `pair_nonneg`, `slot_hit`, `double_hit`.
- **TupleLoss.lean:** `tol_pos`, `living`, `atom`.
- **TupleDrift.lean:** `active_eq`, `linear_eq`.
- **TupleRate.lean:** `coefficient`, `rate_bound`.

**Against the notes (`tuple-loss/NOTES.md`):**
- Lines 12–63 match: the hypotheses are those of 246's `estimate_five` (Balanced at 2j with budget T, WordTests, Windows), plus arity ≤ n and `distinct`. E is as displayed.
- Lines 65–98 match: `aligned` is required for both centres in Lean, but it is vacuous for a weighted centre. u = λ_j, 2(i+1) ≤ b, |δ_j| ≤ D, and the mask is at k+n. C_n = `rateK`.
- None of the notes' hypotheses is missing in Lean, and Lean adds none.

## Pull request 252 (namespace `Lumen.Every`; every requested name exists there)

**Axioms:** 6 theorems use [propext, Classical.choice, Quot.sound]; `representative` uses [propext, Quot.sound].

The ordinary-mathematics reading of each item follows its statement.

- **lowerOK** `p Q s δ h₀ e A := ∀ i < s − 3δ, Niceness.dig (pQ) (Deep.W p Q s δ e h₀) i ∈ A`.
  The lowest m digits of W(e, h₀) are in A.
- **works** `p Q s δ y r L h₀ e u A := u < pQ − 1 ∧ ∀ h < p^(2s)·Q^(2δ), h ≡ h₀ [MOD p^(s+m)] → Deep.passes p Q s δ y r h (e + p^(3s−3δ)·u) L A`.
  One correction u passes for every compatible public h.
- **choices** `p Q s δ h₀ a A := {e ∈ range (p^(3s−3δ)) | e ≡ a [MOD p^(2s)] ∧ lowerOK … e A}`.
- **per_value** `(hp : 0 < p) (hq : 0 < Q) (co : p.Coprime Q) (h3 : p.Coprime 3) (hs : 0 < s) (hb : pQ = 10s) (hd : 3δ ≤ s) (hfit : pQ·p^(2s) ≤ Q^δ p^(3δ)) (hy : p.Coprime y) (ha : a ≡ Q^δ y [MOD p^s]) (bins : Deep.Bins p Q L A) (r) (hlt : e < p^(3s−3δ)) (he : e ≡ a [MOD p^(2s)]) (hl : lowerOK … e A) : ∃! u, works … e u A`.
  There is no a < p^(2s) hypothesis.
- **unique** `(hp hq) (hb : 1 < pQ) (hu : works … u) (hv : works … v) : u = v`.
- **necessary** `(hp hq co) (hb : pQ = 10s) (hd : 3δ ≤ s) (hL : 0 < L) (hw : works … e u A) : lowerOK … e A`.
- **count** `(hp hq co h3 hs hd) (ha : p.Coprime a) (hlt : a < p^(2s)) (bins) (h₀) : L^(s−3δ) ≤ #choices`.
- **exact_choices** has the per_value hypotheses up to bins, plus `(hL : 0 < L) (r)`: `e ∈ choices ↔ e < p^(3s−3δ) ∧ e ≡ a [MOD p^(2s)] ∧ ∃! u, works … e u A`.

**Other public declarations:** `representative` (some h < M is ≡ h₀ mod p^(s+m)); `mem_choices`.

**Against the notes (`every-suffix/NOTES.md`):** lines 15–57 match, including that `per_value` has no size condition on a, while `count` needs gcd(p,a) = 1 and a < P, and `necessary`/`exact_choices` need L > 0.

## Pull request 254 (namespace `Lumen.Matched`; every requested name exists there)

**Axioms:** 13 theorems use [propext, Classical.choice, Quot.sound]; `card_product_sum`, `saving` and `denominator` use [propext, Quot.sound].

The ordinary-mathematics reading of each item follows its statement.

**Structures and definitions:**
- **structure Sample (Ω : Finset α) (W : α → Finset ℕ) (C : Finset ℕ) (k : ℕ)** has three fields:
  - `size`: k ≤ #C;
  - `fixed`: ∀ w ∈ Ω, W w ⊆ C ∧ #(W w) = k;
  - `exchange`: ∀ D ⊆ C, ∀ x ∈ C∖D, ∀ y ∈ C∖D, #containing Ω W (insert x D) = #containing Ω W (insert y D).

  Here `containing Ω W D = {w ∈ Ω | D ⊆ W w}`. So every outcome is a k-subset of C, and adjoining any unused letter has the same count.
- **structure MatchedLaw Ω W C k** has four fields:
  - `sel`: Sample Ω W C k;
  - `rest`: Sample Ω (fun w => C ∖ W w) C (#C − k);
  - `low`: 50·#C ≤ 1000k;
  - `high`: 1000k ≤ 64·#C.

  So the sample and its complement are both exchangeable, with 0.05 ≤ k/|C| ≤ 0.064.
- **Typical** `C B p := B ⊆ C ∧ 798p ≤ 1000·#B ∧ 1000·#B ≤ 802p`.
- **bad** `Ω W B p := {w ∈ Ω | 1000·#(B ∩ W w) < 30p ∨ 56p < 1000·#(B ∩ W w)}`.
  The outcomes whose hit count in B lies outside [.03p, .056p].

**Theorems:**
- **tail** `(law : Sample Ω W C k) (density : 1000k ≤ r·#C) (hr : r ≤ 1000) (hB : B ⊆ C) (hd : 0 < d) (gap : 200(r·#B) ≤ 199d) (hF : F ⊆ Ω) (hits : ∀ w ∈ F, d + 1000t ≤ 1000·#(B ∩ W w)) : #F·200^t ≤ #Ω·199^t`.
- **one_bin** `[DecidableEq α] (law : MatchedLaw Ω W C k) (hp : 0 < p) (hb : Typical C B p) : #bad·200^(p/1000) ≤ 2·#Ω·199^(p/1000)`.
- **all_bins** has the one_bin assumptions and `(Q) (bins : ℕ → Finset ℕ) (hb : ∀ i < Q, Typical C (bins i) p)`: `#(⋃_(i<Q) bad (bins i))·200^(p/1000) ≤ Q·(2·#Ω·199^(p/1000))`.
- **margins** `{J T w} (hw : w ∈ Ω) (hj : #J = p) (hb : Typical C (J ∩ C) p) (ht : C ∩ T = W w) (ok : w ∉ bad Ω W (J ∩ C) p) : 3p ≤ 100·#(J ∩ W w) ∧ 100·#(J ∩ T) ≤ 26p`.
- **density_bounds** `{a b d k l m z} (hb : 1000 ≤ b) (hz : z = 3b/4) (hm : 5m = b) (hd : 100d ≤ b) (ha : a ≤ d) (hl : l+z+d = b) (hk : k+m = l+a) : 50(b−m) ≤ 1000k ∧ 1000k ≤ 64(b−m)`.
  The notes' |C| is b − m.
- **typical_of_test** `{C J S p} (hs : C = insert 0 S) (hp : 1000 ≤ p) (hl : 799p ≤ 1000·#(J∩S)) (hu : 1000·#(J∩S) ≤ 801p) : Typical C (J ∩ C) p`.
- **grid** `(hb : b = pQ) (hQ : p^23 ≤ Q) (hp : 0 < p) (hq : 0 < Q) (hs : 700 ≤ s) (hd : 3δ ≤ s) (hd' : 0 < δ) (hfit : b·p^(2s) ≤ Q^δ p^(3δ)) (hprev : Q^(δ−1) p^(3(δ−1)) < b·p^(2s)) : ((b−1)(p^(2s)Q^(2δ)))^5000·b^(3803s) ≤ (b^s)^5000`.
  That is, N = B/((b−1)M) ≥ b^(0.7606s).
- **joint** `(rows) (weight) (good : α → Finset ℕ) (pre) (L p d) (a : ℝ) (hp : 0 < p) (ha : 0 ≤ a) (hw : weight ≥ 0) (hc : ∀ i ∈ rows, L^d ≤ #good i) (hb : ∀ i H, H ∈ good i → a ≤ pre i H) : (Σ weight)·(L/p)^d·a ≤ Σ_i weight i·((Σ_(H ∈ good i) pre i H)/p^d)`.
- **full_pair** `{b s x y} {Z T M U V} (h10 : b = 10s) (hs : 0 < s) (hx1 : b^s ≤ 2x) (hx2 : x < b^s) (hy : y < b^s) (hr : x+y ≡ 0 [MOD b−1]) (Z, T, M pairwise disjoint) (hn : (Selected.common b x s).Nodup) (hl : (Full.low b y s).Nodup) (hu : U ⊆ M) (hv : V ⊆ M) (hd : Selected.key b s x ⊆ Z ∪ U) (hu' : U ⊆ key) (he : (low b y s).toFinset ⊆ T ∪ V) (hv' : V ⊆ low) (hw : ∀ w ∈ joinWindow b x y, w ∈ T ∖ low) : Niceness.JoinPasses b x y ↔ Disjoint U V`.
  `JoinPasses` and `joinWindow` are those of the 81-line `Pinned`.

**Other public declarations (one line each):** `containing` (definition); `incidences`; `card_product_sum`; `next_letter`; `extension`; `expose`; `saving`; `denominator`.

**Against the notes (`matched-bins/NOTES.md`):**
- Lines 84–143 match: `density_bounds` is written with |C| = b − m. `typical_of_test` takes the observed fraction .8 ± .001 as hypotheses, as the notes say. The j = ⌊p/1000⌋ steps, the factor 2Q and the margins .03p and .26p match.
- Lines 182–200: `grid` matches (s ≥ 700, Q ≥ p^23, 0 < δ, the least split by `hfit` and `hprev`).
- Lines 58–89: `joint` and `full_pair` match. `full_pair` reads `common`, `key` and `low` from `Selected`/`Join`.
- The notes do not mention the `[DecidableEq α]` instance of `one_bin`/`all_bins`, nor the `set_option` in `Grid.lean`.
- The probability statements of §1 and §3–5 are written; the notes label them so.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29h/logs/` holds 22 logs (15 modules, Pinned, Join, Mass, Selected, and the three check files), each ending with its `rc` line. The `Pinned` log holds the file's hash, not its text.
- **Our files:** `eventeo/` holds `Check250.lean`, `Check252.lean`, `Check254.lean`, `local-sha.txt` and `remote-sha.txt`. There is no `Pinned.lean` here.
- **REPORT.md:** this file (see the note at its top).
- **On eventeo** I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`, the new `sep254/` and `onew254.sh`) and my hold file.
- Nothing of mine is left running on either machine.
- One action was declined: the single attempted write of `REPORT.md`. This text is the report instead.

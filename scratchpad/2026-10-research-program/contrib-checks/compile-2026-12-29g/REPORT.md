# Lean compile of pull requests 246 (`avoidance-law`) and 248 (`deep-window`), 2026-12-29

Recorded by the research coordinator at 12:02 UTC on 2026-12-29 from the text the compile agent returned: the harness declined the agent's own write of this file. Before recording, the coordinator checked the sixteen logs (each ends `rc 0`; no `warning:` or `error:` line; no `sorry`), the two axiom lists (31 and 31 reports, the exceptions as named below), the two hash lists (identical, 13 lines, equal to the working copy's files) and that no copy of `Pinned` is in this folder.

**Result.** All 13 modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 85 contributed modules built there. The hand-made `Pinned` and our `Check246.lean` and `Check248.lean` compile too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only `warning|error|sorry` matches are the header word "warningAsError" and, in `Check246.log`, identifiers (`densityError`, `refError`, `prod_error`, `Balanced.error`).
- This report judges no mathematics.

| file | PR | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|---|
| PathEvent | 246 | 11:57:45 | 13.2 s | 2.34 | 0 | 0 |
| EventLaw | 246 | 11:57:59 | 3.7 s | 2.37 | 0 | 0 |
| ScaleCount | 246 | 11:58:04 | 2.2 s | 2.37 | 0 | 0 |
| CountLaw | 246 | 11:58:08 | 3.8 s | 2.39 | 0 | 0 |
| RelativeHit | 246 | 11:58:13 | 2.9 s | 2.38 | 0 | 0 |
| Avoidance | 246 | 11:58:17 | 2.6 s | 2.38 | 0 | 0 |
| Check246 (ours) | — | 11:58:28 | 2.0 s | 2.34 | 0 | 0 |
| Pinned (made by hand) | — | 11:59:01 | 1.5 s | 1.68 | 0 | 0 |
| DeepReadout | 248 | 11:59:04 | 1.8 s | 1.72 | 0 | 0 |
| DeepSweep | 248 | 11:59:07 | 1.7 s | 1.76 | 0 | 0 |
| DeepZones | 248 | 11:59:10 | 1.8 s | 1.76 | 0 | 0 |
| DeepFit | 248 | 11:59:13 | 2.9 s | 1.78 | 0 | 0 |
| DeepCount | 248 | 11:59:17 | 1.7 s | 1.76 | 0 | 0 |
| DeepStages | 248 | 11:59:20 | 1.7 s | 1.77 | 0 | 0 |
| DeepTrial | 248 | 11:59:23 | 2.0 s | 1.77 | 0 | 0 |
| Check248 (ours) | — | 11:59:34 | 1.6 s | 1.75 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own under flock on `~/research/pr-lean.lock`, inside `timeout 590` (the script runs `nice -n 10` and `timeout 540`). There was no wait for the lock.
- **Wake:** eventeo did not answer at 11:56:17. `wake-eventeo` ran once, from 11:56:25 to 11:57:22 ("up after 50 s").
- **Hold file:** `keep-up.compile1229g` existed from 11:57:29 to 11:59:48.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T11:59:48" and exited 0.
- **Load:** ivory's load1 was 1.29 at the start, below 2.5. Nothing was computed on ivory.

## Sources, versions, set-up, scan

- **Working copy:** at `14d7c9b2`, and `git status` is clean. `git diff 9f2f0633 HEAD -- contrib/lumen/` is empty. `git diff e11ac531 HEAD` over all earlier contributions is also empty.
- **Module count:** 85 contributed-module `.olean` files in `build/` (94 with our check files Check228 to Check244).
- **Name check:** none of the 13 names, `Pinned`, Check246 or Check248 existed in `src/`, `build/` or `mine/`.
- **Earlier hashes:** the 85 sources in `src/` hash exactly as the union of the local-sha lists of 28d and 29a to 29f. `FinalHits`, `FineLaw`, `PairBounds` and their imports were not recompiled.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` (13 lines each) are identical.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check files:**
  - `eventeo/Check246.lean` (aa1bbde1…ca60): `#print` of 12 definitions and `Lumen.Fine.Balanced`, and `#check` plus `#print axioms` of all 31 theorems.
  - `eventeo/Check248.lean` (48e8f4e1…24e9): `#print` of 4 cited Niceness definitions, 6 definitions and `Sweep`, and `#check` plus `#print axioms` of all 31 theorems.

| 246 file | lines | sha256 |
|---|---|---|
| PathEvent | 98 | f5a7efd0d1f9fc0151f12c6406b157c8ee707b11909f5ddf9a83d202290c21b5 |
| EventLaw | 96 | d80b32d291af98dd9703a20e713f114ae861fc2f585d6ed2e20c99de6a6e5e9a |
| ScaleCount | 86 | 159c2eb127b947649868018bd77b0ae08479320b471f2adef37c34576b6aa721 |
| CountLaw | 121 | e9199eb3d61b6397cf1adf070ff654410ed83a439d3ac940791df4d9f34e1c58 |
| RelativeHit | 92 | 1b780ab75d571eafca58ba43cb617f1aa359b9d5c19310392865b42204a8cf60 |
| Avoidance | 102 | aac301fc9184d467ae56d5b5ffe654516217c3a28f48bac0f302edb849b5623a |
| NOTES.md / check.py / reproduce.sh | 212 / 182 / 62 | 28df7465…0d28 / f1d6f5af…3e92 / c049e0e6…7ae0 |

| 248 file | lines | sha256 |
|---|---|---|
| DeepReadout | 112 | 23ee1293cc136aea8e2e35cc0df796b92b8abe6cb347733014e6688596e6bce0 |
| DeepSweep | 104 | 7d1e87e05b148f805febacdecfb4378ebca4eade3103b1d68c885c3d2aa30154 |
| DeepZones | 95 | 7ca9ab93baddccaf2aa8fda6dd1873cbae0111a2b83808e5faceaf56a35c329a |
| DeepFit | 97 | 0703f6060fc166444f12135c6261d06ed8c7c8e9880d59693c30d6e7a6a6f601 |
| DeepCount | 75 | 8777a968f560b93d1f2d744c9bbf9e17383bfca5ab471558ad64850960d177b5 |
| DeepStages | 102 | 26dbbd38748ebf16b17a00acf4c9d8189d10a4895c7105c22b5dad0f1f294f37 |
| DeepTrial | 75 | aa1d28864d67bcd7c7df569250a02a19dbdf723c46dc36e602888c1962c42f07 |
| NOTES.md / check.py / reproduce.sh | 191 / 158 / 46 | b9c308bd…3bea / 29180f02…1d47 / 250b8ebf…c14c |

**`reproduce.sh`** (both read, not run; no `check.py` was run). Both differ from our set-up as follows.
- **Location and path:** each `cd`s into a Mathlib checkout and checks its revision and the Lean version. Each takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Cache:** each has a `GET_CACHE=1` branch that runs `lake exe cache get`. The notes' commands do not set it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **246:**
  - It recompiles 79 dependencies (all eleven earlier folders except signed-sums and moving-centres), then the six in our order.
  - Its `Audit.lean` has 3 `#print`, 5 `#check` and axiom reports for all 31 theorems.
- **248:**
  - It runs `bash ../full-heads/extract.sh > $out/Pinned.lean`, the 74-line text, and compiles it in the same temporary folder as the seven.
  - Its `Audit.lean` has 8 `#print`, 7 `#check` and axiom reports for all 31 theorems.
- **Both** then run `python3 -B check.py`.

**Scan (rule 5).** All 13 files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`, and kernel `decide`.
- **Hits outside the list:**
  - The tactic `grind` (PathEvent 76 and 95) and `push Not` (EventLaw 27).
  - `noncomputable section` in all six of 246 and none of 248.
  - `open scoped BigOperators Classical` in 246; `Classical.choose` in DeepCount (`grow`).
- **Imports:** only built modules, `Pinned`, and Mathlib modules (`Fintype.Card`, `Tactic.Ring`, `Fintype.Fin`, `Tactic.Linarith`, `Finset.Union`, `Order.BigOperators.Group.Finset`).

## The module `Pinned` (248)

- **How it was made:** by hand, from our read-only `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Basic.lean` (7070df0c…f513a) and `Statements.lean` (4cea6a1a…b08646). These are byte-identical to the vendored copies that `full-heads/extract.sh` reads; I read that script and did not run it.
- **What went in:** four import lines (`Nat.Digits.Defs`, `Nat.ModEq`, `Finset.Range`, `Finset.Filter`), `Basic.lean` 15–26 and 58–85, `Statements.lean` 67–95, then `end Niceness`.
- **Where it went:** streamed over ssh straight into `~/research/compile1228d/pinned248/Pinned.lean`. There is no copy on ivory or in this folder. The `Pinned` log holds the file's hash, not its text.
- **Size and hash:** 74 lines, sha256 `fde975f2b84a3866b74faba8b02442e91f0394c5e54c92f7d868f0ae191eb436`, the same on both ends. It does not contain `JoinInput`.
- **Comparison with earlier files:**
  - The `compile1228` folder (where pull request 212 was compiled) holds the 81-line variant (3a2f3fc8…c8f8); our file equals its first 73 lines.
  - Our file is byte-identical (`cmp`) to the 74-line `Pinned` of `compile1227g`.
- **Which variant is needed:** the seven modules use only `Niceness.dig`, `lowDigits`, `rootLen` and `joinWindow`. The 74-line variant suffices.
- **Search path:**
  - `Pinned.olean` is in `pinned248/`, not in `build/`.
  - `pinned248/` is on `LEAN_PATH` only for `Pinned`, the seven modules and Check248. That was done through `onew248.sh` (sha256 22fa6143…be0e), a copy of `onew.sh` with `pinned248/` added after `build/` and an output-folder argument.
  - The seven `.olean` files are in `build/`.

## Pull request 246 (namespace `Lumen.Avoid`; every requested name exists there)

**Axioms:** 27 theorems use [propext, Classical.choice, Quot.sound]; `fresh_pair`, `width` and `extra_width` use [propext, Quot.sound]; `reverse_meets` uses [propext].

Below, b = pR and j₀ = 2r+2k; prefixes `Lumen.` are dropped. The ordinary-mathematics reading of each item follows its statement.

**Definitions:**
- **alphabet** `d j := image Fin.val (filter (Law.fresh d j) univ)`.
  S: the unused nonzero letters after j letters, as naturals.
- **pick** `second k n z F v := Law.digit (if second then v.2 else v.1) (k+n) = z ∧ ∀ i < n, ↑(digit v.1 (k+i)) ∉ F ∧ ↑(digit v.2 (k+i)) ∉ F`.
  The selected word's digit k+n is z (cube if `second`), and the n earlier pairs avoid F.
- **payoff** `:= if pick … then 1 else 0`.
  The indicator of pick.
- **orient** `second a b := if second then (b,a) else (a,b)`.
  Puts the selected word first.
- **refMass** `p R n z S F ab := ↑#(Completions.pairs p R n ab.1 ab.2 z S F) / (↑p^(n+1) * ↑p^(n+1))`.
  M = H/p^(2(n+1)).
- **cost** `n f := n*n + 5*n*f + (2*n+1)`.
  c = n² + 5nf + 2n + 1.
- **WordTests** `p R n S u D := ∀ E, E = 1 ∨ E = R → ∀ C, |↑#(filter (good (p*R) n S) W) / ↑#W − u^n| ≤ D`, with W = `Narrow.words p R n E C`.
  For every ordinary (E = 1) and narrow (E = R) class of length n, the fraction of good words is within D of u^n. The division is in ℝ, so an empty W counts as 0.
- **scaled** `p X Y H := ↑H / (↑X * ↑Y * ↑p)`.
  q = H/(XYp).
- **probability** `x w k n second z F := (Continue.run x (fun v => ↑(payoff second k n z F v)) (n+1) k w).re`.
  P: the real part of the continued draw of n+1 pairs.
- **densityError** `n p D := Fine.err (2(n+1)) (D + ↑(2(n+1))/↑p)`.
  E = 4((3/2)^T − 1)(D + T/p), with T = 2(n+1).
- **refError** `p R n f D := ↑R/↑p^n + (3D + ↑(cost n f)/↑p)`.
  δ = R/pⁿ + 3D + c/p.
- **constant** `n := (8((3/2)^(2(n+1)) − 1)·↑(2(n+1)) + (4 + ↑(cost n n))) · (4/3)^(2n+1)`.
  K_n = [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^N, with N = 2n+1.
- **Fine.Balanced d j t u D** has the fields `start` (legal d j), `lo` (3/4 ≤ u), `hi` (u ≤ 1), `error` (D ≤ 1/10), `budget` (20t ≤ 3p), and `bins` (∀ c : Fin R, |#spare(d,j,c)/p − u| ≤ D).

**Theorems:**
- **legal_block** `(x w k) (hd : legal (path x w) j₀) (hi : i ≤ l) : legal (path x w) (j₀+2i) ↔ good (pR) i S a ∧ good (pR) i S b ∧ ¬meets (pR) i a b`, with a, b = `Hits.block w.1/w.2 k l`.
  The extension by i pairs is legal exactly when both new prefixes are internally distinct in S and disjoint.
- **identify** `(x v) (hd : legal (path x v) j₀) (second n z F) : legal (path x v) (j₀+2(n+1)) ∧ pick … v ↔ Completions.event (pR) n ↑z (alphabet (path x v) j₀) F (orient second (block v.1 k (n+1)) (block v.2 k (n+1)))`.
  Legal endpoint and pick is exactly 244's event, with the selected word first.
- **proposal** `(hc : p.Coprime R) (x w) (hk : k+(n+1) ≤ m) (hd : legal (path x w) j₀) (second z F) : roll (Fine.restrict x (j₀+2(n+1)) (payoff …)) (n+1) k w = refMass p R n ↑z (alphabet (path x w) j₀) F (orient second (Hits.start w.1 k) (Hits.start w.2 k))`.
  The restricted proposal mass is exactly H/p^(2(n+1)).
- **prefix_bound** `(hc) (A B) (hw : Narrow.Windows p R n l k) (h : Fine.Balanced d j t u D) (ht : WordTests p R n (alphabet d j) u D) (z) (hz : fresh d j z) (hf : ↑z ∈ F) : 0 ≤ q ∧ q ≤ 1 ∧ |q − u^(2n+1)| ≤ 3D + ↑(cost n #F)/↑p`, with q = scaled p #X #Y #(pairs …), X = W_n^R(residue A z) and Y = W_n(B).
  |q − u^N| ≤ 3D + c/p.
- **scale_identity** `(A B z n S F) (hw : Windows …) : ↑p·↑R·refMass … (A,B) = (↑R·#X/↑p^n)·scaled p #X #Y #(pairs …)`.
  bM = V·q, with V = R|X|/pⁿ.
- **reference** has the hypotheses of prefix_bound, with any ab: `p·R·M ≤ 2 ∧ |p·R·M − u^(2n+1)| ≤ R/p^n + (3D + cost/p)`.
  bM ≤ 2 and |bM − u^N| ≤ δ.
- **combine** `{n} {u b M P E δ K : ℝ} (hb : 0 ≤ b) (hu : 0 < u) (hE : 0 ≤ E) (h₁ : |u^(2(n+1))·P − M| ≤ E·M) (h₂ : b·M ≤ K) (h₃ : |b·M − u^(2n+1)| ≤ δ) : |b·u·P − 1| ≤ (K·E + δ)/u^(2n+1)`.
  Real arithmetic.
- **with_rounding** `(hc) (x w) (hk : k+(n+1) ≤ m) (hw : Windows p R n l t) (h : Fine.Balanced (path x w) j₀ (2(n+1)) u D) (ht : WordTests p R n (alphabet (path x w) j₀) u D) (second z) (hz : fresh (path x w) j₀ z) (hf : ↑z ∈ F) : |p·R·u·probability − 1| ≤ (2·densityError n p D + refError p R n #F D)/u^(2n+1)`.
  |buP − 1| ≤ (2E + δ)/u^N, for any finite F containing z.
- **precise** has the hypotheses of with_rounding: `|p·R·u·probability − 1| ≤ densityError + (1 + densityError)·refError/u^(2n+1)`.
  |buP − 1| ≤ E + (1 + E)δ/u^N.
- **extra_width** `(hw : Windows p R n l t) (hn : 1 ≤ n) : R·p ≤ p^n`.
  Rp ≤ pⁿ.
- **estimate_five** has the hypotheses of with_rounding, plus `(hsize : #F ≤ n)`: `|p·R·u·probability x w k n second z F − 1| ≤ constant n·(D + 1/p)`.
  |buP − 1| ≤ K_n(D + 1/p), for z ∈ S ∩ F and |F| ≤ n (which forces n ≥ 1).

**Other public declarations (one line each):**
- **PathEvent.lean:** `mem_alphabet`; `same_alphabet`; `read_digit`; `fresh_pair`; `read_pair`; `fresh_block`.
- **EventLaw.lean:** `miss`; `reverse_meets`; `restricted`; `average_count`.
- **ScaleCount.lean:** `bin_card`; `bin_limits` (L, U from the spare counts, U ≤ p, both within D of u); `prod_error`; `interval`; `divided`.
- **CountLaw.lean:** `width` (R ≤ pⁿ from Windows); `rounded` (|V − 1| ≤ R/pⁿ, V ≤ 2).
- **RelativeHit.lean:** `density_nonnegative`.
- **Avoidance.lean:** `density_le`; `ref_le`.

**Against the notes (`avoidance-law/NOTES.md`):**
- **Lines 15–52:** the hypotheses of `estimate_five` match.
  - Coprime p, R; Balanced at 2r+2k with budget T; WordTests; Windows p R n l t; z ∈ S ∩ F; |F| ≤ n; k+n+1 ≤ m.
  - K_n matches `constant` (cost n n = 6n² + 2n + 1).
  - `second` selects the slot, and the draw is square first.
- **Lines 54–71:** `with_rounding` and `precise` match. f ≤ n is not needed there.
- **WordTests:** it quantifies over every residue C, for E = 1 or E = R. The notes do not say that a class with #W = 0 counts as fraction 0 (real division); Windows makes the narrow classes nonempty.
- **P:** in Lean it is the real part of `run` of the pick indicator, as the notes say ("continued law").
- **Lines 91–147:** these match.
  - `proposal` is exactly M = H/p^(2(n+1)).
  - `prefix_bound` and `reference` use Windows named `(n l k)`, the same predicate.
- **Hypotheses the notes omit:** none that restricts a range.
- **Quantifier order:** second, z and F come after x, w and the hypotheses on the start.

## Pull request 248 (namespace `Lumen.Deep`; cited names in `Niceness`, from `Pinned`)

**Axioms:** 28 theorems use [propext, Classical.choice, Quot.sound]; `factor`, `quotient` and `fit` use [propext, Quot.sound].

Below, b = pQ, M = p^(2s)·Q^(2δ) and m = s − 3δ. The ordinary-mathematics reading of each item follows its statement.

**Definitions:**
- **Niceness.joinWindow** `b x y := have s := rootLen b / 2; have n := x·b^s + y; map (fun i => dig b (n^3) (rootLen b + i)) (range s)`.
  The s digits of (x·b^s + y)³ from position rootLen(b).
- **Niceness.lowDigits** `b x k := map (dig b x) (range k)`.
  The k lowest digits of x.
- **Niceness.dig** `b x i := x / b^i % b`.
  Digit i of x.
- **Niceness.rootLen** `b := (b + 3)/5`.
  ⌊(b+3)/5⌋; it is 2s when b = 10s.
- **zeta** `p Q s δ η x := η + p^s·Q^δ·x`.
  ζ.
- **readout** `p Q s δ z := Q^(s−3δ)·z^3 / p^(2s)`.
  ⌊Q^m·z³/p^(2s)⌋.
- **W** `p Q s δ η h := readout p Q s δ (zeta p Q s δ η h)`.
  The readout of ζ(η, h).
- **Bins** `p Q L A := ∀ r < Q, L ≤ #{d ∈ A | d < pQ ∧ d % Q = r}`.
  Every residue mod Q has at least L members of A below b.
- **fiber** `p Q s δ h x := x < M ∧ x ≡ h [MOD p^(s+m)] ∧ x ≡ h [MOD Q^(2δ)]`.
  The fibre below M.
- **passes** `p Q s δ y r h η L A`, with Y := Q^(s−δ)·η: `Y < (pQ)^s ∧ Y ≡ r [MOD pQ−1] ∧ p.Coprime η ∧ ∃ S, L^(3δ) ≤ #S ∧ ∀ H ∈ S, fiber … h H ∧ ∀ x, x ≡ H [MOD M] → (∀ d ≥ 2, lowDigits (pQ) ((x(pQ)^s + Y)^d) s = lowDigits (pQ) ((Q^s y)^d) s) ∧ ∀ w ∈ joinWindow (pQ) x Y, w ∈ A`.
  As stated, for at least L^(3δ) fibre shifts H.
- **structure Sweep (p Q i v : ℕ) (W : Fin p → ℕ)** has three fields:
  - `lower`: ∀ c, W c ≡ v [MOD (pQ)^i];
  - `bin`: ∀ c, dig (pQ) (W c) i ≡ dig (pQ) v i [MOD Q];
  - `full`: ∀ d < pQ, d ≡ dig (pQ) v i [MOD Q] → ∃! c, dig (pQ) (W c) i = d.

  So all children agree below i, digit i stays in one bin mod Q, and each digit of that bin occurs for exactly one child.

**Theorems:**
- **window** `(co : p.Coprime Q) (hq : 0 < Q) (hd : 3δ ≤ s) (hs : rootLen (pQ) = 2s) (hx : x ≡ h [MOD M]) (η) : joinWindow (pQ) x (Q^(s−δ)·η) = lowDigits (pQ) (readout p Q s δ (zeta … η h) % (pQ)^s) s`.
  The join window is the low s digits of W(η, h), for every x ≡ h mod M.
- **locality** `(co) (δ s m) (hp : x ≡ y [MOD p^(2s+m)]) (hq : x ≡ y [MOD Q^(m−(s−3δ))]) : readout x ≡ readout y [MOD (pQ)^m]`.
  Low m digits of the readout depend only on these two classes.
- **low_power** `(co) (hd : 3δ ≤ s) (he : η ≡ Q^δ·y [MOD p^s]) (x d) (ht : 2 ≤ d) : lowDigits (pQ) ((x(pQ)^s + Q^(s−δ)η)^d) s = lowDigits (pQ) ((Q^s y)^d) s`.
- **sweep** `(hp hq co) (h3 : p.Coprime 3) (hv : p.Coprime v) (hu : p.Coprime C) (ht : 0 < 2s+i) {z} (step : ∀ c, z c ≡ v + p^(2s+i)·(C·c) [MOD p^(2s+i+1)]) (keep : ∀ c, z c ≡ v [MOD Q^(i+1−m)]) : Sweep p Q i (readout v) (readout ∘ z)`.
- **suffix_sweep** `(hp hq co h3) (he : p.Coprime η) (hi : i < m) {e H} (ha : ∀ c, e c ≡ η + p^(2s+i)·c [MOD p^(2s+i+1)]) (hh : ∀ c, H c ≡ h [MOD p^(s+i+1)]) : Sweep p Q i (W η h) (fun c => W (e c) (H c))`.
  D3.
- **shift_sweep** `(hp hq co h3 he) (hi : i < s) {H} (hh : ∀ c, H c ≡ h + p^(s+i)·c [MOD p^(s+i+1)]) (hk : ∀ c, H c ≡ h [MOD Q^(2δ)]) : Sweep p Q i (W η h) (fun c => W η (H c))`.
  D4.
- **shifts** `(hp hq co) (hi : i < s) (δ h) (tail) : ∃ H, (∀ c, H c < M) ∧ (∀ c, H c ≡ h + p^(s+i)c + p^(s+i+1)·tail c [MOD p^(2s)]) ∧ (∀ c, H c ≡ h + p^(s+i)c [MOD p^(s+i+1)]) ∧ ∀ c, H c ≡ h [MOD Q^(2δ)]`.
  The CRT representatives.
- **parameters** `(hp : 0 < p) (hQ : p^L ≤ Q) (hL : 6 ≤ L) (hs : 16 ≤ s) : ∃ d, pQ·p^(2s) ≤ Q^d p^(3d) ∧ (∀ j, … → d ≤ j) ∧ d ≤ (2s+2L+3)/(L+3) ∧ 3d < s ∧ s ≤ 2(s−d)`.
  The least split exists, with the bound and 3δ < s ≤ 2k.
- **fit** `(hp hq) (hd : 3δ ≤ s) (hb : pQ·p^(2s) ≤ Q^δ p^(3δ)) (he : e < p^(3s−3δ)) (hu : u < pQ−1) : e + p^(3s−3δ)u < p^s Q^δ ∧ Q^(s−δ)(e + p^(3s−3δ)u) < (pQ)^s`.
- **suffix_count** `(hp hq co h3) (hs : 0 < s) (ha : p.Coprime a) (ha' : a < p^(2s)) (hb : Bins p Q L A) (δ h) : ∃ E, L^(s−3δ) ≤ #E ∧ ∀ e ∈ E, e < p^(2s+m) ∧ e ≡ a [MOD p^(2s)] ∧ ∀ i < m, dig (pQ) (W e h) i ∈ A`.
- **shift_count** `(hp hq co h3 he) (hd : 3δ ≤ s) (hh : h < M) (hb : Bins …) : ∃ S, L^(3δ) ≤ #S ∧ ∀ H ∈ S, fiber h H ∧ W η H ≡ W η h [MOD (pQ)^m] ∧ ∀ i, m ≤ i → i < s → dig (pQ) (W η H) i ∈ A`.
- **fiber_size** `(hp hq co) (hd : 3δ ≤ s) (h) : ∃ S, #S = p^(3δ) ∧ ∀ H, H ∈ S ↔ fiber p Q s δ h H`.
  Exactly p^(3δ) elements.
- **initial** `(hp : 0 < p) (Q δ y) (ha : a < p^s) : Q^δ y % p^s + p^s a < p^(2s) ∧ … ≡ Q^δ y [MOD p^s]`.
- **deep_trial** `(hp hq co h3) (hs : 0 < s) (hb : pQ = 10s) (hd : 3δ ≤ s) (hfit : pQ·p^(2s) ≤ Q^δ p^(3δ)) (hy : p.Coprime y) (ha : a < p^(2s)) (ha' : a ≡ Q^δ y [MOD p^s]) (bins : Bins p Q L A) (r h₀) : ∃ E, L^(s−3δ) ≤ #E ∧ ∀ e ∈ E, e < p^(3s−3δ) ∧ e ≡ a [MOD p^(2s)] ∧ ∃ u < pQ−1, ∀ h < M, h ≡ h₀ [MOD p^(s+m)] → passes p Q s δ y r h (e + p^(3s−3δ)u) L A`.

**Other public declarations (one line each):**
- **DeepReadout.lean:** `splitMod`; `digit_eq`; `low_eq`; `factor`; `quotient`; `translated`.
- **DeepSweep.lean:** `whole`; `cube_cancel`; `lower_bin`; `recover`.
- **DeepZones.lean:** `zeta_unit`; `bottom`.
- **DeepFit.lean:** `affine`; `complete` (D5: u with Y ≡ r mod b−1).
- **DeepCount.lean:** `children`; `grow` (distinct terminal states, at least Lⁿ).
- **DeepStages.lean:** `unit_of_congr`.

**Against the notes (`deep-window/NOTES.md`):**
- **Lines 12–58:** the hypotheses of `deep_trial` match: b = pQ = 10s, s > 0, gcd(p, 3Q) = 1 (as `co` and `h3`), 3δ ≤ s, the fit inequality, y coprime to p, a < p^(2s) with a ≡ Q^δ y, Bins with L, any r and h₀.
  - The notes' "e < p^(2s+m)" appears in Lean as e < p^(3s−3δ), equal under 3δ ≤ s.
  - "Among the exactly p^(3δ) integers" is `fiber_size`, a separate theorem. `deep_trial` gives at least L^(3δ) members of the fibre.
  - The quantifier order is as the notes say: E, then for each e one u, then for every h ≡ h₀; the good shifts S depend on h.
- **Lines 70–143:** `window`, `low_power`, `sweep`, `suffix_sweep` (D3), `shift_sweep` (D4), `shifts`, `grow`, `suffix_count`, `shift_count`, `fiber_size`, `affine`, `fit` and `parameters` (the notes' D is Lean's L) match.
- **Lines 147–153:** the cited definitions are the 74-line `Pinned` text, as stated.
- **Hypotheses the notes omit:** none that restricts a range. L ≥ 1 is not required; with L = 0 the counts are trivial.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29g/logs/` holds 16 logs (13 modules, Pinned, Check246, Check248), each ending with its `rc` line. The Pinned log holds the file's sha256, not its text.
- **Our files:** `eventeo/` holds `Check246.lean`, `Check248.lean`, `local-sha.txt` and `remote-sha.txt`. `Pinned.lean` is not here.
- **REPORT.md:** this file (see the note at its top).
- **On eventeo** I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`, plus the new `pinned248/` and `onew248.sh`) and my hold file.
- **On ivory:** nothing was written under `/tmp`, and no copy of `Pinned` exists there.
- Nothing of mine is left running on either machine.
- One action was declined: the single attempted write of `REPORT.md` (see the note at the top).

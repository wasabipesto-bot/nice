# Lean compile of pull request 244 (`legal-completions`), 2026-12-29

Recorded by the research coordinator at 07:32 UTC on 2026-12-29 from the text the compile agent returned: the harness declined the
agent's own write of this file. The logs, the check file and the two hash lists in this folder were written by the
agent; the coordinator verified before recording that every log ends with exit code 0, that no log has a warning,
an error or a `sorry`, that the 19 axiom reports name only standard axioms, and that the two hash lists are
identical and equal to the hashes of the merged files.

**Result.** All three modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 82 contributed modules built there. Our `Check244.lean` compiles too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only match of `warning|error|sorry` in each log is the header word "warningAsError".
- This report judges no mathematics.

| file | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|
| LastLetter | 07:29:01 | 10.1 s | 1.80 | 0 | 0 |
| PackingPair | 07:29:12 | 1.9 s | 1.82 | 0 | 0 |
| PairBounds | 07:29:16 | 2.1 s | 1.83 | 0 | 0 |
| Check244 (ours) | 07:29:28 | 1.6 s | 1.80 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 07:27:42. `wake-eventeo` ran once, from 07:27:50 to 07:28:47 ("up after 51 s").
- **Hold file:** `keep-up.compile1229f` existed from 07:28:49 to 07:29:39.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T07:29:39" and exited 0.

## Sources, versions, set-up, scan

- **Working copy:** at `e11ac531`, and `git status` is clean. `git diff 0ea531ee HEAD -- contrib/lumen/` is empty. `git diff d0e90599 HEAD` over all earlier contributions is also empty.
- **Module count:** 82 contributed-module `.olean` files in `build/` (90 with our Check228 to Check242), as expected.
- **Name check:** none of LastLetter, PackingPair, PairBounds or Check244 existed in `src/`, `build/` or `mine/`.
- **Earlier hashes:** the 82 sources in `src/` hash exactly as the union of the local-sha lists of 28d, 29a, 29b, 29c, 29d and 29e. `Completion` and its imports were not recompiled.
- **Transfer:** one tar stream; `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Versions:** Lean `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`. Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; it is what `reproduce.sh` requires.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check file:** `eventeo/Check244.lean` (a5887896…8700); the copy on eventeo has the same hash. It runs:
  - `#print` on the structure and 12 definitions of 244, plus `Triple`, and on the 8 cited Narrow objects;
  - `#check` on the 3 cited Narrow theorems;
  - `#check` and `#print axioms` on all 19 theorems.

| file | lines | sha256 |
|---|---|---|
| LastLetter | 126 | 8dff07cb78ae8246b552406a34684b23e16808dc581d7f05fa925d02d8c42190 |
| PackingPair | 126 | fa39aec926741229424a3768edde3e200d38c6730cccbdd7cce4e9d1a11f6ebc |
| PairBounds | 112 | f55c5a9d16491bdedcf9d662c8fbe18d842d60cc09e2423041be9a60afa63395 |
| NOTES.md / check.py / reproduce.sh | 152 / 89 / 44 | db5ab9e1…3fbe / c96261f9…9fe5 / 3152c2fd…a6b8 |

**`reproduce.sh`** (read, not run; `check.py` was not run). It differs from our set-up as follows.
- **Location and path:** it `cd`s into a Mathlib checkout and checks its revision and the Lean version. It takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. The notes' command does not set it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **What it compiles:** `Lifts` and the six narrow-words modules inside the contributed folders, then the three in our order. We reused our builds of the same hashes.
- **Audit and controls:** its `Audit.lean` has 3 `#print`, 4 `#check`, and axiom reports for all 19 theorems. It then runs `python3 -B check.py`.

**Scan (rule 5).** All three files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`, and kernel `decide`.
- **Hits outside the list:** `noncomputable def` on `baseSet`, `extra` and `pairs`; `open scoped BigOperators Classical` in all three; an `abbrev Triple`.
- **Imports:** only `Completion` and each other.

**Axioms:** 18 theorems use [propext, Classical.choice, Quot.sound]; `thin` uses [propext, Quot.sound]. There is no other exception.

## The structure and the definitions

`Bins` and the 244 definitions are in `Lumen.Completions`; the cited objects are in `Lumen.Narrow` (234). Prefixes are dropped, b = pR, and "digit i" is Narrow.digit, ⌊x/b^i⌋ mod b on naturals.

**`structure Bins (p R : ℕ) (S : Finset ℕ) (L U : ℕ) : Prop`** has these fields:

| field | as Lean prints it | in ordinary mathematics |
|---|---|---|
| cap | `L ≤ p` | L ≤ p |
| sizes | `∀ s < R, L ≤ (binDigits p R S s).card ∧ (binDigits p R S s).card ≤ U` | every residue s < R has between L and U digits of S in its bin |

| name | as Lean prints it | in ordinary mathematics |
|---|---|---|
| good | `fun b n S x => (∀ i < n, Narrow.digit b i x ∈ S) ∧ ¬Narrow.repeats b n x` | the first n digits of x are in S and pairwise distinct |
| early | `fun b n S F xy => good b n S xy.1 ∧ good b n S xy.2 ∧ Narrow.clean b n F xy` | both length-n prefixes are good, avoid F, and share no letter |
| event | `fun b n z S F xy => digit b n xy.1 = z ∧ good b (n+1) S xy.1 ∧ good b (n+1) S xy.2 ∧ ¬meets b (n+1) xy.1 xy.2 ∧ ¬hits b n F xy.1 ∧ ¬hits b n F xy.2` | the last digit of the first word is z; all 2(n+1) letters are in S and distinct; neither length-n prefix hits F |
| letters | `fun b n x => image (fun i => digit b i x) (range n)` | the set of the first n digits |
| blocked | `fun b n z xy => insert z (letters b n xy.1 ∪ letters b n xy.2)` | {z} ∪ both prefix alphabets |
| baseSet | `fun p R n A B z S F => filter (clean (p*R) n F) (filter (good (p*R) n S) X ×ˢ filter (good (p*R) n S) Y)`, with X = `words p R n R (residue p R n A z)` and Y = `words p R n 1 B` | G: the clean pairs of good prefixes in X × Y |
| extra | `fun p R n B z S xy => {d ∈ S \ blocked (p*R) n z xy \| d < p*R ∧ fits p R n B d xy.2}` | the admissible last digits of the second word |
| pairs | `fun p R n A B z S F => filter (event (p*R) n z S F) (words p R (n+1) 1 A ×ˢ words p R (n+1) 1 B)` | H: the full word pairs satisfying the event |
| pack | `fun b n z a => (a.fst.1 + b^n * z, a.fst.2 + b^n * a.snd)` (Triple = Σ (_ : ℕ×ℕ), ℕ) | (x, y, d) ↦ (x + b^n·z, y + b^n·d) |
| unpack | `fun b n v => ⟨(v.1 % b^n, v.2 % b^n), Narrow.digit b n v.2⟩` | the inverse reading |
| binDigits | `fun p R S s => {d ∈ S \| d < p*R ∧ d % R = s}` | the digits of S in bin s |
| Narrow.words | `fun p R n D a => band ((p*R)^n) (R^n * D) a` | {x < b^n : x ≡ a (mod R^n·D)} |
| Narrow.residue | `fun p R n C s => shift C ((p*R)^n * s) (R^(n+1))` | a representative of C − b^n·s mod R^(n+1) |
| Narrow.digit | `fun b i x => x / b^i % b` | digit i |
| Narrow.hits | `fun b n F x => ∃ i < n, digit b i x ∈ F` | some digit below n lies in F |
| Narrow.meets | `fun b n x y => ∃ i < n, ∃ j < n, digit b i x = digit b j y` | the two words share a letter below n |
| Narrow.clean | `fun b n F xy => ¬hits b n F xy.1 ∧ ¬hits b n F xy.2 ∧ ¬meets b n xy.1 xy.2` | both avoid F and share no letter |
| Narrow.Tests | fields `atom`, `collision` (as in the 29b report) | for subsets of W: digit-equals-z and digit collision each cost #S·p ≤ C·#W |
| Narrow.Windows | fields `enough`, `low`, `top`, `cross` (as in the 29b report) | 2M ≤ b^n, M·p^(n−k) ≤ b^n, M ≤ b^(n−t), M·p^(n−t) ≤ b^(n−k), with M = R^(n+1) |

## The theorems

Statements are as Lean prints them, with prefixes dropped. The cited ones are in `Lumen.Narrow`. The ordinary-mathematics reading of each follows its statement.

- **size** `(b n z) (xy) : #(blocked b n z xy) ≤ 2n + 1`.
  It has no hypothesis.
- **remove_last** `(hs : z ∈ S) (hf : z ∈ F) : event b n z S F (x,y) ↔ digit b n x = z ∧ early b n S F (x,y) ∧ digit b n y ∈ S \ blocked b n z (x,y)`.
  If z ∈ S ∩ F, the event holds exactly when the last digit of x is z, the prefixes are early, and the last digit of y is in S minus the blocked set.
- **stable** `(hx : x ≡ v [MOD b^n]) (hy : y ≡ w [MOD b^n]) : (early … (x,y) ↔ early … (v,w)) ∧ blocked b n z (x,y) = blocked b n z (v,w)`.
  The prefix tests and the blocked set depend only on the classes mod b^n.
- **split_word** `(hp : 0 < p) (hr : 0 < R) (h : x ∈ words p R (n+1) 1 A) : x % b^n ∈ words p R n 1 A ∧ d < b ∧ fits p R n A d (x % b^n) ∧ x % b^n + b^n·d = x` (d = digit n of x).
  A full word splits into its prefix, which is ordinary at length n, and a last digit that fits.
- **attach_word** `(hx : x < (pR)^n) (hd : d < pR) (h : fits p R n A d x) : v ∈ words p R (n+1) 1 A ∧ v % (pR)^n = x ∧ digit (pR) n v = d` (v = x + b^n·d).
  It is the reverse of split_word.
- **forward** `(hr : 0 < R) (hz : z < pR) (hs : z ∈ S) (hf : z ∈ F) {a} (ha : a ∈ baseSet.sigma extra) : pack … a ∈ pairs … ∧ unpack (pack a) = a`.
  pack maps the triples (G, extra) into H, injectively.
- **backward** `(hp : 0 < p) (hr : 0 < R) (hs : z ∈ S) (hf : z ∈ F) {v} (hv : v ∈ pairs …) : unpack v ∈ baseSet.sigma extra ∧ pack (unpack v) = v`.
  unpack maps H back into the triples.
- **count_pairs** `(p R n A B) (hp : 0 < p) (hr : 0 < R) (hz : z < pR) (hs : z ∈ S) (hf : z ∈ F) : #pairs = ∑ xy ∈ baseSet, #(extra … xy)`.
  #H = Σ over G of the number of completions. No width or coprimality hypothesis.
- **in_bin** `(hr : 0 < R) (hc : R.Coprime p) {xy} (h : xy ∈ baseSet …) : ∃ s < R, extra … xy = binDigits p R S s \ blocked (pR) n z xy`.
  Under coprimality, the completions are one bin minus the blocked set.
- **per_prefix** `(hr) (hc) (hb : Bins p R S L U) {xy} (h : xy ∈ baseSet …) : L ≤ #extra + (2n+1) ∧ #extra ≤ U`.
  L − (2n+1) ≤ #completions ≤ U.
- **sandwich** `(n A B) (hp) (hr) (hc) (hb : Bins …) (hz : z < pR) (hs : z ∈ S) (hf : z ∈ F) : #G·L ≤ #H + #G·(2n+1) ∧ #H ≤ #G·U`.
  G·L ≤ H + G(2n+1) and H ≤ G·U. No width hypothesis.
- **thin** `{a g p L e} (h : a·p ≤ g·p + e) (hg : g ≤ a) (hl : L ≤ p) : a·L ≤ g·L + e`.
  Natural-number arithmetic.
- **full_hit** `(A B) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) (hw : Windows p R n k t) (hb : Bins p R S L U) (hz : z < pR) (hs : z ∈ S) (hf : z ∈ F) : a·L ≤ #H + (n·n + 5n·#F + (2n+1))·#X·#Y ∧ #H ≤ a·U`.
  Here X = W_n^R(residue(A, z)), Y = W_n(B), and a = #good(X)·#good(Y). So aL ≤ H + (n² + 5n|F| + 2n + 1)|X||Y| and H ≤ aU.
- **other_slot** `(p R n A B z) (S F) : #{xy ∈ W_(n+1)(A) × W_(n+1)(B) \| event … xy.swap} = #(pairs p R n B A z S F)`.
  Swapping the slots. It has no hypothesis.
- **Narrow.product_loss** `(hx : Tests p b n C X) (hy : Tests p b n D Y) (F) (sx : X' ⊆ X) (sy : Y' ⊆ Y) : #G ≤ #X'·#Y' ∧ #X'·#Y'·p ≤ #G·p + (n·n·D + n·#F·(C+D))·#X·#Y`.
  As in the 29b report.
- **Narrow.narrow_tests** `(a) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) (hw : Windows p R n k t) : Tests p (pR) n 4 (words p R n R a)`.
- **Narrow.ordinary_tests** `(n a) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) : Tests p (pR) n 1 (words p R n 1 a)`.

## The other public declarations (one line each)

- **LastLetter.lean:** `mem_letters`; `next_good` (good at n+1 = good at n, plus digit n in S and new); `next_apart` (the cross condition at n+1, split off); `avoid` (no F-hit and z ∈ F imply z is not a prefix letter).
- **PackingPair.lean:** `mem_base` (membership in G: x < b^n, x fits z, y ∈ W_n(B), early); `Triple` (abbrev).

## Against the notes (`legal-completions/NOTES.md`)

- **Lines 17–56 (full_hit, other_slot):** the hypotheses match: p, R ≥ 1 and coprime; z < b with z ∈ S ∩ F; L and U on every bin's count; L ≤ p; Windows p R n k t. X, Y, a, H and both bounds match.
  - The event requires the letters to be in S and distinct; 0 is excluded only if 0 ∉ S, which the notes do not state separately.
  - The other last digit may lie in F, as stated, since hits is checked only below n.
- **Lines 58–67:** the Windows conditions are as printed.
- **Lines 82–114:** match.
  - `count_pairs` needs no width or coprimality, as stated, but does need p, R > 0, z < b and z ∈ S ∩ F.
  - `sandwich` needs coprimality but no width.
  - `full_hit` uses product_loss with constants C = 4 (narrow X) and D = 1 (ordinary Y), so n²·1 + n|F|·5, as stated.
- **Hypotheses the notes omit:** none that restricts a range.
- **Quantifier order:** S, F and z are implicit and fixed before the counts; the bounds hold for every such choice.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29f/logs/` holds 4 logs (3 modules and Check244), each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check244.lean`, `local-sha.txt` and `remote-sha.txt`; there is no scratch file.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.15 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there.
- Nothing of mine is left running on either machine.
- One action was declined: the single attempted write of `REPORT.md`. This text is the report instead.

# Lean compile of pull requests 228 and 230 (2026-12-28, fourth batch)

Recorded by the research coordinator at 2026-12-29 00:09 UTC from the text the compile agent returned: the harness declined the agent's own write of this file. The text is unchanged except for this note; the logs, the two check files and the two hash lists in this folder were written by the agent and were checked against it (46 logs, every one ending with exit code 0; 60 and 22 axiom reports, none outside the three standard axioms; the two hash lists identical).

**Result.** All 44 files compile unmodified with `-DwarningAsError=true`: `Lifts`, `Lines`, the 13 modules of `line-energy/`, the 10 of `bin-signs/`, the 12 of 228 (`projected-draw/`) and the 7 of 230 (`signed-sums/`). Our `Check228.lean` and `Check230.lean` compile too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and no log contains `sorry` or `sorryAx`.
- The only match of `warning|error|sorry` in each log is the header word "warningAsError". `Check230.log` has two more: lines that name the theorem `add_errors`.
- All 82 public theorems (60 of 228, 22 of 230) use only the standard axioms (list below).
- This report judges no mathematics.

| group | files (start UTC, wall in s) | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|
| deps | Lifts 23:57:11 9.6; Lines 23:57:42 1.9 | 1.79/1.81 | 0 | 0 |
| 223 | Energy 23:57:45 4.7; Directions :51 2.7; Compare :55 2.6; Starts :59 2.4; Projection 23:58:03 2.3; Larger :06 2.4; Boxes :10 2.3 | 2.34–2.36 | 0 | 0 |
| 223 | Reindex 23:58:13 2.4; Joint :17 2.2; Cost :20 3.6; Bound :25 2.8; Ranges :29 2.9; Original :33 3.9 | 2.34–2.38 | 0 | 0 |
| 225 | Split 23:58:56 2.3; Rows :59 2.7; Weights 23:59:03 2.1; Letters :06 2.0; Transfer :10 2.3 | 2.34–2.35 | 0 | 0 |
| 225 | Offsets 23:59:13 2.0; Mixture :16 2.4; Deadlines :20 2.2; Bridge :24 2.3; Timed :27 2.2 | 2.33–2.35 | 0 | 0 |
| 228 | PathMass 23:59:51 2.0; Readout :54 2.1; Choices :58 2.0; Remaining 00:00:01 2.7; RadixDraw :05 2.1; Killed :08 2.1 | 2.33–2.35 | 0 | 0 |
| 228 | LiftsLaw 00:00:12 2.1; TestsLaw :15 2.5; Equation :19 2.0; PrefixLaw :22 2.4; Indicated :26 2.1; RatesLaw :29 2.4 | 2.35–2.36 | 0 | 0 |
| 230 | SignedSize 00:00:48 2.6; Slack :52 2.9; Centers :56 2.2; Terms 00:01:00 2.5; Records :04 2.4; Growth :07 3.1; ViaDraw :12 2.0 | 2.36–2.40 | 0 | 0 |
| ours | Check228 00:01:40 2.2; Check230 00:01:43 1.9 | 2.33/2.36 | 0 | 0 |

Start and end times are the `date -u` lines in each log (12-28 23:57 to 12-29 00:01). Each compile had a tool call of its own, ran in the foreground under `flock ~/research/pr-lean.lock`, and waited for the lock no measurable time.
- **Wake:** eventeo did not answer ssh at 23:55:24. `wake-eventeo` ran once, from 23:55:36 to 23:56:28, and printed "eventeo up after 46 s".
- **Hold file:** `keep-up.compile1228d` existed from 23:56:33 to 00:02:13. No other hold file existed.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T00:02:13" and exited 0.

## Source, hashes, versions

- **Working copy:** HEAD `bb358a67`, and `git status` is clean.
  - `git diff f5ff1256 HEAD -- contrib/lumen/` is empty, so the files are as merged.
  - `git diff c4125085 HEAD` over `line-energy/`, `bin-signs/`, `Lifts.lean` and `Lines.lean` is also empty.
- **Transfer:** the 44 files went flat into `~/research/compile1228d/src/` as one tar stream. Their 44 sha256 values agree on both machines (`eventeo/local-sha.txt` and `eventeo/remote-sha.txt` are identical).
- **The 25 merged modules have exactly this morning's hashes:** joined against `compile-2026-12-28c/eventeo/local-sha.txt`, 25 of 25 are equal.
- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, read with a read-only `git rev-parse` in the linked package.
- Both versions are the ones the two `reproduce.sh` require.

| 228 file | lines | sha256 |
|---|---|---|
| PathMass | 96 | 9544ec9aa28778fe6bb148927aacf7398eca3e8cc384a0d0f264ef0a932064b2 |
| Readout | 92 | 1809bd2b1d7a4d46c91bf8cd5cae7a65a6d035ef5fbd40f1d4fa561298c984a4 |
| Choices | 95 | 645828bedf0b6176318f8570fa8bb63d3d9fcb6444874b08ca98d91a9314b22a |
| Remaining | 72 | d15f59df65d9eaa6dcb3ac680c9fb216b13964eb57cd4c350d9505beebf5d8bb |
| RadixDraw | 77 | 12d818307e297d2defbfc3f72e7c4675f98effb02972fdf616ae485266bee08f |
| Killed | 80 | 8faf1f3f3c36c4da477ddf1e97e99a089428c64640c1553f74e8c7ae8b3c1367 |
| LiftsLaw | 86 | 75b40a13431abe417892e24bf2ed3fa1b07d3f9d2c50bb7911497c93d8206b43 |
| TestsLaw | 100 | a21e2e58bb5a51b7ca4a56be5087ca549d43b849fe6d1b569a9af616d8c33f49 |
| Equation | 71 | 7bdbe3d7aec82029410b383b85c2c681d26a04057195b3b9eff356758e6233e7 |
| PrefixLaw | 90 | 6aaaf035b7a04566158ae88e5f169bd460310d885b5c386622df3836e7bf318d |
| Indicated | 85 | 75e424dbeeb62e7fa845d0f7f0314519dbb0dab5e9bd9151927ed81d528e4f56 |
| RatesLaw | 72 | a496a622b59ce98b5cea2888df773844d74ac63866fcbfc07b4dd6aabcbfed3e |
| NOTES.md / check.py / reproduce.sh | 221 / 95 / 61 | c7c4be82…e0480 / db43781c…1d6c / 0644a49a…7424 |

| 230 file | lines | sha256 |
|---|---|---|
| SignedSize | 51 | 14b8b05385594b42b54d9106fe1be956697b9d2456dd15cb3516d57421d47150 |
| Slack | 67 | 4990a7869ca31d021dc7fe94bd224b927fbd579dd8cb23e5d95b5afe56f3667a |
| Centers | 61 | e66202b7de6e7bd154416067784b03a75162de2c050746101d13ee96c91fb7ad |
| Terms | 63 | 51d6a2649288dbff932495b6023cd1e9eb0a572afe10ee490a0f448d5e63a74b |
| Records | 56 | 1f6da2c5b8a6a0caadc4614d56afd60ef9af67028c2a7fcedbd4b09d158fae29 |
| Growth | 71 | 0457461cf9641f95ad78f6cc9bdb634c00ef6a36360f5510c8338b867b62a2bc |
| ViaDraw | 54 | bedb8094cc287667e46c2fae5a565db205b88369b6aef575382afaf124918261 |
| NOTES.md / check.py / reproduce.sh | 226 / 60 / 79 | 47e68b6b…920bf6 / 45b92b1b…15a6 / e31e9018…aeee8 |

The hashes of the 25 merged modules are those of `compile-2026-12-28c/REPORT.md`; the full list of 44 is in `eventeo/local-sha.txt`.

## Set-up

- **Copies:** the new directory `~/research/compile1228d/` holds seven files copied from `compile1228c`: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`. `cmp` finds all seven identical.
- **Links:** the ten `.lake/packages` links were copied with `cp -P`. Every `readlink` target equals the original's, and none dangles.
- **Command:** one module per call, `timeout 590 bash onew.sh <dir> <F>`. It runs `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`, with `build/` first on `LEAN_PATH`.
  - All 44 outputs go into one `build/`, so the flat imports resolve.
  - There was no `lake update`, no cache get and no `lake build`. `Pinned` was not made.
  - Our check files were compiled the same way, from `mine/`.
- **Our check files:** `eventeo/Check228.lean` (58db91ab…0498) and `eventeo/Check230.lean` (6ee15d7f…6235). The copies on eventeo have the same hashes.
  - They `#print` 22 definitions (228) and 12 (230).
  - They then run `#check` and `#print axioms` on all 60 and all 22 public theorems, with fully qualified names.
- **Scripts:** `eventeo/onew.sh` (670fd6e5…3ea8) and `eventeo/wrap.py` (f0367164…1b8c) are unchanged copies.

**The two `reproduce.sh`** (read, not run; no `check.py` was run). They differ from our set-up as follows.
- **Location and path:** both `cd` into a Mathlib checkout given as argument 1 and check its revision and the Lean version; both match ours. They take `LEAN_PATH` from `lake env printenv LEAN_PATH`, with a `mktemp -d` folder first. Ours is the fixed `leanpath.txt` with a persistent `build/`.
- **Where they compile:** inside the contributed folders, with `-o` into the temporary folder. We compile from a flat copy.
- **Cache:** both have a `GET_CACHE=1` branch that runs `lake exe cache get` on the imported Mathlib modules. Both notes put it in their "one command". We never used it.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper. The warnings flag is the same as ours. Both end with `python3 -B check.py`.
- **228:**
  - It compiles the 25 merged modules and then its own 12, both in our order.
  - Its `Audit.lean` has 5 `#print`, 16 `#check`, and an axiom report for every line that starts with `theorem` (all 60).
- **230:**
  - It compiles the 25 merged modules and then its six core modules.
  - Its `Audit.lean` has 6 `#print`, 5 `#check` and axiom reports for the 19 core theorems.
  - Only if it finds a projected-draw directory (argument 2, by default the sibling folder) does it go on. It then compiles nine of 228's modules (PathMass to Equation, so not PrefixLaw, Indicated or RatesLaw), then ViaDraw, and runs `DrawAudit.lean` (1 `#print`, 2 `#check`, 3 axiom reports).
  - Otherwise it prints that the draw part is skipped.

## Scan (rule 5)

All 19 files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`.
- **Hits outside the list:**
  - `noncomputable section` and `open scoped BigOperators Classical` in all 19 files.
  - `omit … in` before several theorems.
  - Kernel `decide`: on `block 9 = 1129` (Records 13), and on small numeral facts (SignedSize 45; Records 46–48; ViaDraw 35; Growth 22, 40; Slack 52).
- **Imports:** only the merged modules, the new modules themselves, and `Mathlib.Analysis.SpecialFunctions.Log.Basic` (in Slack).
- Each file has a contributor header comment.

**Conventions:**
- Variables are naturals unless said otherwise. `−` is truncated subtraction and `/` is floor division on ℕ; in ℝ, x/0 = 0.
- b = pR. 𝔼 is the uniform average over a finite type. `[NeZero p] [NeZero R]` mean p, R ≥ 1.
- Letters are `Fin (pR)`, a path is d: ℕ → letters, and W = (ℤ/b^m)².
- `low`, `high`, `words`, `paired`, `weight`, `available`, `offset`, `step`, `Draw`, `delta`, `timed`, `respects`, `tilt` and `redraw` are the merged definitions printed in `compile-2026-12-28c/REPORT.md`.

## Pull request 228 (namespace `Lumen.Law`; every requested name exists there)

`indicated`, `probability`, `order`, `telescope`, `lower_root` and `memberships` are theorems, not definitions.

**Axioms** (`logs/Check228.log`): all 60 theorems use only standard axioms.
- 48 use [propext, Classical.choice, Quot.sound].
- `legal_eq` and `reduce` use [propext].
- `legal_succ`, `value`, `shift_step`, `turn_step`, `cube`, `class_mod`, `shorter`, `truncate`, `start` and `advance` use [propext, Quot.sound].
- All named theorems use the three.

### As Lean prints them (line breaks joined; prefixes `Lumen.Law.`, `Lumen.Bins.` and `Lumen.Energy.` dropped)

```
def observed : (p R r m : ℕ) → ℕ → ℕ → [NeZero p] → [NeZero R] → Pay p R r m → ℂ := fun p R r m c a₀ [NeZero p] [NeZero R] F => Finset.univ.expect fun h => have y := a₀ + p * ↑h; have x := low p R r m c y; have v := words p R r m c y; ↑(paired p R ∅ x (high p R m v)) * F x v
def drawn : (p R r m : ℕ) → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → Pay p R r m → ℂ := fun p R r m k c a₀ [NeZero p] [NeZero R] F => Finset.univ.expect fun h => have y := a₀ + p * ↑h; have x := low p R r m c y; have v := words p R r m c y; ↑(mass (path x v) (2 * r + 2 * k)) * draw x (F x) (m - k) k v
def gap : (p R r m : ℕ) → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → Pay p R r m → ℂ := fun p R r m k c a₀ [NeZero p] [NeZero R] F => observed p R r m c a₀ F - drawn p R r m k c a₀ F
def odds : {p R : ℕ} → [NeZero p] → [NeZero R] → Path p R → ℕ → Letter p R → ℝ := fun {p R} [NeZero p] [NeZero R] d n x => have c := offset p R x; if fresh d n x then factor p (available p R c) (used d n c) else 0
def mass : {p R : ℕ} → [NeZero p] → [NeZero R] → Path p R → ℕ → ℝ := fun {p R} [NeZero p] [NeZero R] d n => if legal d n then ∏ c, weight p (available p R c) (used d n c) else 0
def factor : ℕ → ℕ → ℕ → ℝ := fun p m k => if k < p / 2 then ↑p / ↑(m - k) else 0
def fresh … d n x := x ≠ 0 ∧ ∀ j < n, d j ≠ x ;  def legal … d n := ∀ j < n, fresh d j (d j)
def used … d n c := ∑ j ∈ Finset.range n, if offset p R (d j) = c then 1 else 0
def charge … x w k := have d := path x w; have n := 2 * r + 2 * k; odds d n (digit w.1 k) * odds d (n + 1) (digit w.2 k)
def path … x w j := if h : j < 2 * r then x ⟨j, h⟩ else digit (if (j - 2 * r) % 2 = 0 then w.1 else w.2) ((j - 2 * r) / 2)
def digit … w k := ⟨ZMod.val w / (p * R) ^ k % (p * R), ⋯⟩ ;  def shift … w k a := w + offsetStep p R m k a
def leftAt … x v j := Finset.filter (fresh (path x v) (2 * min (r + m) j)) Finset.univ
def test … U x v := if U ⊆ leftAt x v (r + m) then 1 else 0
def exponentialTest … U s w tuple due t u x v := test U x v * ↑(Real.exp (t * (statistic s w tuple due x v - u)))
def statistic … s w tuple due x v := ∑ a ∈ s, w a * if ∀ (q : Fin n), tuple a q ∈ leftAt x v (due a q) then 1 else 0
draw (source, Killed 27–31): draw x f 0 k w = f w;  draw x f (l+1) k w = 𝔼 a b : Fin p, charge x (turn w k a b) k * draw x f l (k+1) (turn w k a b)
identify_draw {p R r m k c : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hk : k ≤ m) (hr : 1 ≤ r + k) (a₀ : ℕ) (F : Pay p R r m) : (Finset.univ.expect fun h => have y := a₀ + p * ↑h; have x := low p R r m c y; have v := words p R r m c y; Finset.univ.expect fun j => have z := step p R m k v j; ↑(paired p R ∅ x (high p R m z)) * F x z) = drawn p R r m k c a₀ F
lower_root {p R r m k c : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (hk : k ≤ m) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (a₀ : ℕ) (F : Pay p R r m) : drawn p R r m k c a₀ F = Finset.univ.expect fun h => have y := a₀ + p * ↑h; have x := low p R r m c y; have v := words p R r m c y; have a := low p R (r + k) 0 (R ^ (m - k) * c) y; have b := words p R (r + k) 0 (R ^ (m - k) * c) y; ↑(paired p R ∅ a (high p R 0 b)) * draw x (F x) (m - k) k v
indicated {p R r m k u : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) {w : DigitWord p R m} (hw : fits r u w) (hk : k < m) (d : Letter p R) : d ∈ Finset.image (fun a => digit (shift w k ↑a) k) Finset.univ ↔ R ^ (r + k + 1) ∣ u + (p * R) ^ r * (ZMod.val w % (p * R) ^ k) + (p * R) ^ (r + k) * ↑d
probability {p R n m k : ℕ} [NeZero p] [NeZero R] {d : Path p R} (hd : legal d n) (w : DigitWord p R m) (hk : k < m) (a : Fin p) : have x := digit (shift w k ↑a) k; have c := offset p R (digit w k); odds d n x / ↑p = if x ∈ spare d n c ∧ used d n c < p / 2 then 1 / ↑(spare d n c).card else 0
order {p R r m k : ℕ} [NeZero p] [NeZero R] (x : Lower p R r) (w : Words p R m) (hk : k < m) (a b : ℕ) : charge x (turn w k a b) k = odds (path x w) (2 * r + 2 * k) (digit (shift w.1 k a) k) * odds (path x (turn w k a 0)) (2 * r + 2 * k + 1) (digit (shift w.2 k b) k)
telescope {p R r m k l : ℕ} [NeZero p] [NeZero R] (x : Lower p R r) (f : Words p R m → ℂ) (w : Words p R m) (h : k + l = m) : redraw p R m k (fun v => ↑(paired p R ∅ x (high p R m v)) * f v) w = ↑(mass (path x w) (2 * r + 2 * k)) * draw x f l k w
memberships {p R r m n : ℕ} [NeZero p] [NeZero R] {I : Type} (tuple : I → Fin n → Letter p R) (due : I → Fin n → ℕ) (x : Lower p R r) (v : Words p R m) (a : I) : (∀ (q : Fin n), tuple a q ∈ leftAt x v (due a q)) ↔ respects tuple due 0 a x ∧ respects tuple due r a (high p R m v)
fixed_gap {p R r m k c : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hk : k ≤ m) (hr : 1 ≤ r + k) (a₀ : ℕ) (U : Finset (Letter p R)) (hU : 0 ∉ U) : gap p R r m k c a₀ (test U) = delta p R r m k c a₀ U
timed_gap {p R r m l c : ℕ} [NeZero p] [NeZero R] {I : Type} {n : ℕ} (hc : p.Coprime R) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hr : 1 ≤ r + (m - l)) (a₀ : ℕ) (U : Finset (Letter p R)) (hU : 0 ∉ U) (s : Finset I) (w : I → ℝ) (tuple : I → Fin n → Letter p R) (due : I → Fin n → ℕ) (t u : ℝ) : gap p R r m (m - l) c a₀ (exponentialTest U s w tuple due t u) = timed p R r m l c a₀ U s w tuple due t u
fixed400 {p R l i c a₀ : ℕ} [NeZero p] [NeZero R] (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hl : 1 ≤ l) (hl' : l ≤ 801) (hd : 160900 ≤ i) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Letter p R)) (hU : 0 ∉ U) (hsize : 100 ^ (2000 * 1) ≤ p ^ 3) : ‖gap p R (i - i / 100) (i / 100) (i / 100 - l) c a₀ (test U)‖ ^ 1000 ≤ 1 / ↑p ^ i
fixedA {p R m l i A c a₀ : ℕ} [NeZero p] [NeZero R] (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hm : m = i / (100 * (A + 1))) (hl : 1 ≤ l) (hd : 2 * l + 7 ≤ m) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Letter p R)) (hU : 0 ∉ U) (hsize : 100 ^ (2000 * (A + 1)) ≤ p ^ 3) : ‖gap p R (i - m) m (m - l) c a₀ (test U)‖ ^ (1000 * (A + 1)) ≤ 1 / ↑p ^ i
timed400 {p R l i c a₀ : ℕ} [NeZero p] [NeZero R] {I : Type} {n : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hl : 1 ≤ l) (hl' : l ≤ 801) (hd : 160900 ≤ i) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Letter p R)) (hU : 0 ∉ U) (s : Finset I) (w : I → ℝ) (hw : ∀ (a : I), 0 ≤ w a) (hs : ∑ a ∈ s, w a ≤ 1) (tuple : I → Fin n → Letter p R) (due : I → Fin n → ℕ) (t u : ℝ) (hu : |u| ≤ 1) {L : ℝ} (hL : 0 ≤ L) (hsize : (L * (100 ^ i * Real.exp (2 * |t|))) ^ (2000 * 1) ≤ (↑p ^ i) ^ 3) : (L * ‖gap p R (i - i / 100) (i / 100) (i / 100 - l) c a₀ (exponentialTest U s w tuple due t u)‖) ^ 1000 ≤ 1 / ↑p ^ i
timedA: as timed400 with {m A} added; hR : R ≤ p ^ A; (hm : m = i / (100 * (A + 1))) (hl : 1 ≤ l) (hd : 2 * l + 7 ≤ m) in place of hl, hl', hd; exponent 2000 * (A + 1) in hsize; conclusion (L * ‖gap p R (i - m) m (m - l) c a₀ (exponentialTest U s w tuple due t u)‖) ^ (1000 * (A + 1)) ≤ 1 / ↑p ^ i
```

The printed forms hide some index types. From the sources:
- In `observed`, h ranges over h < p^(r+m−1); in `drawn`, over h < p^(r+k−1).
- `Pay p R r m` is (strings of 2r letters) → W → ℂ.
- In `identify_draw`, j ranges over `Draw p m k`, the pairs of indices < p^(m−k).
- `turn w k a b` = (shift w.1 k a, shift w.2 k b), where shift adds b^k·R^(m−k)·a mod b^m.
- `fits r u w` means R^(r+m) ∣ u + b^r·w.val.

### In ordinary mathematics

**Definitions:**
- **observed(F)** = 𝔼_{h<p^(r+m−1)} M(x,v)·F(x,v), with y = a₀ + ph, x = low(y) and v = words(y).
  - x is the first r pairs of V₂ and V₃ at depth r+m with inverse c: units first, square before cube.
  - M is `paired` with U = ∅, the cutoff weight on all r+m pairs.
- **drawn(k,F)** = 𝔼_{h<p^(r+k−1)} mass(path(x,v), 2r+2k)·draw_{m−k}(F(x,·)) at k, v, with y = a₀ + ph.
  - **x and v are read from this shorter root with the original c at depth r+m.**
  - The form at depth r+k with inverse R^(m−k)c appears only through `lower_root` (below).
- **gap** = observed − drawn.
- **mass(d,n)** = 0 unless the first n letters are nonzero and distinct. Otherwise it is the product over bins c of weight(p, available(c), number of the first n letters in bin c), where weight = p^q/(m_c)_q if q ≤ ⌊p/2⌋, else 0.
- **odds(d,n,x)** = 0 if x = 0 or x is among the first n letters. Otherwise, with c = x mod R and q = used(c), it is p/(available(c) − q) if q < ⌊p/2⌋, and 0 if q ≥ ⌊p/2⌋.
  - The subtraction is truncated, and the quotient is 0 if it is 0.
- **draw** at 0 pairs is f(w). At l+1 pairs it is 𝔼_{a,b<p} charge·draw_l at k+1 of turn(w,k,a,b).
  - charge = odds of the new square at position 2r+2k times odds of the new cube at 2r+2k+1, on the turned path.
  - It is unnormalised, with no division anywhere.

**identify_draw.** It holds for any a₀ (no a₀ < p, no gcd(a₀,p) = 1, p not assumed prime) and any F.

Hypotheses:
1. p, R ≥ 1.
2. gcd(p,R) = 1.
3. R^(r+m)·c ≡ 1 (mod p^(r+m)).
4. k ≤ m.
5. r + k ≥ 1.

Conclusion: 𝔼_h 𝔼_{j₂,j₃<p^(m−k)} M(x, v + (s(j₂),s(j₃)))·F(x, v + (s(j₂),s(j₃))) = drawn(k,F), where s(j) = b^k·R^(m−k)·j mod b^m. The same x appears on both sides.

**lower_root.**
- **Hypotheses:** (1)–(4) of identify_draw, but not (5).
- **Conclusion:** drawn(k,F) = 𝔼_{h<p^(r+k−1)} M′(y)·draw_{m−k}(F(x,·)) at k, v. Here x and v are as in drawn.
- M′ is the `paired` score of the 2(r+k) letters read at depth r+k with inverse R^(m−k)c, with an empty upper word.

**indicated.**
- **Hypotheses:** (1), (2), fits(r,u,w), and k < m.
- **Conclusion:** a letter d is one of the p proposals digit_k(shift(w,k,a)), a < p, if and only if R^(r+k+1) ∣ u + b^r·(w mod b^k) + b^(r+k)·d.

**probability.**
- **Hypotheses:** (1), a legal history d on its first n letters, k < m, and a < p.
- **Conclusion:** odds(d,n,x)/p = 1/#spare(d,n,c) if x is unused, nonzero and in bin c, and used(c) < ⌊p/2⌋; otherwise it is 0.
- Here c is the bin of digit_k(w), and x = digit_k(shift(w,k,a)).

**order.**
- **Hypotheses:** (1), k < m, any a and b. There is no hypothesis on bins or repeats.
- **Conclusion:** the pair charge = odds of the new square on the old path × odds of the new cube on the path where only the square has been turned (b = 0).

**telescope.**
- **Hypotheses:** (1) and k + l = m, for a fixed lower string x.
- **Conclusion:** redraw_k of M·f at w = mass(path(x,w), 2r+2k)·draw_l(f).

**memberships.** It has no hypothesis.
- **Conclusion:** all coordinates of tuple_a are in leftAt(due_a(q)) if and only if `respects` holds at offset 0 on x and at offset r on high(v).
- leftAt(j) is the set of nonzero letters unused in the first 2·min(r+m, j) positions.

**fixed_gap.**
- **Hypotheses:** (1)–(5) and 0 ∉ U.
- **Conclusion:** gap(k, test U) = delta(k, U) of 225. Here test U = 1 exactly when U ⊆ leftAt(r+m).

**timed_gap.**
- **Hypotheses:** (1)–(3), r + (m−l) ≥ 1, and 0 ∉ U. s, w, tuple, due, t and u are arbitrary, with no sign or mass condition.
- **Conclusion:** gap(m−l, exponentialTest) = timed(l, …) of 225.

**fixed400.** It holds for all naturals p, R, l, i, c and a₀ and every U.

Hypotheses:
1. p, R ≥ 1.
2. p is prime.
3. p ≥ 5.
4. gcd(a₀,p) = 1.
5. a₀ < p.
6. gcd(p,R) = 1.
7. R² ≤ p^15.
8. 1 ≤ l ≤ 801.
9. i ≥ 160900.
10. R^i·c ≡ 1 (mod p^i).
11. 0 ∉ U.
12. 100^2000 ≤ p³.

Conclusion, with r = i − ⌊i/100⌋, m = ⌊i/100⌋ and k = m − l: |gap(r, m, k, test U)|^1000 ≤ p^(−i).

**fixedA.** As fixed400, with these changes:
- R ≤ p^A in place of (7);
- m = ⌊i/(100(A+1))⌋, l ≥ 1 and 2l + 7 ≤ m in place of (8) and (9). There is no upper bound on l and no explicit depth cutoff;
- 100^(2000(A+1)) ≤ p³ in place of (12);
- exponent 1000(A+1).

**timed400 and timedA.**
- **Hypotheses:** those of fixed400 (resp. fixedA) without the size condition, and also:
  - w ≥ 0 and Σ_s w ≤ 1;
  - |u| ≤ 1, and t is any real;
  - L ≥ 0 and (L·100^i·e^(2|t|))^(2000N) ≤ (p^i)³, with N = 1 (resp. N = A+1).
- **Conclusion:** (L·|gap(…, exponentialTest U s w tuple due t u)|)^(1000N) ≤ p^(−i).
- The tuples have one length n for all of I.

### The other public declarations of 228

**PathMass.lean:**
- `Letter`, `Path`, `fresh`, `legal`, `used`, `factor`: definitions.
- `legal_succ`, `legal_eq`, `used_eq`, `mass_eq`: agreement on a prefix.
- `factor_eq`: weight(q+1) = weight(q)·factor(q). `bump`: the matching product identity.
- `next_mass`: mass(n+1) = mass(n)·odds(n, d n).

**Readout.lean:**
- `part`, `clear`, `Lower`, `DigitWord`, `digit`, `path`: definitions.
- `clear_ok`, `pieces`, `count_part`: helpers.
- `read_mass`: the mass of 2r+2m letters is `paired` of the two parts.
- `complete`: mass(path(x,w), 2r+2m) = paired(x, high w).

**Choices.lean:**
- `shift`, `binSet`: definitions.
- `value`. `old`: the digits below k are unchanged. `here`. `same_bin`.
- `distinct`: injectivity of the proposals; it needs gcd(p,R) = 1.
- `size_bin`: a bin has p letters.
- `full_bin`: the p proposals fill the bin of digit_k(w).

**Remaining.lean:**
- `spare`: a definition. `legal_inj`.
- `before`: the bin without 0 has `available` letters.
- `remaining`: #spare = available − used.

**RadixDraw.lean:**
- `turn`: a definition. `shift_step`, `turn_step`.
- `peel`: redraw_k = 𝔼_{a,b<p} redraw_{k+1} of turn, for k < m.
- `last`: redraw_m is the identity. `freeze`.
- `square`, `cube`: positions 2r+2k and 2r+2k+1.

**Killed.lean:** `charge`, `draw` (definitions); `pair_mass`; `odds_eq`.

**LiftsLaw.lean:**
- `class_mod`: roots congruent mod p^(r+k) give V_e congruent mod b^r·b^k·R^(m−k).
- `coset`.
- `forget`: the redraw is unchanged between two such roots, with a payoff that depends on `low`.
- `drop_lifts`: the average over h < p^(r+m−1) equals the average over h < p^(r+k−1); it needs r + k ≥ 1.

**TestsLaw.lean:**
- `leftAt`, `test`, `statistic`, `exponentialTest`: definitions. `left_iff`.
- `set_score`: M·test U = paired with U, if 0 ∉ U.
- `exp_score`: M·exponentialTest = `tilt` with the two `respects` predicates, if 0 ∉ U.

**Equation.lean:** `Pay`, `observed`, `drawn`, `gap` (definitions).

**PrefixLaw.lean:**
- `shorter`.
- `truncate`: V_e at depth r+m ≡ V_e at depth r+k with R^(m−k)c, mod b^(r+k).
- `digit_mod`, `read_digit`, `prefix_mass`.

**Indicated.lean:**
- `fits`: a definition. `reduce`, `start`, `advance`.
- `suffix`: R^(r+m) ∣ P + b^(r+k)·z if and only if z ≡ ⌊w/b^k⌋ (mod R^(m−k)).

### Against the notes (`projected-draw/NOTES.md`)

- **Lines 12–51:** the hypotheses agree: p, R ≥ 1 and coprime, k ≤ m, j = r + k ≥ 1, and the CRT condition.
  - l = 0, composite R, any a₀ and any F are allowed: `identify_draw` assumes neither primality nor a₀ < p.
  - The two offsets are independent, and v′ is used in both the weight and the payoff.
  - The square comes before the cube, and the draw is killed and unnormalised.
- **The lower root (lines 41–42 and 63–67):**
  - In Lean, `drawn` reads x and v from the shorter root (h < p^(r+k−1)) with the original inverse c at depth r+m.
  - The inverse R^l·c at depth j appears only in `lower_root`, and only for the weight factor M_j. The draw and the payoff use the x and v read with c.
  - The notes' "start from its two representatives" does not say which inverse.
- **`odds` (line 97):** it is zero when q ≥ ⌊p/2⌋ before the new letter. So a count reaches at most ⌊p/2⌋, consistent with `weight` (q ≤ ⌊p/2⌋).
- **Rates (lines 141–170):** the table matches the four printed statements hypothesis by hypothesis.
  - 0 ∉ U and the size conditions are explicit hypotheses, as the notes say.
  - "A = 9 allows l ≤ 1130 for i ≥ 2267000" is an instance of fixedA. There is no `fixed4000` or `timed4000`.
- **Tests (lines 118–139):** S_h = leftAt(h), with min(h, r+m) pairs, as stated. Tuples have one length n for all atoms of I, as stated ("tuples of any one length").
- **Axiom audits:** the 60 of line 218 are our 60.
- **Hypotheses the notes omit:** `probability` needs a legal history and k < m (the notes say "on every distinct nonzero history"), and `lower_root` drops r + k ≥ 1. None restricts a stated range.
- **Quantifier order:** F, U, the tests and L are quantified after all numeric parameters.

## Pull request 230 (namespace `Lumen.Family`; every requested name exists there)

**Axioms** (`logs/Check230.log`): all 22 theorems use only standard axioms.
- 21 use [propext, Classical.choice, Quot.sound].
- `atNine` depends on no axioms.
- All named theorems use the three.

### As Lean prints them (prefixes `Lumen.Family.`, `Lumen.Bins.` and `Lumen.Law.` dropped)

```
@[reducible] def Slot : ℕ → ℕ → ℕ → ℕ → Type := fun p R n s => Bool × (Fin R × Fin (s + 1) ⊕ Fin (R ^ n) ⊕ Fin (R ^ (n + 1)) ⊕ Fin ((p * R) ^ 40))
count (p R n s : ℕ) : Fintype.card (Slot p R n s) = 2 * (R * (s + 1) + (R ^ n + (R ^ (n + 1) + (p * R) ^ 40)))
structure Test (p R : ℕ) : Type  fields: arity : ℕ; atoms : ℕ; w : Fin self.atoms → ℝ; pos : ∀ (a : Fin self.atoms), 0 ≤ self.w a; sub : ∑ a, self.w a ≤ 1; digits : Fin self.atoms → Fin self.arity → Fin (p * R); due : Fin self.arity → ℕ; weightedCenter : Bool
def center : {p R : ℕ} → ℕ → Test p R → ℝ := fun {p R} i z => if z.weightedCenter = true then (∑ a, z.w a) * ∏ q, density (p * R) (min i (z.due q)) else density (p * R) i ^ z.arity
def density : ℕ → ℕ → ℝ := fun b j => 1 - 2 * ↑j / ↑b ;  def sign : ℝ → Bool → ℝ := fun t v => if v = true then t else -t
@[reducible] def Tests : ℕ → ℕ → ℕ → ℕ → Type := fun p R n s => Fin R × Fin (s + 1) ⊕ Fin (R ^ n) ⊕ Fin (R ^ (n + 1)) ⊕ Fin ((p * R) ^ 40) → Test p R
def term : {p R s n : ℕ} → [NeZero p] → [NeZero R] → ℕ → ℕ → ℕ → ℕ → ℕ → ℝ → Tests p R n s → Slot p R n s → ℂ := fun {p R s n} [NeZero p] [NeZero R] i m l c a₀ t Z x => let z := Z x.2; timed p R (i - m) m l c a₀ ∅ Finset.univ z.w z.digits (fun x => z.due) (sign t x.1) (center i z)
def Ready : ℕ → ℕ → ℕ → Prop := fun p N D => 10000 * ↑N * ↑D ≤ Real.log ↑p
def Depth : ℕ → ℕ → Prop := fun p i => Real.exp (2 * Real.log ↑p / 5) ≤ ↑i
def temperature : ℕ → ℕ → ℕ → ℕ → ℝ → ℝ := fun p b s i K => Real.exp (Real.log ↑p / 4) * (1 + K / ↑b) ^ (s - i)
schedule_ok {b s p : ℕ} {K : ℝ} {j : ℕ} (hb : 0 < b) (hs : s ≤ b) (hk : 0 ≤ K) (hk' : K ≤ Real.log ↑p / 100) : |temperature p b s j K| ≤ Real.exp (26 * Real.log ↑p / 100)
def block : ℕ → ℕ := fun A => (A + 1) * ((A + 1) * (A + 1) + A + 2) + A + 10
original {p R a₀ c i s l : ℕ} [NeZero p] [NeZero R] {t : ℝ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hs : s ≤ p * R) (hi : 2 * i ≤ p * R) (hd : Depth p i) (h : Ready p 1 (9 * (800 + 46))) (hl : 1 ≤ l) (hl' : l ≤ 801) (hv : R ^ i * c ≡ 1 [MOD p ^ i]) (ht : |t| ≤ Real.exp (26 * Real.log ↑p / 100)) (Z : Tests p R 800 s) : (∑ x, ‖term i (i / 100) l c a₀ t Z x‖) ^ 1000 ≤ 1 / ↑p ^ i
growing {p R a₀ c i s A n l : ℕ} [NeZero p] [NeZero R] {t : ℝ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hs : s ≤ p * R) (hi : 2 * i ≤ p * R) (hd : Depth p i) (h : Ready p (A + 1) ((A + 1) * (n + 46))) (hl : 1 ≤ l) (hl' : l ≤ n + 1) (hv : R ^ i * c ≡ 1 [MOD p ^ i]) (ht : |t| ≤ Real.exp (26 * Real.log ↑p / 100)) (Z : Tests p R n s) : (∑ x, ‖term i (i / (100 * (A + 1))) l c a₀ t Z x‖) ^ (1000 * (A + 1)) ≤ 1 / ↑p ^ i
sufficient {p A : ℕ} {M C K : ℝ} (hc : 0 ≤ C) (hl : 0 < Real.log ↑p) (hx : 0 < Real.log (Real.log ↑p)) (ha : (↑A + 1) ^ 10 ≤ M * Real.log (Real.log ↑p)) (hb : (640100 + 4096 * C) ^ 5 * M ^ 3 ≤ Real.log (Real.log ↑p) ^ 2) (hk : K ≤ Real.exp (C * ↑(block A) ^ 2)) : Ready p (A + 1) ((A + 1) * (block A + 46)) ∧ K ≤ Real.log ↑p / 100
def pairedGap : {p R s n : ℕ} → [NeZero p] → [NeZero R] → ℕ → ℕ → ℕ → ℕ → ℕ → ℝ → Tests p R n s → Slot p R n s → ℂ := fun {p R s n} [NeZero p] [NeZero R] i m l c a₀ t Z x => let z := Z x.2; gap p R (i - m) m (m - l) c a₀ (exponentialTest ∅ Finset.univ z.w z.digits (fun x => z.due) (sign t x.1) (center i z))
replace {p R a₀ c i s n l m : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (hv : R ^ i * c ≡ 1 [MOD p ^ i]) (hm : m ≤ i) (hl : l < m) (t : ℝ) (Z : Tests p R n s) : pairedGap i m l c a₀ t Z = term i m l c a₀ t Z
signed_original {p R a₀ c i s l : ℕ} [NeZero p] [NeZero R] {K : ℝ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hs : s ≤ p * R) (hi : 2 * i ≤ p * R) (hd : Depth p i) (h : Ready p 1 (9 * (800 + 46))) (hl : 1 ≤ l) (hl' : l ≤ 801) (hv : R ^ i * c ≡ 1 [MOD p ^ i]) (hk : 0 ≤ K) (hk' : K ≤ Real.log ↑p / 100) (Z : Tests p R 800 s) (j : ℕ) : (∑ x, ‖pairedGap i (i / 100) l c a₀ (temperature p (p * R) s j K) Z x‖) ^ 1000 ≤ 1 / ↑p ^ i
signed_variable {p R a₀ c i s A l : ℕ} [NeZero p] [NeZero R] {K : ℝ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hs : s ≤ p * R) (hi : 2 * i ≤ p * R) (hd : Depth p i) (h : Ready p (A + 1) ((A + 1) * (block A + 46))) (hl : 1 ≤ l) (hl' : l ≤ block A + 1) (hv : R ^ i * c ≡ 1 [MOD p ^ i]) (hk : 0 ≤ K) (hk' : K ≤ Real.log ↑p / 100) (Z : Tests p R (block A) s) (j : ℕ) : (∑ x, ‖pairedGap i (i / (100 * (A + 1))) l c a₀ (temperature p (p * R) s j K) Z x‖) ^ (1000 * (A + 1)) ≤ 1 / ↑p ^ i
```

### In ordinary mathematics

**Definitions:**
- **Slot(p,R,n,s)** = {±} × (bins × {0,…,s} ⊔ [R^n] ⊔ [R^(n+1)] ⊔ [b^40]).
- **count** has no hypothesis: Slot has exactly 2(R(s+1) + R^n + R^(n+1) + b^40) elements.
- **Tests** is any function assigning a Test to each unsigned index.
- **Test** consists of:
  - an arity a and an atom count;
  - weights w ≥ 0 with Σw ≤ 1;
  - an a-tuple of letters for each atom;
  - **one deadline per coordinate, shared by all atoms of the test**;
  - a centre flag.
- **center(i,z)** = (Σw)·∏_q λ_(min(i,d_q)) if the flag is set, and λ_i^a otherwise. Here λ_j = density(b,j) = 1 − 2j/b.
- **term(i,m,l,c,a₀,t,Z,(σ,H))** = `timed` of 225 at r = i − m, m and l, with:
  - U = ∅ and all atoms;
  - the tuples and deadlines of Z(H);
  - temperature σt (σ = ±) and centre u = center(i, Z(H)).
- **Ready(p,N,D):** 10000·N·D ≤ log p.
- **Depth(p,i):** e^(2·log p/5) ≤ i, that is p^(2/5) ≤ i, which for natural i is ⌈p^(2/5)⌉ ≤ i.
- **temperature(p,b,s,j,K)** = p^(1/4)·(1+K/b)^(s−j), with s − j truncated.
- **block(A)** = (A+1)((A+1)² + A + 2) + A + 10. `atNine`: block(9) = 1129.
- **pairedGap** = `gap` of 228 at r = i − m, m and k = m − l, for the exponential test of Z(H), with U = ∅ and temperature σt.

**schedule_ok.**
- **Hypotheses:** b > 0, s ≤ b, and 0 ≤ K ≤ (log p)/100, for any j and p.
- **Conclusion:** |temperature| ≤ p^(26/100).
- For p = 0, Lean's log 0 = 0, a vacuous corner.

**original.** It holds for every real t and every assignment Z of tests, with n = 800.

Hypotheses:
1. p is prime and p ≥ 5.
2. a₀ < p and gcd(a₀,p) = 1.
3. R ≥ 1 and gcd(p,R) = 1.
4. R² ≤ p^15.
5. s ≤ b.
6. 2i ≤ b.
7. p^(2/5) ≤ i.
8. log p ≥ 10000·9·846 = 76,140,000.
9. 1 ≤ l ≤ 801.
10. R^i·c ≡ 1 (mod p^i).
11. |t| ≤ p^(26/100).

Conclusion: (Σ over all slots |term(i, ⌊i/100⌋, l, …)|)^1000 ≤ p^(−i).

**growing.** As original, with these changes:
- R ≤ p^A in place of (4), and any n;
- log p ≥ 10000(A+1)²(n+46) in place of (8);
- 1 ≤ l ≤ n+1 in place of (9);
- m = ⌊i/(100(A+1))⌋, and exponent 1000(A+1).

At A = 9 and n = 1129 the threshold is 10000·100·1175 = 1,175,000,000.

**sufficient.** Write X = log log p.
- **Hypotheses:**
  - C ≥ 0, log p > 0 and X > 0;
  - (A+1)^10 ≤ M·X;
  - (640100 + 4096C)^5·M³ ≤ X²;
  - K ≤ exp(C·block(A)²).
- M is any real; there is no sign hypothesis on it.
- **Conclusion:** Ready(p, A+1, (A+1)(block(A)+46)), and K ≤ (log p)/100.

**replace.**
- **Hypotheses:** p, R ≥ 1; gcd(p,R) = 1; R^i·c ≡ 1 (mod p^i); m ≤ i; and l < m, for any t and Z.
- **Conclusion:** pairedGap = term, as functions of the slot.

**signed_original and signed_variable.**
- **Hypotheses:** those of original (resp. growing), with these changes:
  - t is replaced by temperature(p, b, s, j, K), for any j;
  - 0 ≤ K ≤ (log p)/100, and there is no |t| hypothesis;
  - n = 800 (resp. n = block(A), with l ≤ block(A)+1).
- **Conclusion:** the same bound for Σ|pairedGap|, that is, for observed − drawn of 228.

### The other public declarations of 230

- `slots`: if 5 ≤ p, R > 0, s ≤ b and R ≤ p^A, then #Slot ≤ p^((A+1)(n+46)).
- `room`: D ≥ 46, Ready and Depth imply 204000N ≤ log p and 2000ND ≤ i.
- `pays`: (L·100^i·e^(2|t|))^(2000N) ≤ (p^i)³, from L ≤ p^D and |t| ≤ i.
- `total`: for a nonempty finite J with #J ≤ p^D, the bound on the sum follows from the per-term bound in the C4.46 form.
- `density_ok`, `ordinary`, `centered`, `center_ok`: |center| ≤ 1 when 2i ≤ b.
- `control`: |t| ≤ p^(.26) and Depth imply |t| ≤ i.
- `sign`: a definition.
- `add_errors`: both signs, under the per-term hypothesis `he`.
- `large`: Depth, Ready and l ≤ n+1 imply 2l + 7 ≤ ⌊i/(100(A+1))⌋.
- `sixth`: the fifth-power step of `sufficient`.
- `block_size`: block(a) + 46 ≤ 64(a+1)³.

### Against the notes (`signed-sums/NOTES.md`)

- **Lines 13–56 (result, table, thresholds):** these match `original` and `growing` hypothesis by hypothesis.
  - That includes 2i ≤ b, s ≤ b, ⌈p^(2/5)⌉ ≤ i (stated as e^(2 log p/5) ≤ i), |t| ≤ p^(26/100), and the thresholds 76,140,000 and 1,175,000,000.
  - Apart from Ready, Depth and |t| (or K in `signed_*`), no size condition is left as a hypothesis of `original`, `growing` or `signed_*`.
- **Lines 60–90 (slots, tests, centres):** `count` is exactly the stated L. U = ∅ and all atoms are used in every term.
- **One detail to note in that section:** a Test's deadlines are per coordinate and the same for every atom of the test, and all atoms of a test share one arity (`fun _ => z.due` in `term`).
  - The notes' "each coordinate has a deadline d_q" says the same.
  - But a written family whose atoms carry different deadlines must be split over several slots.
- **Lines 139–149 (temperature):** `schedule_ok` is as stated. The factor C_* (lines 148–149) is not in Lean.
- **Lines 151–175:** `sufficient` is as stated, and M has no sign hypothesis. The asymptotic reading (lines 167–175) is not a Lean statement, as the notes say.
- **Lines 179–187 (ViaDraw):** `replace` uses 228's `timed_gap` with U = ∅, and l < m is derived inside `signed_*`. The imports confirm that `Records` and `Growth` import no module of 228.
- **Axiom audits:** the 19 + 3 of line 225 are among our 22.
- **Hypotheses the notes omit:** none that restricts a stated range.
- **Quantifier order:** Z (the whole assignment of tests), t, K and j come after all numeric parameters, so the bound is uniform in Z.

## Files (`contrib-checks/compile-2026-12-28d/`)

- **Logs:** `logs/`, 46 in all: the 44 modules, Check228 and Check230. Each ends with its `rc` line.
- **Our files:** `eventeo/` holds `Check228.lean`, `Check230.lean`, `onew.sh`, `wrap.py`, `local-sha.txt` and `remote-sha.txt`.
- **REPORT.md:** this file (see the note at its top).

## Unusual and slips

- ivory's load1 was 0.75 before the wake. Nothing was computed on ivory; only ssh, tar, sha256sum and grep ran there.
- Nothing was written under `/tmp` or `/dev/shm`, nor outside the folder above.
- On eventeo I wrote only in `~/research/compile1228d/` and my hold file. `compile1228c` was only read.
- Nothing of mine is left running on ivory or eventeo.
- One action was declined: the write of `REPORT.md`. This text is the report instead.

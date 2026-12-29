# Lean compile of pull requests 234 (`narrow-words`) and 236 (`continued-draw`), 2026-12-29

*Recorded by the research coordinator at 2026-12-29 06:00 UTC from the text the compile agent returned: the harness declined the agent's own write of this file. The text below is the agent's, unchanged except for the one line about this file near the end. The logs, the axiom lists (36 and 45 theorems) and the two hash lists were checked by the coordinator against the files in `logs/` and `eventeo/` before recording.*


**Result.** All thirteen modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 55 modules already built there. Our `Check234.lean` and `Check236.lean` compile too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and none contains `sorry` or `sorryAx`.
- The only match of `warning|error|sorry` in each log is the header word "warningAsError".
- This report judges no mathematics.

| file | start (UTC) | wall | peak RSS (GiB) | exit | warnings |
|---|---|---|---|---|---|
| Classes | 05:54:09 | 10.3 s | 1.81 | 0 | 0 |
| Packing | 05:54:21 | 1.7 s | 1.81 | 0 | 0 |
| Estimates | 05:54:24 | 2.1 s | 1.83 | 0 | 0 |
| Tests | 05:54:27 | 1.8 s | 1.82 | 0 | 0 |
| Loss | 05:54:30 | 1.9 s | 1.82 | 0 | 0 |
| Completion | 05:54:33 | 1.8 s | 1.81 | 0 | 0 |
| FreeLetter | 05:54:36 | 5.0 s | 2.37 | 0 | 0 |
| FreePair | 05:54:43 | 2.1 s | 2.35 | 0 | 0 |
| FreeRun | 05:54:46 | 2.2 s | 2.36 | 0 | 0 |
| Cap | 05:54:49 | 2.2 s | 2.35 | 0 | 0 |
| Survive | 05:54:53 | 2.2 s | 2.35 | 0 | 0 |
| OldPayoff | 05:54:56 | 2.0 s | 2.35 | 0 | 0 |
| Across | 05:55:00 | 2.0 s | 2.35 | 0 | 0 |
| Check234 (ours) | 05:55:14 | 1.6 s | 1.80 | 0 | 0 |
| Check236 (ours) | 05:55:17 | 2.1 s | 2.33 | 0 | 0 |

- **Runs:** each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 05:52:30. `wake-eventeo` ran once, from 05:52:41 to 05:53:33, and printed "up after 45 s".
- **Hold file:** `keep-up.compile1229b` existed from 05:53:43 to 05:55:34.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off 2026-12-29T05:55:34" and exited 0.

## Sources, versions, set-up

- **Working copy:** at `547c87e9`, and `git status` is clean. `git diff aa04902c HEAD` over the 55 earlier sources is empty.
- **Before copying:**
  - `build/` held the 55 module `.olean` files, plus Check228, Check230 and Check232.
  - None of the 13 new names existed in `src/`, `build/` or `mine/`.
  - The 55 sources in `src/` hash exactly as the union of `compile-2026-12-28d/eventeo/local-sha.txt` and `compile-2026-12-29a/eventeo/local-sha.txt` (`cmp` finds them identical).
  - 234 imports only `Lifts`. 236 imports `Both` and `Shared`, and through them the 43 modules its `reproduce.sh` lists. None was recompiled.
- **Transfer:** the 13 files went flat into `src/` as one tar stream. `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; both `reproduce.sh` require it.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check files:** `eventeo/Check234.lean` (99702ad6…d2c2) and `Check236.lean` (065a28fb…0b46); the copies on eventeo have the same hashes.
  - `Check234.lean` runs `#print` on 12 definitions, and `#check` and `#print axioms` on all 36 theorems.
  - `Check236.lean` runs `#print` on 7 definitions, and `#check` and `#print axioms` on all 45 theorems.

| 234 file | lines | sha256 |
|---|---|---|
| Classes | 142 | 6b2b2bbd6a2afda3e02e94ddc89c0186a0aa25309c66910bdb7da044acf5cd30 |
| Packing | 97 | 9619f6e75cd28706cdcbc5ae1b73013187d999b4eaf81252a6ba3e78e7dfd565 |
| Estimates | 120 | 2db3961cbca3ffd7eda5123d9f0ef2eb8955a3132f42d4a871010beeb94c41bd |
| Tests | 90 | 1c1406be873653112bd72ce8a97ce52450e60002cbefd565404033d11b7f850f |
| Loss | 129 | b2d0c5cd5ed8520644de0b1d28020fd5ce235bc48d7a4f5ebca59798ef51a192 |
| Completion | 82 | 1be4a04317d480b4c45727f858276fa02a406c89d37c75a51e66bd7e7a943d68 |
| NOTES.md / check.py / reproduce.sh | 192 / 113 / 38 | 6fe0f571…e15b / 7fa39d4a…a1a5 / 3e041f92…7556 |

| 236 file | lines | sha256 |
|---|---|---|
| FreeLetter | 134 | e73d1488d4e6382a25d3206b90d667b9e96cc581d26c882f8df7c55f51187818 |
| FreePair | 67 | 2971a7c738437d01adb81c65cb2c6eb876de3bb935f98d6560c12c2c505e857b |
| FreeRun | 82 | 2ff5fddb81015b1ed11afa3dc4be68c95a93715ba03b60fc6011bfcf3acb93eb |
| Cap | 87 | 9ab92693ae94ff8fd071e7c1e8e17b86818d2b629aa39ae0f1ef3f7972b4a0b4 |
| Survive | 115 | 9b99bea6fce2a92b77c9d77ff85c2cc3cf3f1d1b3eea90f2cbb1f52564d41118 |
| OldPayoff | 89 | 79c56dde96717efd22f8638232eb1dc4578c35d0e6aa6e159314796c7f2d775c |
| Across | 64 | 811cad03219ce2a5450726c0d12727f542f50419fc702f45c2723be377b4fd7c |
| NOTES.md / check.py / reproduce.sh | 203 / 104 / 55 | e695b68a…d44d / 679aefca…bbe6 / bc82accd…aed5 |

**The two `reproduce.sh`** (read, not run; no `check.py` was run). They are built like the earlier ones and differ from our set-up as follows.
- **Location and path:** both `cd` into a Mathlib checkout given as an argument and check its revision and the Lean version; both match ours. They take `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Where they compile:** inside the contributed folders.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. Both notes' commands set it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **234:**
  - It compiles `Lifts` and then the six new modules in our order.
  - Its `Audit.lean` has 2 `#print`, 4 `#check` and axiom reports for all 36 theorems.
- **236:**
  - It recompiles the 43 dependencies (offset-words, line-energy, bin-signs, projected-draw, and 6 of adjacent-draws), then the seven new modules in our order.
  - Its `Audit.lean` has 4 `#print`, 7 `#check` and axiom reports for all 45 theorems.
- **Both** then run `python3 -B check.py`.

**Scan (rule 5).** All 13 files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`.
- **Hits outside the list:**
  - Kernel `decide` on numerals: Classes 62 (0 < 1), Tests 45, Estimates 105 (the four window inequalities at A = 8, k = 8, t = 80, n = 800).
  - `noncomputable section` in all 7 files of 236; none in 234.
  - `open scoped BigOperators Classical` in all 13 files; `omit … in`.
- **Imports:** 234 imports `Lifts`, `Mathlib.Data.Finset.Prod` and `Mathlib.Algebra.BigOperators.Group.Finset.Basic`. 236 imports `Both` and `Shared` and its own modules.

**Axioms:**
- 234 (36 theorems): 31 use [propext, Classical.choice, Quot.sound]; `recover` and `later` use [propext]; `expand`, `split_bound` and `scale` use [propext, Quot.sound].
- 236 (45 theorems): all use [propext, Classical.choice, Quot.sound].
- All named theorems use only these.

## Pull request 234 (namespace `Lumen.Narrow`; every requested name exists there)

### As Lean prints them (prefix `Lumen.Narrow.` dropped; line breaks joined)

```
def words : ℕ → ℕ → ℕ → ℕ → ℕ → Finset ℕ := fun p R n D a => band ((p * R) ^ n) (R ^ n * D) a      -- band T M a = {x ∈ Finset.range T | x ≡ a [MOD M]}
def fits : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Prop := fun p R n C s w => w + (p * R) ^ n * s ≡ C [MOD R ^ (n + 1)]
def residue : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ := fun p R n C s => shift C ((p * R) ^ n * s) (R ^ (n + 1))  -- shift C t M = C + (M - t % M)
structure Windows (p R n k t : ℕ) : Prop  fields: enough : 2 * (R ^ n * R) ≤ (p * R) ^ n; low : R ^ n * R * p ^ (n - k) ≤ (p * R) ^ n; top : R ^ n * R ≤ (p * R) ^ (n - t); cross : R ^ n * R * p ^ (n - t) ≤ (p * R) ^ (n - k)
structure Tests (p b n C : ℕ) (W : Finset ℕ) : Prop  fields: atom : ∀ j < n, ∀ (z : ℕ), ∀ S ⊆ W, (∀ x ∈ S, digit b j x = z) → S.card * p ≤ C * W.card; collision : ∀ (i j : ℕ), i < j → j < n → ∀ S ⊆ W, (∀ x ∈ S, digit b i x = digit b j x) → S.card * p ≤ C * W.card   -- digit b i x = x / b ^ i % b
def clean : ℕ → ℕ → Finset ℕ → ℕ × ℕ → Prop := fun b n F xy => ¬hits b n F xy.1 ∧ ¬hits b n F xy.2 ∧ ¬meets b n xy.1 xy.2   -- hits b n F x = ∃ i < n, digit b i x ∈ F; meets b n x y = ∃ i < n, ∃ j < n, digit b i x = digit b j y; repeats b n x = ∃ i j, i < j ∧ j < n ∧ digit b i x = digit b j x
counts (p R n D a : ℕ) (hr : 0 < R) (hd : 0 < D) : (words p R n D a).card * D < p ^ n + D ∧ p ^ n < ((words p R n D a).card + 1) * D
offset_mass (p R n C s : ℕ) (hr : 0 < R) : have F := Finset.filter (fits p R n C s) (words p R n 1 C); F.card * R < (words p R n 1 C).card + R ∧ (words p R n 1 C).card < (F.card + 1) * R
fibres {p R s : ℕ} (n C : ℕ) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) (hs : s < R) (P : ℕ → Prop) : {x ∈ words p R (n + 1) 1 C | P (x % (p * R) ^ n) ∧ digit (p * R) n x % R = s}.card = (Finset.filter P (words p R n R (residue p R n C s))).card * p
ordinary_tests {p R : ℕ} (n a : ℕ) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) : Tests p (p * R) n 1 (words p R n 1 a)
narrow_tests {p R n k t : ℕ} (a : ℕ) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) (hw : Windows p R n k t) : Tests p (p * R) n 4 (words p R n R a)
conditioned_tests {p R n k t : ℕ} (C s : ℕ) (hp : 0 < p) (hr : 0 < R) (hc : R.Coprime p) (hw : Windows p R n k t) : Tests p (p * R) n 4 (Finset.filter (fits p R n C s) (words p R n 1 C))
windows_of {p R A n k t : ℕ} (hp : 2 ≤ p) (ha : R ≤ p ^ A) (hk : A ≤ k) (ht : (A + 1) * k + A ≤ t) (hn : (A + 1) * t + A ≤ n) (hkn : k < n) : Windows p R n k t
fixed_windows {p R : ℕ} (hp : 2 ≤ p) (ha : R ≤ p ^ 8) : Windows p R 800 8 80
growing_windows {p R A : ℕ} (hp : 2 ≤ p) (ha : R ≤ p ^ A) : have k := A + 1; have t := (A + 1) * k + A + 2; have n := (A + 1) * t + A + 10; Windows p R n k t
internal {b p n C : ℕ} {X : Finset ℕ} (h : Tests p b n C X) : (Finset.filter (repeats b n) X).card * p ≤ n * n * (C * X.card)
avoidance {b p n C : ℕ} {X : Finset ℕ} (h : Tests p b n C X) (F : Finset ℕ) : (Finset.filter (hits b n F) X).card * p ≤ n * F.card * (C * X.card)
product_loss {b p n C D : ℕ} {X Y : Finset ℕ} (hx : Tests p b n C X) (hy : Tests p b n D Y) (F : Finset ℕ) {X' Y' : Finset ℕ} (sx : X' ⊆ X) (sy : Y' ⊆ Y) : have G := Finset.filter (clean b n F) (X' ×ˢ Y'); G.card ≤ X'.card * Y'.card ∧ X'.card * Y'.card * p ≤ G.card * p + (n * n * D + n * F.card * (C + D)) * X.card * Y.card
```

### In ordinary mathematics

Write b = pR. All objects are natural numbers; "digit j" of x is ⌊x/b^j⌋ mod b, read from j = 0 upwards.

**Definitions:**
- **words(p,R,n,D,a)** = {0 ≤ w < b^n : w ≡ a (mod R^n·D)}. D = 1 gives the ordinary class, D = R the narrow class.
- **fits(p,R,n,C,s,w)** says w + b^n·s ≡ C (mod R^(n+1)).
- **residue(p,R,n,C,s)** = C + (R^(n+1) − (b^n·s mod R^(n+1))), a representative of C − b^n·s.
- **Windows(p,R,n,k,t)** is the conjunction of four inequalities, with M = R^(n+1):
  - 2M ≤ b^n;
  - M·p^(n−k) ≤ b^n;
  - M ≤ b^(n−t);
  - M·p^(n−t) ≤ b^(n−k).
- **Tests(p,b,n,C,W)** asks two things for every subset S of W:
  - if all x in S have digit j equal to a given z (for some j < n), then #S·p ≤ C·#W;
  - if all x in S have digit i = digit j (for some i < j < n), then #S·p ≤ C·#W.
- **clean(b,n,F,(x,y))** says: no digit of x below position n lies in F, the same for y, and no digit of x equals a digit of y.

**counts.** It holds for all p, n and a.
- **Hypotheses:** R > 0 and D > 0. There is no coprimality and no p > 0.
- **Conclusion:** D·#words < p^n + D and p^n < (#words + 1)·D.

**offset_mass.** It holds for all p, n, C and s.
- **Hypothesis:** R > 0 only.
- **Conclusion:** F = {w in the ordinary class of C : fits s} satisfies #F·R < #W₁(C) + R and #W₁(C) < (#F + 1)·R.

**fibres.** It holds for every predicate P on naturals.
- **Hypotheses:** p > 0, R > 0, gcd(R,p) = 1, and s < R.
- **Conclusion:** the number of x in the ordinary class of C at length n+1 with P(x mod b^n) and (digit n of x) ≡ s (mod R) equals p·#{w in the narrow class of residue(C,s) : P(w)}.

**ordinary_tests.**
- **Hypotheses:** p > 0, R > 0, gcd(R,p) = 1, for any n and a.
- **Conclusion:** Tests(p, b, n, 1, words(n,1,a)).

**narrow_tests.**
- **Hypotheses:** those of ordinary_tests, and Windows(p,R,n,k,t).
- **Conclusion:** Tests(p, b, n, 4, words(n,R,a)).

**conditioned_tests.**
- **Hypotheses:** those of narrow_tests, for any C and s.
- **Conclusion:** the same constant 4 for {w in the ordinary class of C : fits s}, which `prescribed` shows is the narrow class of residue(C,s).

**windows_of.**
- **Hypotheses:** p ≥ 2, R ≤ p^A, A ≤ k, (A+1)k + A ≤ t, (A+1)t + A ≤ n, and k < n.
- **Conclusion:** Windows(p,R,n,k,t).

**fixed_windows.**
- **Hypotheses:** p ≥ 2 and R ≤ p^8.
- **Conclusion:** Windows(p,R,800,8,80).

**growing_windows.**
- **Hypotheses:** p ≥ 2 and R ≤ p^A, for any A.
- **Conclusion:** Windows at k = A+1, t = (A+1)k + A + 2, n = (A+1)t + A + 10.
- This n equals 230's `block A`.

**internal.**
- **Hypothesis:** Tests(p,b,n,C,X).
- **Conclusion:** #{x ∈ X with an internal repeat below n}·p ≤ n²·C·#X.

**avoidance.**
- **Hypothesis:** Tests(p,b,n,C,X), for any finite F.
- **Conclusion:** #{x ∈ X : some digit below n lies in F}·p ≤ n·#F·C·#X.

**product_loss.**
- **Hypotheses:** Tests with constant C on X and constant D on Y (same p, b, n), any finite F, and any X′ ⊆ X, Y′ ⊆ Y.
- **Conclusion:** with G = the clean pairs in X′ × Y′:
  - #G ≤ #X′·#Y′;
  - #X′·#Y′·p ≤ #G·p + (n²D + n·#F·(C+D))·#X·#Y.

### The other public declarations of 234

- **Classes.lean:** `band` (definition); `mem_band`; `recover`; `rounding` (the two-sided count of a class below T); `ordinary` (#W₁ = p^n); `shift` (definition); `mem_shift`; `prescribed` (the offset event equals the narrow class of the residue); `unique_offset` (on W₁(C), exactly one s < R fits; needs gcd(R,p) = 1); `completion` (d fits if and only if d ≡ s (mod R)).
- **Packing.lean:** `digit` (definition); `extend`; `earlier`; `later`; `expand`; `early` and `high` (the two injections).
- **Estimates.lean:** `mass`; `split_bound`; `low_count`; `top_count`; `ordinary_count` (bound 1/p in an ordinary class); `scale`.
- **Tests.lean:** `nonempty_narrow` (Windows makes the narrow class nonempty).
- **Loss.lean:** `cover`; `repeats`, `hits`, `meets` (definitions); `between` (the pairs that meet number at most n²·D·#X·#Y/p).
- **Completion.lean:** `place`.

### Against the notes (`narrow-words/NOTES.md`)

- **§1 (lines 18–55):** `counts`, `unique_offset`, `completion`, `prescribed`, `offset_mass` and `fibres` match as stated.
  - `counts` and `offset_mass` need only R > 0 (and D > 0), not the coprimality the header assumes.
  - The notes' |R·Pr(s) − 1| < R/p^n is a division of `offset_mass`; it is written, not a Lean statement.
- **§2 (lines 59–119):** these match. The four Windows conditions are lines 90–92 with M = R^(n+1) and T = b^n. The `windows_of` conditions are those of line 110, and `fixed_windows` gives (800, 8, 80).
- **§3 (lines 123–147):** these match: internal ≤ C·n²/p, avoidance ≤ C·n·|F|/p, and product_loss with dn² + (c+d)n|F|. "6n²/p when |F| ≤ n" (with c = 4, d = 1) is a written specialisation.
- **Lines 149–160:**
  - The identification of `Lumen.Narrow.digit` (on naturals) with 228's digit and bins is written; 234 imports no module of 228.
  - No Lean statement links these classes to the weighted path process, as the notes say.
- **Conventions:** 234 writes the coprimality as `R.Coprime p`; 228/232/236 write `p.Coprime R`. The two are equivalent.
- **Hypotheses the notes omit:** none that restricts a range. Primality of p is never needed; p ≥ 2 is needed for Windows.

## Pull request 236 (namespace `Lumen.Continue`; every requested name exists there)

### As Lean prints them (prefixes `Lumen.Continue.`, `Lumen.Law.`, `Lumen.Bins.`, `Lumen.Adjacent.` and `Lumen.Energy.` dropped; line breaks joined; full text in `logs/Check236.log`)

```
def room : … d n h => legal d n ∧ ∀ (c : Fin R), used d n c + h ≤ available p R c
def rate : … d n x => have c := offset p R x; if fresh d n x then ↑p / ↑(available p R c - used d n c) else 0
def under : {p R : ℕ} → [NeZero R] → Path p R → ℕ → Prop := fun {p R} [NeZero R] d n => ∀ (c : Fin R), used d n c ≤ p / 2
def density : … x v k => have d := path x v; have j := 2 * r + 2 * k; rate d j (d j) * rate d (j + 1) (d (j + 1))
def run : {p R m r : ℕ} → [NeZero p] → [NeZero R] → Lower p R r → (Words p R m → ℂ) → ℕ → ℕ → Words p R m → ℂ   -- source (FreeRun 13–17): run x f 0 _ w = f w; run x f (l+1) k w = 𝔼 a b : Fin p, density x (turn w k a b) k * run x f l (k+1) (turn w k a b)
def survives : … x v k => under (path x v) (2 * r + 2 * k)
def mask : … x k f v => if survives x v k then f v else 0
normalized (hc : p.Coprime R) (x : Lower p R r) (w : Words p R m) (hk : k + l ≤ m) (hd : room (path x w) (2 * r + 2 * k) (2 * l)) : run x (fun x => 1) l k w = 1
retained (hc : p.Coprime R) (x) (w) (hk : k + l ≤ m) (hl : legal (path x w) (2 * r + 2 * k)) (hs : under (path x w) (2 * r + 2 * k)) (hp : p / 2 + 2 * l + 1 ≤ p) : run x (fun x => 1) l k w = 1
at_most_three {d : Path p R} {j l : ℕ} (hj : j ≤ n) (hn : n < j + 2 * l) (hs : under d j) (hd : legal d n) (hp : 3 * (p / 2 + 2 * l) ≤ 2 * p) (x : Letter p R) : rate d n x ≤ 3
last_pair (x) (w) (n : ℕ) (hk : k + n < m) (f) : run x f (n + 1) k w = run x (fun u => 𝔼 a, 𝔼 b, have v := turn u (k + n) ↑a ↑b; ↑(rate (path x u) (2 * r + 2 * (k + n)) (digit (shift u.1 (k + n) ↑a) (k + n)) * rate (path x (turn u (k + n) (↑a) 0)) (2 * r + 2 * (k + n) + 1) (digit (shift u.2 (k + n) ↑b) (k + n))) * f v) n k w
cut_at (x) (w) (hk : k + n + l ≤ m) (f) : run x (mask x (k + n) f) (n + l) k w = if survives x w k then draw x (run x f l (k + n)) n k w else 0
partial_step (x) (w) (hk : k + n < m) (f) : run x (mask x (k + n) f) (n + 1) k w = if survives x w k then draw x (run x f 1 (k + n)) n k w else 0
weighted (x) (w) (hk : k + n ≤ m) (f) : ↑(mass (path x w) (2 * r + 2 * k)) * draw x f n k w = ↑(mass (path x w) (2 * r + 2 * k)) * run x (mask x (k + n) f) n k w
drop_last (x) (w) (hk : k + n < m) (hs : survives x w k) (f) (hf : ∀ v, 0 ≤ (f v).re) : (draw x f (n + 1) k w).re ≤ (run x (mask x (k + n) f) (n + 1) k w).re
drop_paid (x) (w) (hk : k + n < m) (f) (hf : ∀ v, 0 ≤ (f v).re) : have M := mass (path x w) (2 * r + 2 * k); M * (draw x f (n + 1) k w).re ≤ M * (draw x (run x f 1 (k + n)) n k w).re
old_value (hc : p.Coprime R) (x) (w) (hk : k + n < m) (hp : p / 2 + 2 * (n + 1) + 1 ≤ p) (g) (hg : ∀ u a b, g (turn u (k + n) a b) = g u) : have M := mass (path x w) (2 * r + 2 * k); ↑M * draw x g n k w = ↑M * run x (mask x (k + n) g) (n + 1) k w
across {r' k' m' c c' : ℕ} (hc : p.Coprime R) (he : r + k = r' + k') (hk : k + n + 1 = m) (hk' : k' + n = m') (hp : p / 2 + 2 * (n + 1) + 1 ≤ p) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hi' : R ^ (r' + m') * c' ≡ 1 [MOD p ^ (r' + m')]) (y : ℕ) (F G : Path p R → ℂ) (hf : ∀ d, 0 ≤ (F d).re) (hg : ∀ d e, agree d e (2 * (r + k + n)) → G d = G e) : have x := low p R r m c y; have w := words p R r m c y; have M := mass (path x w) (2 * r + 2 * k); (paid p R r m k c y (n + 1) F - paid p R r' m' k' c' y n G).re ≤ (↑M * run x (mask x (k + n) fun z => F (path x z) - G (path x z)) (n + 1) k w).re
exponential (same hypotheses as across up to y) (A Z : Path p R → ℝ) (s : ℝ) (ha : ∀ d e, agree d e (2 * (r + k + n)) → A d = A e) : have x := …; have w := …; have M := …; ((paid p R r m k c y (n + 1) fun d => ↑(Real.exp (s * (A d + Z d)))) - paid p R r' m' k' c' y n fun d => ↑(Real.exp (s * A d))).re ≤ (↑M * run x (mask x (k + n) fun z => have d := path x z; ↑(Real.exp (s * A d) * (Real.exp (s * Z d) - 1))) (n + 1) k w).re
```

Here `(x)`, `(w)`, `(f)`, `(g)` stand for `(x : Lower p R r)`, `(w : Words p R m)`, `(f : Words p R m → ℂ)` and `(g : Words p R m → ℂ)`, with implicit `{p R m k r l n : ℕ} [NeZero p] [NeZero R]`.

### In ordinary mathematics

**Conventions:**
- p, R ≥ 1. Positions are counted in letters; pair k starts at letter 2r + 2k.
- available(c) = p − 1 for bin 0 and p otherwise; used(c) counts the letters in bin c so far.

**Definitions:**
- **room(d,n,h):** the first n letters are legal (nonzero and distinct), and used(c) + h ≤ available(c) for every bin c.
- **rate(d,n,x)** = p/(available − used) in the bin of x if x is nonzero and unused, and 0 otherwise. The subtraction is truncated and x/0 = 0.
- **under(d,n):** every bin has used(c) ≤ ⌊p/2⌋ on the first n letters.
- **density(x,v,k):** the rate of the path's own letter at position 2r+2k, times the rate of its letter at 2r+2k+1, computed with the square already in the history.
- **run:** the free draw. It averages over the same proposal tree as 228's `draw`, with `density` in place of `charge`: no cap kill, and only zero and repeats are refused.
- **survives(x,v,k)** = under at time 2r+2k. **mask(x,k,f)(v)** = f(v) if survives(x,v,k), and 0 otherwise.

**normalized.**
- **Hypotheses:** gcd(p,R) = 1, k + l ≤ m, and room(path(x,w), 2r+2k, 2l).
- **Conclusion:** run of payoff 1 over l pairs = 1.

**retained.**
- **Hypotheses:** gcd(p,R) = 1, k + l ≤ m, a legal and under-cap prefix at 2r+2k, and ⌊p/2⌋ + 2l + 1 ≤ p.
- **Conclusion:** run of payoff 1 = 1.

**at_most_three.** It holds for any letter x.
- **Hypotheses:** j ≤ n < j + 2l, under(d,j), legal(d,n), and 3(⌊p/2⌋ + 2l) ≤ 2p.
- **Conclusion:** rate(d,n,x) ≤ 3.

**last_pair.** It holds for any f.
- **Hypothesis:** k + n < m.
- **Conclusion:** run over n+1 pairs = run over n pairs of the explicit last-pair average (square rate times cube rate, cube after square).

**cut_at.** It holds for any f; there is no coprimality and no spare-count condition.
- **Hypothesis:** k + n + l ≤ m.
- **Conclusion:** run over n+l pairs of mask at k+n of f = [survives at k]·draw over n pairs of (run over l pairs of f, started at k+n).

**partial_step.** It is cut_at with l = 1 (k + n < m).

**weighted.**
- **Hypothesis:** k + n ≤ m.
- **Conclusion:** M·draw_n(f) = M·run_n(mask at k+n of f), with M the starting mass at 2r+2k.

**drop_last.**
- **Hypotheses:** k + n < m, survives at k, and Re f ≥ 0.
- **Conclusion:** Re draw over n+1 pairs of f ≤ Re run over n+1 pairs of (mask at k+n of f).

**drop_paid.** It holds with no survival hypothesis.
- **Hypotheses:** k + n < m and Re f ≥ 0.
- **Conclusion:** M·Re draw_(n+1)(f) ≤ M·Re draw_n(run over 1 pair of f).

**old_value.**
- **Hypotheses:** gcd(p,R) = 1, k + n < m, ⌊p/2⌋ + 2(n+1) + 1 ≤ p, and g unchanged by every turn at position k+n.
- **Conclusion:** M·draw_n(g) = M·run_(n+1)(mask at k+n of g).

**across.** It holds for any natural y.

Hypotheses:
1. gcd(p,R) = 1.
2. r + k = r′ + k′.
3. m = k + n + 1.
4. m′ = k′ + n.
5. ⌊p/2⌋ + 2(n+1) + 1 ≤ p.
6. R^(r+m)·c ≡ 1 (mod p^(r+m)).
7. R^(r′+m′)·c′ ≡ 1 (mod p^(r′+m′)).
8. Re F ≥ 0 everywhere.
9. G depends only on the first 2(r+k+n) = 2q letters.

Conclusion: Re(paid_long(n+1, F) − paid_short(n, G)) ≤ Re(M·run_(n+1)[mask at k+n of (F − G)∘path]).
- The long side is the root y at depth i = r+m with inverse c, run for all n+1 pairs.
- The short side is the same y at depth q with inverse c′.
- The right side uses the long root's x and w and the long starting mass M.
- It is a one-sided inequality on real parts.

**exponential.** The hypotheses of across up to y, with real functions A and Z, A depending only on the first 2q letters, and any real s. It is across with F = e^(s(A+Z)) and G = e^(sA): the right integrand is mask·e^(sA)(e^(sZ) − 1).

### The other public declarations of 236

- **FreeLetter.lean:** `start_room`; `room_eq`; `rate_eq`; `rate_nonneg`; `room_next`; `spare_lower`; `uniform_letter` (rate/p = 1/#spare on spares, else 0, on a legal history); `rate_average` (𝔼_a rate = 1 under room h+1); `growth`; `third` (p ≤ 3·#spare).
- **FreePair.lean:** `density_nonneg`; `pair_room`; `ordered` (density = square rate × cube rate after the square); `first_room`; `pair_average` (the pair average of density = 1 under room 2(l+1)).
- **FreeRun.lean:** `run_le` (monotone on real parts); `separate` (run over n+l pairs = run over n pairs of run over l pairs).
- **Cap.lean:** `previous`; `cap_step`; `cap_rate`; `cap_pair` (old cap × charge = new cap × density); `freeze_cap`; `stop_back`; `pair_gate`.
- **Survive.lean:** `mask_draw` (run_n(mask f) = [survives]·draw_n f); `at_stop`; `past_mask`; `mass_zero` (not under implies mass = 0).
- **OldPayoff.lean:** `run_const`; `unchanged` (run over n+1 pairs = run over n pairs for a payoff invariant under the last turn, under room 2(n+1)); `run_sub`; `room_of_mass`; `increment`.

### Against the notes (`continued-draw/NOTES.md`)

- **§1 (lines 29–78):** room, rate (truncated subtraction, total division, as the notes say), under, density, run, normalized and retained match.
  - at_most_three matches "from u through u+2h−1 if the cap holds at u and 3(⌊p/2⌋+2h) ≤ 2p".
  - "p ≥ 12h suffices" (line 76) is a written consequence, not a Lean statement.
- **§2 (lines 82–116):** cut_at, mask_draw, partial_step, weighted, drop_last and drop_paid match. drop_paid has no survival hypothesis, so it includes starts of mass zero, as stated. The cap time of J_n is 2r+2(k+n) (`mask x (k+n)`).
- **§3 (lines 120–158):** across and exponential match. G's dependence on the first 2q letters is hypothesis `hg`, in agreement form. Each paid uses its own root representative at its own depth and inverse, and the right side uses the long process throughout, as stated.
- **Lines 196–197:** no primality hypothesis occurs anywhere in 236; only gcd(p,R) = 1 where it is used.
- **Hypotheses the notes omit:** none that restricts a range.
- **Quantifier order:** F, G, A, Z and s come after y and all numeric parameters.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29b/logs/` holds 15 logs (13 modules, Check234 and Check236), each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check234.lean`, `Check236.lean`, `local-sha.txt` and `remote-sha.txt`. Two scratch files (a probe listing and a concatenated hash list) were made there during the checks and deleted before the copy; none is left.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.17 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there.
- Nothing of mine is left running on either machine.
- One action was declined: the write of `REPORT.md`. This text is the report instead.

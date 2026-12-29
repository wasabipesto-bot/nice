# Lean compile of pull request 232 (`adjacent-draws`), 2026-12-29

Recorded by the research coordinator at 2026-12-29 00:21 UTC from the text the compile agent returned: the harness declined the agent's own write of this file. The text is unchanged except for this note; the logs, the check file and the two hash lists in this folder were written by the agent and were checked against it (12 logs, every one ending with exit code 0; 43 axiom reports, none outside the three standard axioms; the two hash lists identical).

**Result.** All eleven modules compile unmodified with `-DwarningAsError=true` in `~/research/compile1228d/` on eventeo, on top of the 44 modules already built there. Our `Check232.lean` compiles too.
- Every exit code is 0. No log has a `warning:` or `error:` line, and no log contains `sorry` or `sorryAx`.
- The only matches of `warning|error|sorry` are the header word "warningAsError" and, in `Check232.log`, the name `errorSize`.
- All 43 public theorems use only the standard axioms.
- This report judges no mathematics.

| file | start (UTC) | wall | exit | warnings |
|---|---|---|---|---|
| Match | 00:16:16 | 12.9 s | 0 | 0 |
| Couple | 00:16:31 | 2.3 s | 0 | 0 |
| RootPair | 00:16:35 | 2.1 s | 0 | 0 |
| Shared | 00:16:38 | 2.2 s | 0 | 0 |
| OneLetter | 00:16:42 | 2.2 s | 0 | 0 |
| Both | 00:16:46 | 2.1 s | 0 | 0 |
| Survival | 00:16:49 | 2.3 s | 0 | 0 |
| Sharp | 00:16:53 | 2.1 s | 0 | 0 |
| CompareLaw | 00:16:57 | 2.1 s | 0 | 0 |
| Discrepancy | 00:17:00 | 2.5 s | 0 | 0 |
| MassLoss | 00:17:04 | 2.8 s | 0 | 0 |
| Check232 (ours) | 00:17:23 | 2.2 s | 0 | 0 |

- **Runs:** peak RSS was 2.32–2.38 GiB. Each compile had a foreground call of its own: `onew.sh` inside `timeout 590`, which runs flock on `~/research/pr-lean.lock`, `nice -n 10` and `timeout 540`. There was no wait for the lock.
- **Wake:** eventeo did not answer at 00:14:36. `wake-eventeo` ran once, from 00:14:49 to 00:15:39, and printed "up after 43 s".
- **Hold file:** `keep-up.compile1229a` existed from 00:15:47 to 00:17:47.
- **Power-off:** `off_if_idle.sh` then printed "eventeo powering off 2026-12-29T00:17:47" and exited 0.

## Sources, versions, set-up

- **Working copy:** at `aa04902c`, and `git status` is clean. `git diff f5ff1256 HEAD` over the 44 earlier sources is empty.
- **Before compiling:**
  - `build/` held the 44 module `.olean` files, plus Check228 and Check230.
  - The 44 sources in `src/` had exactly the hashes of `compile-2026-12-28d/eventeo/local-sha.txt` (`cmp` finds them identical).
  - The 37 modules this pull request imports were not recompiled.
  - None of the eleven new files was in `src/` before the copy.
- **Transfer:** the eleven files went over as one tar stream. `eventeo/local-sha.txt` and `remote-sha.txt` are identical.
- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, through the unchanged links; it is the version `reproduce.sh` requires.
- There was no `lake update`, no cache get and no `lake build`.
- **Our check file:** `eventeo/Check232.lean` (e7ed9602…eea0); the copy on eventeo has the same hash. It runs `#print` on 19 definitions, and `#check` and `#print axioms` on all 43 theorems.

| file | lines | sha256 |
|---|---|---|
| Match | 69 | 8aaa598bea85b0257e29c7b23051d42816d1915c1e8b2a753fd05ee7782140f7 |
| Couple | 81 | 92eeab91e1fb42f48ed6925154a7c3f93a4cd00f14dad6d58ff8ab029f0ad206 |
| RootPair | 82 | 64e7c9c04c0407076c2c25f9ef8c2f9747fca31e21a3c3af371af19a7943af41 |
| Shared | 77 | e34e56eccdd22796ac3d000de08876f21759e31c8bc1084bc103c63571889350 |
| OneLetter | 68 | 0149d381b0600ee245a93a0e616bdaf67ab476781067f4faeaa093646d9e4b1e |
| Both | 71 | ab446aa3e618c60b1ec59b3fdb94e93c8cc548169b04bd285176e336e5c527c5 |
| Survival | 80 | 64c9131a51aa360edb5b7b25e4e59db9b98de7e2e160cd61aa720cf7fb24fff6 |
| Sharp | 62 | 90b242f294f53bc98087c6a65c6598b6ca85c36000929300f7f2cd3b2953b3f6 |
| CompareLaw | 63 | 48a001d53b0770ff66c8fc7a723a501f6d9d35e3060f5c1b9978238e64bec60a |
| Discrepancy | 52 | f8a0649b62076bf1553f43ae17e62f9bb4365d1c3c7921bd0aae1422225f79aa |
| MassLoss | 120 | 6499bb2bc8d078a959d76fd66a0aaf2c01830570269dd5dac9e51dfc92fdb680 |
| NOTES.md / check.py / reproduce.sh | 222 / 69 / 53 | 06a45958…56b2 / d3b15c69…eb85 / a60f8272…df7f5 |

**`reproduce.sh`** (read, not run; `check.py` was not run either). It is built like the two of 28d and differs from our set-up as follows.
- **Location and path:** it `cd`s into a Mathlib checkout given as an argument and checks its revision and the Lean version; both match ours. It takes `LEAN_PATH` from `lake env printenv`, with a `mktemp -d` folder first.
- **Where it compiles:** inside the contributed folders.
- **Cache:** a `GET_CACHE=1` branch runs `lake exe cache get`. The notes' "one command" sets it; it was never used here.
- **Guards:** no lock, no `nice`, no time limit and no memory wrapper.
- **What it compiles:** all 37 dependencies first (offset-words, line-energy, bin-signs, projected-draw), then the eleven in our order. We reused our builds of the same hashes instead.
- **Audit and controls:** its `Audit.lean` has 5 `#print`, 6 `#check`, and an axiom report for every line that starts with `theorem` (all 43). It then runs `python3 -B check.py`.

**Scan (rule 5).** All eleven files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`.
- **Hits outside the list:**
  - `noncomputable section` and `open scoped BigOperators Classical` in all eleven files.
  - `omit … in` before several theorems.
  - Kernel `decide` on numeral bounds of l (MassLoss 101–102).
- **Imports:** only local modules (`Indicated`, `RatesLaw` and each other). There is no direct Mathlib import.

**Axioms** (`logs/Check232.log`): 42 theorems use [propext, Classical.choice, Quot.sound], and `same_low` uses [propext, Quot.sound]. There is no other exception, and all named theorems use the three.

## As Lean prints them

Every requested name exists in the namespace `Lumen.Adjacent`. Below, the prefixes `Lumen.Adjacent.`, `Lumen.Law.`, `Lumen.Bins.` and `Lumen.Energy.` are dropped (except one kept `Lumen.Law.drawn`) and line breaks are joined. `{…}` stands for the implicit naturals `{p R r m k r' m' k' n c c' : ℕ} [NeZero p] [NeZero R]`, plus `{j b}` where shown, and `(hi)`, `(hi')` are as in `adjacent`. The full texts are in `logs/Check232.log`.

```
def roll : {p R m : ℕ} → {M : Type} → [inst : AddCommMonoid M] → [Module ℚ≥0 M] → (Words p R m → M) → ℕ → ℕ → Words p R m → M   -- source (Couple 13–16): roll F 0 _ w = F w; roll F (n+1) k w = 𝔼 a b : Fin p, roll F n (k+1) (turn w k a b)
def paid : (p R : ℕ) → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → (Path p R → ℂ) → ℂ := fun p R r m k c y n [NeZero p] [NeZero R] F => ↑(mass (rootPath p R r m c y) (2 * r + 2 * k)) * draw (low p R r m c y) (fun z => F (path (low p R r m c y) z)) n k (words p R r m c y)
def allowed : … x w k => used (path x w) (2 * r + 2 * k) (bin w.1 k) < p / 2 ∧ (used (path x w) (2 * r + 2 * k) (bin w.2 k) + if bin w.1 k = bin w.2 k then 1 else 0) < p / 2
def slack : {p R : ℕ} → [NeZero R] → Path p R → ℕ → ℕ → Prop := fun {p R} [NeZero R] d j n => ∀ (s : Fin R), used d j s + 2 * n ≤ p / 2
def live : … x w k n => roll (fun z => mass (path x z) (2 * r + 2 * (k + n))) n k w
def exceptional : (p R : ℕ) → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → ℝ := fun p R j b a₀ [NeZero p] [NeZero R] => Finset.univ.expect fun h => have d := rootPath p R j 0 b (a₀ + p * ↑h); if bad d j then mass d (2 * j) else 0
helpers: rootPath p R r m c y = path (low p R r m c y) (words p R r m c y); bin w k = offset p R (digit w k); history i d t = filter (fresh d (2 * min i t)) univ; amount p R r m k c y n = (paid p R r m k c y n fun x => 1).re; projected p R r m k c a₀ = (drawn p R r m k c a₀ fun x x_1 => 1).re; fraction d j s = ↑(spare d (2 * j) s).card / ↑p; density p R j = 1 - 2 * ↑j / (↑p * ↑R); bad d j = ∃ s, 1 / 10 ≤ density p R j - fraction d j s; originalMass p R r m c a₀ = (observed p R r m c a₀ fun x x_1 => 1).re; errorSize p R r m k c a₀ = ‖gap p R r m k c a₀ (test ∅)‖
adjacent {p R r m k r' m' k' n c c' : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (he : r + k = r' + k') (hk : k + n + 1 = m) (hk' : k' + n = m') (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hi' : R ^ (r' + m') * c' ≡ 1 [MOD p ^ (r' + m')]) (y : ℕ) (F : (Fin (2 * (r + k + n)) → Letter p R) → ℂ) : (paid p R r m k c y n fun d => F (part d 0 (2 * (r + k + n)))) = paid p R r' m' k' c' y n fun d => F (part d 0 (2 * (r + k + n)))
prefix_law {…} (hc : p.Coprime R) (he : r + k = r' + k') (hk : k + n ≤ m) (hk' : k' + n ≤ m') (hi) (hi') (y : ℕ) (F : Path p R → ℂ) (hf : ∀ (d e : Path p R), agree d e (2 * (r + k + n)) → F d = F e) : paid p R r m k c y n F = paid p R r' m' k' c' y n F
deadlines {…} (hc : p.Coprime R) (he : r + k = r' + k') (hk : k + n + 1 = m) (hk' : k' + n = m') (hi) (hi') (a₀ : ℕ) (F : (ℕ → Finset (Letter p R)) → ℂ) : (Finset.univ.expect fun h => paid p R r m k c (a₀ + p * ↑h) n fun d => F (history (r + k + n) d)) = Lumen.Law.drawn p R r' m' k' c' a₀ fun x w => F (leftAt x w)
both {p R r m k : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (x : Lower p R r) (w : Words p R m) (hk : k < m) : (Finset.univ.expect fun a => Finset.univ.expect fun b => mass (path x (turn w k ↑a ↑b)) (2 * r + 2 * (k + 1))) = if allowed x w k then mass (path x w) (2 * r + 2 * k) else 0
exit_mass {p R r m k n : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (x : Lower p R r) (w : Words p R m) (hk : k + n < m) : live x w k n - live x w k (n + 1) = roll (fun z => if allowed x z (k + n) then 0 else mass (path x z) (2 * r + 2 * (k + n))) n k w
difference {…} (hc) (he : r + k = r' + k') (hk : k + n + 1 = m) (hk' : k' + n = m') (hi) (hi') (y : ℕ) : amount p R r' m' k' c' y n - amount p R r m k c y (n + 1) = live (low p R r m c y) (words p R r m c y) k n - live (low p R r m c y) (words p R r m c y) k (n + 1)
conditional {… j b : ℕ} (hc) (he) (hj : r + k = j) (hk : k + n + 1 = m) (hk' : k' + n = m') (hi) (hi') (hb : R ^ j * b ≡ 1 [MOD p ^ j]) (y : ℕ) : have d := rootPath p R j 0 b y; have z := amount p R r' m' k' c' y n - amount p R r m k c y (n + 1); 0 ≤ z ∧ z ≤ mass d (2 * j) ∧ (slack d (2 * j) (n + 1) → z = 0)
live_eq {p R r m k n : ℕ} [NeZero p] [NeZero R] (hc : p.Coprime R) (x : Lower p R r) (w : Words p R m) (hk : k + n ≤ m) (hs : slack (path x w) (2 * r + 2 * k) n) : live x w k n = mass (path x w) (2 * r + 2 * k)
loss {… j b : ℕ} (hc) (he) (hj : r + k = j) (hk : k + n + 1 = m) (hk' : k' + n = m') (hi) (hi') (hb : R ^ j * b ≡ 1 [MOD p ^ j]) (hl : 3 / 4 ≤ density p R j) (hn : 20 * (n + 1) ≤ p) (a₀ : ℕ) : have z := projected p R r' m' k' c' a₀ - projected p R r m k c a₀; 0 ≤ z ∧ z ≤ exceptional p R j b a₀
observed_loss {… j b : ℕ} (same hypotheses as loss) : originalMass p R r' m' c' a₀ - exceptional p R j b a₀ - (errorSize p R r' m' k' c' a₀ + errorSize p R r m k c a₀) ≤ originalMass p R r m c a₀
depth_step {p R n c c' b : ℕ} [NeZero p] [NeZero R] {q M L E a₀ : ℕ} (hc : p.Coprime R) (hn : 20 * (n + 1) ≤ p) (hl : 3 / 4 ≤ density p R (q - n)) (hm : n ≤ M) (hm' : M ≤ q) (hL : n + 1 ≤ L) (hL' : L ≤ q + 1) (hi : R ^ (q + 1) * c ≡ 1 [MOD p ^ (q + 1)]) (hi' : R ^ q * c' ≡ 1 [MOD p ^ q]) (hb : R ^ (q - n) * b ≡ 1 [MOD p ^ (q - n)]) (hs : errorSize p R (q - M) M (M - n) c' a₀ ^ E ≤ 1 / ↑p ^ q) (ht : errorSize p R (q + 1 - L) L (L - (n + 1)) c a₀ ^ E ≤ 1 / ↑p ^ (q + 1)) : ∃ ε, 0 ≤ ε ∧ ε ^ E ≤ 1 / ↑p ^ q ∧ originalMass p R (q - M) M c' a₀ - exceptional p R (q - n) b a₀ - 2 * ε ≤ originalMass p R (q + 1 - L) L c a₀
fixed_step {p R c c' b : ℕ} [NeZero p] [NeZero R] {q a₀ : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hn : 20 * 801 ≤ p) (hl : 3 / 4 ≤ density p R (q - 800)) (hd : 160900 ≤ q) (hi : R ^ (q + 1) * c ≡ 1 [MOD p ^ (q + 1)]) (hi' : R ^ q * c' ≡ 1 [MOD p ^ q]) (hb : R ^ (q - 800) * b ≡ 1 [MOD p ^ (q - 800)]) (hs : 100 ^ (2000 * 1) ≤ p ^ 3) : ∃ ε, 0 ≤ ε ∧ ε ^ 1000 ≤ 1 / ↑p ^ q ∧ originalMass p R (q - q / 100) (q / 100) c' a₀ - exceptional p R (q - 800) b a₀ - 2 * ε ≤ originalMass p R (q + 1 - (q + 1) / 100) ((q + 1) / 100) c a₀
variable_step {p R n c c' b : ℕ} [NeZero p] [NeZero R] {q A M L a₀ : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hn : 20 * (n + 1) ≤ p) (hl : 3 / 4 ≤ density p R (q - n)) (hn' : 1 ≤ n) (hm : M = q / (100 * (A + 1))) (hL : L = (q + 1) / (100 * (A + 1))) (hd : 2 * n + 7 ≤ M) (hd' : 2 * (n + 1) + 7 ≤ L) (hi : R ^ (q + 1) * c ≡ 1 [MOD p ^ (q + 1)]) (hi' : R ^ q * c' ≡ 1 [MOD p ^ q]) (hb : R ^ (q - n) * b ≡ 1 [MOD p ^ (q - n)]) (hs : 100 ^ (2000 * (A + 1)) ≤ p ^ 3) : ∃ ε, 0 ≤ ε ∧ ε ^ (1000 * (A + 1)) ≤ 1 / ↑p ^ q ∧ originalMass p R (q - M) M c' a₀ - exceptional p R (q - n) b a₀ - 2 * ε ≤ originalMass p R (q + 1 - L) L c a₀
```

## In ordinary mathematics

**Conventions:**
- As in `compile-2026-12-28d/REPORT.md`: p, R ≥ 1 from `NeZero`, b = pR, truncated `−`, and 𝔼 is the uniform average.
- Write i = r + m (the long depth), q = r′ + m′ (the short depth), and j = r + k = r′ + k′.
- V_e at depth a with inverse c means R^a·(c·y^e mod p^a).
- rootPath(r,m,c,y) is the 2(r+m) letters of V₂ and V₃ at depth r+m with inverse c, units first, square before cube.

**Definitions:**
- **roll(F,n,k,w)** is the unweighted average of F over n pairs of independent uniform proposals a, b < p, starting at pair k. Here `turn` adds b^k·R^(m−k)·a to each word.
- **live(x,w,k,n)** is roll of mass(path(x,·), 2r+2(k+n)).
- **paid(r,m,k,c,y,n,F)** = mass(rootPath(r,m,c,y), 2r+2k) times draw_n of F∘path. Here draw is the killed draw of 228, started from the words of y read at depth r+m with inverse c. **It takes n steps, whatever m − k is.**
- **allowed(x,w,k)** says: the square's bin count is < ⌊p/2⌋, and the cube's bin count plus [same bin as the square] is < ⌊p/2⌋. Both counts are on the first 2r+2k letters.
- **slack(d,j,n)** says: every bin count on the first j letters, plus 2n, is ≤ ⌊p/2⌋.
- **exceptional(j,b,a₀)** = 𝔼_{h<p^(j−1)} mass(d,2j)·[d is bad at j], where d = rootPath at depth j with inverse b and upper width 0.
  - "Bad" means some bin s has (1 − 2j/(pR)) − #spare(d,2j,s)/p ≥ 1/10.
  - The denominator is p, also for bin zero.

**adjacent.** It holds for any natural y and any F of the first 2(r+k+n) = 2q letters, with no bound on F.

Hypotheses:
1. gcd(p,R) = 1.
2. r + k = r′ + k′.
3. m = k + n + 1.
4. m′ = k′ + n.
5. R^i·c ≡ 1 (mod p^i).
6. R^q·c′ ≡ 1 (mod p^q).

Conclusion: paid(r,m,k,c,y,n, F∘prefix) = paid(r′,m′,k′,c′,y,n, F∘prefix).
- **The left side is the long root y at depth i with inverse c, stopped after n of its n+1 pairs.**
- **The right side is the same y at depth q with inverse c′, with all n pairs.**
- There is no primality hypothesis.

**prefix_law.**
- **Hypotheses:** (1), (2), k + n ≤ m, k′ + n ≤ m′, (5), (6), and F depends only on the first 2(r+k+n) letters.
- **Conclusion:** the two paid values (n steps each) are equal.

**deadlines.** It holds for any a₀ and any F of the sequence t ↦ (remaining alphabet), under (1)–(6). There is no j ≥ 1, no primality and no condition on a₀.
- **Left side:** 𝔼_{h<p^(r+k−1)} of paid at the long depth i, with inverse c, n steps, root a₀ + ph and payoff F(history_q).
  - history_q(t) is the set of nonzero letters unused in the first 2·min(q,t) positions.
- **Right side:** **literally `Lumen.Law.drawn p R r' m' k' c' a₀ (fun x w => F (leftAt x w))`.**
  - This is 228's drawn at the short depth q with inverse c′ and k′ kept pairs.
  - Its roots range over h < p^(r′+k′−1) = p^(j−1) and are read with c′.

**both.**
- **Hypotheses:** (1), k < m, any x and w.
- **Conclusion:** 𝔼_{a,b<p} of the mass after the pair = the mass before it if allowed(x,w,k), and 0 otherwise.

**exit_mass.**
- **Hypotheses:** (1) and k + n < m.
- **Conclusion:** live(n) − live(n+1) = roll over n pairs of [not allowed at k+n]·mass.

**difference.**
- **Hypotheses:** (1)–(6), any y.
- **Conclusion:** amount_short(n) − amount_long(n+1) = live(n) − live(n+1).
- Both lives are on the long root's x and words (depth i, inverse c).

**conditional.**
- **Hypotheses:** (1)–(6), j = r + k, R^j·b ≡ 1 (mod p^j), any y.
- **Conclusion:** with d = rootPath(j,0,b,y) and Z as in difference: 0 ≤ Z ≤ mass(d,2j), and Z = 0 if slack(d,2j,n+1).
- The bound uses depth j with inverse b.

**live_eq.**
- **Hypotheses:** (1), k + n ≤ m, and slack(path(x,w), 2r+2k, n).
- **Conclusion:** live(n) = mass(path(x,w), 2r+2k).

**loss.**
- **Hypotheses:** (1)–(6), j = r + k, an inverse b at depth j, 1 − 2j/(pR) ≥ 3/4, 20(n+1) ≤ p, any a₀.
- **Conclusion:** let Z = projected(short: r′,m′,k′,c′) − projected(long: r,m,k,c). Then 0 ≤ Z ≤ exceptional(j,b,a₀).
- Each `projected` is the real part of 228's drawn with payoff 1: the killed draw to the end.

**observed_loss.**
- **Hypotheses:** those of loss.
- **Conclusion:** ν_q(1) − E_j − (e_q + e_i) ≤ ν_i(1).
- Here ν is `originalMass` (228's observed with payoff 1), and e is `errorSize` = |gap(test ∅)| at (r′,m′,k′,c′) and at (r,m,k,c).

**depth_step.**
- **Hypotheses:**
  - (1), 20(n+1) ≤ p, density(q−n) ≥ 3/4;
  - n ≤ M ≤ q and n+1 ≤ L ≤ q+1;
  - inverses c (depth q+1), c′ (depth q) and b (depth q−n);
  - any E, and the two error bounds as hypotheses: the short error's E-th power ≤ p^(−q), the long error's ≤ p^(−(q+1)).
- **Conclusion:** there is ε ≥ 0 with ε^E ≤ p^(−q) and ν_q(width M) − E_(q−n) − 2ε ≤ ν_(q+1)(width L).

**fixed_step.**
- **Hypotheses:**
  - p prime, p ≥ 5; a₀ < p and coprime to p; gcd(p,R) = 1; R² ≤ p^15;
  - 20·801 ≤ p, density(q−800) ≥ 3/4 and q ≥ 160900;
  - the three inverses (depths q+1, q and q−800);
  - 100^2000 ≤ p³.
- **Conclusion:** as depth_step, with n = 800, widths ⌊q/100⌋ and ⌊(q+1)/100⌋, and ε^1000 ≤ p^(−q).

**variable_step.** As fixed_step, with these changes:
- R ≤ p^A in place of R² ≤ p^15;
- any n ≥ 1, with 20(n+1) ≤ p and density(q−n) ≥ 3/4;
- M = ⌊q/(100(A+1))⌋ and L = ⌊(q+1)/(100(A+1))⌋, with 2n + 7 ≤ M and 2(n+1) + 7 ≤ L;
- the inverse b at depth q−n, and 100^(2000(A+1)) ≤ p³.

Conclusion: ε^(1000(A+1)) ≤ p^(−q).

## The other public declarations

- **Match.lean:** `exposed` (definition: u + b^r·(w mod b^k)); `Related` (structure: equal depth, both `fits`, equal exposed); `expose_next`; `permute` (a bijection of [0,p) that matches the next proposals; it needs gcd(p,R) = 1); `keep`.
- **Couple.lean:** `agree` (definition); `longer`; `couple` (equality of two rolls under Related and agreement, for payoffs equal on agreeing paths); `stopped` (the roll of an endpoint-weighted F = the prefix mass times draw).
- **RootPair.lean:** `rootPath` (definition); `same_low` (V_e at the two depths are congruent mod b^j); `begin_at`; `begin_related`; `root_agree` (the two root paths agree on 2j letters); `common`.
- **Shared.lean:** `history` (definition); `history_eq`.
- **OneLetter.lean:** `nonneg` (mass ≥ 0); `odds_average` (𝔼_a odds = [count < ⌊p/2⌋] on a legal history); `one_letter`.
- **Both.lean:** `next_count`; `bin` (definition); `after_square`; `last_slot`.
- **Survival.lean:** `slack_after`; `live_step`; `live_nonneg`; `live_decr`; `live_le` (live ≤ the starting mass).
- **Sharp.lean:** `roll_real`; `actual_live` (paid of 1 = live); `controlled` (0 ≤ loss ≤ mass, and the loss is 0 under slack).
- **CompareLaw.lean:** `amount`, `projected` (definitions); `average` (projected = 𝔼 over roots of amount, with j = r + k and m = k + n).
- **Discrepancy.lean:** `fraction`, `density`, `bad` (definitions); `test_bin`; `enough` (legal, density ≥ 3/4, 20n ≤ p and not bad imply slack).
- **MassLoss.lean:** `originalMass`, `errorSize` (definitions); `absolute` (|ν(1) − projected| ≤ errorSize).

## Against the notes (`adjacent-draws/NOTES.md`)

- **Lines 12–33:** these match.
  - c and c′ are inverses of R^i and R^q at depths i = j+n+1 and q = j+n (hypotheses hi and hi′).
  - y is any natural.
  - Each side reads its root at its own depth with its own inverse, and r, m may differ from r′, m′.
- **`adjacent` (lines 35–40):** F is a function of the first 2q letters, as stated.
  - The long side stops after n pairs: paid with n steps, while m = k + n + 1. The short side runs all n.
  - Both sides use the same y, not a depth-j representative.
- **`deadlines` (lines 42–49):** the right side is literally `Lumen.Law.drawn` at (r′, m′, k′, c′) with `leftAt`, as the notes say.
  - The notes' "as used for j ≥ 1" is not a hypothesis: there is no j ≥ 1 in Lean.
  - The left side is an average of `paid` at the long depth with inverse c. It is not a `drawn` of the long depth, which would draw n+1 pairs.
- **`conditional` (lines 113–121):** M_j and the counts are taken on rootPath(j,0,b,y), for any b with R^j·b ≡ 1 (mod p^j), as stated. `difference` itself works with the long root's words (inverse c).
- **`loss` and `exceptional` (lines 125–143):** these match: the whole bin p is in the denominator, with λ_j ≥ 3/4 and 20(n+1) ≤ p. The inclusion in {D_j ≥ 1/10} is not in Lean, as the notes say.
- **`observed_loss`, `depth_step` and the table (lines 145–172):** these match.
  - The long error's bound p^(−(q+1)) is used only as p^(−q).
  - `fixed_step` fixes n = 800 and also needs 20·801 ≤ p and density(q−800) ≥ 3/4; these are the notes' "two slack hypotheses".
  - No equality of the two floors is required, as stated.
- **Hypotheses the notes omit:** none that restricts a stated range.
- **Quantifier order:** F comes after y (`adjacent`) or after a₀ (`deadlines`); a₀ is last in `loss` and `observed_loss`; ε is existential after all parameters.
- **Axiom audits:** the 43 of line 221 are our 43.

## Files and conduct

- **Logs:** `contrib-checks/compile-2026-12-29a/logs/` holds the 12 logs, each ending with its `rc` line.
- **Our files:** `eventeo/` holds `Check232.lean`, `local-sha.txt` and `remote-sha.txt`.
- **REPORT.md:** this file (see the note at its top).
- On eventeo I wrote only in `~/research/compile1228d/` (`src/`, `build/`, `logs/`, `mine/`) and my hold file.
- ivory's load1 was 0.32 at the start. Nothing was computed on ivory, and nothing was written under `/tmp` there. A scratch probe file in the new `eventeo/` folder was deleted after use.
- Nothing of mine is left running on either machine.
- One action was declined: the write of `REPORT.md`. This text is the report instead.

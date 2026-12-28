# Lean compile of pull requests 223 and 225 (2026-12-28, third batch)

*Recorded by the research coordinator at 12:55 UTC from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged in wording. The coordinator checked the 27 logs
against it before recording (every exit code 0; no warning, error or `sorry` line other than the header word and
the names `error`, `word_error`, `wide_error` in printed statements; 74 and 44 axiom reports, none outside propext,
Classical.choice, Quot.sound; the hash lists of the two machines agree and match the merged files).*

**Result.** All twenty-five files compile unmodified with `-DwarningAsError=true`: the two dependencies `Lifts` and `Lines`, the thirteen modules of 223, and the ten of 225. Our two check files compile too.
- Every compile exits 0 with 0 warnings and 0 errors. No log contains `sorry` or `sorryAx`.
- `grep -ciE 'warning|error|sorry'` gives 1 per log, the header word "warningAsError". The exception is `Check223.log`, with 14: the other 13 matches are the identifier `Lumen.Energy.error` in printed statements.
- Every one of the 118 public theorems uses only standard axioms (list below).
- This report judges no mathematics.

| file | PR | start (UTC) | wall | peak RSS | exit | warnings |
|---|---|---|---|---|---|---|
| Lifts / Lines | dep. | 12:41:30 / 12:41:44 | 9.9 / 1.8 s | 1.79 / 1.81 GiB | 0 | 0 |
| Energy / Directions / Compare / Starts | 223 | 12:41:49 / :57 / 12:42:03 / :09 | 4.7 / 2.8 / 2.6 / 2.4 s | 2.34–2.36 GiB | 0 | 0 |
| Projection / Larger / Boxes / Reindex | 223 | 12:42:15 / :21 / :27 / :33 | 2.3 / 2.4 / 2.3 / 2.3 s | 2.34–2.35 GiB | 0 | 0 |
| Joint / Cost / Bound / Ranges / Original | 223 | 12:42:39 / :44 / :51 / :58 / 12:43:04 | 2.2 / 3.6 / 2.8 / 3.0 / 4.0 s | 2.35–2.38 GiB | 0 | 0 |
| Split / Rows / Weights / Letters / Transfer | 225 | 12:43:12 / :18 / :24 / :30 / :35 | 2.2 / 2.8 / 2.1 / 2.1 / 2.3 s | 2.34–2.35 GiB | 0 | 0 |
| Offsets / Mixture / Deadlines / Bridge / Timed | 225 | 12:43:41 / :46 / :52 / :58 / 12:44:04 | 2.0 / 2.4 / 2.3 / 2.4 / 2.3 s | 2.33–2.36 GiB | 0 | 0 |
| Check223 / Check225 (ours) | — | 12:44:42 / 12:44:48 | 2.3 / 2.1 s | 2.32 / 2.33 GiB | 0 | 0 |

Each start and end time is a `date -u` line of the file's log. Every compile had a tool call of its own. There was no measurable wait for the lock.
- **Wake:** eventeo did not answer at 12:39:57. `wake-eventeo` ran once, from 12:40:08 to 12:41:00, and printed "eventeo up after 45 s".
- **Hold file:** `keep-up.compile1228c` existed from 12:41:05 to 12:45:26.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off" at 12:45:26 and exited 0. No process of mine was running before it.

## Source, hashes, versions

- **Working copy:** at `321e38dd`, and `git status` is clean.
  - `git diff c4125085 HEAD -- contrib/lumen/` is empty, so the files are as merged.
  - `git diff cd549621 HEAD -- contrib/lumen/line-energy` is also empty; that is the revision 225 cites.
- **Transfer:** the 25 files went into one flat `src/` on eventeo as a tar stream. Their 25 sha256 values agree on both machines (`eventeo/local-sha.txt`, `eventeo/remote-sha.txt`).
- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, read with a read-only `git rev-parse` in the linked package.
- Both versions are the ones the two `reproduce.sh` require (their lines 6–7 and 15–16).

| file | lines | sha256 |
|---|---|---|
| offset-words/Lifts.lean | 61 | 52322804cee7a3d5aa82a39bcdb1e0c75dc224f4ca939dc3bd64f75ee3ed6a51 (= 27e report) |
| offset-words/Lines.lean | 66 | e0ef6d554d26dabb024640c4d05db482d3699ff2b4cc8ddde54af28f609c4772 (= 27e report) |
| line-energy/Energy | 153 | ead3c18b8f2cd598a3a96e1f9342d22a39d0513a5bce9cbd87e5f6e2b2369d39 |
| Directions | 143 | b9ebdb909f174c20632368c9c73dc940fb818b86693bad0051963d1a8f5f3897 |
| Compare | 91 | c1133818590c703191d5b2b730d3d54c8332137ae0044055c39b15716707de62 |
| Starts | 106 | 4d0ce4465a786a8c1905982089d2ce78e759f4ce893cf65f1d4f7877290b7f01 |
| Projection | 84 | a61e0a684f16b72640a0b07f2ce452e61b488cc97d75c77d6044a0415c398b40 |
| Larger | 110 | e1895c0ea4b003fa01c5801fbf2f074b999bb8e6b991bfcd05cea749a5e449ee |
| Boxes | 127 | 1f74cb96de668158d5e645f9378c4deb7851c51d715fee0acfdb85e59c9faa68 |
| Reindex | 87 | 43e8d650fe2ef659fdf281913b6770fa529f1db56e94ece6451895b734b107b7 |
| Joint | 62 | 77fbb29bc09229a9d41bc0c6bc90df4c14dc3b49406f18e515b31738e56aa7ed |
| Cost | 65 | 3920b59fb4ea377b220d2a48977e135f15dcf398b7cc914b44542a655b0630d4 |
| Bound | 64 | a91ed6ae85d9aa0be1806aadc9df5040231535a798bcece280d8669a8317e030 |
| Ranges | 74 | bb83c36ac4a38c0aba086f3a8dd12c05377bee2631ddd12f18a2a4d008c0b08c |
| Original | 216 | 73618fe06f5c83ac280df7a231311b60f77584dfbb26c37a0b15195bdf7f5ae7 |
| line-energy NOTES.md / check.py / reproduce.sh | 250 / 69 / 49 | 19717833…f30341 / 1e16f7ac…17aa / bf08e848…e9ee |
| bin-signs/Split | 83 | 905a1e7eb8c96d7fc432b136f7512ba99db620ace7426568e0cdc1bad1742124 |
| Rows | 106 | a8b8fee0c8a96ca6adccb8f3c7805a9c6c884ed4fa7ede91897e73d30147fcf7 |
| Weights | 77 | 1daf4f364ebd5f4cd643b4ce84f1c80d998026bbd43827ffd239c84623f6c4b1 |
| Letters | 80 | 2107a9c2c3c35b8b2bf2c9d5bc71fb33e9be68144ecb4ead2f7ed0e4e9d7539d |
| Transfer | 74 | 2fe8305927e99c7fdeba281bef27a1d81e91972e933ebbee10c425f6eeaf4abe |
| Offsets | 37 | 8ef7cb966d253e1e35c0aed3839f29d1d9f1b4ad5322a2ae9547df9de4a1c011 |
| Mixture | 107 | 0ceb87c0cd48abbb58de21d3c10deb6143b792fd337b92c119c6bf4779205518 |
| Deadlines | 65 | e3fabae2ef5887566cf4dbf93a6c2a11a3aca5d40c551be278059f96124fe18f |
| Bridge | 122 | d0e3338293b8140a04859083271c72d7eda0c74f71ca84becfc667a9dfaf6abc |
| Timed | 95 | 7aa51d2241f214460b93b844f7bf234935088338d5ec3a46dd2f648b0f5e186a |
| bin-signs NOTES.md / check.py / reproduce.sh | 292 / 144 / 86 | e77b9ec7…69a21 / 5e26ac9d…c9d4ee / 49cc8aff…0c49 |

## Set-up

- **Copies:** the new directory `compile1228c` under `research/` on eventeo holds seven files copied from `compile1228b`: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`. `cmp` finds all seven identical.
- **Links:** the ten `.lake/packages` links were copied with `cp -P`. Every `readlink` target equals the original's, and none dangles.
- **Command:** one module per call, with `onew.sh` inside `timeout 590`. It runs `flock …/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`, with `build/` first on `LEAN_PATH`.
  - All 25 outputs go into one `build/`, so the flat imports (`import Energy`, `import Original`) resolve.
  - There was no `lake update`, no cache get and no `lake build`.
  - `Pinned` was not made, because nothing imports it.
- **Our check files:** `eventeo/Check223.lean` (b0361771…d086) and `Check225.lean` (ee3e4a87…8913). The copies on eventeo have the same hashes.
  - They run `#check` and `#print axioms` on all 74 (223) and 44 (225) public theorems.
  - Names are fully qualified, because the two namespaces share `transfer`, `centered`, `joint` and `decay`.
  - They `#print` 16 and 26 definitions respectively.
- **Scripts:** `eventeo/onew.sh` (670fd6e5…3ea8) and `wrap.py` (f0367164…1b8c) are unchanged copies.

**The two `reproduce.sh`** (read, not run; `check.py` was not run either). They differ from our set-up as follows:
- **Location and path:** they `cd` into a Mathlib checkout given as an argument and check its revision and the Lean version; both are the same as ours. They take `LEAN_PATH` from `lake env printenv LEAN_PATH` in that checkout, with a `mktemp -d` folder first. Ours is the fixed `leanpath.txt` with `build/` first.
- **Where they compile:** inside the contributed folders (`offset-words/`, `line-energy/`, `bin-signs/`), with `-o` into the temporary folder. We compile from a flat copy.
- **Cache:** both have an optional `GET_CACHE=1` branch that runs `lake exe cache get` on the imported Mathlib modules. The 223 notes (line 239) recommend it on first use. We never fetch.
- **Guards:** they use no lock, no `nice`, no time limit and no memory wrapper. They use the same `-DwarningAsError=true`.
- **223:** compiles Lifts, Lines, then the thirteen modules in our order. Its `Audit.lean` prints `words`, `redraw` and `original`, and checks and prints the axioms of six theorems. It then runs `python3 -B check.py`.
- **225:** uses a different order.
  - It compiles the eight standalone modules Split…Deadlines first.
  - Its `Audit.lean` has four `#print`, three `#check` and four axiom reports.
  - Only if it finds a line-energy directory (the second argument, by default the sibling folder) does it go on. It then compiles Lifts, Lines, the thirteen of 223, Bridge and Timed, and runs `Combined.lean` (seven axiom reports). Otherwise it says the composition is skipped.
  - It then runs `check.py`.
  - That makes eleven axiom reports, as the notes say. We print every public theorem.

## Scan (rule 5)

All 25 files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`, `#print`.
- **Hits outside the list:**
  - `noncomputable section` in every new file (not in `Lifts` or `Lines`).
  - Kernel `decide`: on `6 = 2*3`, `0 < 2` and `0 < 3` (Directions 126–130); on `17 = 2+15` (Ranges 15); on `0 < 3` and `0 < 2` (Lifts 17–18, as in the 27e report).
  - `open scoped Classical` in Letters, Transfer, Deadlines and Bridge.
- Each file has a contributor header comment. Imports are only Mathlib and the 25 files themselves.

**Conventions:**
- Variables are naturals unless said otherwise. `−` is truncated subtraction and `/` is floor division; in ℝ, x/0 = 0.
- b = pR. 𝔼 is the uniform average over a finite type.
- Elements of ℤ/N are read through `.val`, in [0, N).
- `[NeZero p] [NeZero R]` mean p ≥ 1 and R ≥ 1.
- s(j) := (pR)^k·R^(m−k)·j mod b^m (`offsetStep`).
- V_e(y) := R^(r+m)·(c·y^e mod p^(r+m)) (`rep`), and W(y) := `words`.

## Pull request 223 (namespace `Lumen.Energy`; every requested name exists there)

**Axioms** (`logs/Check223.log`): all 74 theorems use only standard axioms.
- 66 use [propext, Classical.choice, Quot.sound].
- `spec` uses [propext].
- `rawSpan`, `transversal`, `exact_label`, `identify`, `wide_budget`, `period` and `pack` use [propext, Quot.sound].
- All nine named statements use the three.

### As Lean prints them (line breaks joined, `Lumen.Energy.` dropped)

```
def words : (p R : ℕ) → ℕ → (m : ℕ) → ℕ → ℕ → Words p R m := fun p R r m c y => (↑(rep p R (r + m) c 2 y / (p * R) ^ r), ↑(rep p R (r + m) c 3 y / (p * R) ^ r))
def redraw : (p R m : ℕ) → ℕ → [NeZero p] → (Words p R m → ℂ) → Words p R m → ℂ := fun p R m k [NeZero p] f w => Finset.univ.expect fun a => Finset.univ.expect fun b => f (w + (offsetStep p R m k ↑a, offsetStep p R m k ↑b))
def original : (p R : ℕ) → ℕ → (m : ℕ) → ℕ → ℕ → ℕ → [NeZero p] → (ℕ → ℂ) → (Words p R m → ℂ) → ℂ := fun p R r m k c a₀ [NeZero p] G f => Finset.univ.expect fun h => have y := a₀ + p * ↑h; have w := words p R r m c y; G (y % p ^ r) * (f w - redraw p R m k f w)
rate400 {p R a₀ c : ℕ} [NeZero p] [NeZero R] {i l : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hl : 1 ≤ l) (hl' : l ≤ 801) (hd : 160900 ≤ i) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (G : ℕ → ℂ) (hG : ∀ (x : ℕ), ‖G x‖ ≤ 1) (f : Words p R (i / 100) → ℂ) (hf : ∀ (w : Words p R (i / 100)), ‖f w‖ ≤ 1) : ‖original p R (i - i / 100) (i / 100) (i / 100 - l) c a₀ G f‖ ^ 400 ≤ 1 / ↑p ^ i
rate4000 {p R a₀ c : ℕ} [NeZero p] [NeZero R] {i l : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ 9) (hl : 1 ≤ l) (hl' : l ≤ 1130) (hd : 2267000 ≤ i) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (G : ℕ → ℂ) (hG : ∀ (x : ℕ), ‖G x‖ ≤ 1) (f : Words p R (i / 1000) → ℂ) (hf : ∀ (w : Words p R (i / 1000)), ‖f w‖ ≤ 1) : ‖original p R (i - i / 1000) (i / 1000) (i / 1000 - l) c a₀ G f‖ ^ 4000 ≤ 1 / ↑p ^ i
rateA {p R m a₀ c : ℕ} [NeZero p] [NeZero R] {i l A : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hm : m = i / (100 * (A + 1))) (hl : 1 ≤ l) (hd : 2 * l + 7 ≤ m) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (G : ℕ → ℂ) (hG : ∀ (x : ℕ), ‖G x‖ ≤ 1) (f : Words p R m → ℂ) (hf : ∀ (w : Words p R m), ‖f w‖ ≤ 1) : ‖original p R (i - m) m (m - l) c a₀ G f‖ ^ (400 * (A + 1)) ≤ 1 / ↑p ^ i
word_error {p R k r m c : ℕ} [NeZero p] [NeZero R] {a : ℕ} (hp : Nat.Prime p) (hp' : 3 < p) (hm : 0 < m) (hr : m ≤ r) (hc : c.Coprime p) (ha : a.Coprime p) (hB : (p * R) ^ m * p ^ k ≤ p ^ (((r + m) / 2 - m) / 5)) : (error fun t z => words p R r m c (a + p ^ m * ↑t + p ^ r * ZMod.val z)) ≤ 22 / ↑p ^ k
wide_error {p R r m c : ℕ} [NeZero p] [NeZero R] {A a : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a.Coprime p) (hc : c.Coprime p) (hR : R ≤ p ^ A) (hm : 0 < m) (h : 100 * (A + 1) * m ≤ r + m) : (error fun t z => words p R r m c (a + p ^ m * ↑t + p ^ r * ZMod.val z)) ^ 20 ≤ 1 / ↑p ^ (r + m)
projection_bound {p R k r m c a₀ : ℕ} [NeZero p] [NeZero R] (hp : Nat.Prime p) (hp' : 3 < p) (ha : a₀.Coprime p) (hc : p.Coprime R) (hr : m ≤ r) (hk : k < m) (hi : R ^ (r + m) * c ≡ 1 [MOD p ^ (r + m)]) (hB : (p * R) ^ m * p ^ k ≤ p ^ (((r + m) / 2 - m) / 5)) (G : ℕ → ℂ) (hG : ∀ (x : ℕ), ‖G x‖ ≤ 1) (f : Words p R m → ℂ) (hf : ∀ (w : Words p R m), ‖f w‖ ≤ 1) : ‖correl p R r m k c a₀ G f‖ ^ 2 ≤ 89 / ↑p ^ k
```

The printed forms hide some index types. From the sources:
- In `original`, h ranges over `Fin (p^(r+m−1))`.
- In `redraw`, a and b range over `Fin (p^(m−k))`.
- In `word_error`, t ranges over `Fin (p^(r−m))` and z over ℤ/p^m.
- `Words p R m` = ℤ/b^m × ℤ/b^m.

### In ordinary mathematics

**Definitions:**
- **words(p,R,r,m,c,y)** = (⌊V₂(y)/b^r⌋ mod b^m, ⌊V₃(y)/b^r⌋ mod b^m), with V_e(y) = R^(r+m)·(c·y^e mod p^(r+m)).
- **redraw(p,R,m,k,f,w)** = the average over 0 ≤ a, b < p^(m−k) of f(w + (s(a), s(b))), where s(j) = b^k·R^(m−k)·j mod b^m. The two indices are independent.
- **original(p,R,r,m,k,c,a₀,G,f)** = the average over 0 ≤ h < p^(r+m−1) of G(y mod p^r)·(f(W(y)) − redraw(f)(W(y))), where y = a₀ + p·h.

**rate400.** It holds for all naturals p, R, a₀, c, i and l. Write m = ⌊i/100⌋.

Hypotheses:
1. R ≥ 1.
2. p is prime.
3. p ≥ 5.
4. gcd(a₀,p) = 1.
5. a₀ < p.
6. gcd(p,R) = 1.
7. R² ≤ p^15.
8. 1 ≤ l ≤ 801.
9. i ≥ 160900.
10. R^i·c ≡ 1 (mod p^i).
11. G: ℕ → ℂ is any function with |G| ≤ 1 everywhere.
12. f: (ℤ/b^m)² → ℂ is any function with |f| ≤ 1.

Conclusion, with r = i − m and k = m − l: |original(p,R,r,m,k,c,a₀,G,f)|^400 ≤ p^(−i).

**rate4000.** As rate400, with three changes: (7) becomes R ≤ p^9, (8) becomes 1 ≤ l ≤ 1130, and (9) becomes i ≥ 2267000. Here m = ⌊i/1000⌋ and the exponent is 4000.

**rateA.** It holds for all naturals p, R, m, a₀, c, i, l and A.
- **Hypotheses:** (1)–(6) and (10)–(12) of rate400, and also:
  - R ≤ p^A;
  - m = ⌊i/(100(A+1))⌋;
  - l ≥ 1;
  - 2l + 7 ≤ m.
- **Conclusion:** |original(p,R,i−m,m,m−l,c,a₀,G,f)|^(400(A+1)) ≤ p^(−i).
- A = 0 is allowed. There is no other upper bound on l and no explicit depth cutoff; 2l + 7 ≤ m forces i ≥ 900(A+1).

**word_error.** It holds for all p, R, k, r, m, c and a. Write d = ⌊(⌊(r+m)/2⌋ − m)/5⌋.

Hypotheses:
1. R ≥ 1.
2. p is prime.
3. p > 3.
4. 0 < m ≤ r.
5. gcd(c,p) = 1.
6. gcd(a,p) = 1.
7. b^m·p^k ≤ p^d.

Conclusion: take t uniform in [0, p^(r−m)) and z uniform in [0, p^m). Then the sum over all w ∈ (ℤ/b^m)² of |P(W(a + p^m t + p^r z) = w) − b^(−2m)| is at most 22/p^k.

No CRT condition on c and no gcd(p,R) = 1 is assumed.

**wide_error.** It holds for all p, R, r, m, c, A and a.

Hypotheses:
1. R ≥ 1.
2. p is prime.
3. p ≥ 5.
4. gcd(a,p) = gcd(c,p) = 1.
5. R ≤ p^A.
6. m > 0.
7. 100(A+1)m ≤ r + m.

Conclusion: (the same sum)^20 ≤ p^(−(r+m)).

**projection_bound.** It holds for all p, R, k, r, m, c and a₀. Write d as above.

Hypotheses:
1. R ≥ 1.
2. p is prime.
3. p > 3.
4. gcd(a₀,p) = 1.
5. gcd(p,R) = 1.
6. m ≤ r.
7. k < m.
8. R^(r+m)c ≡ 1 (mod p^(r+m)).
9. b^m·p^k ≤ p^d.
10. G and f are bounded by 1, as in rate400.

Conclusion: |correl|² ≤ 89/p^k.
- correl is the average over v < p^(m−k−1), i < p^k, t < p^(r−m) and z ∈ ℤ/p^m of G(ρ + p^m t)·((f − refresh-average of f)(W(ρ + p^m t + p^r z))), where ρ = a₀ + p(i + p^k v).
- correl equals `original` by `alignment` when a₀ < p, m ≤ r and k < m. `projection_bound` itself does not need a₀ < p.

### The other public declarations (from `Energy.lean` to `Original.lean`)

**Energy.lean:**
- `avg d f w` = 𝔼_z f(w + d z). `residual` = f − avg.
- `translate`, `commute`, `fixed`: basic identities of `avg`.
- `killed`: the avg of a residual is 0.
- `vanish`: if every r(a) ∈ im d + im e, then avg_d avg_e residual_r = 0.
- `dot f g` = 𝔼 Re(f·ḡ). `square`, `pos`, `symmetry`, `subleft`, `sumleft`, `expand`: identities of `dot`.
- `swap`: avg is self-adjoint. `diagonal`: the matching identity.
- `contraction`: ‖residual‖ ≤ ‖f‖.
- `bessel`: Bessel's inequality for orthogonal projections.
- `localized`: if for i ≠ j every r(a) = d_i(x) + d_j(y), then Σ_i 𝔼|avg_{d_i}(residual_r f)|² ≤ 𝔼|f|².
- `block`: the same sum is ≤ 1 when |f| ≤ 1.

**Directions.lean:**
- `RingP p m` = ℤ/p^m. `Words` = ℤ/b^m × ℤ/b^m.
- `embed`: multiplication by R^m from ℤ/p^m into ℤ/b^m; `embed_nat` evaluates it.
- `line p R m c a z` = (embed(2c a z), embed(3c a² z)).
- `refresh` = (embed(p^k t₁), embed(p^k t₂)).
- `root p k a₀ v u` = a₀ + p(u + p^k v).
- `gap`: 0 < d < p^k implies p·d ∣ p^k in ℤ/p^m. `diff_dvd`, `root_coprime`, `raw`, `grid`: helpers.
- `rawSpan`: if c, a, b and 6 are units and (b − a) ∣ p^k, then grid ⊆ im raw_a + im raw_b. `span`: the same statement in word space.
- `six`: 6 is a unit for prime p > 3.
- `directions`: the spanning statement for the lines of two distinct roots of one block, with c and a₀ coprime to p.

**Compare.lean:**
- `triangle`, `jensen`.
- `mass B w` = P(B = w). `error B` = Σ_w |mass − 1/|W||.
- `transfer`: 𝔼 q(B) ≤ 𝔼_W q + 4·error, if |q| ≤ 4.
- `bound`: |avg residual|² ≤ 4.
- `one_line`: the one-line form of `compare`.
- `compare`: |𝔼 G·residual|² ≤ 1/|I| + 4·𝔼_i error.

**Starts.lean:**
- `covers`, `flat`, `centered`: the covering condition and two averaging identities.
- `restriction`: for injective shifts and q ≥ 0, 𝔼_a q(w + δa) ≤ |W|/|J|·𝔼 q.
- `spread`: the hit rate is ≤ Re 𝔼f + √(|W|/|J|·𝔼|f|²/|I|).

**Projection.lean:**
- `rep`, `words`: the definitions above.
- `spec`: V_e ≡ y^e (mod p^i).
- `actual`: W(a + p^m t + p^r z) = W(a + p^m t) + line(a)(z). It needs p, R ≥ 1, gcd(p,R) = 1, m ≤ r and the CRT condition.
- `sample`: the word at one point of a block. `boxes`: the error of one block.
- `projected`: |correl|² ≤ p^(−k) + 4·𝔼_{v,i} boxes. It needs p prime > 3, k < m, and the hypotheses of `actual`.

**Larger.lean:**
- `Pair`, `small`, `transversal`: the larger grid and its coset representatives.
- `atRoot p m e a v i` = a + p^m(i + p^e v).
- `larger_span`: the spanning statement for the larger grid.
- `top` = (⌊c y²/p^r⌋, ⌊c y³/p^r⌋) mod p^H.
- `high_line`: the high coordinates move on a line (needs H ≤ r).

**Boxes.lean:**
- `cell N B t` = ⌊B(t mod N)/N⌋. `band`, `enlarge`, `target`, `rectangle`, `flag`, `means`: the box and its enlargement.
- `area`: the rectangle has at most (⌊M/B⌋ + D + 2)² points.
- `covered`: a hit lies in the enlarged rectangle after any small translation.
- `upper p H K m B` = μ + √(M²/D²·μ/p^(K−m)), with μ = (⌊M/B⌋+D+2)²/M², M = p^H and D = p^K.
- `box`: each box's mass is ≤ upper.

**Reindex.lean:**
- `radix`, `units`, `split_at`: reindexing identities.
- `both_splits`: the two splittings of the lift.
- `exact_label`, `coords`: the digit label of a word.
- `identify`: coords(W(y)) = target.

**Joint.lean:**
- `l1`: error ≤ 2(|W|·C − 1) if every mass is ≤ C.
- `joint`: error ≤ 2(b^(2m)·upper − 1), given m ≤ K ≤ H ≤ L and L + H = r + m.

**Cost.lean:**
- `numeric`: B²(L²/M² + √(…)) ≤ 1 + 11B/Q, under D ≥ 2, 0 < B ≤ Q, M = DQ, Q⁴ ≤ S, L ≥ 0 and BL ≤ M + 2BD.
- `affordable`: B²·upper ≤ 1 + 11B/p^d, if p > 3, K > 0, K + d = H, 4d ≤ K − m and 0 < B ≤ p^d.

**Bound.lean and Ranges.lean:**
- `correl`: defined above.
- `short_budget`: R² ≤ p^15, 100m ≤ r+m and k < m imply b^m p^k ≤ p^d.
- `wide_budget`: R ≤ p^A, 100(A+1)m ≤ r+m and k < m imply the same.
- `decay`: p ≥ 5, x² ≤ 89/p^k, k ≥ 3 and i ≤ 2N(k−3) imply x^(4N) ≤ p^(−i).
- `first_range`, `second_range`: rate400 and rate4000 stated for correl, with r+m in place of i.

**Original.lean:**
- `offsetStep`: s(j) above. `shift_nat`, `period`, `shift_mean`: its properties.
- `refresh_exact`: for k ≤ m, the average over the refresh subgroup equals redraw.
- `pack`: an index bound.
- `reorder`: for k < m ≤ r, the average over h < p^(r+m−1) of F(a₀ + ph) is the four-fold average over v, i, t and z.
- `alignment`: original = correl if m ≤ r, k < m and a₀ < p.

### Against the notes (`line-energy/NOTES.md`)

- **The table (lines 54–58):** it matches the three printed statements, hypothesis by hypothesis.
  - The header's conditions are all explicit hypotheses: p ≥ 5 prime, R ≥ 1 coprime to p, 0 ≤ a₀ < p coprime to p, and R^i c ≡ 1.
  - r ≥ m ≥ 1 and l ≤ m are not hypotheses of the rates; they follow from the stated ones.
- **`original` (lines 26–40):** matches.
  - The root law is the same: h < p^(i−1) and y = a₀ + ph.
  - G is applied to y mod p^r, with G: ℕ → ℂ arbitrary, and f is arbitrary on (ℤ/b^m)².
  - The two draws j₂, j₃ < p^l are independent, with shift b^k R^l j (k = m − l).
- **`word_error` (lines 78–81):** the notes' g is Lean's k.
  - Lean adds p > 3 prime, 0 < m ≤ r, gcd(a,p) = 1 and R ≥ 1.
  - It needs neither gcd(p,R) = 1 nor the CRT condition; the notes say "enough that c be coprime to p".
  - a is any natural coprime to p, not a residue mod p^m.
- **`wide_error` (lines 82–87):** Lean adds m > 0, p ≥ 5 prime, and a and c coprime to p; the bullet does not mention these. The exponent 20 is on the sum of absolute errors, as stated.
- **`projection_bound` (lines 88–91):** it is stated for `correl`, and `original` = `correl` needs `alignment` (a₀ < p). Lean needs only p > 3.
  - The intermediate `projected` gives |correl|² ≤ p^(−k) + 4·𝔼 boxes, the notes' p^(−k) + 4𝔼_aΔ_a.
  - Here a = a₀ + p(i + p^k v) runs over the p^(m−1) residues mod p^m in the class a₀.
- **Lines 93–96 (`short_budget`, `wide_budget`, `decay`):** the Lean hypotheses are 100m ≤ r + m (respectively 100(A+1)m ≤ r + m) and k < m. The notes' derived forms 17m + 2k ≤ 2d and (A+1)m + k ≤ d are internal to the proofs.
- **Hypotheses the notes omit:** none that restricts the stated ranges.
- **Quantifier order:** G and f come after all numeric parameters, as in the notes.
- The six axiom reports the notes mention are confirmed: all use the three standard axioms.

## Pull request 225 (namespace `Lumen.Bins`; every requested name exists there)

**Axioms** (`logs/Check225.log`): all 44 theorems use only standard axioms.
- 42 use [propext, Classical.choice, Quot.sound].
- `low_mod` and `consistent` use [propext, Quot.sound].
- All requested theorems use the three.

### As Lean prints them (line breaks joined; prefixes `Lumen.Bins.` and `Lumen.Energy.` dropped)

```
def weight : ℕ → ℕ → ℕ → ℝ := fun p m k => if k ≤ p / 2 then ↑p ^ k / ↑(m.descFactorial k) else 0
def score : {C D : Type} → [Fintype C] → [DecidableEq C] → {n m : ℕ} → ℕ → (C → ℕ) → (D → C) → Finset D → (Fin n → D) → (Fin m → D) → ℝ := fun {C D} [Fintype C] [DecidableEq C] {n m} p avail bin U x y => if ok U x ∧ ok U y ∧ apart x y then weights p avail bin x y else 0
separate {C D : Type} [Fintype C] [DecidableEq C] [Fintype D] [DecidableEq D] {p n m : ℕ} (hp : 0 < p) (avail : C → ℕ) (ha : ∀ (c : C), p - 1 ≤ avail c) (bin : D → C) (U : Finset D) : Sep fun x y => score p avail bin U x y / 10 ^ (n + m)
fixedSet {p R r m : ℕ} [NeZero p] [NeZero R] {X Y S J : Type} [Fintype S] [Fintype J] (U : Finset (Fin (p * R))) (lo : X → Fin (2 * r) → Fin (p * R)) (hi : Y → Fin (2 * m) → Fin (p * R)) (x : S → X) (y : S → Y) (z : S → J → Y) {E : ℕ} {ε : ℝ} (ht : Tests x y z E ε) : ‖Finset.univ.expect fun s => ↑(paired p R U (lo (x s)) (hi (y s))) - Finset.univ.expect fun j => ↑(paired p R U (lo (x s)) (hi (z s j)))‖ ^ E ≤ (100 ^ (r + m)) ^ E * ε
exponential {X Y S J I : Type} [Fintype S] [Fintype J] {p R r m : ℕ} [NeZero p] [NeZero R] (U : Finset (Fin (p * R))) (s : Finset I) (w : I → ℝ) (hw : ∀ (i : I), 0 ≤ w i) (hs : ∑ i ∈ s, w i ≤ 1) (L : I → (Fin (2 * r) → Fin (p * R)) → Prop) (H : I → (Fin (2 * m) → Fin (p * R)) → Prop) (t u : ℝ) (hu : |u| ≤ 1) (lo : X → Fin (2 * r) → Fin (p * R)) (hi : Y → Fin (2 * m) → Fin (p * R)) (x : S → X) (y : S → Y) (z : S → J → Y) {E : ℕ} {ε : ℝ} (ht : Tests x y z E ε) : ‖Finset.univ.expect fun a => ↑(tilt U s w L H t u (lo (x a)) (hi (y a))) - Finset.univ.expect fun j => ↑(tilt U s w L H t u (lo (x a)) (hi (z a j)))‖ ^ E ≤ (100 ^ (r + m) * Real.exp (2 * |t|)) ^ E * ε
def delta : (p R : ℕ) → ℕ → ℕ → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → Finset (Fin (p * R)) → ℂ := fun p R r m k c a₀ [NeZero p] [NeZero R] U => Finset.univ.expect fun h => have y := a₀ + p * ↑h; have w := words p R r m c y; have a := low p R r m c y; ↑(paired p R U a (high p R m w)) - Finset.univ.expect fun j => ↑(paired p R U a (high p R m (step p R m k w j)))
weighted400 {p R c a₀ : ℕ} [NeZero p] [NeZero R] {i l : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ^ 2 ≤ p ^ 15) (hl : 1 ≤ l) (hl' : l ≤ 801) (hd : 160900 ≤ i) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Fin (p * R))) : ‖delta p R (i - i / 100) (i / 100) (i / 100 - l) c a₀ U‖ ^ 400 ≤ (100 ^ i) ^ 400 * (1 / ↑p ^ i)
weightedA {p R m c a₀ : ℕ} [NeZero p] [NeZero R] {i l A : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hm : m = i / (100 * (A + 1))) (hl : 1 ≤ l) (hd : 2 * l + 7 ≤ m) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Fin (p * R))) : ‖delta p R (i - m) m (m - l) c a₀ U‖ ^ (400 * (A + 1)) ≤ (100 ^ i) ^ (400 * (A + 1)) * (1 / ↑p ^ i)
absorb {p N i : ℕ} {z : ℂ} (hp : 0 < p) (hsize : 100 ^ (2000 * N) ≤ p ^ 3) (h : ‖z‖ ^ (400 * N) ≤ (100 ^ i) ^ (400 * N) * (1 / ↑p ^ i)) : ‖z‖ ^ (1000 * N) ≤ 1 / ↑p ^ i
def respects : {I D : Type} → {n k : ℕ} → [Zero D] → (I → Fin k → D) → (I → Fin k → ℕ) → ℕ → I → (Fin (2 * n) → D) → Prop := fun {I D} {n k} [Zero D] tuple due d i v => ∀ (q : Fin k), tuple i q ≠ 0 ∧ ∀ (j : Fin (2 * n)), d + ↑j / 2 < due i q → v j ≠ tuple i q
def timed : {I : Type} → {k : ℕ} → (p R : ℕ) → ℕ → ℕ → ℕ → ℕ → ℕ → [NeZero p] → [NeZero R] → Finset (Fin (p * R)) → Finset I → (I → ℝ) → (I → Fin k → Fin (p * R)) → (I → Fin k → ℕ) → ℝ → ℝ → ℂ := fun {I} {k} p R r m l c a₀ [NeZero p] [NeZero R] U s w tuple due t u => Finset.univ.expect fun h => have y := a₀ + p * ↑h; have v := words p R r m c y; have a := low p R r m c y; have payoff := fun b => tilt U s w (respects tuple due 0) (respects tuple due r) t u a (high p R m b); ↑(payoff v) - Finset.univ.expect fun j => ↑(payoff (step p R m (m - l) v j))
deadlineA {I : Type} {p R m c a₀ l k : ℕ} [NeZero p] [NeZero R] {i A : ℕ} (hp : Nat.Prime p) (hp' : 5 ≤ p) (ha : a₀.Coprime p) (ha' : a₀ < p) (hc : p.Coprime R) (hR : R ≤ p ^ A) (hm : m = i / (100 * (A + 1))) (hl : 1 ≤ l) (hd : 2 * l + 7 ≤ m) (hi : R ^ i * c ≡ 1 [MOD p ^ i]) (U : Finset (Fin (p * R))) (s : Finset I) (w : I → ℝ) (hw : ∀ (a : I), 0 ≤ w a) (hs : ∑ a ∈ s, w a ≤ 1) (tuple : I → Fin k → Fin (p * R)) (due : I → Fin k → ℕ) (t u : ℝ) (hu : |u| ≤ 1) : ‖timed p R (i - m) m l c a₀ U s w tuple due t u‖ ^ (400 * (A + 1)) ≤ (100 ^ i * Real.exp (2 * |t|)) ^ (400 * (A + 1)) * (1 / ↑p ^ i)
budget {p N i : ℕ} {L B : ℝ} {z : ℂ} (hp : 0 < p) (hL : 0 ≤ L) (hsize : (L * B) ^ (2000 * N) ≤ (↑p ^ i) ^ 3) (h : ‖z‖ ^ (400 * N) ≤ B ^ (400 * N) * (1 / ↑p ^ i)) : (L * ‖z‖) ^ (1000 * N) ≤ 1 / ↑p ^ i
```

From the sources: h ranges over `Fin (p^(r+m−1))`, and j over `Draw p m k`, the pairs of indices < p^(m−k).

### In ordinary mathematics

**Definitions:**
- **weight(p,m,k)** = p^k/(m)_k if k ≤ ⌊p/2⌋, else 0. Here (m)_k is the falling factorial m(m−1)…(m−k+1).
- **score(p,avail,bin,U,x,y)** is defined for strings x of n letters and y of m letters from a set D, with a finite set of bins C.
  - It is nonzero only when x has no repeat and no letter in U, y likewise, and no letter of x equals a letter of y.
  - It is then the product over all bins c of weight(p, avail(c), #{letters of x in bin c} + #{letters of y in bin c}).
- **paired** is score with bin(d) = d mod R, avail = p − 1 in the bin of 0 and p elsewhere, and the avoided set U ∪ {0}.
- **delta(p,R,r,m,k,c,a₀,U)** is the average over h < p^(r+m−1), with y = a₀ + ph, of paired(low(y), high(W(y))) − 𝔼_{j₂,j₃ < p^(m−k)} paired(low(y), high(W(y) + (s(j₂), s(j₃)))).
  - **low(y):** letter j (0 ≤ j < 2r) is the base-b digit ⌊j/2⌋, units first. It comes from V₂(y) mod b^r when j is even and from V₃(y) mod b^r when j is odd.
  - **high(w):** the same reading for the m digits of the two coordinates of w ∈ (ℤ/b^m)², with leading zeros kept.
- **respects(tuple,due,d,j,v)**, for a string v of 2n letters, says: for every coordinate q < k, tuple_j(q) ≠ 0, and v does not have the letter tuple_j(q) at any position a with d + ⌊a/2⌋ < due_j(q).
- **timed(p,R,r,m,l,c,a₀,U,s,w,tuple,due,t,u)** is the average over h (with y = a₀ + ph) of T(W(y)) − 𝔼_{j₂,j₃} T(W(y) + (s(j₂), s(j₃))).
  - The refresh is at k = m − l: j < p^l, with shift b^(m−l)R^l j.
  - T(b) is tilt with L_j = respects(·, d = 0) on low(y) and H_j = respects(·, d = r) on high(b).
  - The upper predicate is evaluated again on each redrawn word.

**separate.** It holds for any finite C and D with decidable equality, any bin map and any U.
- Hypotheses: p > 0, and avail(c) ≥ p − 1 for every c.
- Conclusion: score/10^(n+m) is `Sep`. That is, it is a finite tree of fair midpoints whose leaves are products g(x)·f(y) of real functions with |g|, |f| ≤ 1.

**fixedSet.** It holds for any finite S and J, any sets X and Y, any decoders lo: X → strings of 2r letters in [0,pR) and hi: Y → strings of 2m letters, and any x: S → X, y: S → Y, z: S × J → Y.
- Hypothesis (`Tests`): for every complex g on X and f on Y bounded by 1, |𝔼_s g(x_s)(f(y_s) − 𝔼_j f(z_{s,j}))|^E ≤ ε.
- Conclusion: |𝔼_s (paired(lo x_s, hi y_s) − 𝔼_j paired(lo x_s, hi z_{s,j}))|^E ≤ (100^(r+m))^E·ε.

**exponential.** The setting of fixedSet, plus:
- a finite index set s with w_j ≥ 0 and Σ_{j∈s} w_j ≤ 1;
- arbitrary predicates L_j on lower strings and H_j on upper strings;
- a real t, and |u| ≤ 1.

The score is replaced by tilt = paired·exp(t(Σ_{j∈s} w_j·1[L_j(lower) ∧ H_j(upper)] − u)). The bound becomes (100^(r+m)·e^(2|t|))^E·ε.

**weighted400.** It takes hypotheses (1)–(10) of rate400 and any U ⊆ [0,pR). With m = ⌊i/100⌋, the conclusion is |delta(p,R,i−m,m,m−l,c,a₀,U)|^400 ≤ (100^i)^400·p^(−i). `weighted4000` is the same with rate4000's hypotheses and exponent 4000.

**weightedA.** It takes the hypotheses of rateA (without G and f) and any U. Conclusion: |delta(p,R,i−m,m,m−l,c,a₀,U)|^(400(A+1)) ≤ (100^i)^(400(A+1))·p^(−i).

**absorb.** It holds for all naturals p, N, i and every complex z.
- Hypotheses: p > 0; 100^(2000N) ≤ p³; and |z|^(400N) ≤ (100^i)^(400N)·p^(−i).
- Conclusion: |z|^(1000N) ≤ p^(−i).
- It is arithmetic about any z. Applied to delta, it needs p ≥ 100^(2000N/3).

**deadlineA.**
- **Hypotheses:** those of rateA (without G and f), and also:
  - any U;
  - s with w ≥ 0 and Σ_s w ≤ 1;
  - any tuple from s-indices to k letters of [0,pR), and any due from s-indices to k naturals;
  - a real t, and |u| ≤ 1.
- **Conclusion:** |timed(p,R,i−m,m,l,…)|^(400(A+1)) ≤ (100^i e^(2|t|))^(400(A+1))·p^(−i).
- The tuples, deadlines, masses and t are fixed parameters, not functions of h.
- `deadline400` is the same on rate400's range, with exponent 400.

**budget.** It holds for all p, N, i, real L and B, and complex z.
- Hypotheses: p > 0; L ≥ 0; (LB)^(2000N) ≤ (p^i)³; and |z|^(400N) ≤ B^(400N)·p^(−i).
- Conclusion: (L|z|)^(1000N) ≤ p^(−i).
- There is no sign condition on B.

### The other public declarations

**Split.lean:**
- `Sep`: an inductive type with two constructors, `atom` (g·f with |g|, |f| ≤ 1) and `half` ((P + Q)/2).
- `Sep.pull`, `Sep.mul`: closure under precomposition and products. `product`: finite products.
- `Sep.transfer`: a bound on all bounded products under a real-linear map T passes to every Sep kernel, with the same E and ε.

**Rows.lean:**
- `Decay f`: f(0) = 1 and 0 ≤ f(a) ≤ (2/5)^a. `Decay.small`: f(a) ≤ 2/5 for a > 0. `Decay.unit`.
- `cov f a b` = f(a+b) − f(a)f(b). `Decay.bound`: |f b| + |(5/3)2^a cov| ≤ 1.
- `row`, `rows`: the row construction.
- `joint`: f(a(x) + b(y)) is Sep when a is bounded.

**Weights.lean:**
- `falling`: if p > 0, m ≥ p−1 and k ≤ ⌊p/2⌋, then (m)_k > 0 and p^k ≤ 2^k (m)_k.
- `decay`: weight/5^k satisfies Decay.
- `count`, `total`, `total_two`, `size`: counting letters per bin.
- `weights`: the product over bins. `bins`: weights/5^(n+m) is Sep.

**Letters.lean:**
- `pass`, `miss`, `pass_unit`, `miss_unit`: the letter coins.
- `single`: [not both counts positive]/2^(a+b) is Sep.
- `apart`; `ok`: injective and avoids U. `seen`, `conflict`.
- `signs`: [apart]/2^(n+m) is Sep. `allowed`.

**Transfer.lean:**
- `transfer`: the score version of `Sep.transfer`, with factor (10^(n+m))^E.
- `difference`: the linear map K ↦ 𝔼_s(K(x_s,y_s) − 𝔼_j K(x_s,z_{s,j})).
- `Tests`: defined above.
- `weighted`: the score version of fixedSet, with factor (10^(n+m))^E.

**Offsets.lean:**
- `offset`: d ↦ d mod R. `available`. `digits`: the string reading above.
- `paired`: **a definition, not a theorem**.

**Mixture.lean and Deadlines.lean:**
- `exp_cost`: 1 + |e^(tw) − 1| ≤ e^(|t|w) for w ≥ 0.
- `combine`, `stat` (Σ w_j A_j), `mixture`.
- `centered`: if P/B is Sep, the factor is (B e^(2|t|))^E.
- `event`, `gate`, `tilt`.

**Bridge.lean and Timed.lean:**
- `low`, `high`: the two strings.
- `low_mod`: gcd(p,R) = 1 and the CRT condition imply V_e(y mod p^r) ≡ V_e(y) (mod b^r).
- `consistent`: low(y mod p^r) = low(y).
- `Draw`, `step`: the redraw.
- `compose`: from a bound on `original` for all bounded G, f to |delta|^E ≤ (100^(r+m))^E ε.
- `weighted4000`.
- `schedule`: the same transfer for `timed`, with factor 100^(r+m) e^(2|t|).
- `deadline400`.

### Against the notes (`bin-signs/NOTES.md`)

- **K_U (lines 18–40):** `paired` is exactly the notes' K_U. Every part agrees:
  - bins mod R;
  - availability p − 1 in bin 0 and p elsewhere;
  - the cutoff k ≤ ⌊p/2⌋ per bin, on the combined count of both strings;
  - zero and U excluded;
  - repeats within and across the strings excluded;
  - no other factor.
- **"separate … and paired … yield an exact finite average … for K_U/100^i" (lines 42–44):** `paired` is a definition, and no theorem states that paired/100^(r+m) is Sep.
  - That fact is proved inside `fixedSet` and `exponential`, from `separate` with the bins, availabilities and U ∪ {0} above.
  - It is used only there.
- **fixedSet, exponential, delta and the reading of the strings (lines 50–66, 136–156, 174–187):** these match. That includes:
  - units first, square before cube, leading zeros kept;
  - the lower string taken from y mod p^r (`consistent`);
  - two independent draws j₂, j₃ < p^l.
- **The table (lines 161–165):** it matches `weighted400`, `weighted4000` and `weightedA` hypothesis by hypothesis.
- **absorb and budget (lines 167–170, 232–236):** both are stated for an arbitrary complex z, with the input inequality as a hypothesis. Their composition with delta or timed is one substitution and is not a Lean statement.
- **Deadlines (lines 207–231):** `respects` and `timed` match the notes:
  - pair index ⌊a/2⌋ on the lower string and r + ⌊a/2⌋ on the upper;
  - nonzero tuple digits;
  - both predicates evaluated again on the redrawn path.
- **No `deadline4000`:** Lean has `deadline400` and `deadlineA` only. The notes' "deadlineA … including N = 10 at A = 9" is the instance A = 9 (m = ⌊i/1000⌋, R ≤ p^9), and its condition 2l + 7 ≤ m holds on rate4000's range.
- **Hypotheses the notes omit:** none.
- **Quantifier order:** U, the tuples, the deadlines, the masses, t and u are universally quantified after p, R, i, l, c and a₀, as fixed parameters.
- The eleven axiom audits of line 290 are among our 44, and all are confirmed.

## Files (`contrib-checks/compile-2026-12-28c/`)

- **Logs:** `logs/`, 27 in all: the 25 modules, Check223 and Check225.
- **Our check files:** `eventeo/Check223.lean` and `eventeo/Check225.lean`.
- **Scripts:** `eventeo/onew.sh` and `eventeo/wrap.py`.
- **Hash lists:** `eventeo/local-sha.txt` and `eventeo/remote-sha.txt`.

## Unusual and slips

- ivory's load1 was 2.60 at 12:39:57, above the 2.5 of rule 3. Nothing was computed on ivory; only ssh, file copies and greps ran there.
- **Slip:** one grep pipeline on ivory wrote its output to a file under `/tmp` through a mistaken redirection. The output was a list of declaration names, under 1 KB. I deleted it in the next call.
- Nothing else was written outside the program directory.
- Nothing of mine is left running on ivory or eventeo. eventeo powered off at 12:45:26 UTC.
- The harness declined my write of this report, so it is returned as text.

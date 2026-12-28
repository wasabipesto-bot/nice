# Lean compile of pull requests 218 and 220 (2026-12-28, second batch)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own write of this file. The text below is the agent's report, unchanged in wording. The coordinator checked the ten logs against it before recording (exit codes, the absence of warnings, the axiom lines, the hash of the pinned module, the five named statements).*

**Result.** The three contributed files (`Proposal`, `Witness`, `ShiftCount`) compile unmodified with `-DwarningAsError=true`. So do their imports and our two check files.
- Every compile exits 0 with 0 warnings and 0 errors, and no log contains `sorry`.
- `grep -ciE 'warning|error|sorry'` gives 1 per log; that one match is the header word "warningAsError".
- This report judges no mathematics.

| file | PR | start (UTC) | wall | peak RSS | exit | warnings |
|---|---|---|---|---|---|---|
| Pinned (made by hand) | — | 11:52:01 | 9.4 s | 1.66 GiB | 0 | 0 |
| Join / Mass | 208 | 11:52:19 / 11:52:20 | 1.7 / 3.1 s | 1.70 / 1.80 GiB | 0 | 0 |
| Selected | 210 | 11:52:24 | 2.7 s | 1.84 GiB | 0 | 0 |
| LiftsGrid | 214 | 11:52:26 | 2.2 s | 1.83 GiB | 0 | 0 |
| **Proposal** | **218** | 11:52:33 | 1.7 s | 1.83 GiB | 0 | 0 |
| **Witness** | **220** | 11:52:38 | 1.7 s | 1.82 GiB | 0 | 0 |
| **ShiftCount** | **220** | 11:52:43 | 2.0 s | 1.83 GiB | 0 | 0 |
| Check218 / Check220 (ours) | — | 11:53:05 / 11:53:10 | 1.5 / 1.5 s | 1.80 GiB | 0 | 0 |

Each log's `date -u` lines give the start and end times. There was no measurable wait for the lock.
- **Wake:** eventeo did not answer at 11:50:32. `wake-eventeo` ran once, from 11:50:42 to 11:51:38, and printed "eventeo up after 49 s".
- **Hold file:** `~/research/keep-up.compile1228b` existed from 11:51:43 to 11:53:24.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off" at 11:53:25 and exited 0.

## Source, hashes, versions

- **Working copy:** at `26d8b1f1`, and `git status` is clean. `git diff 3f88ef06 HEAD -- contrib/lumen/` is empty, so the files are as merged.
- **The revision 220 cites:** `Proposal.lean` and `prefix-sampler/reproduce.sh` are identical at `5e9060c`.
- **Transfer:** the files went to `src/` on eventeo as a tar stream. Their sha256 values are equal on both machines.

| file | lines | sha256 |
|---|---|---|
| prefix-sampler/Proposal.lean | 111 | e529775cf78f76b30677693a1270ae725a044100f109cee7b02cc8849f7f925b |
| low-sampler/Witness.lean | 109 | 6cadabf65a4ec2423d29228dffe2762c9cc7f0424b06d7efe8c3ddee7ef0d2f5 |
| low-sampler/ShiftCount.lean | 166 | 57f0a91088cab553158e59855cd63168f8d336df8d510fb681158b9de9c3032a |
| Join / Mass / Selected / LiftsGrid | — | ff1d4156…82ff6 / d9d99760…9ab051 / 08e70d43…92af11 / 85de33b3…a7567b (= earlier reports) |
| prefix-sampler reproduce.sh, check.py, NOTES.md | 46, 166, 577 | 4abf3f3f…fe2d4, 75b6835b…0678, 3304d3cb…448b2f |
| low-sampler reproduce.sh, check.py, NOTES.md | 51, 254, 833 | 0406ed35…7f0f90f, 57329ace…5572bd, 79c2b5cc…907243 |

- **`Pinned`:** made by hand again, exactly as in the morning report, from our read-only `Z12/src-df752ab/…/Basic.lean` (7070df0c…f513a) and `Statements.lean` (4cea6a1a…b08646).
  - It was streamed over ssh straight into `src/Pinned.lean` on eventeo. There is no copy on ivory or here.
  - It has 81 lines and sha256 `3a2f3fc8fc50411c72f650b0778f459133f09fc6b2e088e6410d782cb8a9c8f8`, equal to the morning report's value.
  - `cmp` against the morning's copy finds them identical.
  - The repository's vendored `F6FULL/…/upstream-2c578d2` copies have the same two hashes.
- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, read with a read-only `git rev-parse` in the linked package.
- Both versions are the ones the two `reproduce.sh` require (their lines 6–7).

## Set-up

- **Copies:** `~/research/compile1228b/` holds `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`, copied from `compile1228/`. `cmp` finds all seven identical.
- **Links:** the ten `.lake/packages` links were copied with `cp -P`. Their `readlink` targets are equal.
- **Command:** one module at a time with `onew.sh` inside `timeout 590`. It runs `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean <F>.lean`, with `build/` first on `LEAN_PATH`.
- There was no `lake update`, no cache get and no `lake build`.

**The two `reproduce.sh`** (read, not run). Apart from the file list they are the same script. They differ from our set-up as follows:
- **Location:** they `cd` into a Mathlib checkout given as an argument and check its revision and the Lean version. Both versions are the same as ours.
- **`LEAN_PATH`:** they take it from `lake env printenv LEAN_PATH` in that checkout, with a `mktemp -d` folder first. Ours is the fixed `leanpath.txt` with `build/` first.
- **Where they compile:** inside the contributed folders, with `-o` into the temporary folder.
- **`Pinned`:** they build it from `full-heads/extract.sh` (vendored copies, last line dropped), then `Statements.lean` lines 104–110, then `end Niceness`. This is the same 81-line text as ours, because the vendored copies hash equal to ours.
- **Cache:** an optional `GET_CACHE=1` branch runs `lake exe cache get`. 220's notes (line 771) print the command with `GET_CACHE=1`. We never fetch.
- **Guards:** they use no lock, no `nice`, no time limit and no peak-memory wrapper.
- **Audit:** their `Audit.lean` prints the axioms of five theorems each, where we print every public declaration. They then run `python3 -B check.py`, which was not run here.
- **File lists:** 218 compiles Pinned, Join, Mass, Selected and Proposal. 220 adds LiftsGrid and compiles Witness, then ShiftCount.

## Scan (rule 5)

All three files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** set_option, notation, attribute, decide, partial, instance, classical, #print.
- **Hits outside the list:**
  - `Proposal.lean` line 8: `noncomputable section`.
  - `Proposal.lean` line 74: `private theorem expand`. Only `raw` uses it, and it cannot be printed by name; `raw`'s axiom report covers it.
  - The word "private" in `Witness.lean` line 73 is inside a comment.
- Each file has a header comment naming the contributor. The imports are `Selected`, `LiftsGrid` and `Witness` respectively.

**Conventions:**
- Variables are naturals unless said otherwise. `−` is truncated subtraction and `/` is floor division; in ℝ, x/0 = 0.
- set(ℓ) is the set of entries of the list ℓ. B = b^s, and s* = ⌊rootLen b/2⌋.
- The earlier definitions (dig, lowDigits, rootLen, commonTop, common, key, low, leftWord, start, win, forcedDigits, joinWindow, A_b, JoinPasses) are unchanged. They are printed in `logs/Check218.log` and `logs/Check220.log` and are as in `compile-2026-12-28/REPORT.md`.

## Pull request 218 (`Proposal.lean`, namespace `Lumen.Proposal`)

**Axioms** (`logs/Check218.log`): all ten public declarations use [propext, Classical.choice, Quot.sound]. There is no `sorryAx`.

### `Chain.exact_mass` and `common_markers`, as Lean prints them

```
@Chain.exact_mass : ∀ {α : Type u_1} {β : Type u_2} [inst : DecidableEq β] (C : Chain α β) (i : ℕ) (x : α),
  C.law i x = 1 / ↑C.grid.card * ∏ j ∈ Finset.range i, C.ratio j x
@common_markers : ∀ {b s x : ℕ} {A Z : Finset ℕ},
  (Lumen.Full.leftWord b x s).Nodup →
    (Lumen.Full.leftWord b x s).toFinset ⊆ Z ∪ A →
      A ⊆ Lumen.Selected.key b s x →
        (Lumen.Selected.common b x s).Nodup ∧ Lumen.Selected.key b s x ⊆ Z ∪ A ∧ A ⊆ Lumen.Selected.key b s x
```

### Definitions they use

- **Chain α β** (a structure) has:
  - a finite set `grid` ⊆ α;
  - live sets live_i for i ∈ ℕ;
  - codes code_i : α → β;
  - two fields: live_{i+1} ⊆ live_i, and code_{i+1} x = code_{i+1} y implies code_i x = code_i y.
- **parent_i(x)** = {y ∈ live_i : code_i y = code_i x}.
- **nextPool_i(x)** = {y ∈ live_{i+1} : code_i y = code_i x}.
- **law** (real-valued): law(0,x) = 1/|grid|, and law(i+1,x) = Σ_{y ∈ parent_i(x)} law(i,y)/|nextPool_i(y)|.
- **ratio_i(x)** = |parent_i(x)| / |nextPool_i(x)|, a real number that is 0 when the pool is empty.

### `Chain.exact_mass` in ordinary mathematics

The statement holds for all types α and β (β with decidable equality), every chain C, every i and every x ∈ α; x need not be live.

**Conclusion:** law(i,x) = (1/|grid|)·∏_{j<i} |parent_j(x)|/|nextPool_j(x)|.

There is no hypothesis beyond the two structure fields. If a pool on x's path is empty, both sides are 0 (division by zero).

### `common_markers` in ordinary mathematics

The statement holds for all naturals b, s, x and finite sets A, Z.

**Hypotheses:**
1. leftWord(b,x,s) has no repeats. This word is the s leading digits of (xB)², followed by those of (xB)³.
2. Every letter of leftWord(b,x,s) is in Z ∪ A.
3. A ⊆ key(b,s,x).

**Conclusion:**
- (a) common(b,x,s) has no repeats. This list is the commonTop list of (xB)² and (xB+B−1)², followed by the same for the cubes, each cut to s.
- (b) key(b,s,x) ⊆ Z ∪ A.
- (c) A ⊆ key(b,s,x). This only restates hypothesis 3.

### The other public declarations

- **`Chain.same`:** if code_i x = code_i y, then law(i,x) = law(i,y).
- **`Chain.lower`:** if G ⊆ live_i and D ≤ ∏_{j<i} ratio_j(x) for every x ∈ G, then |G|·D/|grid| ≤ Σ_{x∈G} law(i,x).
- **`raw`** (reals, ι finite): suppose c_i ≥ 0 for all i, and for every k-tuple p of indices (repeats allowed) Σ_S w·∏_j F_{p_j} ≤ Σ_T v·∏_j G_{p_j}. Then Σ_S w·(Σ_i c_i F_i)^k ≤ Σ_T v·(Σ_i c_i G_i)^k.
- **`Chain`, `parent`, `nextPool`, `law`, `ratio`:** the definitions above.

### Against the notes (§1; §6, lines 385–396; §5, line 341; §8, lines 466–482; §9, lines 530–549)

- **`exact_mass` against (15):** it matches as algebra. Here q_j = |nextPool_j|/|parent_j|, counted in grid points; these are the notes' "children counted with their grid multiplicities".
  - **Written, not in Lean:**
    - that the trial's output law equals `law` (exact uniform draws over nextPool, and the initial test);
    - the instantiation: live set = points clean through h+2j, code = the two strings to that depth, and the sequence stopped at R by repeating the final partition;
    - that cells are intervals;
    - that the pools on a good point's path are nonempty.
  - Lean starts from 1/|grid|. The notes' (15) starts from 1/|𝒳| with 𝒳 the grid, so the two agree.
- **`raw` against line 341:** Lean requires the hypothesis for every k-tuple, repeats included. Two steps are written but not in Lean:
  - the passage from (5), which is stated for sets of at most 3k distinct letters, to tuples (indicators being idempotent);
  - "the comparison measure augmented by the error mass at the full set".
- **`common_markers` against §1 and §6:**
  - It gives "free of repeats" for the joint list common(b,x,s), and D(x) ⊆ Z ∪ A.
  - A ⊆ D(x) is a hypothesis (marker survival), as lines 545–546 say.
  - Hypotheses 1–2 are the trial's certificate. That the trial guarantees them is written.
- **Hypotheses the notes omit:** none.
- The axiom claim of lines 548–549 ("five axiom reports … only propext, Classical.choice and Quot.sound") is confirmed.

## Pull request 220 (`Witness.lean`, `ShiftCount.lean`, namespace `Lumen.Witness`)

**Axioms** (`logs/Check220.log`): `ceilingInBins` uses [propext, Quot.sound]. The other 13 public declarations use [propext, Classical.choice, Quot.sound]. There is no `sorryAx`.

### `pair`, `full`, `shifts`, as Lean prints them

The line breaks are joined; the text is otherwise as printed.

```
@pair : ∀ {p Q b s h x η : ℕ} {I Z T M U V : Finset ℕ}, b = p * Q → b = 10 * s → 0 < s →
  (∃ t, x = p ^ s * h + p ^ (2 * s) * t) → b ^ s ≤ 2 * x → x < b ^ s → Q ^ s * η < b ^ s →
  x + Q ^ s * η ≡ 0 [MOD b - 1] → Disjoint Z T → Disjoint Z M → Disjoint T M →
  (Lumen.Selected.common b x s).Nodup → (Lumen.Full.low b (Q ^ s * η) s).Nodup →
  label Z (Lumen.Selected.key b s x) U M → label T (Lumen.Full.low b (Q ^ s * η) s).toFinset V M →
  keep I (Lumen.Cube.win b Q s η h) ⊆ T \ (Lumen.Full.low b (Q ^ s * η) s).toFinset →
  (passes I b x (Q ^ s * η) ↔ Disjoint U V)
full : ∀ (b x y : ℕ), passes (Finset.range (Niceness.rootLen b / 2)) b x y ↔ Niceness.JoinPasses b x y
@shifts : ∀ {p Q b s η lo hi : ℕ} {E : Finset ℕ}, 0 < p → b = p * Q → 0 < b → p.Coprime Q →
  p.Coprime (3 * η ^ 2) → ∀ (I : Finset ℕ), ceilingInBins Q (p - lo) (Finset.range b \ E) → lo ≤ p →
  ceilingInBins Q hi E →
  have K := {h ∈ Finset.range (p ^ s) | keep I (Lumen.Cube.win b Q s η h) ⊆ E}.card;
  pathBound I p lo s ≤ K ∧ K ≤ pathBound I p hi s
```

### Definitions they use

- **keep(I,w)** = {w[j] : j ∈ I, j < length w}: the entries of w at the positions in I, where position 0 is the first entry.
- **passes(I,b,x,y):** xb^{s*}+y ∈ A_b; forcedDigits(b,x,y) has no repeats; and no forced digit is in keep(I, joinWindow(b,x,y)).
  - This is the pinned `JoinPasses` with the window replaced by its entries at the positions in I.
  - joinWindow is lowest first, so position j is digit rootLen(b)+j of n³.
  - All forced digits (both low lists and both commonTop lists) and the sieve condition are kept.
- **label(Z,D,U,M):** U ⊆ M, D ⊆ Z ∪ U and U ⊆ D. When Z ∩ M = ∅, this forces U = D ∩ M.
- **ceilingInBins(Q,L,E):** for every c, at most L elements d ∈ E have d mod Q = c.
- **allowed(p,Q,b,s,A,C,I,E,i)** = {h < p^i : dig(b, A+Q^sCh, j) ∈ E for every j < i with j ∈ I}.
- **pathBound(I,p,L,n)** = ∏_{j<n} (L if j ∈ I, else p).
- **win(b,Q,s,η,h)** = lowDigits(b, ⌊(Q^sη)³/b^{2s}⌋ + Q^s·3η²·h, s).
- **low(b,y,s)** = lowDigits(b,y²,s) ++ lowDigits(b,y³,s).

### `pair` in ordinary mathematics

The statement holds for all naturals p, Q, b, s, h, x, η and finite sets I, Z, T, M, U, V. Write y = Q^sη.

**Hypotheses:**
1. b = pQ.
2. b = 10s.
3. s > 0.
4. x = p^s h + p^{2s} t for some t.
5. B ≤ 2x.
6. x < B.
7. y < B.
8. x + y ≡ 0 (mod b−1).
9. Z ∩ T = ∅.
10. Z ∩ M = ∅.
11. T ∩ M = ∅.
12. common(b,x,s) has no repeats.
13. low(b,y,s) has no repeats.
14. U ⊆ M, key(b,s,x) ⊆ Z ∪ U, and U ⊆ key(b,s,x).
15. V ⊆ M, set(low(b,y,s)) ⊆ T ∪ V, and V ⊆ set(low(b,y,s)).
16. The entries of win(b,Q,s,η,h) at the positions in I all lie in T minus set(low(b,y,s)).

**Conclusion:** passes(I,b,x,y) holds if and only if U ∩ V = ∅.

### `full` in ordinary mathematics

The statement holds for all naturals b, x, y, with no hypothesis.

**Conclusion:** passes at I = {0,…,s*−1} is equivalent to the pinned JoinPasses(b,x,y).

### `shifts` in ordinary mathematics

The statement holds for all naturals p, Q, b, s, η, lo, hi and all finite sets E and I.

**Hypotheses:**
1. p > 0.
2. b = pQ.
3. b > 0.
4. gcd(p,Q) = 1.
5. gcd(p,3η²) = 1.
6. For every residue c mod Q, at most p − lo digits d < b with d ≡ c (mod Q) lie outside E.
7. lo ≤ p.
8. For every residue c mod Q, at most hi elements of E are ≡ c.

**Conclusion:** let K be the number of h < p^s for which the entries of win(b,Q,s,η,h) at the positions in I all lie in E. Then ∏_{j<s}(lo if j ∈ I, else p) ≤ K ≤ ∏_{j<s}(hi if j ∈ I, else p).

No relation b = 10s is needed. Positions of I at or above s are ignored on both sides.

### The other public declarations

- **`all_entries`:** keep({0,…,|w|−1}, w) = set(w) for every list w.
- **`cancellation`** (reals): suppose M > 0, K ≥ 0, N ≥ 0, F ≥ 0 on G and mass ≥ 0 on S×G. For y ∈ G suppose good(y) ⊆ S and |S|·M ≤ |good(y)|; for a ∈ good(y) suppose mass(a,y)·N·q(a,y) = 1 and F(y)q(a,y) ≤ KM.
  Then |S|·Σ_G F ≤ K·N·Σ_{a∈S} Σ_{y∈G} mass(a,y).
- **`at_most`:** if b = pQ, b > 0, i < s, gcd(p,Q) = gcd(p,C) = 1 and ceilingInBins(Q,L,E), then for all A and h at most L values t < p have dig(b, A+Q^sC(h+p^i t), i) ∈ E.
- **`split_shifts`:** if p > 0, b = pQ and i < s, then |allowed(i+1)| = Σ_{h ∈ allowed(i)} #{t < p : i ∈ I ⇒ dig(b, A+Q^sC(h+p^i t), i) ∈ E}.
- **`both`:** the hypotheses of `shifts`, with any A in place of start and any C coprime to p in place of 3η², give, for every i ≤ s, pathBound(I,p,lo,i) ≤ |allowed(i)| ≤ pathBound(I,p,hi,i).
- **`keep`, `passes`, `label`, `ceilingInBins`, `allowed`, `pathBound`:** the definitions above.

### Against the notes (§1; §6, lines 509–557; §8, lines 615–671; §9, lines 680–720; §10, lines 765–792)

- **`full`:** confirmed. At full width `passes` is exactly the pinned `JoinPasses`, for all b, x, y.
- **`pair` against §1 (ii) and §9:** it matches "equivalent to disjoint supports".
  - U = D(x) ∩ M and V = E(y) ∩ M are forced by `label` together with Z, T, M pairwise disjoint.
  - Lean needs only B ≤ 2x < 2B, not the notes' x/B < 199/200.
  - Hypothesis 16 is about win(b,Q,s,η,h). It equals the actual window through C4.41's `window`, which the proof uses, so the shift h of hypothesis 4 and of win must be the same number, as §8 requires.
  - **Written, not in Lean:** that the trials produce hypotheses 12–16, the recovery of labels, and everything about time, output charge and Orthogonal Vectors in §9. The notes say so (lines 827–831).
- **`shifts` against §8:** it matches "between two products".
  - The lower bound .03^|I| needs hypothesis 6 with lo = ⌈.03p⌉ and E = T∖E(y), that is, every bin holds at least ⌈.03p⌉ letters of T∖E(y). This is a written input (§5).
  - The upper-bound check hi = ⌊.4p⌋ (the public bin check) is also a written input.
  - With lo = 0, hypothesis 6 holds automatically.
  - Lean counts shifts h < p^s for one η. The conditional probabilities (division by p^s) and their use with an independent H are written.
- **`cancellation` against §6:** it is an abstract double-counting inequality. Written, not in Lean:
  - that for one seed the masses mass(·,y) are probabilities of disjoint events (different terminal roots);
  - that the path probability is 1/(N∏q_i);
  - the instantiation M = π/2, K = exp(o(b)).
- **Hypotheses the notes omit:** none.
- Lines 788–789 ("five audited theorems … only propext, Classical.choice, Quot.sound") are confirmed; all 14 public declarations stay within those three.

## Files (`contrib-checks/compile-2026-12-28b/`)

- **Logs:** `logs/`, ten in all: Pinned, Join, Mass, Selected, LiftsGrid, Proposal, Witness, ShiftCount, Check218 and Check220. The Pinned log holds the file's hash, not its text.
- **Our check files:** `eventeo/mine/Check218.lean` (f38b6e77…c240) and `Check220.lean` (54e1745c…5897). The copies on eventeo have the same hashes. Each file `#print`s the definitions its statements use, and runs `#check` and `#print axioms` on every public declaration.
- **Scripts:** `eventeo/onew.sh` (670fd6e5…3ea8) and `eventeo/wrap.py` (f0367164…1b8c), unchanged copies. Their hashes equal those of the morning's copies and of the copies on eventeo.

## Unusual

- The four earlier dependency files (Join, Mass, Selected, LiftsGrid) ran in one tool call, one after another, each under its own lock and time limit. Every other compile had a call of its own.
- No Python ran on ivory. ivory's load1 was 0.46 at the start.
- The harness declined the write of this report, so it is returned as text.
- Nothing of mine is left running on ivory or eventeo. eventeo powered off at 11:53:25 UTC.

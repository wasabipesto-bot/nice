# Lean compile of pull requests 212, 214, 216 (2026-12-28)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own write of this file. The text below is the agent's report, unchanged in wording; four numbered lists (the hypotheses of `from_counts` and of `pair`, the clauses of `compatible` and of `matrix`) and the list of our check files are set on one line each.*

**Result.** All five contributed files compile unmodified with `-DwarningAsError=true`, as do their imports and our three check files: exit 0, 0 warnings, 0 errors, no `sorry` in any log (`grep -ciE 'warning|error|sorry'` = 0, header excluded). This report judges no mathematics.

| file | PR | start (UTC) | wall | peak RSS | exit | warnings |
|---|---|---|---|---|---|---|
| Pinned (hand-made) | — | 03:26:59 | 9.4 s | 1.66 GiB | 0 | 0 |
| Join | 208 | 03:27:23 | 1.8 s | 1.70 GiB | 0 | 0 |
| Mass | 208 | 03:27:26 | 3.3 s | 1.80 GiB | 0 | 0 |
| Selected | 210 | 03:27:31 | 2.7 s | 1.84 GiB | 0 | 0 |
| Window | 212 | 03:27:35 | 2.3 s | 1.80 GiB | 0 | 0 |
| LiftsGrid | 214 | 03:27:39 | 2.3 s | 1.83 GiB | 0 | 0 |
| Pick | 214 | 03:27:43 | 1.8 s | 1.82 GiB | 0 | 0 |
| Product | 214 | 03:27:46 | 2.1 s | 1.82 GiB | 0 | 0 |
| Markers | 216 | 03:27:50 | 1.9 s | 1.82 GiB | 0 | 0 |
| Check212 / Check214 / Check216 (ours) | — | 03:28:13 / :17 / :23 | 1.4 / 1.6 / 1.5 s | ≤1.80 GiB | 0 | 0 |

Times come from the logs' `date -u` lines.
- **Wake:** eventeo did not answer at 03:25:33. `wake-eventeo` ran once, 03:25:43–03:26:32, and reported "up after 43 s".
- **Hold file:** `~/research/keep-up.compile1228` existed from 03:26:35 to 03:28:32.
- **Power-off:** `off_if_idle.sh` printed "eventeo powering off" at 03:28:33 and exited 0.
- There was no measurable lock wait.

## Source and hashes

- **Working copy:** `~/projects/niceness-conjectures` at `142ff08bf63a4320f217572953aaf0968601533d`, `git status` clean.
- `git diff 48c86702 HEAD` over the five topic folders is empty, so they are as merged.
- **Transfer:** the files went to `src/` on eventeo as a tar stream. The sha256 values are equal on both machines.

| file | lines | sha256 |
|---|---|---|
| own-window/Window.lean | 104 | 70c4be8ce29753908e8baf1c289b1fc50e23d19a6d86200ca324496007654eef |
| cube-lifts/LiftsGrid.lean | 155 | 85de33b305480a0bf3549037d93a980201f637d2a8aa469463f4bffc6ba7567b |
| cube-lifts/Pick.lean | 86 | 86c9cea5b42ca3d1b28497ca3167097c065a026836ddf96270cc76f200204d26 |
| cube-lifts/Product.lean | 115 | 42eb0d021a81e7d46c04c0e485996c2ab69ae17aae1a947527e8687641e18e5c |
| markers/Markers.lean | 184 | fa46905096a4775072df0340586edeb2b48f2426fa441ade71ac714d69971452 |
| full-heads/Join.lean | 93 | ff1d4156…82ff6 (= earlier reports) |
| full-heads/Mass.lean | 84 | d9d99760…9ab051 (= earlier reports) |
| selected-masks/Selected.lean | 201 | 08e70d43…92af11 (= earlier report) |
| own-window/reproduce.sh, check.py, NOTES.md | 33, 71, 547 | 294579d2…0fbb, a14b6978…6a87, 627fc7ac…3a25 |
| cube-lifts/reproduce.sh, check.py, NOTES.md | 53, 65, 391 | 10cc2acb…6d26, 542827d3…8d8d, a3605fc5…7e5c |
| markers/reproduce.sh, check.py, NOTES.md | 46, 51, 579 | d1d15c52…f722, 8c84a4b6…fca5, 1c621ed2…d6b |

## The module `Pinned`

- **Made by hand** from our read-only `Z12/src-df752ab/…/Basic.lean` (7070df0c…f513a) and `Statements.lean` (4cea6a1a…b08646): four `import` lines, Basic 15–26 and 58–85, Statements 67–95, Statements 104–110 (`JoinInput`), then `end Niceness`.
- **Where:** streamed over ssh straight into `~/research/compile1228/src/Pinned.lean` on eventeo. There is no copy on ivory or here.
- **Check:** 81 lines, sha256 `3a2f3fc8fc50411c72f650b0778f459133f09fc6b2e088e6410d782cb8a9c8f8`, equal to the model report's. `cmp` with `~/research/compile1227h/src/Pinned.lean` finds them identical. The repository's vendored `F6FULL/…/upstream-2c578d2` copies, which the scripts read, have the same two hashes.
- **`JoinInput b X Y`, as Lean prints it:** with s = ⌊rootLen b/2⌋, X and Y have no repeats, every x ∈ X has b^(rootLen b−s−1) ≤ x < b^(rootLen b−s), and every y ∈ Y has y < b^s.

## Scan (rule 5)

- All five files were read in full.
- **No hit** for any rule-5 term: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque.
- **Also absent:** set_option, notation, attribute, private, decide, partial, noncomputable, #print.
- **Hits outside the list:**
  - `instance`, once: Pick line 26, `Decidable (good …)` by `unfold good; infer_instance`, auto-named `Lumen.Cube.instDecidableGood`.
  - The tactic `classical`, three times: Pick line 55; Markers lines 89 and 147.
- Each file has a header comment naming the contributor.
- Window imports `Mathlib.Basic.Real.Basic`, which exists in our Mathlib.

## Versions

- **Lean:** `4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release`.
- **Mathlib:** `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, read with a read-only `git rev-parse` in the linked package.
- Both are the versions the three `reproduce.sh` require (their lines 6–7).

## Set-up

- **Copies:** `~/research/compile1228/` holds `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py` from `compile1227h/`. `cmp` finds all seven identical.
- **Links:** the ten `.lake/packages` links were copied with `cp -P`. Their `readlink` targets are equal.
- **Command:** one file per tool call, `timeout 590 onew.sh`, which runs `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean <F>.lean`, with `build/` first on `LEAN_PATH`.
- There was no `lake update`, no cache get and no `lake build`.

**`reproduce.sh`** (read, not run): all three use the same compiler flags, an optional `GET_CACHE=1` branch that runs `lake exe cache get`, an `Audit.lean` of `#print axioms`, and then `check.py`.
- **212** differs: it uses the 74-line `Pinned` (the `extract.sh` output, without `JoinInput`). Ours is that plus one definition. Window uses no `JoinInput`.
- **214 and 216** build the same 81-line `Pinned` as ours. Apart from their temporary folder and `LEAN_PATH` handling, they do not differ from this set-up.

## Axioms per pull request (from `logs/Check212|214|216.log`)

- **212:** `digit`, `first_mode`, `difference` and `denominator`: [propext, Quot.sound]. `sizes` and `leakage`: [propext, Classical.choice, Quot.sound].
- **214:** `word`, `start`, `win` and `step`: [propext]. `cap`: [propext, Quot.sound]. Every other of the 21 public declarations: [propext, Classical.choice, Quot.sound].
- **216:** all 11 public declarations: [propext, Classical.choice, Quot.sound].
- There is no other axiom and no `sorryAx`.

**Conventions:** variables are in ℕ unless said otherwise; `−` is truncated subtraction and `/` is floor division; set(ℓ) is the set of entries of the list ℓ; B = b^s.

## Pull request 212 (`Window.lean`, namespace `Lumen.Window`)

Six public theorems and no definitions. Each is given here in at most two lines; they are printed in full in `logs/Check212.log`.
- **`digit`:** if p>0, Q>0, b=pQ, b=10s and j<s, then for every η, dig(b,(Q^sη)³, rootLen b+(s−1−j)) = ⌊b^(j+1)η³/p^(3s)⌋ mod b.
- **`first_mode`** (in ℤ): if p is prime, p∤Q, k≠0 and |k|<|p|, then for all j and w there is a with (pQ)^j(k+pQw) = p^j·a and p∤a.
- **`difference`** (in ℤ): the ring identity (a+pr+z)³−(a+pr+z')³ = 3(z−z')p²r² + 3p((a+z)²−(a+z')²)r + (a+z)³−(a+z')³.
- **`denominator`:** if p is prime in ℤ, p∤3, p∤a, p∤c, j<s, v<m≤s, s≥2 and D = 2s+m−j−v−2, then s−2 < D, and for every t ∈ ℤ there is R with p∤R and 3(p^j a)p^(s−m)(p^v c)p² + p^(2s+2)t = p^(3s−D)R.
- **`sizes`:** if 10000m ≤ s, m>0, 4000m ≤ j < s, v<m, r<1000m, D is as above and n = s−m−1, then 500m ≤ D−2r, 500m ≤ n−r and D−2r+500m ≤ 2(n−r).
- **`leakage`** (reals; finite X and J): if δ≥0, drop ≥ 0 on J×X, M ≤ Σ_X w, Σ_X drop_j ≤ B for each j ∈ J, and every x ∈ X with ¬ok(x) has some j ∈ J with w(x) ≤ δ·drop_j(x), then M − |J|·δ·B ≤ Σ_{x∈X, ok x} w(x).

**Against the notes** (§7, lines 504–518, and the passages citing each lemma: lines 70–74, 335–351, 405–425, 458–481):
- **Hypotheses the notes omit:**
  - `digit` needs p>0, Q>0 and j<s, which are implicit in the notes' setting.
  - `denominator` needs p∤3, m ≤ s and s ≥ 2. These are not stated where it is cited (line 425).
  - `leakage` needs δ ≥ 0 and drop ≥ 0. The notes say "by nonnegativity".
- **Conclusions the notes add:** line 465 says ord_p U equals the smallest j with k_j ≠ 0, for the whole sum U = Σ k_j b^j. `first_mode` proves only the one-term factorization (pQ)^j(k+pQw) = p^j·a with p∤a. Writing U in that form is not in Lean.
- **`sizes`** matches line 350, min(D−2r, n'−r, 2n'−D) ≥ 500m with n' = s−m−1 and J = 4000m. The third printed conjunct equals 2n'−D ≥ 500m, because neither truncated subtraction can fire.
- **`digit`** matches line 73 in integer form: the digit index 3s−1−j equals rootLen b + (s−1−j) when b = 10s.
- The axiom claim of line 517 is confirmed.

## Pull request 214 (`LiftsGrid`, `Pick`, `Product`, namespace `Lumen.Cube`)

### `from_counts`, as Lean prints it

```
@from_counts : ∀ {p Q b s L : ℕ},
  0 < p → b = p * Q → b = 10 * s → 0 < s → p.Coprime Q →
  ∀ (S : Finset ℕ), S.Nonempty → (∀ η ∈ S, admissible p Q b s η) → 0 < L → prefixCount p Q b s L S →
  ∃ X Y K E W r t,
    X.Nonempty ∧ Y.Nonempty ∧ L ≤ 2 ^ b * X.card ∧
    S.card * (p - p / 2) ^ s ≤ p ^ s * (b * (2 ^ b * 2 ^ b) * Y.card) ∧
    Niceness.JoinInput b X.toList Y.toList ∧ r + t ≡ 0 [MOD b - 1] ∧
    Disjoint K E ∧ Disjoint K W ∧ Disjoint E W ∧
    (∀ x ∈ X, Lumen.Selected.key b s x = K ∧ x ≡ r [MOD b - 1]) ∧
    (∀ y ∈ Y, (Lumen.Full.low b y s).toFinset = E ∧ y ≡ t [MOD b - 1]) ∧
    ∀ x ∈ X, ∀ y ∈ Y, Niceness.JoinPasses b x y ∧ (Niceness.joinWindow b x y).toFinset = W
```
The line breaks are joined; the text is otherwise as printed in `logs/Check214.log`.

### Definitions it uses, in ordinary mathematics

- **Digits:**
  - dig(b,x,i) = ⌊x/b^i⌋ mod b.
  - lowDigits(b,x,k) = [dig(b,x,0),…,dig(b,x,k−1)].
  - rootLen(b) = ⌊(b+3)/5⌋, which is 2s when b = 10s.
- **Words:**
  - low(b,y,s) = lowDigits(b,y²,s) ++ lowDigits(b,y³,s).
  - leftWord(b,x,s) = the s leading digits of (xB)², then those of (xB)³.
- **Common prefixes:**
  - commonTop(b,u,v,k): if u and v have equally many digits, their longest common leading digit string, cut to k; otherwise the empty list.
  - common(b,x,s) = commonTop of (xB)² and (xB+B−1)², cut to s, followed by the same for the cubes.
  - key(b,s,x) = set(common(b,x,s)).
- **The join:**
  - forcedDigits(b,x,y) = lowDigits of n² and of n³ (n = xB+y, s = ⌊rootLen/2⌋ digits each), followed by the two commonTop lists.
  - joinWindow(b,x,y) = the s digits of n³ at positions rootLen(b), …, rootLen(b)+s−1, lowest first.
  - A_b: the n whose square and cube have b digits in total (n < b^rootBound) and with n²+n³ ≡ b(b−1)/2 (mod b−1).
  - JoinPasses(b,x,y): xB+y ∈ A_b, forcedDigits has no repeats, and no forced digit lies in joinWindow.
- **Defined in 214:**
  - cap(p,Q,E): for every c, at most ⌊p/2⌋ elements d ∈ E have d mod Q = c.
  - start(b,Q,s,η) = ⌊(Q^sη)³/b^(2s)⌋.
  - win(b,Q,s,η,h) = lowDigits(b, start + Q^s·3η²·h, s).
  - admissible(p,Q,b,s,η): η < p^s; gcd(p,3η²) = 1; low(b,Q^sη,s) has no repeats; and cap(p,Q, set(low(b,Q^sη,s))).
  - row(p,b,s,h,r,E,W,x): x = p^s h + p^(2s) t for some t; B ≤ 2x; x < B; x ≡ r (mod b−1); leftWord(b,x,s) has no repeats; and set(leftWord) misses E and misses W.
  - prefixCount(p,Q,b,s,L,S): for every h < p^s and every η ∈ S there are r and a finite set X with r + Q^sη ≡ 0 (mod b−1), |X| ≥ L, and row(p,b,s,h,r, set(low(b,Q^sη,s)), set(win(b,Q,s,η,h)), x) for every x ∈ X.

### `from_counts` in ordinary mathematics

The statement holds for all naturals p, Q, b, s, L and every finite set S of naturals.

**Hypotheses:** (1) p > 0. (2) b = pQ. (3) b = 10s. (4) s > 0. (5) gcd(p,Q) = 1. (6) S is nonempty. (7) Every η ∈ S satisfies admissible(p,Q,b,s,η). (8) L > 0. (9) prefixCount(p,Q,b,s,L,S).

**Conclusion:** there are finite sets X, Y, K, E, W and naturals r, t such that:
1. X is nonempty.
2. Y is nonempty.
3. L ≤ 2^b·|X|.
4. |S|·(p−⌊p/2⌋)^s ≤ p^s·b·2^b·2^b·|Y|.
5. JoinInput(b, X, Y), with X and Y in Finset order. Here this says every x ∈ X has b^(s−1) ≤ x < B and every y ∈ Y has y < B.
6. r + t ≡ 0 (mod b−1).
7. K∩E = ∅.
8. K∩W = ∅.
9. E∩W = ∅.
10. Every x ∈ X has key(b,s,x) = K and x ≡ r (mod b−1).
11. Every y ∈ Y has set(low(b,y,s)) = E and y ≡ t (mod b−1).
12. Every x ∈ X and y ∈ Y have JoinPasses(b,x,y) and set(joinWindow(b,x,y)) = W.

### The other public declarations (two lines each at most)

- **`window`:** if b=pQ, rootLen b = 2s, b>0 and x = p^s h + p^(2s) t for some t, then joinWindow(b,x,Q^sη) = win(b,Q,s,η,h) for every η.
- **`step`:** if b=pQ, b>0 and i ≤ s, then dig(b, A+Q^sC(h+p^i t), i) = (⌊(A+Q^sCh)/b^i⌋ + Q^(s−i)Ct) mod b.
- **`children`:** if b=pQ, b>0, i<s, gcd(p,Q)=gcd(p,C)=1 and cap(p,Q,E), then at least p−⌊p/2⌋ values t<p have dig(b,A+Q^sC(h+p^i t),i) ∉ E.
- **`rows`** (definition): the h < p^i whose digits 0…i−1 of A+Q^sCh all lie outside E.
- **`count`:** if p>0 and the hypotheses of `children` hold, then |rows(i)| ≥ (p−⌊p/2⌋)^i for every i ≤ s.
- **`through_window`:** if p>0, b=pQ, b>0, gcd(p,Q)=gcd(p,3η²)=1 and cap(p,Q,E), then at least (p−⌊p/2⌋)^s values h < p^s have E ∩ set(win(b,Q,s,η,h)) = ∅.
- **`bucket`:** if S is a nonempty finite set and f is any map, some a ∈ S has |S| ≤ |f(S)|·|{x∈S : f x = f a}|.
- **`good`** (definition): set(low(b,Q^sη,s)) ∩ set(win(b,Q,s,η,h)) = ∅.
- **`instDecidableGood`:** the decidability instance of `good`.
- **`label`** (definition): η ↦ (Q^sη mod (b−1), set(low(b,Q^sη,s)), set(win(b,Q,s,η,h))).
- **`label_count`:** if b>1, then for every S there are at most b·2^b·2^b labels.
- **`columns`:** if p>0, b=pQ, b>1, gcd(p,Q)=1, S is nonempty and every η ∈ S is admissible, then there are h<p^s, T ⊆ S and a ∈ T with |S|(p−⌊p/2⌋)^s ≤ p^s·b·2^b·2^b·|T|, and every η ∈ T is good at h with label(η) = label(a).
- **`passes`:** if b=pQ, b=10s, s>0, row(p,b,s,h,r,E,W,x), η is admissible, r+Q^sη ≡ 0, set(low(b,Q^sη,s)) = E, set(win) = W and E∩W = ∅, then JoinPasses(b,x,Q^sη) and set(joinWindow(b,x,Q^sη)) = W.

### Against the notes (§2 and §3, lines 65–155; §7, lines 344–367)

- **Hypotheses the notes omit:** none of substance.
  - Lean needs p>0 and gcd(p,Q)=1, where the notes assume p prime and p∤Q.
  - Lean needs neither p prime nor the range p^(7+δ) ≤ Q ≤ p^(15/2).
  - Inputs 1–2 of the notes' §3 match `admissible` and `prefixCount` item by item. The residue r and the set X may depend on h and η, as "for each h<p^s, η∈S" says.
- **Conclusions the notes add:**
  - The size bounds of §1 (|X| ≥ B/((b−1)p^(2s))·exp(−O(s)), |Y| ≥ p^s·exp(−O(s))) and the κ < 1/8 statement. These are written, as §7 says; the Lean conclusion has only items 3–4.
  - "One shift h for the entire product", x of the form (2), and Y = Q^s·T. The printed conclusion names no h and no t, and does not relate X or Y to S.
  - B ≤ 2x. JoinInput gives only b^(s−1) ≤ x.
- **Matched:** everything else in §1 is a printed conclusion: pinned domains, all pairs passing, the common mask constant on X, the low mask constant on Y, opposite residues, a constant window set, and the three sets pairwise disjoint.
- §3's (6) is printed conclusions 3–4, since b·4^b = b·2^b·2^b.
- Line 364 ("all ten theorem reports … subsets of propext, Classical.choice, Quot.sound") is confirmed.

## Pull request 216 (`Markers.lean`, namespace `Lumen.Markers`)

### `realize` and `pair`, as Lean prints them

```
@realize : ∀ {b s d k : ℕ} {Y U W : Finset ℕ},
  Niceness.rootLen b = 2 * s →
    (∀ y ∈ Y, tailSet b s y ⊆ U) →
      small U k < (Finset.image (tailSet b s) Y).card →
        (∀ M ⊆ U, k ≤ M.card → ∃ X, compatible b s X Y U W M ∧ small M d < (Finset.image (trace b s M) X).card) →
          ∃ D ⊆ U, d ≤ D.card ∧ ∃ f g, matrix b D f g
@pair : ∀ {b s x y : ℕ} {X Y U W M D a c : Finset ℕ},
  Niceness.rootLen b / 2 = s →
    compatible b s X Y U W M →
      c ⊆ D → x ∈ X → y ∈ Y → D ∩ trace b s M x = a → M ∩ tailSet b s y = c → (Niceness.JoinPasses b x y ↔ Disjoint a c)
```

### Definitions they use (besides those of the 214 section)

- **small(U,d):** the number of subsets of U with fewer than d elements.
- **tailSet(b,s,y):** set(low(b,y,s)).
- **trace(b,s,M,x):** M ∩ key(b,s,x).
- **compatible(b,s,X,Y,U,W,M):** (1) U∩W = ∅. (2) Every x ∈ X has b^(s−1) ≤ x < B, common(b,x,s) without repeats, key(b,s,x) ∩ W = ∅ and key(b,s,x) ∩ U ⊆ M. (3) Every y ∈ Y has y < B, low(b,y,s) without repeats, and tailSet(b,s,y) ⊆ U. (4) Every x ∈ X and y ∈ Y have xB+y ∈ A_b and set(joinWindow(b,x,y)) ⊆ W.
- **matrix(b,D,f,g),** for maps f, g from finite sets to naturals: f is injective on the subsets of D, and so is g; JoinInput(b, {f(a): a ⊆ D}, {g(c): c ⊆ D}); for all a, c ⊆ D, JoinPasses(b,f(a),g(c)) ⇔ a∩c = ∅.

### `realize` in ordinary mathematics

The statement holds for all naturals b, s, d, k and finite sets Y, U, W.

**Hypotheses:**
1. rootLen(b) = 2s.
2. tailSet(b,s,y) ⊆ U for every y ∈ Y.
3. small(U,k) < the number of distinct sets tailSet(b,s,y), y ∈ Y.
4. For every M ⊆ U with |M| ≥ k there is a finite X with compatible(b,s,X,Y,U,W,M) and small(M,d) < the number of distinct sets trace(b,s,M,x), x ∈ X.

**Conclusion:** there are D ⊆ U with |D| ≥ d and maps f, g with matrix(b,D,f,g).

### `pair` in ordinary mathematics

The statement holds for all naturals b, s, x, y and finite sets X, Y, U, W, M, D, a, c.

**Hypotheses:** (1) ⌊rootLen(b)/2⌋ = s. (2) compatible(b,s,X,Y,U,W,M). (3) c ⊆ D. (4) x ∈ X. (5) y ∈ Y. (6) a = D ∩ M ∩ key(b,s,x). (7) c = M ∩ tailSet(b,s,y).

**Conclusion:** JoinPasses(b,x,y) holds if and only if a∩c = ∅.

### The other public declarations

- **`extract`:** if F is a finite family of subsets of U with small(U,d) < |F|, then F shatters some M ⊆ U with |M| ≥ d.
- **`choose_labels`:** if every a ⊆ D equals F(x) for some x ∈ S, then there is an f, injective on the subsets of D, with f(a) ∈ S and F(f(a)) = a for all a ⊆ D.
- **`popular`:** if K>0 and f takes at most K values on the finite set S, then some T ⊆ S has |S| ≤ 2|T| and |S| < 2K·|{y∈S : f y = f x}| for every x ∈ T.
- **`rejection`:** if F(x) ⊆ D for all x ∈ S, then some a ⊆ D has |{x∈S : F x = a}|·2^|D| ≤ |S|.

### Against the notes (§1, lines 11–43; §7, lines 443–494; §8, lines 540–561)

- **Hypotheses the notes omit:** none.
  - §7's list covers `compatible`: b^(s−1) ≤ x < B, y < B, the sieve via `band`, windows in I = W, suffix lists repetition-free in U, common lists repetition-free, missing I and meeting U only inside M.
  - Hypothesis 4 of `realize` is for every M ⊆ U with |M| ≥ k. The notes' §6 is written for "any M ⊆ U with |M| ≥ k" (line 337).
  - `pair`'s hypothesis c ⊆ D is met by the notes' choice C ⊆ D₀ ⊆ D_*.
- **Conclusions the notes add to the printed `realize`:**
  - §1's result (1) is stated for subsets of [d]. Lean gives subsets of some D ⊆ U with |D| ≥ d; the restriction and relabelling are written, as line 481 says.
  - "One shift, one pair of opposite residues".
  - Common and low lists meeting the markers "exactly in the requested patterns".
  - Failing pairs having "the correct lengths, sieve and window exclusion" and failing "at a shared marker".
  - f(a) and g(c) lying in X and Y.
  - b^Ω(s) representatives (§7.1).
  - None of these is in the printed conclusion: `matrix` states only injectivity, JoinInput and the iff.
- **`pair`** matches "the actual join iff".
- Line 560 (only propext, Classical.choice, Quot.sound) is confirmed.
- "No build dependency on #212 or #214" is confirmed: Markers imports only `Selected` and Mathlib.

## Files (`contrib-checks/compile-2026-12-28/`)

- **Logs:** `logs/`, one per compile, twelve in all. The Pinned log holds the file's hash, not its text.
- **Our check files:** `eventeo/mine/Check212.lean` (cf2bfd4d…b5fa), `Check214.lean` (b8f93fda…694b) and `Check216.lean` (f02182d3…9fad). The copies on eventeo have the same hashes. Check214 also `#print`s the pinned, `Lumen.Full` and `Selected` definitions that all three statements use. Check216 prints only its own definitions.
- **Scripts:** `eventeo/onew.sh` (670fd6e5…3ea8) and `eventeo/wrap.py` (f0367164…1b8c), unchanged copies. Their hashes equal those of the earlier report's copies and of the copies on eventeo.

## Unusual

- My first copy of the wrapper scripts failed on a wrong relative path. No file moved, and the corrected command followed.
- No Python ran on ivory. ivory's load1 was 1.09 at the start.
- Nothing of mine is left running on ivory or eventeo. eventeo powered off at 03:28:33 UTC.
- The harness declined the write of this report, so it is returned as text.

# Lean compile of pull request 210, selected-masks (2026-12-27)

*Recorded by the research coordinator from the compile agent's returned text: the harness declined the agent's own
write of this file. The text below is the agent's report, unchanged except for this note.*

**Result:**
- `Selected.lean` compiles, unmodified, with `-DwarningAsError=true`: exit 0, 0 warnings, 0 errors, no `sorry`.
- It imports `Join.lean` and `Mass.lean`, both unmodified and with the same sha256 as in the earlier report. It also needs the module `Pinned`, which I made by hand as `reproduce.sh` describes, from our read-only copies of the pinned files. All three compile with exit 0 and 0 warnings.
- Our check file `CheckH.lean` compiles with exit 0.
- Our Lean and Mathlib versions are the ones the contribution names.
- All 9 public declarations of `Selected.lean` (7 theorems, 2 definitions) depend on exactly propext, Classical.choice and Quot.sound.
- The printed statement of `rectangle` matches the notes on every hypothesis and every conclusion. The notes add one sentence that is not a conclusion of the theorem (see "Compared with the notes").
- This report judges no mathematics.

All clock times below come from `date -u` in the same call.
- **Wake:** eventeo did not answer at 23:47:34 UTC. `wake-eventeo` ran once, from 23:47:44 to 23:48:40 UTC, and reported "up after 49 s".
- **Hold file:** `~/research/keep-up.compile1227h` existed from 23:48:44 to 23:49:43 UTC.
- **Compiles:** they ran from 23:49:11 UTC (start of the Pinned log) to 23:49:35 UTC (end of the CheckH log), with no measurable lock wait.
- **Power-off:** at 23:49:44 UTC, `off_if_idle.sh` printed "eventeo powering off" and exited 0.

## Source

- **Working copy:** `~/projects/niceness-conjectures`, branch main, at `3e62bb684742c3e3b23bded7a82a8b83a4c9dfe8`, equal to `origin/main`.
  - `git status` showed no local changes, and I changed nothing there.
  - `git diff 9631c463 HEAD -- contrib/lumen/selected-masks contrib/lumen/full-heads` is empty, so both folders are as merged.
- **Transfer:** `Join.lean`, `Mass.lean` and `Selected.lean` went to `src/` on eventeo as a tar stream. The sha256 values are equal on both machines.
- **Not run:**
  - `reproduce.sh`, `../full-heads/extract.sh` and `check.py` were read but not run.
  - `NOTES.md` was read only for the comparison below.

| file | lines | sha256 |
|---|---|---|
| Selected.lean | 201 | 08e70d439b3596e88124b154466d8d7fdc072ec66e17cc4122b370d0bc92af11 |
| Join.lean | 93 | ff1d415608b1f468899bbcc9fcae011349198a401ad5db472c9575c998582ff6 (= earlier report) |
| Mass.lean | 84 | d9d997600a7f453d79f4ca8033aa47b656d068ea9fa6fbc6d267fa19f29ab051 (= earlier report) |
| reproduce.sh | 43 | 2da39e9fa69e9843542fec408d5a3c13bda56d3a9ce2cbf04371c2bc7e6ceaff |
| check.py | 24 | caf584e11f304b8dd7f88f89f977217d93eb9408003fbd72a081c7c9f883b3a0 |
| NOTES.md | 92 | 83cc1d287deff6d88df4465205186b9ee410da80d235ef6e333589b80ebafdf5 |
| ../full-heads/extract.sh | 12 | e2cecaa7119d00402d5bee05551200791a249c4bd7db0c5e0d9b495c3ec32897 (= earlier report) |

## The module `Pinned`

**What `reproduce.sh` does (lines 12–16):**
- It runs `../full-heads/extract.sh`, which prints four imports, `Basic.lean` lines 15–26 and 58–85, `Statements.lean` lines 67–95, and then `end Niceness`. It drops that last line with `sed '$d'`.
- It appends `Statements.lean` lines 104–110 from `F6FULL/conj6full-audit/upstream-2c578d2/NicenessConjectures/`.
- It appends the line `end Niceness`.

**Inputs:** our copies `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Basic.lean` and `Statements.lean`.
- `Basic.lean`: sha256 7070df0c…f513a, 122 lines.
- `Statements.lean`: sha256 4cea6a1a…b08646, 270 lines.
- Both hashes equal those in the earlier report and those of the repository's vendored `F6FULL` copy, which is what the script reads.

**What went in (81 lines):**

| Pinned lines | source |
|---|---|
| 1–4 | the four `import` lines of `extract.sh` |
| 5–16 | Basic 15–26 |
| 17–44 | Basic 58–85 |
| 45–73 | Statements 67–95 |
| 74–80 | Statements 104–110: `JoinInput` and its doc comment |
| 81 | `end Niceness` |

**How it was made:**
- I ran the same `echo` and `sed -n` lines by hand on ivory and streamed the output over ssh straight into `~/research/compile1227h/src/Pinned.lean` on eventeo. No copy exists on ivory.
- Its sha256 is `3a2f3fc8fc50411c72f650b0778f459133f09fc6b2e088e6410d782cb8a9c8f8`, the same on both ends.
- Its first 73 lines are byte-identical (`cmp`) to the first 73 lines of the earlier report's `Pinned.lean`.

**`JoinInput`, as pinned:** for b and lists X, Y, let s = ⌊rootLen(b)/2⌋. Then:
- X has no repeats, and Y has no repeats;
- every x ∈ X has b^(rootLen(b)−s−1) ≤ x < b^(rootLen(b)−s);
- every y ∈ Y has y < b^s.

## Scan (rule 5)

**Coverage:**
- All 201 lines of `Selected.lean` were read.
- They were searched for every term of rule 5: #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry, admit, axiom and opaque.
- They were also searched for set_option, notation, attribute, instance, private, decide, partial, noncomputable and #print.

**Absent:**
- every term of rule 5;
- set_option, notation, attribute, instance, partial, noncomputable and #print.

**Hits outside rule 5's list:**
- `decide`, three times. Each is the tactic `by decide` on a closed numeral, checked by the kernel; none is `native_decide`.
  - Lines 79 and 80: `(2:ℕ) ≠ 0` and `(3:ℕ) ≠ 0`.
  - Line 84: the side goal of `Nat.mul_div_cancel` that the divisor 2 is positive.
- `private`, once: `full_length` at line 36, a helper for `band`.
  - It is not public, so it is not in the check file.
  - Its axioms are counted in `band`'s.

**Lines 7–9** are a comment naming the contributor.

**Declarations** (namespace `Lumen.Selected`):
- public theorems: `forced_exact`, `common_left`, `band`, `masked`, `keys`, `select_key` and `rectangle`;
- public definitions: `common` and `key`.

**Imports:** `Join`, `Mass`, `Mathlib.Data.Nat.Digits.Lemmas`, `Mathlib.Data.Finset.Card` and `Mathlib.Data.Finset.Powerset`. So the order is Pinned, Join, Mass, Selected.

**`reproduce.sh`** (read, not run):
- It checks the Mathlib commit and the Lean version.
- It makes `Pinned` in a `mktemp -d` folder, as above.
- An optional `GET_CACHE=1` branch runs `lake exe cache get` for the imported Mathlib modules.
- It compiles Pinned, Join, Mass and Selected with warnings as errors.
- It writes an audit file with `#print axioms` of the seven public theorems and `#check rectangle`, then runs `check.py`.

**`check.py`** (read, not run): it imports a Python module from the repository's `W3/c4a/` and asserts properties of one numerical example (b = 60).

## Versions

- **Lean:** 4.36.0 is named. Ours prints `Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`.
- **Mathlib:** commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` is named (`reproduce.sh` line 6). Ours is the same, read with a read-only `git rev-parse` in the linked package.

## Set-up and compiles

**Set-up:**
- `~/research/compile1227h/` holds copies of seven files from `compile1227g/`: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `one.sh`, `onew.sh` and `wrap.py`.
- `cmp` found all seven identical.
- The ten `.lake/packages` links were copied with `cp -P`. `readlink` gives the same targets.
- There was no `lake update`, no cache get, no `lake build`, and nothing was pushed.

**Command:**
- Each file went through `onew.sh`: `flock ~/research/pr-lean.lock nice -n 10 timeout 540 python3 -I wrap.py lean -DwarningAsError=true -o build/<F>.olean src/<F>.lean`.
- `build/` was first on `LEAN_PATH`.
- An outer `timeout 590` wrapped each file; it never fired.
- The files ran one at a time, in the foreground: Pinned, Join, Mass, Selected. These four ran sequentially in one tool call that stopped at the first failure. The check file ran in a second call.

**Results** (every file: exit 0, 0 warnings):

| file | start (UTC) | compile wall | peak RSS |
|---|---|---|---|
| Pinned (generated) | 23:49:11 | 9.3 s | 1.66 GiB |
| Join | 23:49:20 | 1.7 s | 1.70 GiB |
| Mass | 23:49:22 | 3.2 s | 1.80 GiB |
| Selected | 23:49:26 | 2.7 s | 1.84 GiB |
| CheckH (ours) | 23:49:34 | 1.5 s | 1.80 GiB |

**Log check:** `grep -ciE 'warning|error|sorry'` gives 0 in all five logs, header excluded.

## Axioms

These come from `logs/CheckH.log`. The check file imports `Selected`. It runs `#print` of the two definitions, `#check @` of the seven theorems, and `#print axioms` of all nine.
- **propext, Classical.choice and Quot.sound:** all nine declarations: `common`, `key`, `forced_exact`, `common_left`, `band`, `masked`, `keys`, `select_key` and `rectangle`.
- There is no other axiom and no `sorryAx`.

## Statements

**Conventions:**
- Variables are in ℕ.
- ℕ `−` is truncated subtraction, and `/` is floor division.
- The namespace is `Lumen.Selected`.

**Definitions used, as in the earlier report:**
- **L:** L = rootLen(b) = ⌊(b+3)/5⌋.
- **dig:** dig(b,x,i) = ⌊x/b^i⌋ mod b.
- **lowDigits:** lowDigits(b,x,k) = [dig(b,x,0), …, dig(b,x,k−1)].
- **commonTop(b,u,v,k):** if u and v have equally many digits, the longest common prefix of their digit strings, most significant first, cut to k; otherwise the empty list.
- **forcedDigits, joinWindow, JoinPasses, A_b:** as pinned.
- **leftWord(b,x,s):** the s leading digits of (xb^s)², then the s leading digits of (xb^s)³.
- **low(b,y,s):** lowDigits(b,y²,s) ++ lowDigits(b,y³,s).
- **joinWindow(b,0,y):** when L = 2s, the s digits of y³ at positions 2s, …, 3s−1.

### `rectangle`, as Lean prints it

```
@rectangle : ∀ {P Q b s L r t : ℕ} (X Y E : Finset ℕ),
  b = P * Q →
    b = 10 * s →
      0 < s →
        r + t ≡ 0 [MOD b - 1] →
          0 < X.card →
            0 < Y.card →
              0 < L →
                (∀ x ∈ X,
                    P ^ (2 * s) ∣ x ∧
                      b ^ s ≤ 2 * x ∧
                        x < b ^ s ∧
                          x ≡ r [MOD b - 1] ∧
                            (Lumen.Full.leftWord b x s).Nodup ∧ Disjoint (Lumen.Full.leftWord b x s).toFinset E) →
                  (∀ y ∈ Y,
                      Q ^ s ∣ y ∧
                        y < b ^ s ∧
                          y ≡ t [MOD b - 1] ∧
                            (Lumen.Full.low b y s).Nodup ∧
                              (Lumen.Full.low b y s).toFinset = E ∧
                                ∀ d ∈ Lumen.Full.low b y s, d ∉ Niceness.joinWindow b 0 y) →
                    (∀ y ∈ Y,
                        L ≤
                          {x ∈ X |
                              Disjoint (Lumen.Full.leftWord b x s).toFinset
                                (Niceness.joinWindow b 0 y).toFinset}.card) →
                      ∃ K A B,
                        A ⊆ X ∧
                          B ⊆ Y ∧
                            L ≤ 2 * 2 ^ b * A.card ∧
                              Y.card * L ≤ 2 * X.card * B.card ∧
                                Niceness.JoinInput b A.toList B.toList ∧
                                  (∀ x ∈ A, key b s x = K) ∧ ∀ x ∈ A, ∀ y ∈ B, Niceness.JoinPasses b x y
```

### `rectangle` in ordinary mathematics

The statement holds for all natural numbers P, Q, b, s, L, r, t and all finite sets X, Y, E of natural numbers.

**Hypotheses:**
1. b = PQ.
2. b = 10s.
3. s > 0.
4. r + t ≡ 0 (mod b − 1).
5. X is nonempty.
6. Y is nonempty.
7. L > 0.
8. For every x ∈ X, all of these hold:
   - P^(2s) divides x;
   - b^s ≤ 2x;
   - x < b^s;
   - x ≡ r (mod b − 1);
   - the list leftWord(b,x,s) has no repeats;
   - no entry of leftWord(b,x,s) lies in E.
9. For every y ∈ Y, all of these hold:
   - Q^s divides y;
   - y < b^s;
   - y ≡ t (mod b − 1);
   - the list low(b,y,s) has no repeats;
   - the set of entries of low(b,y,s) is exactly E;
   - no entry of low(b,y,s) occurs in joinWindow(b,0,y).
10. For every y ∈ Y, at least L elements x ∈ X have no entry of leftWord(b,x,s) in joinWindow(b,0,y).

**Conclusion:** there exist finite sets K, A, B of natural numbers such that all of these hold:
1. A ⊆ X.
2. B ⊆ Y.
3. L ≤ 2·2^b·|A|.
4. |Y|·L ≤ 2·|X|·|B|.
5. JoinInput(b, A, B) holds, with A and B taken as lists in Finset order. Here rootLen(b) = 2s, so this says:
   - every x ∈ A has b^(s−1) ≤ x < b^s;
   - every y ∈ B has y < b^s;
   - the no-repeats parts hold for any Finset.
6. key(b,s,x) = K for every x ∈ A.
7. JoinPasses(b,x,y) holds for every x ∈ A and every y ∈ B.

### The six other public theorems

**`forced_exact`**

Lean prints: `∀ {b s}, rootLen b / 2 = s → ∀ x y, forcedDigits b x y = low b y s ++ common b x s`.
- **Hypothesis:** ⌊rootLen(b)/2⌋ = s.
- **Conclusion:** for all x and y, the list forcedDigits(b,x,y) equals low(b,y,s) followed by common(b,x,s).

**`common_left`**

Lean prints: `∀ b x s, (common b x s).Sublist (leftWord b x s)`.
- **Hypotheses:** none.
- **Conclusion:** common(b,x,s) is a sublist of leftWord(b,x,s).

**`band`**

Lean prints: `∀ {b s x y}, b = 10*s → 0 < s → b^s ≤ 2*x → x < b^s → y < b^s → x+y ≡ 0 [MOD b-1] → x*b^s + y ∈ Niceness.A b`.
- **Hypotheses:**
  - b = 10s;
  - s > 0;
  - b^s ≤ 2x;
  - x < b^s;
  - y < b^s;
  - x + y ≡ 0 (mod b − 1).
- **Conclusion:** x·b^s + y ∈ A_b.

**`masked`**

Lean prints:
```
∀ {P Q b s x y}, b = P*Q → b = 10*s → 0 < s → P^(2*s) ∣ x → Q^s ∣ y → b^s ≤ 2*x → x < b^s → y < b^s →
  x + y ≡ 0 [MOD b-1] → (low b y s ++ leftWord b x s).Nodup →
  (∀ d ∈ low b y s, d ∉ joinWindow b 0 y) → Disjoint (key b s x) (joinWindow b 0 y).toFinset → JoinPasses b x y
```
- **Hypotheses:**
  - b = PQ;
  - b = 10s;
  - s > 0;
  - P^(2s) divides x;
  - Q^s divides y;
  - b^s ≤ 2x;
  - x < b^s;
  - y < b^s;
  - x + y ≡ 0 (mod b − 1);
  - the single list low(b,y,s) ++ leftWord(b,x,s) has no repeats;
  - no entry of low(b,y,s) occurs in joinWindow(b,0,y);
  - key(b,s,x) is disjoint from the set of entries of joinWindow(b,0,y).
- **Conclusion:** JoinPasses(b,x,y).

**`keys`**

Lean prints: `∀ {b s}, 1 < b → ∀ X : Finset ℕ, (X.image (key b s)).card ≤ 2^b`.
- **Hypothesis:** b > 1.
- **Conclusion:** for every finite set X, the sets key(b,s,x) for x ∈ X take at most 2^b distinct values.

**`select_key`**

Lean prints:
```
∀ {L D} (X Y : Finset ℕ) (g win : ℕ → Finset ℕ), 0 < X.card → 0 < Y.card → 0 < L → (X.image g).card ≤ D →
  (∀ y ∈ Y, L ≤ {x ∈ X | Disjoint (g x) (win y)}.card) →
  ∃ K ∈ X.image g, L ≤ 2*D*{x ∈ X | g x = K}.card ∧ Y.card*L ≤ 2*X.card*{y ∈ Y | Disjoint K (win y)}.card
```
- **Hypotheses:**
  - X and Y are nonempty finite sets of naturals;
  - L > 0;
  - g and win are arbitrary maps from ℕ to finite sets of naturals;
  - g takes at most D distinct values on X;
  - for every y ∈ Y, at least L elements x ∈ X have g(x) disjoint from win(y).
- **Conclusion:** some K = g(x₀), with x₀ ∈ X, satisfies both:
  - L ≤ 2D·|{x ∈ X : g(x) = K}|;
  - |Y|·L ≤ 2|X|·|{y ∈ Y : K is disjoint from win(y)}|.

### The two definitions, as Lean prints them

```
def Lumen.Selected.common : ℕ → ℕ → ℕ → List ℕ :=
fun b x s =>
  Niceness.commonTop b ((x * b ^ s) ^ 2) ((x * b ^ s + b ^ s - 1) ^ 2) s ++
    Niceness.commonTop b ((x * b ^ s) ^ 3) ((x * b ^ s + b ^ s - 1) ^ 3) s
def Lumen.Selected.key : ℕ → ℕ → ℕ → Finset ℕ :=
fun b s x => (common b x s).toFinset
```

**common(b,x,s):**
- It is commonTop of (xb^s)² and (xb^s + b^s − 1)², cut to s, followed by commonTop of (xb^s)³ and (xb^s + b^s − 1)³, cut to s.
- In words: the leading digits shared by the squares at the two ends of the block x·b^s + [0, b^s − 1], then those shared by the cubes.

**key(b,s,x):** the set of entries of common(b,x,s).
- Note the argument order: `key b s x` but `common b x s`.

## Compared with the notes

I read the notes (`NOTES.md` lines 9–66 and 82–84) only for this comparison. Their symbols map to the Lean as follows:
- H = leftWord;
- D = common;
- E(y) = low;
- W(y) = joinWindow(b,0,y);
- K(x) = set(D(x)) = key.

**`rectangle`, hypotheses.** The notes state:
- b = PQ = 10s and s > 0 (line 11);
- X and Y nonempty, in residue classes r and t with r + t ≡ 0 mod (b − 1) (lines 19–20);
- for x ∈ X: P^(2s) | x, B ≤ 2x, x < B, and H(x) has no repeats and misses a fixed set E (lines 22–23);
- for y ∈ Y: Q^s | y, y < B, and E(y) has no repeats, has set E, and misses W(y) (lines 24–25);
- for each column, at least L > 0 rows with H(x) ∩ W(y) = ∅ (lines 26–27).

Each of the ten printed hypotheses is in this list. **The notes omit no hypothesis.**

**`rectangle`, conclusions.** The notes state, in lines 29–34:
- A ⊆ X and C ⊆ Y (Lean's B);
- L ≤ 2·2^b|A| and |Y|L ≤ 2|X||C|;
- the sets give valid `JoinInput` lists;
- K is constant on A;
- every pair in A × C passes.

Each matches a printed conclusion.

**Added by the notes:**
- Lines 35–36: "Membership of a selected column tests only K ∩ W(y) = ∅ against the prefix".
- Lines 54–55: A and B described as "the two filters".
- The printed statement says neither of these. It only asserts that some B ⊆ Y exists with the listed properties. It does not say that B is the set of y ∈ Y with K ∩ W(y) = ∅, nor that A is a fibre of key.
- That is how the proof builds them (Selected lines 173–176), not a conclusion of the theorem.
- Neither the notes nor the printed statement say that K is the key of some element of A.

**The other theorems:**
- **`forced_exact`** (notes lines 40–41): the notes do not repeat the Lean hypothesis ⌊rootLen(b)/2⌋ = s. It holds under the notes' standing assumption b = 10s.
- **`keys`** (lines 42–43): the notes do not repeat the hypothesis b > 1. It follows from b = 10s and s > 0.
- **`common_left`** (lines 42–43): it has no hypotheses; the notes' description matches.
- **`band`** (lines 44–48): its hypotheses are the notes' "half-open band" and "residue condition" plus the standing assumptions. The hypothesis y < B is not stated in that bullet.
- **`masked`** (lines 49–51): the notes do not list its hypotheses; they are printed above. In particular:
  - low(b,y,s) ++ leftWord(b,x,s) has no repeats, as one list;
  - E(y) misses W(y);
  - K misses W(y).
  - The notes' "does not assume that all of H(x) misses W(y)" agrees with the printed statement.
- **`select_key`** (lines 52–55 and 60): consistent with the printed statement. `rectangle` applies it with g = key, win(y) = set(W(y)) and D = 2^b.
- **Versions and axioms** (lines 82–84): the notes say all files compiled with warnings as errors and that the seven public theorems' reports list only propext, Classical.choice and Quot.sound. Confirmed. The two definitions have the same three axioms.
- **The `Pinned` extraction** (lines 74–81): the notes describe the `extract.sh` extraction plus Statements 104–110. This matches `reproduce.sh`.
- I do not judge whether the notes' setting meets these hypotheses.

## Files (`contrib-checks/compile-2026-12-27h/`)

- **Logs:** `logs/`, one each for Pinned, Join, Mass, Selected and CheckH. The Pinned log holds the file's sha256, not its text.
- **Our check file:** `eventeo/mine/CheckH.lean`. Its sha256 is `8fe9184c1c2afe96e546811c9cc97cb034846de1ae14f27d37da7dc790d7fb36`, the same as the copy on eventeo.
- **Scripts:** `eventeo/onew.sh` (sha256 670fd6e5…3ea8) and `eventeo/wrap.py` (sha256 f0367164…1b8c), unchanged copies. Their hashes equal those of the earlier report's copies and of the copies on eventeo.
- **`Pinned.lean`:** not here. It exists only on eventeo, in `~/research/compile1227h/src/`, which stays there.

## Unusual

- The four contributed-file compiles ran in one tool call, one after another. Each had its own `flock`, its own inner `timeout 540` and its own outer `timeout 590`. The assignment's wording could be read as one call per file.
- ivory's load1 was 3.18 at the start. Nothing was computed on ivory beyond `sed`, `sha256sum`, `tar` and `git`.
- The harness declined the write of this report, so it is returned as text.
- Nothing of ours is left running on ivory or on eventeo.
- eventeo was powered off by `off_if_idle.sh` at 23:49:44 UTC.

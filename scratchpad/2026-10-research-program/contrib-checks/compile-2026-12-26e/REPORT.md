# Lean compile of one contributed file: Effective (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: `Effective.lean` compiles with exit 0 and no warnings, and so does our check file. All four public theorems use
only propext, Classical.choice and Quot.sound. The scan found nothing that executes code or weakens a proof. The one
`decide` is a kernel check of the natural-number inequality 4100 + 32900·2 < 72000. The file states four elementary
real-number lemmas, and every geometric or arithmetic input they need is a hypothesis. Nothing in the file mentions
bases, digits, rectangles, windows, covers, packings or any conjecture. The links to §2 and §3 of the written argument
exist only in the docstrings.**

Times are from `date -u` in the logs. The compile ran on eventeo from 14:03:01 to 14:03:04 UTC, and the check file from
14:03:12 to 14:03:13 UTC.

The source is a tar-stream copy (`git archive`) of `contrib/lumen/effective-strip/Effective.lean`, taken from the public
working copy at `origin/main` = `86aa8dec4143a77fefafa35077ccb7b2e4fa972a`. The file was not edited. `reproduce.sh` and
`check.py` were not run, and `NOTES.md` was used only for the quotation below.

eventeo was already up at 14:02:50 UTC (up 10 minutes, load 0.00), so it was not woken. Our hold file
`~/research/keep-up.compile1226e` existed from 14:02:54 to 14:03:36 UTC. At 14:03:36 `off_if_idle.sh` printed that
eventeo stays up because of another job's hold file, and did nothing. That is expected. Nothing else on eventeo was
touched.

## sha256 (ivory = eventeo)

| file | sha256 |
|---|---|
| effective-strip/Effective.lean (`git show origin/main:` on ivory; `src/` on eventeo; also in the log) | e2c35b8009e240730ff09c3a41fb8befe946f3088a9a6b8c1b5b9ffea6aaf9ab |
| CheckEffective.lean (ours) | 78f32479a180db0b7456d2712e95c68afe65e92cff0d627659105228ad61e885 |
| logs/Effective.log | a8734d41fa4e106e4fe2f84d1b85fcf9667de48622a17783054fab1046abf9b4 |
| logs/CheckEffective.log | 8e4201c3afa6c9655e802dfd186f06c69197308c566173ff8bcc4eaa70810b19 |
| one.sh | be37ad5ddacef17f3ec267ff5c2c452ff0dfa11cb67afd8166c2431c362dc919 |
| wrap.py | f03671641413347f460a9ea7fe7940ec35ab172f74eaea6d1231493325871b8c |

## Set-up

- **Copied files:** `~/research/compile1226e/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`
  (v4.36.0), `leanpath.txt`, `one.sh` and `wrap.py` from `~/research/compile1226d/`. `cmp` found all six identical.
- **Package links:** the `.lake/packages` links were copied with `cp -P` and point to the same ten targets as those of
  `compile1226d` (checked with `readlink`).
- **Memory:** 15 GB total, 14 GB available (logs).
- **Compile command:** each compile ran in its own tool call as `one.sh <dir> <F> [mine]`, that is `flock
  ~/research/pr-lean.lock nice -n 10 timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean` with
  `LEAN_PATH=<dir>/build:$(cat leanpath.txt)`. The ssh call around `one.sh` also had an outer `timeout 570`, to stay
  inside the ten-minute tool limit. It did not fire.
- **Lock:** both calls got the lock at once.
- **No builds:** no `lake update`, no cache get, no `lake build`.
- **Warnings:** `-DwarningAsError` was not passed, but neither log contains "warning", "error" or "sorry" (`grep -ci`
  gives 0 in both).
- **Import:** `Mathlib.Basic.Real.Basic` (line 1) resolved in our Mathlib.

| file | exit | warnings | wall (wrap.py) | peak RSS |
|---|---|---|---|---|
| Effective.lean | 0 | 0 | 2.3 s | 1.78 GiB |
| CheckEffective.lean (ours) | 0 | 0 | 1.4 s | 1.74 GiB |

The logs were copied to `logs/` by tar stream, with sha256 equal on both sides. Our check file is in `eventeo/mine/`, and
`one.sh` and `wrap.py` are in `eventeo/` (tar stream, sha256 equal).

## Scan (rule 5 of BRIEF-CHECK)

- All 97 lines were read and searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro,
  syntax, native_decide, sorry, admit, axiom, opaque, set_option and decide.
- Hits:
  - the file's own `#print axioms` lines (93–96);
  - line 91, `by decide`, which proves `4100 + 32900 * 2 < 72000` in ℕ (the explicit arguments `i j k` of `rounding`).
    This is the kernel's decision procedure for `Nat.lt`, not `native_decide`. It executes no compiled code, and the
    inequality is true (69900 < 72000).
- There is no `set_option`, no `axiom` and no `sorry`.
- There are no definitions. Two `private theorem`s, `smaller` and `rounding`, are used only by `roundBound`.

## Axioms (`#print axioms`; identical in the compile and check logs)

- `coverMass`, `noCover`, `recover` and `roundBound` each use propext, Classical.choice and Quot.sound.
- The private `smaller` and `rounding` cannot be named from another module. Their axioms are included in those of
  `roundBound`, which uses both.

## What the file states (as printed by `#check`, namespace `Lumen.Effective`)

- **`coverMass`:** for a real u ≥ 2^40, a natural j ≤ 48000 and any natural j₀, 1/160 < 1/80 − (j −ℕ j₀)/u. Here −ℕ is
  truncated subtraction, which gives 0 when j₀ > j. In substance this is the inequality 48000/2^40 < 1/160.
- **`noCover`:** take any predicate `cover` on ℕ, a real a ≤ 48005, and a natural j₀ with either (a ≤ 47993 and j₀ = 0)
  or j₀ = 24. Assume:
  - (i) every j ≤ 48000 with `cover j` satisfies j ≤ a − 15998;
  - (ii) for every j with j₀ ≤ j < 48000 and `cover j`, one of the following holds:
    - `cover (j+1)`;
    - a ≤ 3a − 96000 − j + 12;
    - a ≤ 2j + 3, together with one of: a ≤ 7a/3 − 13·48000/9 + 8, a ≤ 24001, or a ≤ 2a − 56000 + 7.

  Then `cover j₀` is false.
- **`recover`:** for reals with 0 < M, 0 < A, 0 < r, 0 ≤ m, G ≤ 3M, A = r²G, e ≤ m/2 and m ≤ 2A/r + e, it concludes
  m²/(AM) ≤ 48.
- **`roundBound`:** for reals with 1 < u, 0 < t ≤ u^32900 and |z| ≤ u^4100/u^72000, it concludes |z|·t² < 1.
- **Private lemmas:**
  - `smaller`: if 1 < u and naturals a < b, then u^a/u^b < 1.
  - `rounding`: the same statement as `roundBound`, but with general exponents i, j, k satisfying i + 2j < k.

## What the file does not state

The notes say: "The file checks the cover mass, the finite iteration given the exponent alternatives in §3, the passage
from the clipped packing inequality to Z ≤ 48 and the strict comparison for rounding the quadratic estimate." Each of the
four in turn:

- **Cover mass (`coverMass`).** This is a numerical inequality only.
  - No cover, mass, set or measure occurs. u is a real, and j and j₀ are naturals.
  - Nothing ties u to a base or to a power of one; the only hypothesis on it is u ≥ 2^40. The number 48000 is a literal.
  - Hypotheses: u ≥ 2^40 and j ≤ 48000. Derived: the inequality.
- **Finite iteration (`noCover`).** This is conditional, as its docstring says ("This proves the iteration conditional on
  those input estimates").
  - `cover` is an arbitrary predicate and a is an arbitrary real.
  - Every geometric input is a hypothesis: the count bound (i), and the three-way alternative (ii) with its exponents.
    The docstring names the three cases gap, multiple-group and single-group.
  - What is derived is arithmetic only. Under a ≤ 48005 and the start condition, every alternative other than
    `cover (j+1)` is contradictory:
    - the gap alternative needs a ≥ 47994 + j/2, which fails for j₀ = 0 (a ≤ 47993) and for j₀ = 24 (it needs
      a ≥ 48006);
    - the first and third single-group options need a ≥ 51994 and a ≥ 55993;
    - the option a ≤ 24001, together with a ≤ 2j + 3 and (i), forces j ≥ 15995 and then a ≥ 31993.

    So `cover` carries forward to 48000, and (i) at j = 48000 then demands a ≥ 63998 > 48005.
  - Nowhere in Lean is it stated that the §3 alternatives hold, that they take this form with these constants, or that
    "the constants convert to one extra power of u".
- **Z ≤ 48 (`recover`).**
  - Z is not defined. The conclusion is m²/(AM) ≤ 48 for six reals.
  - Hypotheses: the clipped packing inequality m ≤ 2A/r + e, the clipping e ≤ m/2, the bound G ≤ 3M and the identity
    A = r²G.
  - The docstring's "A = bB, r = sqrt q" is not in Lean. Nothing ties A, G, M, m, r or e to a base, a count, rectangles
    or windows.
  - Derived: the algebra, namely mr ≤ 4A, then m²A = (mr)²G ≤ 16A²·3M.
- **Rounding comparison (`roundBound`).**
  - Hypotheses: |z| ≤ u^4100/u^72000 (the docstring's "cubic denominator bound") and t ≤ u^32900.
  - The docstring's "b = u^48000" and "square the denominator t" are not in Lean. No quadratic estimate, rounding, base
    or integer occurs.
  - Derived: |z|t² ≤ u^69900/u^72000 < 1.
- **In sum:** no variable is tied to bases, digits, rectangles, windows, covers, packings or solution counts, and there
  is no counting and no sum anywhere. The file is the arithmetic bookkeeping of the written argument, not any part of
  its geometry.

## Anything unusual

- Nothing in the compile.
- eventeo had been up for 10 minutes when this job began, with another job's hold file present. That file is not ours
  and was not examined.
- No processes of ours are left on ivory or eventeo. `~/research/compile1226e/` stays on eventeo.
- The harness declined the agent's write of this report; it was returned as text.

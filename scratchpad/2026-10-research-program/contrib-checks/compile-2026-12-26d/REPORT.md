# Lean compile of two contributed files: Slopes, Twist (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: both files compile with exit 0 and no warnings, and so do our two check files. Every theorem uses only the
standard axioms (propext, Classical.choice, Quot.sound or a subset). The scan found nothing that executes code or weakens
a proof; the one `set_option` is `maxHeartbeats 1000000` on a single `ring` identity. Neither file states anything about
digits, squares or cubes in a base, slopes, exponential sums, averages over roots, nice numbers or any conjecture: they
are polynomial identities over ℤ and ℝ, one congruence lemma over ℕ and two small inequality lemmas, whose links to the
written arguments live only in the docstrings.**

The compiles ran on eventeo from 13:21:59 to 13:22:15 UTC; the check files from 13:22:26 to 13:22:32 UTC (`date -u` in
the logs). The sources are byte-identical tar-stream copies from the public working copy's `contrib/lumen/` at `ee2a9408`
(working tree clean, equal to `origin/main`). No contributed file was edited, `reproduce.sh` and `check.py` were not run,
and `NOTES.md` was not used.

eventeo was off at 13:20:33 UTC; `wake-eventeo` brought it up at 13:21:42 (53 s). Our hold file
`~/research/keep-up.compile1226d` existed from 13:21:45 to 13:22:44 UTC. Another job's hold file was present the whole
time, so `off_if_idle.sh` (13:22:45) printed that eventeo stays up and did nothing. That is expected. Nothing else on
eventeo was touched.

## sha256 (ivory = eventeo; the eventeo values of the sources are also in each log)

| file | sha256 |
|---|---|
| local-slopes/Slopes.lean | aa2ea5b145431190a70cf902a0a95aa959db46a667dfab56a594464566ea9974 |
| twisted-slopes/Twist.lean | 269d286e24b477a269d76b7a56224ddcbe0e67765031d69465cbf40aa5f680f3 |
| CheckSlopes.lean (ours) | a8898cef84e7b9a967891bcad3fc4bfcd937dbc0f4593566959e1f6d4ba18917 |
| CheckTwist.lean (ours) | 06e620f092c3f9ba865aaeb6d69d4bad4d710ea727cd007f1efb2b7552d6459f |

## Set-up

- `~/research/compile1226d/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` (v4.36.0),
  `leanpath.txt`, `one.sh` and `wrap.py` from `~/research/compile1226c/`; `cmp` found them identical. Its `.lake/packages`
  links (copied with `cp -P`) point to the same ten targets; checked with `readlink`. Memory: 15 GB total, 14 GB available
  (logs).
- Each compile ran in its own tool call as `one.sh <dir> <F> [mine]`, that is `flock ~/research/pr-lean.lock nice -n 10
  timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean` with `LEAN_PATH=<dir>/build:$(cat leanpath.txt)`.
- Every call got the lock on its first try. No `lake update`, no cache get, no `lake build`.
- `-DwarningAsError` was not passed, but no log contains "warning", "error" or "sorry" (`grep -ci`: 0 in all four).
- `Twist.lean` imports `Mathlib.Basic.Real.Basic`; that module exists in our Mathlib (the import resolved).

| file | exit | warnings | wall (wrap.py) | peak RSS |
|---|---|---|---|---|
| Slopes.lean | 0 | 0 | 11.2 s | 1.83 GiB |
| Twist.lean | 0 | 0 | 2.2 s | 1.79 GiB |
| CheckSlopes / CheckTwist (ours) | 0 each | 0 | 1.5 / 1.4 s | 1.80 / 1.74 GiB |

The logs are in `logs/` (tar stream; sha256 equal on both sides). Our check files are in `eventeo/mine/`, `one.sh` and
`wrap.py` in `eventeo/` (tar stream; sha256 equal).

## Scan (rule 5 of BRIEF-CHECK)

- All 163 lines (95 + 68) were read and searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab,
  macro, syntax, native_decide, sorry, admit, axiom, opaque and set_option (also `decide`).
- Hits: each file's own `#print axioms` lines (Slopes 88–94, Twist 64–67), and Slopes line 66 `set_option maxHeartbeats
  1000000 in` before `complementary`. That option only raises the elaboration time limit for one `ring` proof; it
  executes nothing and does not weaken the proof.
- No `decide` of any kind. The definitions are `block` (Slopes), and `poly` and `block` (Twist).

## Axioms (`#print axioms`; identical in the compile and check logs)

- propext, Classical.choice, Quot.sound: Slopes `corner`, `twoPreimages`; Twist `shift`, `curvature`, `impossible`.
- propext, Quot.sound: Slopes `wrapped`, `mixed`, `oddSieve`; Twist `mixed`.
- propext only: Slopes `complementary`, `expansion`.

## What the files state (statements as printed by `#check`)

**Slopes.lean** (`Lumen.Slopes`), with `block D x y u v = (u + Dv)(Dx + y)` over ℤ:

- `wrapped` (ℤ identity): c((x + w − bv)² − x²) = 2cwx + cw² + b·(cv(bv − 2x − 2w)).
- `mixed` (ℤ identity): block D x y u v − block D x' y u' v − block D x y' u v' + block D x' y' u' v' =
  D²(x − x')(v − v') + (u − u')(y − y').
- `corner` (ℤ): 0 ≤ u − v < D, 0 ≤ y − z < D and −1 < (u − v)(y − z) − D²l < 1 imply u = v or y = z.
- `twoPreimages` (ℕ): gcd(b, c) = 1, x < y < z < b, w + 2cx ≡ w + 2cy and w + 2cy ≡ w + 2cz (mod b) imply False.
- `complementary` (ℤ identity): the alternating sum over the 16 subsets of {a, b, c, d} of (z + singletons + pair terms)²,
  as written at lines 70–76, equals 2(ab·cd + ac·bd + ad·bc).
- `expansion` (ℤ identity): (n + d(a+b+c+r))³ = n³ + 3dn²(a+b+c+r) + 3d²n(a²+b²+c²+r²) + 6d²n(ab+ac+ar+bc+br+cr) +
  d³(a+b+c+r)³.
- `oddSieve` (ℤ identity): (2k−1)² + (2k−1)³ − (4k+1)(2k) = 4k(2k² − 4k).

**Twist.lean** (`Lumen.Twist`), with `poly a b c e n = an³ + bn² + cn + e` over ℝ and `block G x y u v = (Gx + y)(u + Gv)`
over ℤ:

- `shift` (ℝ identity): poly(n + d(r+h)) − poly(n + dr) = 3ad³h·r² + (6ad²hn + 3ad³h² + 2bd²h)·r + (poly(n + dh) − poly(n)).
- `curvature` (ℝ): W(B² − A²) = x, W(D² − C²) = x, W(C² − A²) = y and W(D² − B²) = y imply
  (B + C − A − D)·W²(A+B)(C+D)(A+C)(B+D) = xy(A + B + C + D).
- `mixed` (ℤ identity): the same mixed-difference identity as Slopes `mixed`, for this `block` (factors swapped):
  = G²(x − x')(v − v') + (u − u')(y − y').
- `impossible` (ℝ, m ∈ ℤ): t + |b| < |a|, |a| + |b| + t < 1 and |a + b − m| ≤ t imply False.

## What the files do not state

- Nothing about base-b digits, squares or cubes as digit strings, digit windows, slopes of anything, exponential sums,
  averages over roots, nice numbers, solution counts, or any conjecture or the issues 175 and 177 named in the headers.
  There is no counting and no sum over any range in either file.
- The docstring readings are not hypotheses. Nothing ties:
  - x, w, v to one digit or a wrap (`wrapped`); a, b, c, d to singletons (`complementary`);
  - G to b^(i₁−i₀) or to a multiple of D (Twist `block`, `mixed`: G is any integer);
  - x, y to changes in W·z² or A, B, C, D to an inverse branch (`curvature`);
  - k to an odd base b = 4k + 1 or r to 2k − 1 (`oddSieve`: no b and no r occur);
  - a to a smooth term or b to a digital term (`impossible`).
- Assumed rather than derived:
  - `corner`: the error bound |(u − v)(y − z) − D²l| < 1 and the orderings 0 ≤ u − v, y − z < D;
  - `twoPreimages`: the two congruences and gcd(b, c) = 1 (the lemma is the contrapositive of "at most two x < b share
    one residue of w + 2cx", nothing more);
  - `curvature`: the four equations;
  - `impossible`: the dominance t + |b| < |a| and the bound |a| + |b| + t < 1.
- `wrapped`, `mixed` (both), `complementary`, `expansion`, `oddSieve` and `shift` are pure ring identities with no
  hypotheses.

## Anything unusual

- Nothing in the compile.
- eventeo was off before it was woken, yet another job's hold file was already listed at 13:21:45. Whether that job woke
  the machine at the same time or its file is older was not examined (other jobs' files are not ours to inspect).
- eventeo stays up because of that hold file. No processes of ours are left on ivory or eventeo.
  `~/research/compile1226d/` stays on eventeo.
- The harness declined the agent's write of this report; it was returned as text.

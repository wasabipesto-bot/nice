# Lean compiles of the contributed files of pull requests 160, 162 and 164 (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

The compiles ran on eventeo between 02:11:54 and 02:13:38 UTC (`date -u` in the logs). The sources are byte-identical
tar-stream copies from the working copy's `contrib/lumen/` at `37991140`. Their sha256 values on ivory
(`contrib-checks/compile-2026-12-26/contrib-sha256-ivory.txt`) and on eventeo (in each log) agree. No contributed file
was edited, no contributed script was run, and no modified copy was needed.

eventeo was woken at 02:10:35 UTC and held by a hold file. After the hold file was removed, the machine's own idle
script powered it off at 02:13:46 UTC.

**Result: the four files and `Tree.lean` compile with exit 0 and no warnings. Every theorem and lemma uses only
propext, Classical.choice and Quot.sound, or a subset of them. The scan found nothing.**

## The import `Mathlib.Basic.Real.Basic`

- It exists in our Mathlib (the `v4.36.0` checkout, commit fc4f59e5, linked from `leanc/digitsum-crude`), as a source
  file and a compiled `.olean`.
- It is now the module that defines the reals (its header reads "Real numbers from Cauchy sequences").
- The old name `Mathlib.Data.Real.Basic` is a shim. It contains only `public import Mathlib.Basic.Real.Basic` and
  `deprecated_module (since := "2026-08-27")`.
- So `Transfer`, `Mixed` and `Overlap` import the right module under its new name. No deprecation warning appeared.

## Set-up

- `~/research/compile1226/` was made like `compile1221-pr158`.
  - It holds copies of that directory's `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` (v4.36.0),
    `leanpath.txt`, `one.sh` and `wrap.py`.
  - Its `.lake/packages` links point to the same targets: Mathlib and its dependencies from `leanc/digitsum-crude`,
    and `niceness-conjectures` from `leanc/conj10` at 7eb2feab. `Basic.lean` there has sha256 eca15a04…, as on 12-21.
  - `lean --version` printed 4.36.0 (611c117b). The machine had 15 GB of memory, 14 GB available.
- Command per file (`one.sh`): `LEAN_PATH=<dir>/build:$(cat leanpath.txt) flock ~/research/pr-lean.lock nice -n 10
  timeout 900 python3 -I wrap.py lean -o build/<F>.olean src/<F>.lean`.
  - Each file ran in its own tool call, in the order Tree, Transfer, Permanent, Mixed, Overlap. `Transfer` found the
    compiled `Tree` on `build/`.
  - No `lake update`, no cache get, no `lake build`.
  - `-DwarningAsError` was not passed, but no log contains a warning.

| file | sha256 | exit | warnings | wall | peak RSS |
|---|---|---|---|---|---|
| tail-tree/Tree.lean | f33f4396… (same as 12-21) | 0 | 0 | 36.0 s (cold) | 6.30 GiB |
| dyadic-tail/Transfer.lean | 7653aed2… | 0 | 0 | 4.5 s | 6.37 GiB |
| dyadic-tail/Permanent.lean | 16af19c1… | 0 | 0 | 2.0 s | 2.08 GiB |
| all-tails/Mixed.lean | 494cadc7… | 0 | 0 | 3.0 s | 1.78 GiB |
| early-loss/Overlap.lean | ce740b86… | 0 | 0 | 1.7 s | 1.66 GiB |
| Check1226 (ours) | 29973117… | 0 | 0 | 4.3 s | 6.34 GiB |

The peak RSS figures count memory-mapped compiled files, about 6.3 GiB whenever all of Mathlib is loaded through `Tree`.

## Scan (rule 5 of BRIEF-CHECK)

- All five files were read in full and searched for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
  `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` and `opaque`.
- The only hits are the files' own `#print axioms` lines (Permanent 2, Transfer 2, Mixed 2, Overlap 4, Tree 4).
- There is no `set_option`. `decide` appears only in Tree, in small proof steps.

## Axioms

From our `Check1226.lean`; verbatim in `logs/Check1226.log`.

- **propext, Classical.choice and Quot.sound:**
  - Dyadic (Permanent): frequencies, pair, factorial_sum, mean_square
  - Dyadic (Transfer): exchange, balance, enlargement, transfer
  - Mixed: step
  - Early: first, higher, grid
  - Tail: stable, extend, used, fork, atOne, total, prime_tree, headDigits, inside, prime_nice, level_one, grouped
- **propext and Quot.sound:** Mixed.frequencies, Tail.unit, Tail.next.
- **propext only:** Early.necessary, Tail.square_digit.

The two private lemmas `apart` (one in Permanent, one in Mixed) could not be named from a separate file. The mangled
name does not parse, and Mathlib's `open private` command is not in our Mathlib. Both attempts, in our own files only,
exited 1 (`logs/CheckPriv*.log`). Each `apart` is used by the `frequencies` of its own file, so its axioms are
contained in that theorem's list.

## What the files state

**Permanent.lean** (`Lumen.Dyadic`)

- `apart` (private): a, q odd, i < j, i < n ⇒ a(2q)^i ≢ a(2q)^j (mod 2^n).
- `frequencies`: a, q odd ⇒ i ↦ a(2q)^i mod 2^n is injective on {0, …, n−1}.
- `pair`: suppose f_1, …, f_n : {0..M−1} → ℂ satisfy ∑_z f_i(z)·conj f_j(z) = M·[i = j]. Put T_σ(x) = ∏_i f_{σ(i)}(x_i).
  Then ∑_x T_σ(x)·conj T_τ(x) = M^n·[σ = τ].
- `factorial_sum`: with S(x) = ∑_σ T_σ(x), ∑_x |S(x)|² = n!·M^n.
- `mean_square`: ∑_x |S(x)/n!|² = M^n/n!.

**Transfer.lean** (`Lumen.Dyadic`)

- From `Tree`: `tree b j` is the set of v < b^j for which the j low digits of v² and of v³ are 2j distinct digits;
  `letters` are those digits.
- Definitions: allowed(b, j, A) is the set of v in tree(b, j) with no letter in A; values z is the set of entries
  of z; available(v) is the set of z ∈ Z whose values avoid v's letters.
- `exchange` (double counting): ∑_{v ∈ allowed(A)} ∑_{z ∈ available(v)} ψ(z) = ∑_{z ∈ Z} #allowed(A ∪ values z)·ψ(z).
- `balance`: (K)_n·(K−n)_k = (K)_k·(K−k)_n, for falling factorials of naturals.
- `enlargement`: A ⊆ {0..b−1}, and z injective with values in {0..b−1}∖A ⇒ b − |A ∪ values z| = b − |A| − n and
  n ≤ b − |A|.
- `transfer` (written with denominators cleared): suppose every z ∈ Z is injective with values in {0..b−1}∖A, ψ ≥ 0
  on Z, and for each z, #allowed(A ∪ values z)·b^j ≤ R·(b − |A ∪ values z|)_{2j}. Then
  (∑_v ∑_z ψ)·b^j·(b−|A|)_n ≤ R·(b−|A|)_{2j}·(b−|A|−2j)_n·∑_z ψ.

**Mixed.lean** (`Lumen.Mixed`)

- `apart` (private) and `frequencies`: h > 0, h ∤ a, gcd(h, s) = 1 ⇒ i ↦ a(hs)^i mod h^n is injective on {0, …, n−1}.
- `step`: for reals b > 0, 1 ≤ x ≤ b, r ≥ 1/2, b(t − r) ≤ 1/2, M ≥ 0 ⇒ t·(x(x−1)/b)·M ≤ x·r·M.

**Overlap.lean** (`Lumen.Early`)

- `necessary`: if A + 2uz ≡ D and B + 3u²z ≡ E (mod b), then 2B + 3uD ≡ 3uA + 2E (mod b). This needs no assumption
  that u is a unit.
- `first`: a polynomial identity over ℝ: 2(u³ − b·fy) − 3u(u² − b·fx) + b(3uD − 2E) = −u³ + b(3uD − 2E) + 3ub·fx − 2b·fy.
- `higher`: a polynomial identity over ℝ. Put R = u + bw, X = bU + 2Rt − b·fx + brt² and
  Y = bV + 3R²t − b·fy + 3bRrt² + bst³. Then
  2Y − 3uX + b(3u(D + Lt) − 2(E + Mt)) = b[(2V − 3uU + 3uD − 2E) + (6Rw + 3uL − 2M)t + (6R − 3u)rt² + 2st³ + 3u·fx − 2·fy].
  - Nothing in the statement ties r and s to b^(i−2) and b^(2i−3), or fx and fy to fractions. The docstring's
    readings are not hypotheses.
- `grid`: gcd(m, k) = 1 ⇒ j ↦ kj mod m is injective on {0, …, m−1}.

**What the files do not state.** None of the four files states the tail law, Conjecture T or a bound on a tree count.
They prove auxiliary facts:

- two injectivity lemmas;
- a second-moment identity for symmetrised tensor sums;
- a double-counting transfer inequality;
- a one-line real inequality;
- a congruence elimination;
- two ring identities.

Only `Transfer` touches the digit tree, through `Tree`'s definitions.

## Anything unusual

- `Tree` took 36.0 s, against 5.4 s on 12-21. This was the first load of Mathlib after the machine was woken.
- **The logs are transcriptions.** The copy of the log directory to ivory failed, because a listing in the same
  remote command went into the tar stream. eventeo powered off in that same call. Every log had already been printed
  in full in its compiling call, and the files in `contrib-checks/compile-2026-12-26/logs/` were written from that
  output, each with a first line saying so. eventeo was not woken a second time.
- Our check files are in `contrib-checks/compile-2026-12-26/eventeo/`: `Check1226.lean`, `CheckPriv.lean` and
  `CheckPriv2.lean`, with `one.sh` and `wrap.py`. `CheckPriv2.lean` is in its second form; the first lacked
  `import Mathlib.Tactic.OpenPrivate` (sha 3ed516c7…).
- Nothing of the agent's runs on ivory. None of its processes was left on eventeo before it powered off.
- `~/research/compile1226/` stays on eventeo. Nothing else under `~/research` was touched apart from the hold file,
  which was created and then removed.

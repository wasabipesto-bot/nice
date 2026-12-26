# Lean compile of the contributed `column-fibres/Fibres.lean` (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: `Fibres.lean` compiles with exit 0 and no warnings. All five theorems (`selector`, `lift`, `inverse`,
`resolution`, `rotation`) use exactly propext, Classical.choice and Quot.sound. The scan found nothing that executes code
or weakens a proof.**

The compile ran on eventeo from 05:48:18 to 05:48:29 UTC, and our check file from 05:48:38 to 05:48:39 UTC (`date -u` in
the logs). The source is a byte-identical tar-stream copy from the working copy's `contrib/lumen/column-fibres/` at
`6a446a07`. No contributed file was edited, `reproduce.sh` and `check.py` were not run, and `NOTES.md` was not used.

eventeo was woken between 05:47:06 and 05:48:02 UTC and held by `~/research/keep-up.compile1226b`. After the hold file
was removed, `off_if_idle.sh` powered it off at 05:48:55 UTC.

## sha256

- `Fibres.lean`: `de4a08dc5c2fcffa6309bfc79e2fd43d8889feb995c749350ad079a2f18ddc28` on ivory and on eventeo (in the log).
  The two agree.
- `Check1226b.lean` (ours): `9794eb1f285a28cb57ed388605d97bde4c401d25ee779ec07737e039ec806ea4`.

## Set-up

- `~/research/compile1226b/` was made like `~/research/compile1226/`. It holds copies of `lakefile.toml`,
  `lake-manifest.json`, `lean-toolchain` (v4.36.0), `leanpath.txt`, `one.sh` and `wrap.py`. Its `.lake/packages` links
  point to the same ten targets.
- `lean --version` printed 4.36.0 (611c117b). The machine had 15 GB of memory, 14 GB available.
- Command (`one.sh`): `LEAN_PATH=<dir>/build:$(cat leanpath.txt) flock ~/research/pr-lean.lock nice -n 10 timeout 900
  python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean`.
  - Each compile ran in its own tool call.
  - No `lake update`, no cache get, no `lake build`.
  - `-DwarningAsError` was not passed, but no log contains a warning.
- The import `Mathlib.Basic.Real.Basic` resolved without a deprecation warning.

| file | exit | warnings | wall | peak RSS |
|---|---|---|---|---|
| column-fibres/Fibres.lean | 0 | 0 | 10.9 s | 1.82 GiB |
| Check1226b (ours, `import Fibres`) | 0 | 0 | 1.4 s | 1.80 GiB |

The logs are in `logs/`, copied by tar stream and not transcribed. Our check file, `one.sh` and `wrap.py` are in
`eventeo/`.

## Scan (rule 5 of BRIEF-CHECK)

- All 143 lines were read and searched for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
  `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` and `set_option`.
- The only hits are the file's own `#print axioms` lines (89, 90, 140–142).
- `decide` appears once (line 83, `2 ≠ 0`).

## Axioms

- **propext, Classical.choice, Quot.sound:** `selector`, `lift`, `inverse`, `resolution`, `rotation`.
- There are no private declarations. The only definition is `weight`.

## What the file states (namespace `Lumen.Column`; statements as printed by our `#check`)

- `weight b p = b / p^(v_p(b))`: the part of b prime to p.
- `selector`: suppose b ≠ 0, q ≠ 0, every prime p | q divides b, and p ∤ a(p) for every such p. Then for every natural G:
  - (i) ∑_{p|q} weight(b,p) ≤ b²;
  - (ii) gcd(G·q, ∑_{p|q} weight(b,p)·G·a(p)) = G.
- `lift`: p prime, p∤x, p|h and x³ ≡ (x+h)³ (mod p^k) imply p^k | 3h.
- `inverse` (ℝ): m ≥ 0, F ≥ 1, r > 0, M ≥ 1, u > 0, mu ≤ 20Fr² + 24ru and r² ≤ 3Mu² imply m² ≤ 4096F²r²M.
- `resolution` (ℝ): t ≥ 1, t²⁴ ≤ B, T, a, D ≥ 0, 2q ≤ t⁴, at³ ≤ 3q, 8D ≤ t² and T ≤ 6qaD imply t³T³ ≤ B. The proof shows
  T ≤ t⁷.
- `rotation` (ℝ): t > 0, B > 0, D ≥ 0, 48tB ≤ m, 6q ≤ m and mD ≤ 3(qD + t³B) imply 8D ≤ t².

**What the file does not state.**

- Nothing about digits, nice numbers, square or cube digit sets, a count of cube fibres or lifts, a tree count, a tail
  law, or any conjecture.
- The docstring readings are not hypotheses. Nothing ties u to √q, r to √(bB), t³ to b, or q to bB/G.
- `resolution` assumes B ≥ t²⁴ rather than deriving it.
- The first part of `selector` is a crude bound.

## Anything unusual

- Nothing in the compile.
- No processes were left on ivory or eventeo.
- `~/research/compile1226b/` stays on eventeo.

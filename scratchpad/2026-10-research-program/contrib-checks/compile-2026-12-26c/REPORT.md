# Lean compile of four contributed files: Short, Query, Uniform, Periods (2026-12-26)

**Recorded by the director on 2026-12-26 from the compiling agent's returned text.** The harness declined the agent's own
write of this file; by the maintainer's word of 2026-12-15 a refused report is written by the director from the
returned text and marked so. Nothing below is the director's own measurement.

**Result: all four files compile with exit 0 and no warnings, and so do our four check files. Every theorem uses only the
standard axioms (propext, Classical.choice, Quot.sound or a subset). The scan found nothing that executes code or weakens
a proof. None of the files states anything about digits, nice numbers, rectangles, digit windows or any conjecture: they
are self-contained inequalities and divisibility identities over ℕ and ℝ, whose links to the written arguments are
hypotheses, not derived.**

The compiles ran on eventeo from 11:49:08 to 12:09:21 UTC; most of that time was spent waiting for the shared lock. The
check files ran from 12:09:31 to 12:09:45 UTC (`date -u` in the logs). The sources are byte-identical tar-stream copies
from the public working copy's `contrib/lumen/` at `3ff88efe`. No contributed file was edited, `reproduce.sh` and
`check.py` were not run, and `NOTES.md` was not used.

eventeo was already up at 11:48:52 UTC, with another job's hold file present. Our hold file
`~/research/keep-up.compile1226c` existed from 11:48:56 to 12:10:01 UTC. At 12:10:01 the other job's hold file was still listed.
At 12:10:05 our `off_if_idle.sh` printed "eventeo powering off". At that moment another shell on ivory was running the
same script over ssh, so the other job most likely removed its hold file and finished within those four seconds. This
could not be confirmed after the power-off. Nothing else on eventeo was touched.

## sha256 (ivory = eventeo; the eventeo values are also in each log)

| file | sha256 |
|---|---|
| short-windows/Short.lean | c70484f9abe3de8518371d60aaec8e96fcba566c989410320d6251ce61cbb871 |
| query-barrier/Query.lean | 386bb11b395c5e5802e000c924cc7d289829979a9c2e5a5237bc5da4b62a2a6f |
| uniform-columns/Uniform.lean | 4d13e1f95785e5aba592cdf455f4248149bc448e364abc1ca357d1a6a630650b |
| short-periods/Periods.lean | a540b713e6542004e4b3c80ab1272959a92bc954152fdc990127a87b49a45f83 |
| CheckShort.lean (ours) | 9bebffe111f6dd45db9bf2d62e2b9267baa59c7b21e966ef1796f630663e5a57 |
| CheckQuery.lean (ours) | 9720bed97f58f55ff4d6af41e357b76d30114a63d54d3d79bfaf44859ba81c3a |
| CheckUniform.lean (ours) | 75c8d7b95c06902490e93634a84c3ba972b77755016751cca6630e5f68324319 |
| CheckPeriods.lean (ours) | c755ef769d350f2f68df47fdfdd3d63f375bf1afd4b311489ed333bf61d31b38 |

## Set-up

- `~/research/compile1226c/` holds copies of `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` (v4.36.0),
  `leanpath.txt`, `one.sh` and `wrap.py` from `~/research/compile1226b/`; `cmp` found them identical. Its `.lake/packages`
  links point to the same ten targets. Memory: 15 GB total, 14 GB available (logs).
- Each compile ran in its own tool call as `one.sh <dir> <F> [src|mine]`, that is `flock ~/research/pr-lean.lock nice -n 10
  timeout 900 python3 -I wrap.py lean -o build/<F>.olean <src>/<F>.lean` with `LEAN_PATH=<dir>/build:$(cat leanpath.txt)`.
- Every call got the lock on its first try.
- No `lake update`, no cache get, no `lake build`.
- `-DwarningAsError` was not passed, but no log contains "warning", "error" or "sorry".

| file | exit | warnings | wall (wrap.py) | peak RSS |
|---|---|---|---|---|
| Short.lean | 0 | 0 | 4.7 s | 1.80 GiB |
| Query.lean | 0 | 0 | 3.3 s | 1.78 GiB |
| Uniform.lean | 0 | 0 | 2.7 s | 1.85 GiB |
| Periods.lean | 0 | 0 | 2.1 s | 1.84 GiB |
| CheckShort / CheckQuery / CheckUniform / CheckPeriods (ours) | 0 each | 0 | 1.4 / 1.4 / 1.5 / 1.5 s | 1.75 / 1.72 / 1.80 / 1.80 GiB |

The logs are in `logs/` (copied by tar stream; sha256 equal on both sides). Our check files, `one.sh` and `wrap.py` are in
`eventeo/`. Both directories are already on ivory.

## Scan (rule 5 of BRIEF-CHECK)

- All 466 lines (137 + 72 + 145 + 112) were read and searched for #eval, run_cmd, IO, unsafe, initialize, implemented_by,
  extern, elab, macro, syntax, native_decide, sorry, admit, axiom, opaque and set_option.
- The only hits are each file's own `#print axioms` lines: Short 47, 94, 136; Query 69–71; Uniform 100–102 and 143–144;
  Periods 105–111.
- `decide` appears four times in Short (lines 59, 66, 70, 87), each time on `2 ≠ 0` or `3 ≠ 0`.
- Uniform line 26 has `#(range b)`, which is Finset cardinality notation, not a command.
- The only definition is `poly`.

## Axioms (`#print axioms`; identical in the compile and check logs)

- propext, Classical.choice, Quot.sound: `slopes`, `assemble`, `parallel`, `carry`, `approximate`, `proportional`,
  `twoClasses`, `gridImpossible`, `pack`, `close`, `rotation` (Periods), `zeroStep`, `quadraticRound`.
- propext, Quot.sound: `fixed`, `cubicDenom`.
- propext only: `window`, `normalize`, `step`.

## What the files state (statements as printed by `#check`)

**Short.lean** (`Lumen.Short`, ℝ):

- `slopes`: suppose R > 0, ε ≥ 0, aR² = 2ε, 24εR ≤ 1, and q, c : ℕ → ℝ satisfy
  - 1 ≤ q i ≤ R for i ≤ N,
  - 1 ≤ (c(i+1) − c i)·q i·q(i+1) + 2ε(q i + q(i+1)) for i < N,
  - c N − c 0 ≤ 2aL.

  Then R·∑_{i≤N} 1/q i ≤ R + (24/5)Lε.
- `assemble`: suppose 0 < b ≤ 209, t > 0, t³ = b, b ≤ B, 0 ≤ m ≤ bB, 0 ≤ w ≤ 1, and
  - dm ≤ 600bB, bu³ = dBw, 400v² ≤ bBw,
  - m²w ≤ 5625bB, n ≤ (23/10)u + 2v + 2 + 20w.

  Then mn ≤ 1000tB.
- `parallel`: suppose a ≥ 0, ε > 0, q > 0, 2q ≤ y − x, 2q ≤ w − z, y < z, ε(w − x) ≤ 1, g(u) = au² + βu + γ for all u,
  and |g x − c|, |g y − c|, |g z − e|, |g w − e| are all < ε. Then q·|e − c| < 1.

**Query.lean** (`Lumen.Query`, ℕ, with floor division and `%`):

- `window`: suppose x = B + P + F, Py² = HB + R, bB | x², b, B > 0, 3B(R + Fy²) + y³ < B², and 3(y² + H)/b < B. Then
  (xB + y)³ / (bB²) % B = 3(y² + H)/b.
- `carry`: b = 3c² + 9, c ≥ 2 and 10·dot < c imply (3c² + 6c·dot + b²·tail)/b = (if dot = 0 then 0 else 1) + b·tail.
- `fixed`: suppose b > 1, B > 0, B = bT, B | E², b | E, 3b(1+E)B + b² < B², and T + 3 + 6E + 3b < B. Then
  ((1+B+E)B + b)³ / (bB²) % B = T + 3 + 6E + 3b.

**Uniform.lean** (`Lumen.Uniform`):

- `approximate` (ℕ, a pigeonhole argument): c > 0, a ≤ c and b > 0 give k, j with 0 < k ≤ b, j ≤ b and
  |b·ka − b·jc| < c (stated as two strict inequalities).
- `proportional`: a > 0, a ≤ c, b > 0 and the hypothesis `exclude` give k, j with 0 < k, 0 < j, k, j ≤ b and ka = jc.
  `exclude` says that every pair with 0 < k ≤ b, j ≤ b and |b·ka − b·jc| < c has ka = jc.
- `twoClasses`: suppose p is prime, d ≤ e, p ∤ u, one of u+v = w, u+w = v, v+w = u holds, and
  p^d·p^e | (p^d u)(p^d v)(p^d w). Then p^(e−d) | p^d v or p^(e−d) | p^d w.
- `gridImpossible` (ℝ): b ≥ 210, M ≥ 1, n ≥ 0, 200b⁷ < n²M, M ≤ 4b² and nM² ≤ (M + 8b²)(M + 4b) together imply False.
- `pack` (ℝ): suppose m ≥ 0, N, Q, D > 0, N ≤ 3MQ², 4w ≤ m, 2w ≤ D, and m ≤ 2N/Q + w(1 + m/D). Then m² ≤ 192NM.

**Periods.lean** (`Lumen.Periods`, ℕ), with `poly T U x = T²x³ + 3TUx² + 3U²x`:

- `normalize`: the identity (Tx + U)³ = U³ + T·poly T U x.
- `close`: p prime, p | T, p ∤ U and poly T U x ≡ poly T U (x+h) (mod p^k) imply p^k | 3h.
- `step`: the identity (T(x + bj) + u)³ = (Tx + u)³ + bT·(3j(2xuT + u²) + T²(3jx² + 3bj²x + b²j³) + 3bj²Tu).
- `rotation`: the identity 3j(2(r + Tlk)uT + u²) + 3(Tl)j²Tu ≡ 3ju(2rT + u) (mod T²).
- `zeroStep`: gcd(T, u) = 1 and T² | 3ju(2rT + u) imply T² | 3j.
- `cubicDenom`: g, D > 0, gcd(t, v) = 1 and gt | D(gv)³ imply t³ ≤ D(gt)².
- `quadraticRound`: suppose g > 0, gcd(t, v) = 1, A(gv)² = z(gt)² + r or z(gt)² = A(gv)² + r, and r·t² < (gt)². Then
  r = 0 and t² | A.

## What the files do not state

- Nothing about base-b digits, squares or cubes as digit strings, nice numbers, rectangles, digit windows, columns,
  solution counts, or any conjecture or issue named in the file headers. The only counting is the pigeonhole step inside
  `approximate`.
- The docstring readings are not hypotheses. Nothing ties:
  - w to 1/M, u³ to dBw/b, or v² to bBw²/d (`assemble`);
  - Q to √q, D to b^(2/3), w to 2^ω, or N to bB (`pack`);
  - A to 3D(y − y₀) (`quadraticRound`);
  - c to a derivative, or the q i to any denominators (`slopes`).
- Assumed rather than derived:
  - `slopes`: the gap condition and the span bound;
  - `assemble`: m²w ≤ 5625bB, dm ≤ 600bB and the pair bound on n;
  - `parallel`: the four approximation hypotheses;
  - `window` and `fixed`: the low and high window inequalities;
  - `proportional`: the whole exclusion step `exclude` (the file proves only that exclusion plus pigeonhole gives
    proportionality);
  - `gridImpossible`: the two size bounds and the grid bound;
  - `pack`: the covering inequality and N ≤ 3MQ².
- `assemble` needs b ≤ 209 and `gridImpossible` needs b ≥ 210. Neither covers all bases alone, and nothing joins them.
  `carry` holds only for b = 3c² + 9.

## Anything unusual

- Nothing in the compile.
- The first tar stream of logs back to ivory failed because a `grep` in the same remote command wrote into the stream. It
  was re-sent alone and verified by sha256.
- The power-off timing above: the other job's hold file was still listed 4 s before our off script powered eventeo off.
- No processes of ours are left on ivory or eventeo. `~/research/compile1226c/` stays on eventeo.
- The harness declined the agent's write of this report; it was returned as text.

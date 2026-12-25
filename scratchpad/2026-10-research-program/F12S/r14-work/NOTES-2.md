# Round 14, builder 2: notes (legs R1, R2, R3, N2, N1, S3)

Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean
proof of conjecture 12. Round 14 proves `c12_41a_R14` (23 ≤ i ≤ 57) only.

Notes created 2026-12-24 23:11 UTC. Hold file on eventeo: `~/research/keep-up.f12s-r14-b2`. No background processes (no PID file).
set_option lines: none. Added imports: none.

## Legs (newest first; state at 2026-12-24 23:20 UTC): all six DONE

| leg | module | DONE at (UTC, `.olean` time) | lines | compile (wall, compile.sh) | sha256 (ivory = eventeo src) |
|---|---|---|---|---|---|
| S3 | `R14S3Chk` | 23:20:04 | 133 | 5.2 s, exit 0, empty log | bbcaa9303f508dabb58ef1f1a8092558ecd5016124a415a7ebe0a443fb85224d |
| N1 | `R14N1Rows` (`end_rows41`, `end_tested14`) | 23:19:13 | 150 | 5.7 s, exit 0, empty log | 0bcdd628bc35bc45b02b29158fd9df95b522376c754b85468ba24801c14cdb48 |
| N2 | `R14N2Nec` | 23:18:07 | 104 | 8.6 s, exit 0, empty log | 1e79b9206a7640a69828727418bf72fcbd4bf42be815d7ab542ce888ec8bb944 |
| R3 | `R14R3Two` | 23:17:14 | 123 | 13.1 s, exit 0, empty log | e068b9085b661fb60a0553c084a82a29c2fa6a32d7c8e508735d877a07c2a124 |
| R2 | `R14R2Three` | 23:15:36 | 165 | 10.3 s, exit 0, empty log (first compile at 23:14 failed: a parenthesis typo, and a heartbeat timeout in `r2_pow14` with the offset i = j + 23; fixed with i = j + 10) | 1e74f08c6d7392c1a3da0a32c615c7af69ddf745c7b25add1ec23cce96a16653 |
| R1 | `R14R1Int` | 23:12:14 | 155 | 11.5 s, exit 0, empty log | f36b60889b9b92bf5e3d3545bf4c2b3f7abe85fa481e70c466a485e7e4027158 |

- After every compile the source on ivory and `~/research/f12s-r6/src/` on eventeo had the same sha256 (above).
- Statements, namespace, `open` and import lines: every non-`sorry` line of each stub occurs unchanged in my module
  and the import lists are identical (script check against `sketch/round14/`). No primed or changed statement.
- No `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `extern`, `unsafe`, `set_option`. The word
  `sorry` occurs once per module, in the stub's frozen docstring ("replaces each `sorry` by the proof"), kept
  verbatim; no tactic `sorry` (the compile logs are empty, so no "declaration uses 'sorry'" warning).
- Suppliers: R2 ← R1, R3 ← R2, N2 ← R3 (all mine, proved). S3 compiled against builder 3's `R14S0Eq` (the version
  with `import R14Defs`, compiled 23:13 UTC, sha256 8bd14fef…6f1069, the same as `r14-work/src/R14S0Eq.lean`);
  the rewrites with `s0_chkCT14` and `s0_lifts14_succ` matched without `show`. N1 has only round-12 and frozen
  suppliers. `#print axioms` not run per leg (no probe file is mine to compile).
- `R14Check` was not recompiled by me: the brief lets a builder overwrite only its own module's `.olean`; the
  statements are line-identical to the stubs from which `R14Check` is generated; the final chain compiles it.
- Helper names: `r1_pow14`; `r2_pow14`, `r2_core14`, `r2_sec14`; `r3_sec14`; `n2_E14`, `n2_big14`; `n1_E14`,
  `n1_mbig14`, `n1_row14`, `n1_gx14`; `s3_lifts14`. Reused: round 12's `r1_centre`, `r1_fr`, `r1_diff`, `r1_gap`,
  `r1_keep`, `r1_bounds`, `r1_contra`, `phase_Fq`, `seg_high`, `seg_low`; round 13's `r2_pair`, `r3_core`,
  `s3_twoPart`, `s3_test`, `cube_root_unique`.
- R3: P = m/24 = 2^k (k = i − 3); 16·b/m·(F(z+P−s) − F(z−s)) = bZ(2(z−s) + P − 1) + 2Z + 2Z/m (`r3_sec14`),
  t′ = 2Z + m(O + 2Z), H′ = −(O + 2Z), |c|·m² = 12·b·|t|, so m|t′| < 192·b·|t|.
- N2 scalars closed with m ≥ 3·2^23 and E41 m ≥ .084m: d = 1, 8: d·D·|t| ≤ 24·6299, room by `omega`; d = 3: room
  by `omega` (q ≤ 1535), |t′| < 444000 from |t| ≤ 2309 (192·2309 = 443328); i ≥ 25: 1704·|t′| ≤ 10·3·2^25.
- Eventeo: hold file removed at the end; no process of mine runs there (every compile was a foreground
  `compile.sh` call that ended within its ssh call). No background process, so no PID file.

## R2: the exact identity (written before any other leg, 2026-12-24 23:11 UTC)

m = 3·2^i, d ∈ {1, 8}, D = Dint14 d = 12 (d = 1), 3 (d = 8); 4dD = 48, 96; P = m/(4dD) = 2^k with k = i − 4
(d = 1), k = i − 5 (d = 8); X = d·Z. The three centres z, z + P, z + 2P; the second difference of the three
left phases Fq(·)/m (Fq quadratic with leading coefficient X/m... as in r2_sec) times b = m + 1 is b·X·P²/m.
Multiplied by THREE (round 13: nine):

  3·(m + 1)·(d·Z·P²)/m = (m + 1)·Z·2^e,  e = i − 8 (d = 1),  e = i − 7 (d = 8)

(d = 1: 3·2^(2i−8)/(3·2^i) = 2^(i−8); d = 8: 3·8·2^(2i−10)/(3·2^i) = 2^(i−7)). Uniformly 3·d·P²/m = d·2^(2k−i).
So w = 3(u₀ − 2u₁ + u₂) = (m+1)·Z·2^e − 3·(integers) is an integer, nonzero since 3 ∤ m + 1 = 3·2^i + 1,
3 ∤ Z, 3 ∤ 2^e. With c = (m+1)·2·D·d·t/m², each u_j + c ∉ [0, 1) gives |u₀ − 2u₁ + u₂| < 2|c|, so |w| < 6|c|,
and hsize (12·(m+1)·d·D·|t| < m²) is exactly 6|c| < 1, so w = 0: contradiction (r2_core with 6 in place of 18,
3 in place of 9).


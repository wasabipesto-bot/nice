# Round 15, builder 1: notes

Part of the Lean package `conj12s`: a Lean check of the assembly of a written proof from named hypotheses,
not a Lean proof of conjecture 12. Hold file on eventeo: `~/research/keep-up.f12s-r15-b1` (created 00:51 UTC).
No background processes launched (every compile is one foreground ssh call through `compile.sh`; no PID file).
After every compile the source here and the file compiled on eventeo had the same sha256 (both printed in the
same call before the compile). Updated 01:11:17 UTC. All eight legs DONE.

## set_option lines (all files of builder 1)

- `src/R15C6Seven.lean`, line 81, at `c6_index41`: `maxHeartbeats 1000000`. Declared here before use (01:02 UTC):
  the adapted lemma exceeded the default 200000 heartbeats in the compile of 01:01 UTC; the cause turned out to
  be two `nlinarith` calls (recursion depth), replaced by explicit steps; the raised limit was kept (not
  re-tested without it). Not in the model.

One added import: `import Windows` in `src/R15W2MThree.lean` (the contributed, compiled `Windows` module: it gives `Lumen.Address.high`, `low` and `Window.disjoint`, which the stub's import `R15Defs` may not reach). No other added import.

## W2 `R15W2MThree`: DONE (new leg, started 01:04 UTC, DONE 01:10:47 UTC)
`src/R15W2MThree.lean`, 177 lines, compile 10.0 s (EXIT 0, 01:10:37 UTC; one earlier compile EXIT 1 at 01:10:05:
an `omega` in `w2_index` saw `Nat.sqrt n * Nat.sqrt n` and the `set` name as two atoms; fixed by order), sha256
`1f5f5f1a4461c221…`. Route (the inner identities are not frozen): integer labels through `Lumen.Address.cube_eq`,
`F12S.C70.lab_eq_rho`, `Lumen.Address.square_eq`. `w2_cube`: with `x = m − 3`, `C = k(k − 1)/2`, `W = hm − 9 + 27k − 27C`,
`(m − 3)³(m²C + mk + 1) = m²W + m(27 − 27k) − 27 + m³(m²C + mk + 1 − 9mC − 9k + 27C − h)`, so the cube label at `k` is `W`
when `m ≤ 4W`, `2W ≤ m`, `|1000k| ≤ m`, `m ≥ 10⁶`. `w2_sq`: `(m − 3)²(ε + ma) = (mW + 9ε) + m²(ε + ma − 6a)` with
`W = 9a − 6ε`, label `W` when `10 ≤ W`, `2W ≤ m`. `w2_index`: `j = ⌊√n⌋`, `n = ⌊(8h − 3)m/108⌋` (in place of the
design's least index), `2 ≤ j`, `1000j ≤ m`, and `m/4 ≤ W ≤ m/2` by `omega`. `w2_mod9`: `m ≡ 3, 6 (mod 9)`;
`w2_high` (`h` with `hm ≡ 3`, `k = j`, address `(W + 6)/9`), `w2_low` (`hm ≡ 6`, `k = −j`, address `(W − 6)/9`), each
against `Window.disjoint` of `Lumen.Address.high`/`low`. No set_option.

## C7 `R15C7Pairs`: DONE
`src/R15C7Pairs.lean`, 224 lines, compile 7.6 s (EXIT 0, 01:04:04 UTC), sha256 `7ceb41d5f08b14a9…`. Model
`R12C7Pairs` with 47/200/96/32, `c7_gcd2_41`, `c7_gcdm41`, `c7_two41`; `seven41`, `refl_int41`, `refl_half41`,
`tab_complete41` used directly.

## C6 `R15C6Seven`: DONE
`src/R15C6Seven.lean`, 384 lines, compile 20.0 s (EXIT 0, 01:02:42 UTC; three earlier compiles EXIT 1: a
heartbeat timeout, then two `nlinarith` recursion-depth errors), sha256 `06ccf800587cf73f…`. Model `R12C6Five`:
general kernels used as they are; `c6_weight41`, `c6_index41` new with `K = 3, 24`, `w24`, 7.59, `T ≥ .04199m`;
local copies `c6_Kd41`, `c6_cop3_41` (to avoid importing `R15C5Odd`).

## N1a `R15N1aW`: DONE
`src/R15N1aW.lean`, 364 lines, compile 11.9 s (EXIT 0, 00:58:04 UTC), sha256
`b70d17b5a0ac9ae0…`. `n1a_fmin24`, `n1a_up24`, `n1a_lo24` (model's with 72 → 24, 144 → 48, 9·2^58 → 3·2^58);
47 entries `n1a_w1` … `n1a_w47` (1–24 upper, 25–47 lower), 47 + 23 `decide +kernel` on naturals.

## C5 `R15C5Odd`: DONE
`src/R15C5Odd.lean`, 220 lines, compile 14.9 s (EXIT 0, 00:56:14 UTC), sha256 `df6fc0b6e41cdb81…`.
`c5_theta41` (r ≤ 3, |U| ≥ .009, mθ < 200), `c5_Kd41`, `c5_cop3_41`; 47·.009 + .0012·47.7 + .001 < .5.

## C4b `R15C4bGrid`: DONE
`src/R15C4bGrid.lean`, 93 lines, compile 8.1 s (EXIT 0, 00:54:54 UTC), sha256 `21d9573069466e38…`.

## C4 `R15C4Even`: DONE
`src/R15C4Even.lean`, 345 lines, compile 23.4 s (EXIT 0, 00:53:56 UTC), sha256 `aea771ade2833239…`.
`c4_E41`, `c4_large41` (r ≥ 700000), `c4_theta41` (2mθ < 11000000), `c4_cop3_41`; round 14's `t41_ge`, `refl_int41`.

## R2 `R15R2Half`: DONE
`src/R15R2Half.lean`, 66 lines, compile 8.1 s (EXIT 0, 00:51:56 UTC), sha256 `8f11ca53b9589022…`. Model
`R12R2Half.refl_half` with `m = 24·2^j`, `L ↦ 3L`; round 12's `r2_size`, `r2_centre`, `r2_label` reused.

Every DONE file: no `sorry` (also not in comments), no admit/axiom/native_decide/opaque/implemented_by/extern/unsafe
(grep), statement and header lines untouched except the header comment's "stub" paragraph.

## Rule log and slips (written 01:11:28 UTC)

- Compiles: 12 calls of `compile.sh`, one per ssh call, each in the foreground (R2 1, C4 1, C4b 1, C5 1, N1a 1, C6 4,
  C7 1, W2 2); only my eight modules; no other module compiled; nothing of mine runs on eventeo; hold file removed
  at 01:11:28 UTC.
- Slip: a scratch folder `r15-work/b1work/` (generator script and text fragments for N1a, C6 and W2) was written
  inside `r15-work/` although only modules and notes belong there; removed at 01:11 UTC. The one Python run (the
  N1a entry generator) ran under the wrapper after a load reading (0.68).
- Slip: one stray `python3 -c 1` (a no-op, under a second) ran without the wrapper inside a notes edit at 01:11 UTC.
- Slip: two directory listings printed folder names only (`~/research/` on eventeo at 00:51, `F12S/` at 00:52),
  which include the names of audit folders; no audit folder's content, marker or log was read.

# Round 13, builder 2: notes (legs A3, A2, A1, A1bc, A4, A5, A7)

`F12S/conj12s/` is a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12. Sources of record: `F12S/r13-work/src/`; compiled on eventeo in `~/research/f12s-r6/` through
`compile.sh`, one compile per ssh call. Every module below: frozen statement under its frozen name, checked by an
`example` in `R13Check<Leg>.lean` whose type is copied from `sketch/round13/R13Layer.lean` by a script (not
retyped); compile exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`; no forbidden word; no import of
`R13Layer`, `R13Final`, `R13Skel`, `R13DevT`; nothing in `F12S.R13D`. sha256 of every source below is the same on
ivory and on eventeo (first 16 hex digits given). State at 17:50 UTC: all seven legs DONE; nothing of mine runs on
eventeo; hold file `~/research/keep-up.f12s-r13-b2` removed.

## set_option lines

none (no file of mine has a `set_option` line).

## A7 `inv_even` — DONE (17:49 UTC)

- `R13A7Even.lean` 242 lines (imports `R13A6Theta`, `R12C4Even`, `R13Defs`), 29.5 s, exit 0; log: one linter
  warning (frozen binder `hh1` unused). `R13CheckA7.lean` 18 lines, 4.4 s. sha `fd03805291a1f300`,
  check `061d407368529fc1`.
- Route: `even_small` of round 12. `A = N·Z` prime to `r`; `cube_bounds` third bound; `H = 2·round(y) − 1`,
  `t = 2NZ − mH`; A6a `theta13`; `r ≤ Rev d` (`a7_rev`: the even divisors of `9·2^i` below 512 are ≤ 384, by
  `decide` over `r = 2^j·r'`; for `d = 9` `r = 2^j ≤ 1024`); `|t| < Beven d` with `√384 ≤ 19.596`, `√1024 = 32`
  in exact rationals. Developed after A6a was DONE (no sketch import was needed).

## A5 `freq13` — DONE (17:44 UTC)

- `R13A5Freq.lean` 75 lines (imports `R13A4Claim`), 4.8 s, empty log. `R13CheckA5.lean` 15 lines, 4.4 s.
  sha `b8f026918d5658a3`, check `acb9613539a3fe5d`.
- Route: A4, then A1b for `h·d/m = N/r`; `Z` prime to `r` (`a5_cop`), so A1 at `k = kfst d` excludes
  `r ≥ 2^(kfst d)`.

## A4 `claim13` — DONE (17:42 UTC)

- `R13A4Claim.lean` 109 lines (imports `R13M5Cert` of builder 1, `R13A1U`, `R13A1Red`, `R13A3Nest`), 5.7 s,
  empty log. `R13CheckA4.lean` 15 lines, 4.3 s. sha `3b958ac4317118e3`, check `14db1dce52d5e323`.
- Route: the body of `R13Skel.lean`; its scalar conditions s0–s8 proved (`c4_T`, `a4_dvd`, A2's `a2_uk_mono`).
- First compiled against `R13Layer` in `F12S.R13D` (17:41, exit 0); after M5 was DONE (builder 1's notes, 17:40;
  `R13M5Cert` sha `8a1e14a5cf09993b` on both machines) switched to the real imports and `namespace F12S.R13`.

## A1bc `red_exists`, `sub_r` — DONE (17:38 UTC)

- `R13A1Red.lean` 108 lines (imports `R13Defs`), 5.2 s; log: one linter warning (frozen binder `ha` of `sub_r`
  unused: the 2-part argument does not need it). `R13CheckA1bc.lean` 20 lines, 4.4 s. sha `47f8088e5490a665`,
  check `2a4251fb08550c49`.

## A1 `ubound_r` — DONE (17:36 UTC)

- `R13A1U.lean` 206 lines (imports `R12C4Even`, `R13A2Cost`), 10.7 s, empty log. `R13CheckA1.lean` 15 lines,
  4.4 s. sha `8980fac95523b91f`, check `7c2962b513c046e8`.
- Route (the brief's note): first bound for `r ≤ T`, squared: `(1 + r²/(4T²))²·2^k ≤ (1 + 4^k/(4T²))²·r`
  (`a1_mono`, an exact factorisation), then `(1 + 4^k/(4T₀²))² < u_k²·2^k` with `T₀ = .04439·9·2^21` in exact
  rationals (`a1_num1`; least relative margin 3.48·10⁻⁵ at k = 13, re-checked with fractions on ivory). Second
  bound for `T ≤ r` with `d·r ≤ m` (`a1_r_le`) and `1 < d·u_k²·.04439²·9·2^21` (`a1_num2`). No decimal bound of a
  square root.

## A2 `cost13` — DONE (17:31 UTC)

- `R13A2Cost.lean` 139 lines (imports `R13Defs`), 7.7 s, empty log. `R13CheckA2.lean` 17 lines, 4.4 s.
  sha `adf102f0ed05c1e5`, check `14267cecd058157f`.
- Route: each atom bounded at m₀ = 9·2^21, T = .04439m; one exact evaluation per row (`a2_num`). Exports
  `a2_uk_mono`, `a2_uk_nonneg`, `a2_u9` … `a2_u18` (used by A1, A4).

## A3 `nest_sum` — DONE (17:28 UTC)

- `R13A3Nest.lean` 92 lines (Mathlib imports only), 1.8 s, empty log. `R13CheckA3.lean` 19 lines, 1.5 s.
  sha `44cecceb942125d9`, check `925f93359a1ceceb`.
- Route: pointwise bound `a3_point` by induction on L (sets need not be nested), then sum exchange.

## Slips

- Two light ssh calls combined an `scp` and a compile (one compile each, never two). One fraction check on ivory
  (under the wrapper, load 1.09 read first, under a second). Several `ls`/`grep`/`sha256sum` on ivory without a
  load reading.

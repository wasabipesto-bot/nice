# NOTES-C57: the discharge of `c12_57` (DESIGN-C57.md)

Each role writes only its own section. An engine statement change, if any, goes at the very top under
"ENGINE STATEMENT CHANGE" with the time.

## C57-E (engines, skeleton, final)

**C57 skeleton compiled: 2026-12-20 03:55 UTC** (`date -u`), on eventeo in `~/research/f12s-c57e/`, every file
exit 0 under `~/research/pr-lean.lock`: `Short` (unmodified), `F12S.C57.Engines`, `F12S.C57.Cases37`,
`F12S.C57.Cases48`, `F12S.C57.Final`, `F12S.C57.ProbeC57` (all guards pass). From now on `Cases37.lean` and
`Cases48.lean` belong to roles C57-G37 and C57-G48.

How to compile (from the package directory on ivory, sources of record here):
`tar cf - Lumen/Short.lean F12S/C57 build-c57.sh | ssh claude@eventeo 'cd ~/research/f12s-c57e && tar xf -'`, then
`ssh claude@eventeo 'cd ~/research/f12s-c57e && ./build-c57.sh F12S.C57.Engines …'` (no argument: everything in
order). Your own directory: copy `lakefile.toml lake-manifest.json lean-toolchain leanpath.txt` from
`~/research/f12s-na/` and run the script with `C57DIR=`; it seeds `build/` with real copies of
`~/research/f12s-na/build` (a separate search-path entry for the package build does NOT work: Lean resolves the
prefix `F12S` in one entry only).

Leg 0 record:
- `Lumen/Short.lean`: copied unmodified from `~/projects/niceness-conjectures/contrib/lumen/six-classes/Short.lean`
  (repository HEAD `f6eefa85`), 213 lines, sha256
  `fc60fbe6457d427ea85c653df19a8e9ccb9820c2adcbc565b4fe40b4f991a449` = the blueprint's. Not added to
  `Lumen/SHA256SUMS` (an existing file, outside this role's files): the hash is recorded here instead.
- Split of `F12S/sketch/C57.lean` (statements and proofs unchanged, only moved):
  - `Engines.lean`: §§0–1 (`short_Z_eq_lab`, `zero_half`, `center_half`, `placed_half`, `placed_both`,
    `window_of_small_four`) **and `split2`** (proved, shared helper; moved here so that neither case file
    imports the other);
  - `Cases37.lean`: `val3`, `val7`, `g7_odd`, `small_p`, `large_p_even`, `g3_large_p_odd`, `row3`, `row7`;
  - `Cases48.lean`: `six_rows`, `val8`, `four16_odd`, `g8`, `g4_R12`, `g4_R4_small`, `g4_R4_big`, `row4`;
    `six_rows` needs neither case file, so it stays in `Cases48.lean`;
  - `Final.lean`: `c12_57_holds` and the `example` with the field's type (imports both case files).
- `ProbeC57.lean` guards: `short_Z_eq_lab` on data; five real class digits for each row of `Six` (m 2001–2128,
  `Adm`, outside `Exc57`, Q·x³ ≠ T), two equal labels in [a, a + 49m/500) at a ∈ {−50, 0, 1, 17, m/2, m};
  the `pair_raw` instances of `zero_half` on a grid; the position identities; `zero_half`'s conclusion at
  g = 3, D = H = 101. The sample digits were found by a short exact search (`F12S/c57e-work/pick.py`).

**Leg 1 done: 2026-12-20 03:58 UTC** (`date -u`). `placed_half` and `placed_both` PROVED, statements unchanged
(no engine statement change); `Engines.lean` has no `sorry`, compiles with exit 0 and no warning; `CheckC57`
printed `[propext, Classical.choice, Quot.sound]` for `placed_half`, `placed_both`, `zero_half`,
`window_of_small_four`. Three proved helpers added to `Engines.lean`: `half_bound` (positions of a half-integral
centre), `small_drift` (2|drift| < scale from 2|t|(m+1) ≤ cm, c < H), `both_bound` (positions for `placed_both`).
`placed_both` uses c = 4|t| + 1 for both centre types (also for `scaled` at odd s, where 2|t| + 1 would do); its
zero-residue branches are void because D = 1 and 0 < 4|t| < H (`Int.eq_zero_of_abs_lt_dvd`), so neither `zero`
nor `zero_half` is called there. The odd-centre v is even because H is odd.

**Leg 4 done: 2026-12-20 04:02 UTC** (`date -u`). With `Cases37.lean` (`5a9dae60…`) and `Cases48.lean`
(`d3c3b202…`) as their roles left them, all compiled in order in `~/research/f12s-c57e/` with exit 0 and no
`sorry`/error in any log: `Large`, `Combine` (C56's contributed modules, not in the `f12s-na` build),
`F12S.Next.C56`, `F12S.Next.C0` (both as found, no `sorry`), `F12S.C57.Engines`, `Cases37`, `Cases48`, `Final`,
`ProbeC57`, `F12S.Remaining3`, `CheckC57`. `CheckC57` printed exactly `[propext, Classical.choice, Quot.sound]` for
`placed_half`, `placed_both`, `c12_57_holds`, `Remaining3.toRemaining2`, `conj12_of_remaining3`, and checks
`{ I with c12_57 := c12_57_holds }` for `In59` and `Remaining2`.
- `Final.lean` unchanged from the skeleton (`c12_57_holds`, exactly the field's type).
- `F12S/Remaining3.lean` (154 lines): 24 fields (Remaining2's 27 without `c12_0`, `c12_56`, `c12_57`, copied
  verbatim by script from `Remaining2.lean`); `toRemaining2` (flat, as `Remaining2` is flat) and `in59` (the
  sub-structure rebuilt field by field) use bare projections plus `Next.c12_0_holds`, `Next.C56.c12_56_holds`,
  `C57.c12_57_holds`; `conj12_of_remaining3 : Remaining3 → Niceness.conj12`.
- Fields of `Remaining3`: c12_1 c12_9 c12_44 c12_15E c12_16 c12_32 c12_34 c12_13 c12_37 c12_64 c12_65a c12_65b
  c12_67 c12_68 c12_69 c12_41 c12_58 c12_35 c12_40 c12_38 c12_46 c12_62 c12_63i c12_55.
- `build-c57.sh` (default: everything in order) now also compiles `Large Combine` from `Lumen/`.

## C57-G37 (cases g = 3 and g = 7, `F12S/C57/Cases37.lean`)

**Done 2026-12-20 03:58 UTC** (`date -u`). `Cases37.lean` (264 lines, sha256 `5a9dae60…a161491`) compiles with
exit 0 on eventeo in `~/research/f12s-c57a/` under the lock; `Cases48` (skeleton) and `Final` compile after it,
exit 0. No `sorry`/`axiom`/`native_decide` of mine. No statement of the skeleton changed.

- Proved: `val3`, `val7`, `g7_odd`, `small_p`, `large_p_even`, `g3_large_p_odd`, `row3`, `row7`, plus local
  helpers `c37_valP`, `c37_cop`, `c37_bez`, `c37_two`.
- `#print axioms`: `val3`, `val7`, `large_p_even`, `g3_large_p_odd`: the standard three. `g7_odd`, `small_p`,
  `row3`, `row7`: the standard three plus `sorryAx`, inherited only from the open engines `placed_both`
  (`g7_odd`) and `placed_half` (`small_p`). They become clean when C57-E closes those two.
- Engines used exactly as stated in the skeleton: `placed_half` (small_p: D = p, c = 2G + 1),
  `placed_both` (g7_odd: t = 7e), `window_placed` (large_p_even: D = 2^j, H = U, c = 4G + 1;
  g3_large_p_odd: D = p, H = U/p, c = 13). An ENGINE STATEMENT CHANGE would touch only those calls.
- Numeric lines, all by `nlinarith` with a hint (D − D₀)(H − H₀) ≥ 0 at the case's smallest values:
  large_p_even g = 3: 500(U + 78R) < 147RU at R ≥ 4, U ≥ 2,001 (the 1.7 % line); small_p: H ≥ 2,667 (g = 3,
  p ≥ 5) and H ≥ 1,143 (g = 7, p ≥ 3) from 16·10⁶ < m = G·p·H, p ≤ 2,000.

## C57-G48 (cases g = 4 and g = 8, `Cases48.lean`)

**Status at 2026-12-20 03:59 UTC** (`date -u`): `F12S/C57/Cases48.lean` (279 lines, sha256 `d3c3b202…`) compiles with exit 0 on
eventeo in `~/research/f12s-c57b/` (`build-c57.sh`, under the lock); no `sorry` of this role. Statements of all
eight skeleton lemmas unchanged (checked by a whitespace-normalised comparison against the skeleton copy).
`F12S.C57.Final` compiles against it (exit 0, with the skeleton `Cases37`).

- Proved: `six_rows`, `val8`, `four16_odd`, `g4_R12`, `g4_R4_small`, `g4_R4_big`, `row4`: axioms exactly
  `propext`, `Classical.choice`, `Quot.sound`.
- `g8`: proved from `placed_both` as stated; axioms add `sorryAx`, inherited from `placed_both` alone (leg 1).
- New helpers (prefix `c48_`): `c48_cop` (odd H prime to ±2^k), `c48_int` (g = 4 integral window via
  `window_placed`, q = 1, B = A′, t = tt·e, with the numeric conditions as ℕ hypotheses).
- Numeric lines as proved (exact integers, no rounding):
  - `g4_R12`, R = 1: c = 17, D = p ≥ 3, H ≥ 2001 (from p·H = U > 4·10⁶, p ≤ H): 500(H + 102D) < 196DH via the
    hint (p − 3)(H − 2001) ≥ 0 (the 192.2 < 196 line).
  - `g4_R12`, R = 2: c = 17, D = 2p ≥ 6, H ≥ 1415: hint (2p − 6)(H − 1415) ≥ 0.
  - `g4_R4_big`: c = 9; D = 4 ⇒ U > 10⁶ (linear); D ≥ 8, U ≥ 256: hint (D − 8)(U − 256) ≥ 0.
  - `g8`: H = m/8 ≥ 2,000,001 odd, |t| = 8: 2450 ≤ H, 32(m+1) ≤ 33m, 199000 + 500H < 784H.
- The c = 17 bound is used for both |t| = 2 and |t| = 4 in `g4_R12` (c ≥ 4|t| + 1 is all `placed` needs).
- No proposed statement change. If an "ENGINE STATEMENT CHANGE" to `placed_both` appears, only `g8` needs adapting.

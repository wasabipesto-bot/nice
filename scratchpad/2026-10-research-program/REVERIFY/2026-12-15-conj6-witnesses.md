# Conjecture 6, constructive form: independent re-verification of every published explicit witness (2026-12-15)

Run 2026-12-15 02:52–03:30 UTC by an independent verifier (Opus 5.5, one agent, no subagents). Code and raw output in
`REVERIFY/c6w/`. Compute on eventeo in `~/research/reverify/` (one foreground process at `nice -n 15`, `ulimit -v`
6,000,000 KB). Large root and product files were deleted afterwards; code and outputs are kept there and here.

## Result

**Every published value reproduced exactly; no difference of any size.** 20 witness cases verified (k = 3, 5, 6, 7,
9 (two roots), 10, 13, 17, 18, 19, 21, 22, 23, 25, 26, 27) plus the three lower-bound roots (k = 11, 14, 15).
**Not reached: k = 29 and 30** (C6A root): see "Not done".

| k | b | root (source) | len(n) | n ∈ I_b | len n², n³ | D | 3b/4 | margin | SHA-256 of hex(n) | seconds (path) |
|---|---|---|---|---|---|---|---|---|---|---|
| 3 | 8 | all n < 64 (Checks.lean `diverse_8` is existential) | 2 | yes | 3, 5 | 6 | 6 | 0 | n = 20, 21, 22 are the only witnesses; 20: `8527a891…5f99e61`, 21: `e629fa65…617d8bdb`, 22: `b17ef6d1…f4ce8cd9` | 0.0 (P) |
| 5 | 32 | 2162580180 (Checks.lean `diverse_32`) | 7 | yes | 13, 19 | 26 | 24 | +2 | `419c24aa7cceeceac95994cf09185193b5ddf03a056d20e682c12f721d887eaa` | 0.0 (P, C) |
| 6 | 64 | 13·(b¹³−1)/63 + 19 (C6C E) | 13 | yes | 26, 38 | 49 | 48 | +1 | `98f4755c5877d1a28480afb2e188cbb8c008d8cbfac0be227f37dd5700b7eb41` | 0.0 (P, C) |
| 7 | 128 | 7·(b²⁶−1)/127 − 100 (C6C E) | 26 | yes | 51, 77 | 97 | 96 | +1 | `f0b52af0013e446b6f71b059d987c1193c4f4e3382f000d9ec4fb8de5917f4e8` | 0.0 (P, C) |
| 9 | 512 | perturb, first formula | 103 | yes | 205, 307 | 388 | 384 | +4 | `472e7544eda1f93fde36d7e528ded0cac2efdd9a97e2910176c4cdc1d72b9831` | 0.0 (P, C) |
| 9 | 512 | perturb, second formula | 103 | yes | 205, 307 | 388 | 384 | +4 | `61a8ddd7854a29cd2d02021ab46e088b17ee30107e99ce51f89c6c51c8c87c97` | 0.0 (P, C) |
| 10 | 1024 | perturb formula | 205 | yes | 410, 614 | 769 | 768 | +1 | `ec30283a1e74ca0533765723f0e93fc37c45f326c0a8d97d6707d5486ca5b0fa` | 0.0 (P, C) |
| 11 | 2048 | perturb row 2 (**lower bound**) | 410 | yes | 819, 1229 | 1500 | 1536 | −36 | `96b4dd51e909d8bbfd989ca7d5aee5395e83fa5b131020647ecc465e4cef6880` | 0.0 (P, C) |
| 13 | 8192 | C6M §1 | 1639 | yes | 3277, 4915 | 6152 | 6144 | +8 | `c01949f682f2759845eb45cde038fb7563675afb2f12d6a06de6d118c21367ba` | 0.0 (P, C) |
| 14 | 16384 | perturb row 3 (**lower bound**) | 3277 | yes | 6554, 9830 | 11260 | 12288 | −1028 | `6a2305aaaa271c5afb31907bfc8c99df3e2a2bcaf123840433ebda0f1730c428` | 0.0 (P, C) |
| 15 | 32768 | perturb row 4 (**lower bound**) | 6554 | yes | 13107, 19661 | 22208 | 24576 | −2368 | `e3a0cf3e08e7dab1458ae2821fd61ed25251256d229de2b23d7a1a3505b19c5a` | 0.1 (P, C) |
| 17 | 131072 | C6M §1 | 26215 | yes | 52429, 78643 | 98670 | 98304 | +366 | `58ad83b34984cdbbbf511fabbd24648651fb6e03ec3ce853f45e76e134891615` | 0.5 (P), < 1 (C) |
| 18 | 262144 | Lumen certificate | 52429 | yes | 104858, 157286 | 197699 | 196608 | +1091 | `db9f82e2931ba413b22e133f233feba14949d726d3745d3b123546e4635e9a3a` | 1.7 (P), < 1 (C) |
| 19 | 524288 | C6M §1 | 104858 | yes | 209715, 314573 | 394647 | 393216 | +1431 | `4a29570c114488866db0bc80e0f0fca6a3d82fa0218ca54233b2d5c4df2780bf` | 5.3 (P), < 2 (C) |
| 21 | 2097152 | Lumen certificate | 419431 | yes | 838861, 1258291 | 1622548 | 1572864 | +49684 | `7fc1287e8a7d32ae4020e3e965c3a30d7598a21c7e21233f5b41f4b4bea35ba4` | 40.1 (P), < 8 (C) |
| 22 | 4194304 | Lumen certificate | 838861 | yes | 1677722, 2516582 | 3285910 | 3145728 | +140182 | `b4a41f7bceb0d15ff90dc3a0993789b526ffc44b4522cd3de13b56153ded2902` | 131.9 (P), 13.4 (C) |
| 23 | 8388608 | Lumen certificate | 1677722 | yes | 3355443, 5033165 | 6656976 | 6291456 | +365520 | `ca6919df37010ae212287a98e6a51c80028287e1f5e9989a98951d4928d4020f` | 387.4 (P), 39.1 (C) |
| 25 | 33554432 | Lumen certificate | 6710887 | yes | 13421773, 20132659 | 27131324 | 25165824 | +1965500 | `fe5c2540bd7c39afc789fbb86e5760e0cdcb338c3a00b7ea89df03293d3f53e1` | 168.1 (C) |
| 26 | 67108864 | Lumen certificate | 13421773 | yes | 26843546, 40265318 | 52777706 | 50331648 | +2446058 | `d7a52fe165e9051ec0b86da957958b8b5841b7a911f9d3dd0959aa4d502c61c4` | 334.9 (C) |
| 27 | 134217728 | C6A §1 canonical member | 26843546 | yes | 53687091, 80530637 | 101716160 | 100663296 | +1052864 | `b929d001f35dbe4588173624cb0c329fa5cc3e4bfd4ff6c57d2de84919517879` | 704.7 (C) |

"n ∈ I_b" is the literal pinned test: n < b^((b−2)/5+1) (natural-number division) and len_b(n²) + len_b(n³) = b,
checked by both paths. Seconds are wall time of the checking path(s) on a machine loaded 6–18 by other jobs (root
construction is separate: at most 22.6 s, k = 27). The SHA-256 is of the canonical hexadecimal string of n: lowercase,
no `0x`, no leading zeros (Python `format(n, "x")`), as ASCII bytes. Full JSON per case: `c6w/roots.out` (root,
parameters, hash, residues), `c6w/py.out` (path P), `c6w/c.out` (path C), `c6w/mul_timings.txt`.

## Comparison with the published values

| case | published | here |
|---|---|---|
| k = 3, 5 (Checks.lean) | 3b ≤ 4D (no D printed) | k = 3: D = 6 = 3b/4 exactly for n = 20, 21, 22 (no other n < 64 qualifies); k = 5: D = 26 |
| k = 6, 7 (C6A.1 entry, `winners.out`) | D = 49, 97 | 49, 97 |
| k = 9 (both), 10 (C6W.2, pr11) | 388, 388, 769; lengths 205+307, 410+614 | same |
| k = 11, 14, 15 lower bounds (C6W.2, pr11) | 1,500; 11,260; 22,208 | same (lengths 819+1229, 6554+9830, 13107+19661 as in NOTES) |
| k = 13, 17, 19 (C6M.1) | 6,152; 98,670; 394,647 | same; lengths as Lemma 1.1 (case A 2L−1, 3L−2; case B 2L−1, 3L−1) |
| k = 18–26 (C6W.1, pr6/CHECK.md) | D, surplus, lengths and n mod 10⁹+7, 10⁹+9 | all equal, including both residues of n for all six rows |
| k = 27 (C6A.1, referee A `C6A/check2/out_27.txt`) | D = 101,716,160; lengths 53,687,091 + 80,530,637 | same; parameters (j, m, s, E, V, δ, J, o) = (8, 1280, 20234, 25899520, 307, 1785, 2, 944023) equal `C6A/kill_27.out` |

**Differences: none.** Two small points of wording, not of value: (1) `diverse_8` publishes no root; the k = 3 witnesses
have margin exactly 0 (D = 6 = 3b/4), so the claim holds with equality; (2) the k = 5 D (= 26) is not printed in any
published entry, only the inequality.

## Method

- **Roots** (`c6w/roots.py`, standard library) built from the published text, not from any producer's code: C6M from
  the formula of `C6M/PROOF.md` §1 (with the §1 table — L, E, h, d, M as functions of q — asserted as a transcription
  check), C6A from `C6A/PROOF.md` §1 (canonical j by the window b/216 ≤ m³ < 512b/27, (α, γ′) = (16, 28), all
  parameters derived as in the table), Lumen's six from the short-certificate display in `c6-witnesses/NOTES.md` with
  the nine fields of each `certs` row, k = 9, 10 from the formulas in `c6-perturb/NOTES.md` (cross-checked equal to
  that contribution's (d, A, R, terms) rows), k = 11, 14, 15 from rows 2–4 of `c6-perturb/check.py` transcribed by
  hand (read, not run), k = 6, 7 from the family-E formula n = P(b^L − 1)/(b − 1) + t with (P, t) from `winners.out`.
- **Path P** (`c6w/pyverify.py`): n², n³ by Python integers; digits by plain division for k ≤ 12 and by slicing the
  binary string into k-bit fields for larger k; k = 3 by enumerating all n < 8².
- **Path C** (`c6w/cw.c`, one C file, no libraries beyond libc): my own number-theoretic transform modulo
  2⁶⁴ − 2³² + 1 on 18-bit limbs (exact while the transform length N ≤ 2²⁷; the program refuses larger N and checks every
  coefficient < 2⁶³), n² = n·n then n³ = n²·n; digits as k-bit fields; D by a bitmap of b bits. Every product is checked
  by residues of n, n², n³ computed from the bits modulo 2⁶¹ − 1, 10⁹ + 7 and 10⁹ + 9 (all passed).
- **Agreement between paths:** for k ≤ 23 both paths ran and agree on lengths, D and n², n³ mod 2⁶¹ − 1. k = 25, 26,
  27 rest on path C alone, with the residue checks; path C shares no code with GMP or with the producers' programs, so
  it is independent of the GMP-based published checks.

## Not done

- **k = 29, 30** (C6A canonical members): n has about 3.1·10⁹ (k = 29) and 3.2·10⁹ (k = 30) bits, so the cube needs a
  transform of length 2³⁰ in my scheme: about 16 GB of memory and coefficients beyond the exact range of one 64-bit
  prime. That exceeds the 6 GB limit; a segmented multiplication would fit in memory but would need an estimated 3 or
  more core-hours per exponent at the measured rates, beyond the 3 core-hour budget. Not attempted.
- Nothing about the uniform algorithm, running time or the written proofs was checked; this is about the explicit
  witnesses only. The second-ranked E-family roots at k = 6 (D = 48) were not checked (not published as witnesses).

## Resources

About 0.55 core-hours on eventeo in total (Python path ≈ 570 s, C path ≈ 1,280 s, root construction ≈ 40 s, compile);
peak memory about 3.2 GB (k = 27 cube). Nothing left running (checked with `ps` on eventeo at 03:29:54 UTC); root and
product files deleted from eventeo.

# C1 NOTES: audit of pairs.c for base 32 (sixteen 4-bit fields), 2026-12-10

Source: copy of `../C8/src/pairs.c`. Base 32: m = 16 pairs, n has 11 digits, n^2 has 21 (LN = 11, LQ = 21 from the
existing macros, which already give 11 + 21 for BASE % 3 != 0: LN = (B+1)/3, LQ = 2 LN - 1). R = 32^12 = 2^60.

## Constant by constant

| item | at base 32 | verdict |
|---|---|---|
| `BASE` guard `24 <= BASE <= 30` | rejects 32 | **changed** to 12..32 (small bases used for checks) |
| `FIELDS` = `(1<<(4*MP))-1` | MP = 16 gives shift 64 (undefined); the old code had a ternary `MP == 16 ? ~0` but compilers warn about the dead branch | **changed** to `#if MP == 16 / ~0ULL` (same value, no warning) |
| `TWOS` = 0x2222...2 & FIELDS | all 16 fields = 0x2222222222222222 | holds |
| `MC` = 0xCC..C, `M1` = 0x11..1 | whole word | holds; `(x >> 1) & M1` picks bit 1 of each field into that field's bit 0, never across a field |
| `T3[v] += 1 << (4*(d/2))` | d <= 31, shift <= 60 | holds (field 15 = bits 60..63) |
| `R = B^12` | 2^60 < 2^64; `R*R` = 2^120 >= B^21 = 2^105 (checked in `main`) | holds |
| `B3, B6, B9` | 2^15, 2^30, 2^45; `T3` has 32,768 entries = 256 KB (was 216 KB at base 30) | holds; larger table, rate measured |
| carried limbs `f0 < R`, `f1 = n^2 / R < 2^50`, `a0 < R`, `a1`, `c0 = 2 h^2` | `D1 = 2nh + h^2 < 2^61 + ...`, `f0 + a0 < 2^61`, `a0 + c0 < 2^61` | holds (all u64 sums < 2^62) |
| `PADN` = 12 - LN = 1, `PADH` = 24 - LQ = 3 | limbw(n) counts 12 digits, one a leading zero; limbw(f1) counts 12 digits, 9 real + 3 zero | holds |
| `lev[MP+1]`, `maxp[BASE+1]` | 17, 33 entries; level <= 8 | holds |
| exact path: `int cnt[BASE]`, `q = n*n` in u128 (n < 2^53), `nq < 12` split | | holds |

## The overflow argument (README: "m <= 15 fields", "b * 16^14 < 2^62")

* **Holds (what the counter relies on):** on the counted path no field exceeds 14. Stage 0 adds 12 digits (every
  field <= 12). Stages 1 and 2 are entered only if every field is <= 2 (`bad()` is false), and add at most 12 more
  (field <= 14 < 16): no field carries into its neighbour, so the word holds the true per-pair counts, field 15
  included, and nothing is lost at bit 64. The padding subtractions cannot borrow: the 12-digit limb holds at
  least as many zeros in pair 0's field as are subtracted. So `w == 0x22..2` is exactly "every pair has 2 digits".
  `bad()` itself needs only that fields be <= 15 (true: <= 14).
* **Does not hold (the secondary argument):** "even without the stage tests the equality cannot be false" used
  `total < 2^64` from `b * 16^14 < 2^62`. With sixteen fields the weighted total can reach 2^64 and wrap, so that
  argument no longer proves anything for an untested word. It is not used: every pair-balanced verdict goes through
  the stage tests, and every stage-2 pass is redone in the exact path (128-bit n^2, digits by division, both limbs
  compared), which re-derives the verdict; any disagreement exits with `MISMATCH`. A single 64-bit word therefore
  suffices; no second word was needed. The DIAG windows (every candidate through the exact path, fast verdict must
  equal the exact one) are the empirical check of this, see README.md.

## Other changes (needed only for the small-base checks; no effect at 24 <= b <= 32)

* `PAD0` = zeros added to a low limb of n^2 that has fewer than 12 digits (bases 12, 14: n^2 has 8, 9 digits), and
  `PADH` = 12 when n^2 has at most 12 digits (the whole high limb is padding). Both are 0 / 24 - LQ for b >= 20.
  Stage 0 subtracts `PAD0`. `../src/slow.py` was changed to match (true digits of the low limb, not padded): this
  changes its s0/s1 columns for b = 12, 14 only.
* **Base 16 cannot be run: it has no candidates.** `bounds.py 16` finds no (len n, len n^2) split with sum 16, so
  there is nothing to count (the 8-field layout is not the obstacle). The small bases covered are 12, 14, 18, 20
  (every candidate, in full) and 24 (in full against C8's log).
* `src/logtot.py`, `src/valwin.sh`, `src/windows32.txt`: validation helpers. `diagcheck.sh` was not used for base 32
  because its 80,000-candidate windows are far below the 2^28 asked for.

# X6b: does cell excision survive the middle-out kernel's chunk order? (sketch, 2026-12-12 03:07 UTC)

Decides X6 (`../X6/NOTES.md`, "The obstacle that decides it").

## The structure being counted (from the code, `midout-pr286` @ 20f2a8c2, `common/src/midout/cpu.rs`)

- Base 64, `Coord::for_base(64)` = (k0, k1, q0) = (4, 8, 5), range [2^75, 2^76); `Shape::for_coord` = (f0, k) = (4, 10).
- A **slice** `pip` (digits 4–8 of n, 2^30 values) has 64 **units** d (digit 9). Unit d's **tops** (`unit_tops`):
  every lead h = n div 64^10 (2^15 values), interval [p·64^4, p·64^4 + 64^4 − 1], p = h·64^6 + uval, certified by
  `top_cert_split` at positions ≥ 10. So m = n mod 64^4 runs over the whole top interval: f0 − 1 = digit 3 of n.
- **Bottoms**: the slice's parents (depth 9, digits 4–8 = pip, so each parent is one m = r mod 64^4) sorted by
  (class mod 63, 255 − key) (`SliceSetup::new`; stable over r ascending, so ties are in m order); a **class bucket**
  is (class c, unit d): the certified children `child_mask(p, d)` of class c's parents, cut into 64-child **chunks**.
- **Probes**: each top of unit d whose class pairs with c + d to one of the 8 roots probes every chunk of the
  bucket (`flat`); a probe is **kept** if the chunk's common mask misses the top's mask (`kept`). One kept probe =
  one 64-bottom word the kernel touches (OR of the top's digits' bit-slices). `kept` is the quantity counted;
  `words` (kept probes with a nonzero word) is reported too.

## What is counted, per slice and in total (exact, every top, every bucket of the slice)

- (i) today: `kept` with buckets in key order (must equal `slice_join`'s `kept`: the check that my lists are the code's).
- For each top: j2, j3 = lowest certified positions of n² and n³ (the break positions are j2 − 1, j3 − 1); the
  n² cells at j2 − 1 and n³ cells at j3 − 1 cut the top into pieces; a piece is dead iff its new n² digit or new
  n³ digit is in the top's mask, or the two are equal (sound: digits at positions outside the certificate; only when
  j > k). Boundaries found exactly (U384 arithmetic, binary search on n inside the top). Per top: F (pieces),
  dead runs, and the 64-bit set of **dead values of digit 3** (a value is dead iff its whole sub-interval of width
  64^3 lies in dead pieces) = digit resolution.
- (ii) bucket ordered by (digit 3 of m, key), common mask recomputed per chunk; a probe is skipped if every child
  of the chunk has a dead digit 3 for that top, else kept iff common mask misses the top's mask.
- (iii) bucket ordered by m; chunk skipped iff its children all lie in dead pieces (piece resolution).
- (iv) hybrids: (digit 3 div g, key) for g = 2, 4, 8 (sub-buckets of g digit values, key inside), and
  (top bits of key, digit 3, key).
- Ratio (i)/(ii) etc., per slice and total; spread over ≥ 20 slices (each slice = all 64 units, ≈ 2.5·10⁵ tops,
  i.e. the whole lead range of the base) at spread pip values.
- Extra cost per top: boundary evaluations (all F − 1, and the dead-run boundaries only) against kept probes per top.

## Exactness

- Survivors (n) under (ii) at word level and with bit-level excision vs (i): S_ii ⊆ S_i, S_i \ S_ii all dead by an
  independent per-n check (full digits of n², n³ and the top's certificate), on ≥ 3 slices.
- Small bases 18–22 (code's test shapes): every n of the range, dead(n) ⇒ n² n³ have a repeated digit; and the
  join with excision equals brute force {q_shape(n) ∧ ¬dead(n)} (bit level), word-level removed ⊆ dead.

Build: `git archive 20f2a8c2` → `~/x6b-build`, one added module (`x6b.rs`) + example; nothing in the repo touched.

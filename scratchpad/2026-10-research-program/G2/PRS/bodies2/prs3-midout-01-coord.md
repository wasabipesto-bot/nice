## midout: the field coordinate

First of a stacked series that adds a middle-out search of base 64 as a new client mode. This
pull request adds only the work unit: a module `nice_common::midout::coord`, with no database row, endpoint or
search.

### What it changes

A middle-out field is a range of a per-base coordinate `v` instead of a range of `n`. For digit positions
`k0 <= q0 < k1`, `v` moves the digits `[k0, k1)` of `n` above all the others and keeps the rest in order:

```text
n = h·b^k1 + key·b^k0 + low
v = start + key·(H·b^k0) + (h − h0)·b^k0 + low
```

It is one to one from the base's range onto `[start, start + H·b^k1)`. A field must be a whole number of quanta
(`H·b^q0`), and one quantum is exactly the set of `n` whose digits `[q0, k1)` take one value: a field is all `n`
whose digits `[q0, k1)` lie in a range, every other digit free.

- Base 64's default is `(4, 8, 5)`. Its range is exactly `[2^75, 2^76)`, so `v` is a permutation of the bits of
  `n`. One quantum fixes digits 5–7: `2^57` numbers, which is 4,096 whole slices of digits 4–8. The base has
  `64^3 = 262,144` such fields.
- Other bases use the same formula. Where the range does not start and end on multiples of `b^k1`, some `v` have
  no `n`. These are padding: `Coord::n_of_v` returns `None` for them and `Coord::n_count` leaves them out.
  Base 65 is tested as a large base with padding.
- Bases 64 and 65 also accept `K9`, the coordinate `(4, 9, 6)`, whose fields fix digits 6–8: which digits a
  field fixes is not settled yet. Bases 68–70 have `K9` as their coordinate; no client searches them.
- The API: `Coord::for_base`, `with_digits`, `quantum`, `field_digits`, `n_count`, `field_contains`, `is_known`.

### Why

A search that splits `n` into a top part and a bottom part sees every digit on one side or the other. It can
therefore stay inside a field using the field's fixed digits alone, and it may order and group the slices
inside a field however it likes. Fields of the n-range kind do not have that property.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- CPU and lint (run `p5b01`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 241 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 271 passed, 0 failed, 66 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

The CPU reference of the join, the device path, the client mode and the server (later pull requests of the
series). No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.

## midout: the exact CPU reference of the join

Second of the middle-out series (stacked on the field coordinate). This pull request adds `midout::cpu`, the
definition that any device search of a field must match number for number and count for count, together with
its arithmetic (`midout::arith`, 384-bit) and digit masks (`midout::mask`, generic over `u64` and `u128`).

### What it changes

The join for the shape `(f0, k)` (base 64 uses `(4, 10)`):
- A **top** is a prefix `n div b^f0`, certified by the digits of `n²` and `n³` at positions `>= k` that stay the
  same over its whole interval.
- A **bottom** is `n mod b^k`, certified by the low `k` digits of `r²` and `r³`.
- A slice fixes digits `[f0, k − 1)`.
- A (top, child) pair is a survivor when its classes mod `b − 1` add up to a root and its masks are disjoint.
  Every nice `n` is a survivor.

The pairing runs over 64-child chunks, sorted by a key of frequent digits, and uses the chunk's common mask as a
skip. This is the structure a kernel can use, so a device's chunk counts can be compared with these.

A field search returns its nice numbers and two exact counts that depend only on the shape and the field, not on
order or device:
- `survivors`: the `n` that pass the shape's predicate;
- `checked`: the survivors that also pass the middle-digit prefilter, i.e. the `n` the full check examines.

Both counts are also defined by brute-force predicates (`q_shape`, `q_checked`). A search that finds the same nice
numbers but examines a different set of `n` is therefore caught by its counts.

The module covers any base from 3 to 128. Its arithmetic is re-implemented on purpose instead of shared with
production's, so that it is an independent oracle.

### How it was tested

Ordinary CPU tests, run by `cargo test`:
- every field of eleven small bases (10, 12, 13, 14, 17, 18, 19, 20, 22, 24, 25) against brute force: the
  survivors, the `n` the check examines, and the nice numbers;
- the top certificate against its definition;
- the roots against production's residue filter;
- the prefilter at base 64 against full digits;
- fields as whole slices of the shape;
- the threaded slice join against the single-threaded one.

The long tests sit behind the new feature `midout-box-tests`, which is in no default or umbrella set, so CI never
builds them. They cover every slice of three bases and real slices of bases 64 and 65 at several thread counts.

On a Linux x86_64 machine (Rust 1.100.0): `just lint` is clean. `cargo test --release` (default members:
`nice_client`, `nice_common`) passes 261 tests (20 more than the previous branch). `cargo test --release -p
nice_common --features gpu --lib` passes 291. `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The
test builds ran with LTO off.

The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; this branch adds
none. It was dispatched on this branch (run 46910187559) and had not finished when this was written.

### Not in this PR

The device path, the client mode and the server. No user-visible change, so no changelog line. `detailed` and
`niceonly` are untouched.

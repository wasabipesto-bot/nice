# The middle-out join: design

*A description of what is on the branch and why, for a reader who knows the project and today's overlap join and has
seen none of this work. Written 2026-11-19, kept current; it describes the fork branch `dev/mo-server` at its last
commit `dd8d9188` (2026-12-03: `dev/mo-mode` `7f210a01`, `main` `4c4432fa` merged in, the server side and two
rounds of fixes after review, then four commits on `02b1916a`: three cleanups that change no behaviour, `8fa1b88d`,
wording and changelog; `caec0a8a`, an uncalled query function and a stale lint attribute removed; `f5a82640`, the
(4, 9, 6) coordinate named `K9`, two tests that needed data from outside the repository and a profile that asserted
nothing removed, the development server's `--legacy-path` renamed `--n-range-paths`, comments that state facts, and
a lint step that compiles the card-only tests; and one fix, `dd8d9188`, a client stopped by SIGTERM or SIGINT ends
by the signal itself instead of through `exit()`, §6.11; every file:line below is at `dd8d9188`; each measurement
names the commit it was made at; the tree is cut into twenty stacked branches for review, on the fork and unopened, §11)
and the measurements recorded beside it. The open decisions are not repeated here; they are in
`~/projects/nice/scratchpad/2026-10-research-program/DECISIONS.md`, and the answers already given in `DECIDED.md`
beside it.*

*How it reaches clients (your direction of 2026-11-25): as a client mode `nice_client midout` beside `detailed` and
`niceonly`, with its own endpoints and tables on the server. The mode is built (§6.11). The server side is built as
`…/2026-10-research-program/G2/PROPOSAL-B.md` specifies, every sub-decision at its default, after your "Assume the
proposal is OK as is and build it" of 2026-12-02 (§7). Nothing is deployed and no pull request is open.*

![overview](static/midout-overview.png)

The interactive map (`interactive/midout-map.html`, one file, open it in a browser) shows every stage with its cost,
its check and its file:line; this document is the prose behind it.

**Labels.** Every claim carries one:

- **[measured]**: observed in a run on hardware or in a test, with the date and where the raw data is;
- **[proven]**: follows from the definitions (an argument you can check on paper);
- **[judged]**: an estimate, a model or an opinion. A number computed from measured ones (a model, a sum, a ratio
  across sessions) is judged, and says what it rests on.

Terms are defined where they first appear and collected in §11. Unless a section says otherwise, everything is base
64 (n in [2^75, 2^76), 13 digits, positions 0–12).

---

## 1. The idea in one page

**What the overlap join does today.** A field is a contiguous range of n (1e17 at base 64). The join splits n into a
*top* (a prefix, n div b^f0) and a *bottom* (n mod b^k) with f0 = 3 and k = 6, so top and bottom overlap in digits
3–5. A top is kept if the digits of n² and n³ at positions ≥ k are the same for every n under it and distinct (its
*certificate*, a digit mask); a bottom is kept if the low k digits of r² and r³ are distinct. A pair whose masks are
disjoint survives, goes through the middle-digit prefilter and then the full check. Inside one 1e17 field the
bottoms (12 output digits) are rebuilt per partition and the tops (prefixes of 3 fewer digits) are certified per
field.

**What the middle-out join changes.** Three things, each needing the one before it:

1. **The unit of work is a *slice*: every n of the base that shares five middle digits, positions 4–8** (a 30-bit
   value called `pip` in the code). A slice is 2^45 n spread over the whole leading range of the base, not a
   contiguous piece of it. [proven: a slice fixes digits 4–8 and leaves 0–3 and 9–12 free]
2. **Tops and bottoms are built once per slice, for that whole span.** The shape is (f0 4, k 10): a top is n div
   64^4 (digits 4–12), certified by n², n³ at positions ≥ 10; a bottom is n mod 64^10 (digits 0–9), certified by the
   low 10 digits of r², r³ (20 digits). They share digits 4–9; the slice fixes 4–8, so the only shared digit left to
   pair on is digit 9, the *unit* `d` (64 values). Bottoms are made as 64 *children* of each depth-9 *parent*
   (digits 0–8), and a child adds two digits that are affine in `d`, so the deepest digit costs two additions, not a
   search. Bottoms carry 20 certified digits instead of today's 12. [proven]
3. **Pairing is bit-sliced.** Children are sorted and cut into *chunks* of 64; each chunk is transposed into one
   64-bit word per digit value ("which of these 64 children has digit v"). A top tests 64 children at once by OR-ing
   the words of its ~17 certified digits: a zero bit is a disjoint pair. A chunk whose common digits meet the top's
   mask is skipped with one AND. [proven: the word is exactly the disjointness test for 64 pairs]

**Why that is faster** [judged, from the measured counts below]: the number of (top, bottom) pairs tested is about
the same as today's at base 64 (the shapes that would test fewer are too expensive to build, §6.1), but each pair
costs about ×6–8 less, because a pair is 1/64 of a word built from shared loads instead of an AND in a walk, and
because the per-n work around the pairs (bottoms, tops, survivors) is spread over a slice of 2^45 n instead of a
1e17 range. Fewer survivors reach the check: 11.8M per slice of 4.47e12 admissible n, and 2.87 % of those pass the
prefilter [measured, slice 712012851].

**What the two paths are worth** [judged from the project's published odds model and measured rates, §9; corrected
2026-11-28, when an earlier version of this paragraph had the two bases the wrong way round]: base 64 (the narrow
path) holds about 73 % of the probability of a nice number still within reach of this join, in about 27 % of the
remaining machine time on the RX 9070 XT (37 % on an RTX 3060); base 65, which only the wide path (two-word masks)
searches, holds the other 27 % in the rest of the time; nothing after it is within reach. So base 64 runs first, and
a percent gained on its path buys about 2.7 times the odds per day that a percent on the wide path does; a percent
gained on the wide path shortens the whole run more.

**The digits of n at base 64, in one picture:**

```
position:   12 11 10 |  9  |  8  7  6  5  4 |  3  2  1  0
            -------- | --- | -------------- | -----------
            lead h   | unit|   slice (pip)  |  low 24 bits
            (16 bits)|  d  |  digits 4-8    |
top    = n div 64^4  = digits 4..12   certified by n^2, n^3 at positions >= 10
bottom = n mod 64^10 = digits 0..9    certified by the low 10 digits of r^2, r^3
parent = digits 0..8 (one per valid r4 = n mod 2^24, under the slice's digits 4-8)
child  = parent + d * 64^9           (its digits 9 of r^2, r^3 are affine in d)
field (coordinate 4,8,5) fixes digits 5-7: 4,096 slices (digit 4 x digit 8)

today's overlap join at base 64: top = digits 3..12, bottom = digits 0..5, field = a 1e17 range of n
```

**Where it stands** [measured]: base 64 on the RX 9070 XT, 0.99 fs per admissible n against 4.76 fs for v3.4.8's
join, **×4.79** (2026-11-19, trunk `66259bb0`); the cleaned code on 2026-11-25 **×4.51** (median of five rounds,
×4.33–4.78, the maintainer's desktop in use). RTX 3080 at 240 W ×4.09 (1.62 against 6.62 fs); RTX 3060 3.23 fs
(×4.1) and Apple M4 through Metal 12.9 fs (×3.9), against scaled baselines; GTX 1060 3 GB 8.77 fs. Exact on every
device. Base 65, which production has no join for: 3.29 fs on the 3080 (2026-11-20), 3.12 on the RX 9070 XT
(2026-11-19), on an RTX 3060 6.02 through CUDA and 5.76 through Vulkan (2026-11-28; the checks added on 2026-11-29
cost about 1 % more through CUDA and nothing measurable through Vulkan, §9). On 2026-12-03 the head `dd8d9188` ran
on the RX 9070 XT at 64 lanes: every device test of the run passed, base 64 took 0.963 fs per admissible n through
the real client and base 65 2.029 fs (one field), and twenty fields exchanged with an RTX 3060 through the server
agreed counter for counter (§8, §9). The real `midout` client has searched base-64 fields on the RTX 3060 and the M4 against
the development server (§6.11); the server side has run end to end on one machine with the CPU reference in place of
a card, and the client binary against it on the RTX 3060, the GTX 1060 and the M4, with every check agreeing, and
again at `02b1916a` on the RTX 3060 with the same counts (§8).
(*fs per admissible n*: card time divided by the n whose residue mod b − 1 is one of the base's possible residues
for a nice number; 8 of 63 at base 64.) §9 has the table and the conditions.

---

## 2. The pipeline for one field, stage by stage

A field at base 64 is 4,096 slices. The library entry point is `midout::gpu::search_field`
(`common/src/midout/gpu.rs:4365`), which calls `field_run` (`:4484`). The stage table in `gpu.rs:11–18` is the
code's own summary; this section expands it.

**Costs** are ms per slice, measured on field 77777 by *cumulative timing stops* (the bench runs the field's kernels
up to a stage and nothing after; a stage's cost is the difference between two stops):

- **RX 9070 XT** (demoux, RADV, 64 lanes, 2026-11-19 14:10, trunk `66259bb0`, raw:
  `G2/build4s/window_1119/s_*.log`). Tops and parents were measured with the card at about 1.55 GHz and 90 W,
  because those stages alone do not load it; they are not at the operating point and are too high, which makes the
  main kernel's difference too low by the same amount. Tops + parents + main kernel together (stop 3) is 3.843 ms;
  the whole slice is 4.312 ms; both of those ran loaded.
- **RTX 3080 at 240 W** (2026-11-19 09:20–09:42, parents shared, raw: `G2/build5l/raw/m2/`); the cleaned head the
  same to within noise (`G2/CLEAN-NOTES.md` §5).

| stage | runs | RX 9070 XT ms (share) | RTX 3080 ms (share) | guarded by |
|---|---|---|---|---|
| 0. field setup: slice list, sampled slice, key, shared parent lists | host, once per field; device for the lists | (host wait 0.14–0.23 s per field, measured; lists ~0.002 ms per slice, judged from instruction counts) | (in parents) | field is whole quanta; shape fits; list account |
| 1. tops | device, `tops5` once per 64 slices, the rest per slice | 0.759 (17.6 %), off the operating point | 0.393 (5.2 %) | `A_T1_*`, `A_TSCAN`, `A_T2_PLACED`, `A_TDIG`, `A_TREC` |
| 2. parents | device, per slice (over a list shared by 64 slices) | 0.476 (11.0 %), off the operating point | 0.525 (6.9 %) | `A_H2_*`, `A_SCAN16`, `A_SCAT`, `A_HSORT`; children counted here |
| 3. main kernel | device, per batch of classes | 2.607 (60.5 %) | 5.542 (73.2 %) | `A_JOBS`, `A_PROBES` = 8 × tops, `A_CHILD` = stage 2's count; transpose bits = 20 per child |
| 4. expansion + prefilter | device, per batch | 0.356 (8.3 %) | 1.108 with stage 5 (14.6 %) | cubes done, slabs walked, bits read = stage 3's survivors |
| 5. full check (production's, unchanged) | device, per batch | 0.112 (2.6 %) with stage 6 | (in stage 4) | its `ran` words: entries = list length, index sum; on the sampled slice, every entry against the host |
| 6. done, group read | device word; host once per group (16 slices here, 128 in the client mode) | (in stage 5) | (in stage 4) | `A_DONE`; slices done = slices queued |
| 7. sampled CPU check | host threads during the field (up to 4 since 2026-11-20); one device rerun at the end | 9.2 s on one thread per 18.5 s field (2026-11-19); host never waited | one thread: 27 s per 30.6 s field; four threads: 7.6–11.6 s per 31.6 s field, device time unchanged; rerun +0.4 to +1.1 % | the slice's counts and its list, n for n; the check's output per entry |
| **whole slice** | | **4.312** | **7.568** | |

### Stage 0. Field setup (host)

- **In:** `(Coord, v_start, v_size)`. **Out:** the field's list of 4,096 slice keys, the sampled slice, the 8 key
  digits, the shared parent lists.
- `field_run` refuses anything but base 64, shape (4, 10), whole quanta, groups of 1–256 slices (`gpu.rs:4493–4510`,
  with a comment on which per-unit counters enter an account, §4). `Coord::field_digits` (`coord.rs:297`) turns the
  v range into the values t of the fixed digits; `Shape::slices_of` (`cpu.rs:105`) lists each t's slices, digit 4
  innermost, so 64 consecutive slices share digits 5–8.
- **The key**: the 8 digits that order the parents (frequent digits in the tops' certificates first) come from the
  field's first slice, computed on the host by `slice_tops` (`gpu.rs:2479`, `:4552`). Any key is exact; the key only
  changes how many chunks the skip removes. [measured: kept fraction on one slice 0.1963 with the field's key
  against 0.1960 with its own]
- **The shared parent lists** (`build_anc`, `gpu.rs:3027`, kernel `anc8_kernel` `:998`): when the field's slices
  take at most 64 values of digits 4–7, each more than once (true for every field of the default coordinate), 64
  lists of depth-4 roots are built at once, one per value of digits 4–7. 870 MB of card memory.
- **The sampled slice**: one slice drawn at random (`RandomState` hashed with `v_start`, `:4527–4544`) is handed to
  a host thread that runs the CPU reference on it, on up to 4 threads since 2026-11-20 (same result, order
  included), (`cpu_slice`, `:4253`) while the card works.

### Stage 1. Tops (device; `dtops` module, `gpu.rs:1928–2306`)

- **In:** the slice key `pip`. **Out:** the slice's tops sorted into segments by (unit, class), their certified
  digits in two forms, and production's 8-word top records for the check.
- A *top* here is a lead value h in [2^15, 2^16) and a unit d: 2^21 prefixes per slice, each covering 2^24 n. About
  238,000 of them certify (11 %) [measured, slice 712012851].
- `tops5_kernel` (`:2020`) runs **once per 64 slices** (one value of digits 5–8): it certifies the 2^21 coarser
  prefixes n div 2^30 over their 2^30 n and lists the valid ones (19.4 %). `tops1_kernel` (`:2060`) certifies a
  slice's tops only under those (a finer interval keeps every digit its parent certified: exact by containment
  [proven]). `tscan` (`:2133`, one cube) scans the segment counts, `tops2` (`:2184`) scatters into segments,
  `tdigz2` (`:2224`) writes each top's digits as 6-bit fields (`tdig`; a top with an empty mask fails its rows count
  instead of being padded, unreachable at base 64), `toprec2` (`:2276`) writes production's top records.
- The certificate arithmetic is in 32-bit limbs and shifts (`cert_pow`, `:1979`); the host's version
  (`top_cert_b64`, `:2398`) is tested against the CPU reference on 20,000 prefixes [measured].
- **MAXPOP 17** (`gpu.rs:147`): no top at base 64 can certify more than 17 digits (only digits 17–25 of n² and 30–37
  of n³ can agree at both ends of a 2^24-wide interval with n ≥ 2^75) [proven, written at the constant]; every slice
  seen has a 17-digit top, so there is no margin, and an 18-digit top would be an error of the field, not a lost
  survivor.
- **Wide path** (since 2026-11-27): `wtops1` (`gpu_wide.rs:1954`) appends each certified top to a compact list and
  `wtops2` (`:2119`) places one 32-byte record per top, instead of per-prefix arrays (375 MB at base 65).

### Stage 2. Parents (device; `prep` module, `gpu.rs:930–1448`)

- **In:** the 9.30M *depth-4 roots* (values r4 = n mod 2^24 whose digits 0–3 of r², r³ are distinct; uploaded once
  per process) or the slice's shared list. **Out:** the *parent records*, sorted by (class, key), and `pseg`, the
  class boundaries.
- A *parent* is r = r4 + pip·2^24, the depth-9 bottom; it is valid when digits 0–8 of r² and r³ are 18 distinct
  digits (`parent()`, `:951`). About 1.04M per slice [measured]. Its record (`par`, one 16-byte vector,
  `gpu.rs:32–37`): the 64-bit mask, `r4` (24 bits), and `cacc` = the two digits and two step sizes from which each
  of its 64 children's digit 9 of r² and r³ follow: `(c2 + a2·d) mod 64`, `(c3 + a3·d) mod 64`.
- `hist2_kernel` (`:1088`) tests each root (over the shared list: 20.3 % of the roots [measured, field 77777]),
  `scan16` (`:1360`) scans, `scatter3` (`:1193`) moves the records and **counts the children of every listed
  parent** (`child_count`, `:1171`; used by the conservation law below), `hsort` (`:1238`, 16,128 buckets = 63
  classes × 256 key bytes) sorts each bucket.
- **Wide path** (since 2026-11-27): the same sharing, one digit shallower: `wanc_kernel` (`gpu_wide.rs:1483`) lists,
  per value of the slice digits [f0, k − 2) (4–7, as here), the roots whose depth-(k − 2) ancestor is valid (20.9 %
  of base 65's 10.9M roots; 65 lists, 1.06 GB), and `whist` runs over the list.
- *Class*: n's residue mod 63 (the digit sum mod b − 1). A child's class is its parent's plus d, so one class
  partition of the parents serves all 64 units [proven].

### Stage 3. The main kernel (device; `g2_kernel`, `gpu.rs:286`)

- **In:** parent records, `pseg`, the tops' digit words and segments, the 8 roots, the job list. **Out:** *records*,
  and the *child lists* (every certified child's r4, in order).
- A *job* is (class c, unit d): one cube per job, 63 × 64 = 4,032 jobs per slice, each queued as two instances
  (probes [0, 576) and [576, 1,152); the second exits at once if there are none). A job's *probes* are the tops of
  unit d whose class pairs with c to one of the 8 roots, so every top is a probe of exactly one job per root
  [proven]; mean 473 probes per job, at most 619 seen [measured].
- Phases (the body's `phase 1`…`phase 4` comments, listed in the doc at `:275–282`): **1** append the certified
  children of 256 parents at a time to pending slots and to the job's child list, until 1,024 children (16 chunks)
  are pending; **2** transpose the round's chunks into per-digit 64-bit words with a shuffle transpose (its bits
  counted, §4) and take each chunk's common digits from registers; **3a** per probe, list the chunks the common-mask
  skip keeps; **3b** per (probe, chunk) kept, OR the words of the probe's digits: the complement is the *64-pair
  word*, one *record* per nonzero word into the plane's private slab of 256 records; **4** carry the rest to the
  front.
- Per slice [measured, slice 712012851]: 33.7M children, 529k chunks, 250M flat (probe, chunk) incidences, 123M kept
  after the skip (49 %), 10.9M records (175 MB), 11.77M *survivors* (bits set). A record is 16 bytes: `[top index,
  child-list position of the chunk's first child, word lo, word hi]` (`gpu.rs:58–62`); the top index rides in spare
  bits of the probe table (20 bits, checked by the host).
- Shared memory 21,504 B, 120 registers, 12 waves per SIMD on RDNA4 [measured offline with the AMD compiler].
  Launched in batches of classes: all 63 at once on CUDA and RADV (`Caps::b64`), 4 on lavapipe (its 128 MiB binding
  limit).

### Stage 4. Expansion and prefilter (device; `expand_kernel`, `gpu.rs:1740`)

- **In:** records, child lists, the tops' `thd` and prefilter masks. **Out:** *survivor entries* `(top index, r0)`
  in production's survivor-list layout, `r0 = n mod 2^30`, only for survivors that pass the prefilter.
- For each set bit it reads the child's r4, forms n mod 2^72 from r0 and the top, squares and cubes it, and tests
  the *prefilter*: digits 10 and 11 of n² and n³ are four distinct digits missing both the bottom's 20 and the top's
  certified digits at positions ≥ 12 (`cpu::prefilter`, `cpu.rs:232`, is the definition; the device mirrors it).
  2.87 % pass [measured]. Two records per lane per step, their loads issued together (`keep_bits2`, `gpu.rs:1629`).
- Two arithmetic forms, the same predicate: `pf` (32-bit limbs; CUDA) and `pf24` (24-bit limbs, which RDNA's
  full-rate 24-bit multiplies take; every other runtime). Chosen by the runtime's type (`PrefilterForm`,
  `gpu.rs:2574–2594`); both are run by the tests on every compiler CI uses.

### Stage 5. The full check (production's `cubecl_join::check_kernel`, unchanged)

- **In:** the survivor list and the top records. **Out:** nice numbers. About 338,000 entries per slice. Imported,
  not copied (`gpu.rs:116–118`), with `CheckShape::new(64, 13, 26, 38, 5, 10, 10)`; `n = P·64^5 + r0` with `P` from
  the top record. On each field's sampled slice it runs again in its probe and gated modes, compared with the host
  entry by entry (`queue_check`, `gpu.rs:3765`; §4).

### Stage 6. Done and the group read (host)

- `done_kernel` (`:1893`) adds 1 to the slice's done word and to the group's slice count. Slices are queued back to
  back on one stream with no synchronisation; once per group of slices (128 in the client mode since `23823929`,
  `route.rs:25`; 16 in the benches and in the costs above) `finish_group` (`gpu.rs:3806`) synchronises, reads every
  small buffer in one call and runs every comparison (§4). The card idles once per group while the host reads
  (§6.12). Device buffers are allocated once and reused (the stream orders the reuse).

### Stage 7. The sampled CPU check, and the end of the field

- After the last group (`gpu.rs:4640–4685`): every reported nice n must be nice (`arith::unique_digits`, a separate
  implementation) and inside the field; the slices the device reports done must equal the field's slice count; then
  the sampled slice's counts from the field run must equal the CPU's, and the slice is run again alone on the
  device, unshared: its prefiltered list must equal the CPU's **n for n**, and the check's probe and gated words the
  host's (`sample_compare`, `:4281`); the nice numbers are read before that rerun, which writes the slice's nice
  numbers again. Any difference is an error for the field. The result is `FieldOutcome` (`cpu.rs:914`): nice
  numbers, `survivors`, `checked`, slices.
- `survivors` and `checked` (survivors after the prefilter) are exact properties of (shape, field): equal on the CPU
  and on every device [measured: field 77777's 48,216,914,309 / 1,384,731,444 on CUDA at 32 lanes and on RADV at
  64], but not comparable with today's join's counters, which is why telemetry carries the shape's label.

---

## 3. What a field is, and what that commits the project to

**The coordinate** (`common/src/midout/coord.rs`, the only part that would ever reach a server; it knows nothing of
the join). For a base with range [start, end) and digit positions k0 ≤ q0 < k1, write n = h·b^k1 + key·b^k0 + low
with key = digits [k0, k1); then

    v = start + key·(H·b^k0) + (h − h0)·b^k0 + low

with h0 = start div b^k1 and H the number of values h takes. v moves digits [k0, k1) above all the others and keeps
the rest in their order: one to one from the range into [start, start + H·b^k1) [proven; tested on random n and both
ends].

**The default at base 64 is (k0, k1, q0) = (4, 8, 5)** (`coord_digits`, `coord.rs:108`; `Coord::is_known`, `:187`,
also accepts `K9`, below): v is n with bits 24–47 (digits 4–7) moved up to bits 51–74, an exact bit permutation of
[2^75, 2^76), no padding. A *quantum* is H·b^q0 = 2^57 n: all n whose digits 5–7 take one value t. **A field is a
whole number of quanta**, i.e. the n whose digits 5–7 lie in a range [t0, t1), every other digit free. One quantum
is 4,096 slices; 262,144 per base. A field is written `(base, v_start, v_size)`; `range_size` on the wire is
`n_count` (`coord.rs:335`), which differs from v_size only at padded bases. The constant `K9`, the coordinate (4, 9,
6), fixing digits 6–8, is also known at bases 64 and 65 (the code's reason: which digits a field fixes is not
settled yet, so both are accepted) and is the default at 68–70, where it exists so that the wide device path can be
measured.

**What that commits the project to:**

1. **Once a base's first field is handed out, its coordinate is fixed for that base.** A field is a set of n; fields
   cut along other digits are not unions of finished fields, so re-cutting a partly searched base leaves partly
   searched fields. The choice stays free per base, and between bases. [proven] (An earlier review said fields "can
   be re-cut later without redoing any search": false as stated. Which definition is used stays open until closer to
   merging, as you asked on 2026-11-25: `DECIDED.md`.)
2. **Fields are no longer intervals of n.** Anything that assumes they are breaks for base 64: "searched up to n =
   X", interval queries over the fields table, the stride path, today's join as a route. Every ordinary claim path
   must refuse such a field; the branch adds that refusal to the client (`wire::refuse_coordinate_space`, called
   from `client_api_async.rs`), and a server would need the matching filter. [proven]
3. **No field smaller than a quantum** (2^57) without a new coordinate. [proven: a v range inside a quantum cuts
   through the leading digits]

**What it leaves free** (each a change inside `midout/` only, never a field row):

- the join's shape: any (f0, k) with f0 ≤ 5 and k ≥ 9 can search a (4, 8, 5) field slice by slice (`Shape::fits`,
  `cpu.rs:90`) [proven]; the CPU reference searches the same small-base fields with two shapes and gets the
  brute-force answer with each [measured];
- chunking, key, sort, kernels, plane width, mask width, prefilter, device;
- work shared between slices inside a field: digits 4 and 8 are free inside a (4, 8, 5) field, so tops share across
  digit 4 (`tops5`) and parents across digit 8 (the shared lists). This is why 5–7 was chosen over 6–8: fixing 6–8
  scatters the 64 slices that differ only in digit 8 over 64 fields. [proven; worth −3.1 %, measured]
- splitting a field across devices, or resuming part-way (slices are independent and their counters add).
- **Today's overlap join could still search such a field** by restricting its tops to the field's digits, at about
  ×1.9 of its normal cost without its leading-digit prune [judged, `G2/fs/REVIEW.md` §6]. So the commitment is to a
  set of n per field, not to this join.

**How much the field definition can cost at all** [judged]: only tops and parents depend on it (13 % of a slice at
base 64; at base 65 23 % before the wide path shared its parents, 17 % since, on an RTX 3060 through CUDA; from
measured stage times), so no other grouping of the same work can be more than ×1.15 (b64) or ×1.21 (b65) faster. For
the long version: `G2/fs/REVIEW.md` (§1 and §2; its re-cutting sentence is the one corrected above).

---

## 4. How the code knows the work ran

**The problem** [measured]: every counter starts at zero, and an all-zero slice is a legal result (slice 0 has no
survivors). On CUDA under CubeCL 0.10, a failed allocation panics on the runtime's own thread and every later launch
that binds the missing buffer silently does nothing; `sync()` still returns Ok. Before the accounts, a failed
allocation, a stop variable left in the environment, a dropped kernel, a dropped probe and a dropped parent all
produced `Ok` with fewer or zero survivors; all passed the plumbing checks of the time.

**The accounts** (`A_*`, one 20-word buffer per slice; table in `gpu.rs:11–18`, constants `:166–195`, compared in
`check_slice`, `:3987–4059`, and `finish_group`, `:3806–3980`): every stage writes **positive evidence of its own
work**, and the host compares it with a number it queued or a number another stage counted:

| stage | evidence | compared with |
|---|---|---|
| `tops5` | cubes done | its grid (8,192) |
| `tops1` | valid parents examined; tops certified | `tops5`'s list length; `tscan`'s total |
| `tscan`, `scan16` | ran | 1 |
| `tops2`, `tdigz2`, `toprec2` | rows written | the tops certified |
| `anc8` (once per field) | cubes done; roots examined; roots certified, counted lane by lane | its grid; the roots; each list's length |
| `hist2` | cubes done; parents certified, counted lane by lane | its grid; the list length |
| `scatter3` | rows moved; **children of the listed parents** | the list length; the main kernel's children |
| `hsort` | cubes done | 16,128 |
| main kernel | job instances finished; probes run; children seen; survivor bits, counted lane by lane; bits the phase-2 transposes held, per round | instances queued; **8 × tops**; `scatter3`'s count; the bits the expansion reads; 20 per child taken |
| expansion | cubes done; slabs walked; **survivor bits read**; entries appended, counted lane by lane | 4,096; slabs used; **the main kernel's survivors**; the list's length |
| check | entries checked, and their index sum; on the sampled slice's rerun, its output per entry | list length, n(n − 1)/2; the host's |
| done | slice done; group's slice count | 1; slices queued |
| any kernel | plane-width error, guards (`C_ERR_*`) | 0 |

**The two conservation laws** tie stages together: the children the main kernel saw equal the children `scatter3`
counted from the same parents, and the survivor bits the expansion read equal the bits the main kernel wrote. A
plane sum with a lane-0 add is self-checking against a partly filled plane. [proven that each law holds for a
correct run; measured to hold exactly on every slice run, including a 100-slice sweep]

**Counts kept lane by lane** (since 2026-11-27, after an independent review: `B65/LEVERS-REVIEW.md` finding 4,
`B65/FIXES-NOTES.md`). A list appended by a ballot or plane scan took its count from that ballot, so lanes left out
of it (a driver that splits a plane) would lose entries with consistent counts. Every such append on both paths now
has a second count each lane adds itself [measured by reading]; no driver in use is known to split planes so
[judged]. Cost: +0.3–0.4 % of a base-64 field, nothing measurable at base 65 [measured, RTX 3060, 2026-11-28].

**Added on 2026-11-29** after an independent audit (`AUD2/AUDIT.md`; its table of hand-overs, §2 there, is the long
form of this section) and an independent review of the fixes (`AUD2/REVIEW.md`; changes and runs in
`AUD2/FIXES-NOTES.md`). Each gap was reproduced on a card before the fix and is loud after it [measured, RTX 3060
through CUDA and Vulkan, M4]:

- **The phase-2 transposes are counted.** Before, one spurious bit per round lost 0.023 % of the survivors with
  every account passing, and confined to 1 slice in 64 it passed 16 of 16 field runs. A certified child has 20
  distinct digits, so a round's columns hold 20 bits per child taken (2k at other shapes); the lanes' popcounts are
  summed and compared per round (`C_ERR_T2`, `gpu.rs:155`, `:666–688`; `gpu_wide.rs:734–753`). It sees a lost,
  doubled or spurious bit, lane or row, not a bit stored at a wrong position (it reads the registers before the
  store), a false common digit from correct registers, or a wrong parent index.
- **The final check is compared with the host on the sampled slice.** Before, a wrong input to it passed every
  account and the sampled check, so every nice number of such a field would be missed. The rerun now runs the check
  after each batch in its probe mode (base 64, production's check: the n it rebuilds; base 65, `wcheck`: the
  distinct-digit count and clip decision per entry) and, at base 64, its gated mode (distinct digits, gate, digit
  mask per entry against `gated_words`, `gpu.rs:4199`). Not covered: both are other compiles than the hits variant
  that judges the field, whose final select and write of a found number only the base-10 tests (another compile)
  exercise.
- **Base 65's field end** reads the nice numbers before the rerun (`gpu_wide.rs:4647`; before, one in the sampled
  slice was reported twice) and compares the sampled slice's in-field checked count too (a field-run-only fault
  dropping 35,031 checked n passed).
- **Group counters:** of the 32-bit per-unit words only `survivors` enters an account (its wrap is loud);
  `children`, `chunks`, `flat`, `kept` are telemetry (a wrap passes and only `device_counts` is wrong), shown by
  injection. The largest, `flat`, is 8.5 times below 2^32 at 128 slices per group at base 64 (about 4.2 at 256) and
  8.1 times at base 65 on average [measured].

**What each catches** [measured by fault injection, `audit.rs`, on CUDA at 32 lanes, lavapipe at 8, and at 64 lanes
on the RX 9070 XT up to 2026-11-25 and again at `dd8d9188` on 2026-12-03, §8]: a dropped main kernel ("job instances done: 0, want 8064"), dropped tops, a
dropped probe per job (−0.21 % of survivors), a dropped parent, a failed allocation ("expansion ran 0 of 4096
cubes"), a dropped shared-list build, a stop variable in the environment (now ignored), a lost record, a stale slab
count, every cap overrun; since 2026-11-27 a split plane in each appending kernel (three pass the old counts),
emulated only in kernels built with a comptime `emul` that tests alone set (`set_split_emulation`, `gpu.rs:2893`;
`B65/HOOKS-NOTES.md`); since 2026-11-29 the faults above. No failed account is retried: it is an error for the
field, nothing is submitted.

**The sampled CPU check** (`GpuOptions::cpu_check`, `gpu.rs:4123`; stage 7) is the only thing that sees a kernel
that does all its work and computes wrongly: a wrong certificate, a wrong `parent()` mask, a wrong child mask
(`scatter3` uses the same function, so the law holds), a false common-mask skip, a transpose bit stored at a wrong
position, a slice run with the wrong digits, a prefilter that rejects too much (shown: `F_PF_DROP` passes every
account and fails the sampled check), a wrong shared list with consistent counts (the rerun is unshared on purpose;
shown on the wide path: `F_ANC_DROP` passes every account and fails the sampled check on CUDA, Vulkan and Metal).
With one slice per field, a defect touching a fraction f of slices is seen after k fields with probability 1 − (1 −
f)^k [proven]; over all of base 64 one touching 1 slice in 10^5 escapes with probability 7 %, 1 in 10^6 with 77 %; a
defect rare enough to escape touches few slices, so at most about one field's share of the odds is lost before it is
seen [judged arithmetic, `AUD2/AUDIT.md` §4].

**What nothing catches:**

- a defect shared by the device and the Rust CPU reference in how they *implement* the join's rules. The rules
  themselves (certificates, classes, pairing, prefilter, coverage of the range by fields) are proved complete in
  Lean since 2026-11-23 for a model that agrees with the Rust reference on 102,603 table comparisons (§8); before
  that they rested on the reference against brute force at bases 10–25 only (since 2026-11-29 also on intervals of
  bases 64 and 65, §8);
- production's check kernel judging a nice n not nice in its hits variant, or losing the write of a found number
  (production's own exposure; the sampled comparison covers the same source in its other modes, above);
- a defect in slices the sample has not yet drawn, among them those confined to a handful of slices (base 65's
  clipped first prefixes): tested by brute force at small bases only (§8);
- the host-tops path (benchmarks only, feature `midout-bench`) has no tops accounts.

Guards on widths (`C_ERR_IDX`: a class of more than 65,536 parents; a top index above 2^20; child-list positions
past the list, clamped; groups ≤ 256 slices) and the nice numbers' membership are listed in `gpu.rs:152–164` and
`:4650–4662`. For the long version: `G2/BUILD-NOTES.md` §10 and the soundness audit `G2/AUDIT-MO.md`.

### The server's half (§7)

**What the server checks of a submission** (`common/src/midout/validate.rs:92`, `:217`; `api/src/midout.rs:74`):
that the field it names equals, by value, the row of the claim it cites; that each nice number lies in that field
and is nice (by production's `get_num_unique_digits`, not by the client's code); that the counters are present,
`slices` equals the field's slice count under the submitted shape, and `checked` ≤ `survivors`. **It adds no
evidence of its own that the search ran, or ran right.** A body that names the right field with the right slice
count, zero counters and no numbers is recorded as searched [measured: 2,620 such bodies accepted at base 64 by the
soundness pass of 2026-12-02, `G2/BUILD/SOUNDNESS-S4B.md` way 3]; any shape that can search the field is accepted
(at base 65, 4,225 slices under `4,10` and 65 under `4,9` both pass); the client's sampled-check report rides in
telemetry, which is optional and which nothing reads. So the accounts and the sampled check above are the whole
evidence that a field was searched: whatever they miss, the server records as searched with every check passing. The
one server-side hint is a WARN line for a canon at base 64 or 65 with a zero counter; it is accepted all the same.

**Two results for one field.** Under the proposal's default a field is searched twice only by accident (its claim
expired, it was handed out again, both holders submitted). The second is recorded as a check. If it disagrees (other
nice numbers, or other counters under the same shape), the canon is kept, the field keeps its level, the client is
answered `check` exactly as for an agreeing check, and the API logs an ERROR with both results, naming any nice
number the check has and the canon lacks; the next jobs run reports it once at ERROR, and every later run counts it
in its totals line. Nothing searches the field again
(`DECISIONS.md` item 7 offers that). An agreeing check makes the field "double-checked" (level 2) even when both
runs came from one card: no second user is required.

**A found nice number** passes the checks above, is stored in its submission's row (`midout_submissions.numbers`,
readable through the public data API as `midout_submissions?numbers=neq.[]`), is logged by the API at WARN, is
reported once by the next jobs run at WARN, and is counted in every run's totals line. It reaches no page and no
notable-number list (`DECISIONS.md` item 7). A refused or unrecorded body that carries nice numbers is logged at
ERROR with the first eight numbers, their count and the answer, also when it did not parse (a body may carry at most
64 nice numbers; more is a 422); the client that sent it stops, and the field returns after an hour and stops the
next client that reports the same number. The device's and the server's niceness tests agree on 200,000 random n at
each of bases 64 and 65 and on every n of bases 5–24 [measured, soundness pass].

**What is loud, and where** (since the two fix rounds of 2026-12-02, `G2/BUILD/NOTES-S4FIX.md`, `NOTES-S4FIX2.md`).
In the API's log (lines tagged `search_mode="midout"`): a disagreeing check, a submission refused because its
field's canon row is missing (409), a refused or unrecorded body with nice numbers (each ERROR); a recorded
submission with nice numbers, a canon with a zero counter at base ≥ 64, a submission whose telemetry was dropped for
a NUL (each WARN). A line's message is the server's own text; what it copies from the request (user, client, shape,
numbers, the answer) is in structured fields, each cut to 64 characters, the numbers to the first eight
(`api/src/midout.rs:150`, `:154`), so a hostile body cannot write a megabyte line [measured: 100,000 numbers and 150
kB of padding give one line under 1,000 bytes, HTTP test]. In the jobs' output, every run: a totals line (fields
with a disagreeing check, submissions with nice numbers, searched fields without their canon row); new disagreements
(ERROR) and new nice numbers (WARN) **once**, for submissions above a findings cursor
(`midout_job_state.last_reported_submission_id`, moved in the transaction that prints them, `midout_jobs.rs:622`; a
run that crashes before its commit reports them again); a searched field without its canon row at ERROR on every run
until it is reset, as is a chunk whose fields do not hold its range; a WARN if the tables are missing, or if the
findings could not be read within 2 s (the next run reports them). **These are log lines only**: no alert, page or
message is sent, so they reach whoever reads those two logs.

---

## 5. Data that passes between stages

Written in the code (`gpu.rs:30–71`, and `gpu_wide.rs:41–62` where the wide path differs); summarised:

| between | what | size per slice (b64) |
|---|---|---|
| host → device, once per process | depth-4 roots (r4 values) | 9.30M × 4 B |
| host → device, once per field | key digits (8 words); 64 shared root lists | 870 MB (lists, allocated once) |
| tops → main kernel | `tseg` segments by (unit, `h mod 63`); `tdig` 4 words per top (20 6-bit digit fields, padded with the first digit, at most 17 read); `thd = h | d << 16`; `tmhi` (certified digits ≥ 12) | ~238k tops |
| tops → check | production's top record, 8 words per top | |
| parents → main kernel | parent record `[mask lo, mask hi, cacc, r4]` sorted by (class, key); `pseg` | ~1.04M × 16 B |
| main kernel → expansion | record `[top index, chunk's first child-list position, word lo, word hi]` in slabs of 256; child lists (r4 per certified child) | 10.9M × 16 B = 175 MB; 33.7M × 4 B |
| expansion → check | survivor entry `[top index, r0]`, production's layout | ~338k × 8 B |
| every stage → host | account `acc` (20 words); group counters `cnt` (64 units × 5 + error words + slice count) | |

The wide path adds 65 shared lists at base 65 (1.06 GB). Peak card memory [measured, nvidia-smi, RTX 3060,
2026-11-27/28, `B65/LEVERS-RESULTS.md`, EXPERIMENTS B65.10]: base 64 3,752 MiB through Vulkan (3,770 at 128 slices
per group), 2,751 through CUDA on the GTX 1060; base 65 5,870 MiB through CUDA, 6,379 through Vulkan. (Judged on
2026-11-19 from the 3080's measured 5.2 GB: base 64 about 4.9 GB, base 65 about 8.3 GB.)

---

## 6. The design decisions inside the join

Each: the decision, what else was tried or priced, the numbers, why this one. Costs are on the RTX 3080 unless said;
counts come from an exact CPU prototype on real slices.

### 6.1 The shape (f0 4, k 10)

- **Alternatives:** tops at f0 3 (today's); bottoms at k 11; (4, 9); f0 5.
- **Numbers:** f0 ≤ 3 tops cost at least 0.6 fs per admissible n at b64 (2.7 at b62) even if built once per base; k
  ≥ 11 bottoms need at least 5.4e-4 child generations per admissible n at b64 (5.2e-3 at b62) plus sorting 2.4e-4
  stored bottoms; (4, 9) tests ×1.9–2.0 the pairs and kept words of (4, 10) at b64 and b65 [measured counts]; f0 5
  makes tops free but raises pairs to 6.3e-3 per admissible n [measured]. Pairs per admissible n are the product of
  the top and bottom certificate rates, measured within 10 % of the digit model [measured].
- **Why:** at b64, (4, 10) tests 3.5e-3 pairs per admissible n, exactly today's pruned pair count; nothing cheaper
  to build tests fewer [judged from measured counts]. The gain is per pair, not fewer pairs.
- **Long version:** `G2/RESULTS.md` §3–4.

### 6.2 Five middle digits (4–8) as the slice key

- **Alternatives:** contiguous ranges of n (today's fields); keys on low digits, residues or classes; four or six
  digits.
- **Numbers:** with contiguous ranges the bottoms are rebuilt per field; to keep the gain a range would have to be
  at least 1/10 of the base at b62 and the whole base at b64; with 1e17 fields nothing transfers beyond about ×1.05
  [judged, from measured counts]. Keys on low digits, residues or classes rebuild one side per field [judged]. Five
  digits make a slice 2^45 n: 2.4 ms on a 3080 when first estimated, 7.6 ms now with everything on the card.
- **Why:** the shape needs digits 4–8 fixed and every leading and low digit free inside the unit; that is exactly a
  slice. [proven, given the shape]

### 6.3 Tops on the device, with a hierarchy

- **Alternatives:** tops on the host in parallel with the card (the original plan); tops certified from scratch per
  slice; a further level once per field (f0 6).
- **Numbers:** host tops took 91 ms per slice on one thread and 18–19 ms on a rented box's 5-CPU quota, against a
  5.4 ms main kernel [measured]: the host cannot keep up. On the device, 0.46 ms per slice; with `tops5` once per 64
  slices, 0.36 ms (−0.13 per slice on the field) [measured]. The per-field level would save under 0.01 ms [judged];
  not built.
- **Why:** the card is the only place fast enough on the hosts the fleet rents.

### 6.4 Parents shared across digit 8

- **Alternatives:** every slice tests all 9.30M roots; a shared parent *order* across the 64 slices (one sort).
- **Numbers:** a slice's parents depend on r mod 2^48, i.e. on digits 4–7 only for the depth-8 part, so one list per
  value of digits 4–7 is exact by containment [proven]. The lists hold 20.3 % of the roots; parents 0.728 → 0.525 ms
  per slice; ten fields 1.6706 → 1.6189 fs, **−3.1 %**, every count equal with and without [measured, 2026-11-19]. A
  shared order costs +4.2–7.0 % kept words [measured counts]; not built. Price: 870 MB.
- **Why:** it is free once fields fix 5–7 (§3), and measured.

### 6.5 Chunks of 64 and the common-mask skip

- **Alternatives:** no skip; chunks of 16–32; a tree over the chunks; 8-chunk probe lists; no sort, or a sort only
  inside each tile.
- **Numbers:** kept fraction 0.45–0.58 with the probe-weighted key, 0.57–0.77 unordered [measured counts]; chunks of
  16–32 keep 0.39–0.52 but cost more per word; a tree over chunks visits 1.0–2.0× the flat count [measured counts];
  sorting only inside a tile destroys the skip (0.58 → 0.72–0.89 kept), an 8-bit key over the whole class loses
  nothing [measured counts]. On the card the skip pays less than its count says: lanes are chunks, skipped chunks
  still occupy lanes, and only 60.5 % of lane slots do work; skip on is 10 % faster than off in the hand-written
  CUDA kernel, and finer 8-chunk lists were slower (5.27 against 4.89 ms) [measured].
- **Why:** 64 is the word and the plane; a chunk of 64 masks with 16–20 digits each shares at most 3–4 digits, so no
  group test removes much more than half [judged from measured densities].

### 6.6 Bit-sliced pairing against table lookups

- **Alternatives:** "four-Russians" byte tables (8 lookups per 64-pair word into a 2,048-entry table built per
  chunk); scalar ANDs per pair.
- **Numbers:** at b64 a table built per chunk is shared by only about 226 probes that survive the skip, so it costs
  8 + 2048/226 = 17.0 lookups per word against 16.4 bit-sliced [judged arithmetic on measured counts]; on a GPU the
  table reads are byte-indexed by lanes holding different probes (bank conflicts) and each table is 16 KB of shared
  memory [judged]. Measured cost of the bit-sliced word in the hand-written CUDA kernel: 32 ps all-in, bound by
  shared-memory issue (17 independent 8-byte loads per word) [measured].
- **Why:** fewer loads per word did not exist at these densities; the word's loads are the ones the transpose makes
  anyway.

### 6.7 The record format and the expansion

- **Alternatives:** the main kernel writes survivor entries itself; records that name the chunk's first parent (the
  host or a search re-walks it); single-bit records carrying the child's r4; u16 child lists.
- **Numbers:** entries written in the main kernel cost it +1.2 ms per slice for 0.67 ms saved after it [measured];
  the first device expansion of parent-named records (a list kernel and a binary search) took 3.2 ms, the current
  one 0.92 ms (+0.13 ms in phase 1 to write the child lists) [measured]; single-bit records: kernel +0.3 ms,
  expansion +0.14 [measured]; u16 lists would save 67 MB of writes per slice, not built (needs evidence that the
  writes do not hide) [judged]. 92.8 % of records have one bit set [measured].
- **Why:** two ballots and one 16-byte store per record keep the main kernel's inner step short; the expansion is
  then a plain read with no search.
- **Not explained:** on the 3080 the expansion takes 1.1 ms where reading its 175 MB takes about 0.25 ms and its
  arithmetic about 0.2; a timing-only probe puts it at load latency (record → top → child → prefilter → write)
  [judged]. On the RX 9070 XT it measured 0.356 ms.

### 6.8 Where the prefilter sits

- **Alternatives:** no prefilter (every survivor to the check); production's prefilter, which lives inside its join
  walk; the bottom's mask gathered from the parent record.
- **Numbers:** in the expansion, before the list is written: check 2.42 → 0.52 s per field (−0.46 ms per slice),
  expansion +0.24 ms [measured]; gathering the parent's mask instead: 7.16 s against 5.10 s per field [measured];
  32-bit limbs then took the expansion to 4.63 s [measured]; on RDNA the 24-bit-limb form cut the prefilter loop
  from 240 to 197 cycles per wave-iteration [measured offline].
- **Why:** the check costs about 58 ps per entry and the prefilter removes 97 % before it; the expansion already
  holds n's pieces. The definition is production's test at the same digits, using the top's certificate above
  position 11, which is sound for every nice n and at least as strong [proven].

### 6.9 One narrow and one wide device path, not one generic path

- **Alternatives:** a mask-width parameter on the base-64 kernels; one generic kernel.
- **Numbers:** base 64 forced through the wide path costs +3.7 % (1.772 against 1.709 fs) [measured]. 27 % of
  `gpu_wide.rs` is a verbatim copy of `gpu.rs` and 19 host functions exist twice [measured by reading]. A generic
  kernel in CubeCL 0.10 is judged a trap (comptime branching across every kernel, generated code harder to verify)
  [judged].
- **Why:** base 64 pays nothing for width by construction; what the narrow path gains must be ported by hand, and
  the correspondence table at `gpu_wide.rs:64–83` is the map. Parent sharing was ported on 2026-11-27
  (`wanc_kernel`: base 65's parents 2.83 → 1.73 ms per slice on an RTX 3060 through CUDA [measured,
  `B65/LEVERS-RESULTS.md`]); not ported: the host-tops path. The wide path has its own check kernel (production's
  holds digits in one 64-bit mask and refuses bases above 64); that kernel has had no audit of its own, and since
  2026-11-29 its probe mode is compared with the host on every field's sampled slice (§4).

### 6.10 Per-stage accounts instead of a retry

- **Alternatives:** today's join's approach (detect a batch that did not run, refit the layout, retry); read back
  every large buffer at start.
- **Numbers:** the accounts cost +2.3 % per slice (7.714 → 7.891 ms), +2.5 % on ten fields [measured]; the checks of
  2026-11-29 about +1 % through CUDA, nothing through Vulkan (§9).
- **Why** [judged]: the failures seen are a device that has stopped running launches (no retry helps; the field must
  fail) or a fixed cap (the layout is fixed per base, sized with margin, and an overrun has never been seen). A
  retry would add a second path to verify. Buffer read-back was not built: the accounts catch the same failure at
  the first group [measured].

### 6.11 The client mode `midout`, and its development server

- **Alternatives** (priced in `G2/PROPOSAL.md` §2–4): A, base-64 fields in today's `fields` table as ranges of v; B,
  separate tables and endpoints; C, no server change, a private coordinator. C was built first, behind a hidden
  client flag; since your direction of 2026-11-25 the client follows B (`G2/PROPOSAL-B.md`), whose server side is
  built since 2026-12-02 (§7).
- **The mode** (`client/src/midout_route.rs`, the wire in `midout/wire.rs`): `nice_client midout` claims `GET
  /claim/midout` and submits `POST /submit/midout` under `--api-base`, in the proposal's §3 shapes (the tests read
  its JSON examples verbatim). Under `--repeat` the next field is claimed while one is searched and the previous
  submission finishes in the background; a 204 waits, 1 s doubling to 256 s. `--gpu-backend auto` takes CUDA where
  it starts, else wgpu; options that do not apply are refused or warned about (`G2/MODE-NOTES.md` §1). The mode is
  still the client's own `ClientMode::Midout`: the proposal's `SearchMode::Midout` was not added, and the server
  keeps the mode's credit under the string `midout` [by reading]. It searches bases 64 and 65 only (`CLIENT_BASES`,
  `coord.rs:118`).
- **The stop rule:** after a failed search, failed accounts, a differing sampled check, a panic or a refused
  submission, nothing more is submitted and the exit is non-zero. A submission is retried with identical bytes for
  an hour on 5xx, network errors or a cut reply; `already_recorded` is success; 409 and 422 stop the client; SIGTERM
  and SIGINT finish the submission in flight, then flush the log, put the signal's default action back and raise it
  again (`end_by_signal`, since `dd8d9188`), so a shell sees 143 or 130 and a supervisor sees the process ended by
  the signal, as with `main`'s client, which has no handler. Through `f5a82640` it ended through
  `std::process::exit(128 + sig)`, whose exit handlers let NVIDIA's Vulkan driver tear itself down under the search
  thread's device call in flight, and every Vulkan stop crashed (§8; `G2/BUILD/NOTES-EXIT139.md`). A test build (`midout-fault`) refuses any address not on
  the machine. On Apple Metal the mode runs with one warning.
- **The development server** (`scripts/midout_coordinator.py`: standard library, 127.0.0.1, a work list and state
  files) serves the two endpoints with the proposal's checks, for development without a database. Attacked with fake
  clients and injected failures (2026-11-24/25: ten defects, five of which could have recorded an unsearched field
  or lost a record; all fixed), then 1,500 randomized runs without a failure [measured, `G2/MODE-NOTES.md` §5]. An
  independent review of the mode (2026-11-26, `MODE2/REVIEW.md`) found the loop sound (claim and result cannot
  cross; the stop rule holds on every returning path); its rank-A and rank-B findings are fixed.
- **On real cards, against the development server** [measured, 2026-11-26]: six base-64 fields on the RTX 3060, all
  accepted, 61 s a field against 59 s in the bench; three on the M4 at 235–237 s with `auto` falling back to Metal;
  a SIGTERM during a submission finished it within 1 s (`EVENTEO/runs/r1-3060/route/`, `MODE2/m4-runs/`).

### 6.12 Smaller decisions

- **One stream, one synchronisation per group of 128 slices** in the client mode (`route.rs:25`; 16 before
  `23823929`, still the benches' default) [measured: driver overhead 0.04 ms per slice]. The card idles once per
  group while the host synchronises, reads and queues (`B65/AHEAD-DESIGN.md`). Under six busy host threads that cost
  a base-64 field 4.6–6.5 % at 16 slices, about 2 % at 64, 1.3 % at 128 and 0.4 % at 256 (base 65: 3.1, 1.1, 0.4,
  0.0 %), on a quiet host nothing measurable, for 18 MiB of card memory [measured, RTX 3060 through Vulkan,
  2026-11-28, EXPERIMENTS B65.8, B65.10]. Not 256: the route keeps a margin on the 32-bit per-unit counters
  (`route.rs:19–24`); the largest of them is telemetry only and measured 8.5 times below 2^32 at 128 (§4). Launch
  batches of 63 classes on CUDA; 21, 9 and 3 classes were slower (32.2, 35.2, 47.6 s against 31.6 s per field)
  [measured].
- **Jobs over 576 probes run as a second instance**: 1 slice in 1,024 sampled has a 587-probe job (the prototype's
  kernel counted an error there) [measured]; more than 1,152 is an error (never seen).
- **Nice-ness rechecked on the host by a separate implementation** (`arith.rs` deliberately re-implements it: an
  oracle should not reuse the code it checks).

### 6.13 What another order or more skip tests could still buy (counted 2026-11-20: closed)

- **Question:** the pairing is 60 % of a slice; could another order of the children, another skip test, or digits
  that are known only for part of a job remove much of it?
- **Numbers** [measured: exact counts on 10 base-64 and 2 base-65 slices; the counting model reproduces the card's
  60.5 % busy lanes]: a longer key changes nothing after 8 bits (kept 0.492 → 0.488); the strongest clustering
  reaches 0.41 but costs lane slots; sorting a job's children by their low four digits lets a top discard 50.6 % of
  visits, but chunks then share no digit, so it replaces the key's skip and costs ×1.12; sharing ORs between
  neighbouring probes gains ×1.13–1.17; a perfect skip at any price would gain ×1.99. At base 65 the best
  combination reaches ×1.35 in counted work and loses once its tables are paid for [judged].
- **Why closed:** the best exact variant is ×1.18 against a bar of ×1.3 set in advance. Wider words per lane (128 or
  256 children): ×1.09 on an RTX 3080 (2026-11-21), **×0.73 and ×0.67 measured on the RX 9070 XT on 2026-11-25**:
  dropped. Sharing the loads of digits neighbouring probes have in common was slower in every form (best ×0.85):
  dropped. A layout that reads each probe's digits once for four chunks (−17 % and −21 % of the word loop by an
  offline count under the RX 9070 XT's compiler) is exact and 4–14 % slower on an RTX 3060 (2026-11-28); parked on
  `exp/mo-wide-aco` until a 64-lane card can time it (`B65/ACO-RESULTS.md`).
- **Long version:** `~/projects/nice/scratchpad/2026-10-research-program/CEIL/NOTES.md` (the argument, with two
  restructurings that fail on paper), `CEIL/RESULTS.md` beside it (the counts), `CW/RESULTS.md` (word width) and
  `PS/RESULTS.md` (shared loads).

---

## 7. The server side

*Built on `dev/mo-server` as `G2/PROPOSAL-B.md` specifies, every sub-decision at its default. Nothing is deployed;
no production system was contacted. Unless marked, every measurement below is from a local PostgreSQL 17 container
on ivory (1 GB, `shared_buffers` 128 MB, all data in cache), 2026-12-02. The build's notes are
`G2/BUILD/NOTES-S1.md`, `-S2`, `-S3A`, `-S4FIX`, `-S4FIX2`; its independent review, soundness pass and second review
`G2/BUILD/REVIEW-S4A.md`, `SOUNDNESS-S4B.md`, `REVIEW-S4C.md`. Everything here is as built at `02b1916a`; the four later commits changed no
behaviour of the server (the last, `dd8d9188`, only how a stopped client ends).*

**The tables** (one additive migration, `schema/migrations/2026-12-02_midout.sql`; no existing table gains a column,
constraint or index; rows written elsewhere are one `bases` row per base and the mode's credit in
`cache_search_daily_totals`):

| table | a row is | what it holds |
|---|---|---|
| `midout_bases` | a base searched this way | its coordinate as data (`midout:4,8,5`); a composite foreign key from the fields makes the database refuse a change of coordinate while the base has any field |
| `midout_chunks` | a progress unit, 100 per base | `checked_niceonly`, `checked_twice`, `minimum_cl`: the column names of `chunks`, so the site draws them; ranges in v |
| `midout_fields` | one field (one quantum, 2^57 n at base 64) | `base, coordinate, v_start, v_size, n_count`: what a claim hands out and a submission must repeat; `check_level` (0 unsearched, 1 searched, 2 a second search agreed); `last_claim_time`; `canon_submission_id`, the first accepted result |
| `midout_claims` | one claim | ids from 10^15, so a midout id posted to the old `/submit` is unknown there, never another field's |
| `midout_submissions` | one accepted submission; at most one per claim | `shape`, `survivors`, `checked`, `slices` as columns; nice numbers as decimal strings; `matches_canon` (empty on the canon, false on a check that disagrees); telemetry |
| `midout_job_state` | the only row | the jobs' two cursors: credit (`last_submission_id`) and findings reported (`last_reported_submission_id`, added in the second fix round) |

Five indexes, among them the partial index the claim walks (`(base_id, id) WHERE check_level = 0`) and two partial
ones listing disagreements and nice numbers; read access for the public data API on the first five tables. The
migration gives up after 5 s if it cannot lock `bases` (migration line 147) instead of queueing behind a jobs run
and holding up later writers [measured: refused while another session held a lock, applied once it was released].

**The claim** (`GET /claim/midout`, `api/src/midout.rs:40`; `try_claim_midout_field`, `db_util/midout.rs:715`). One
transaction takes the lowest `(base_id, id)` field at level 0 that is unclaimed or claimed over an hour ago, `FOR NO
KEY UPDATE SKIP LOCKED`, stamps it and inserts the claim. So base 64 is finished before base 65 starts; a field
whose claim or reply was lost is handed out again after an hour; a searched field is never handed out again.
Answers: 200 with the claim in the proposal's shape, 204 when nothing is claimable, 503 on a database error. No
queue in memory.

**The submission** (`POST /submit/midout`, `api/src/midout.rs:74`; the body's checks `validate.rs:92`, `:217`; the
transaction `submit_midout`, `db_util/midout.rs:827`). One transaction, which locks the field's row before reading
anything about its submissions: one canon per field, one accepted row per claim. The answers, in checking order:

| | when | answer |
|---|---|---|
| 1 | not JSON, or not a submission; a NUL in `username`, `client_version`, `shape` or the coordinate ‡ | 400 |
| | a body over 1 MiB; telemetry over 16,384 bytes (refused, not dropped) | 413 |
| | more than 64 nice numbers ‡ (checked before the claim is looked up) | 422 |
| | a NUL in the telemetry ‡: the telemetry is dropped, the body goes on to row 2 and is recorded without it (WARN) | — |
| 2 | the claim id is not a midout claim | 404 |
| 3 | base, coordinate, `v_start`, `v_size` or `range_size` (= `n_count`) differ from the claim's row | 422 |
| 4 | a nice number outside the field, or not nice; numbers not ascending and distinct † | 422 |
| 5 | a counter missing; `shape` not of the form `F0,K` † or unable to search the field; `slices` not the field's slice count under that shape; `checked` above `survivors` † | 422 |
| 6 | the claim was submitted before: all but the telemetry equal → `already_recorded` with the stored id; anything else → 409 | 200 / 409 |
| 7 | the field is at level 0, also after its claim expired: recorded as the canon, level 1 | 200 `canon` |
| 8 | the field was searched before: recorded as a check, `matches_canon` = same numbers and, under the same shape, same counters; an agreeing check takes level 1 to 2, a disagreeing one changes no level. Its canon row missing ‡: nothing recorded | 200 `check` / 409 |
| | the database fails at any point | 503, rolled back |

Where the build differs from the proposal's defaults, or adds refusals [by reading; each listed in the build's
notes]: (1) every 4xx carries the API's existing JSON error body (`{"error": …, "message": …}`) where the proposal's
§9 item 5 defaulted to a plain 404 (its own recommendation; the client reads only the status); (2) † three 422s the
proposal does not list, which the development server already made; (3) ‡ added after the reviews: a NUL outside the
telemetry is a 400 (PostgreSQL cannot store it; it answered 503 "retry" before), a NUL in the telemetry drops the
telemetry only (the second review's softening: the server never reads telemetry), a missing canon row is a 409 (only
an operator's edit makes one; 503 before), and more than 64 nice numbers is a 422 (so that a refusal's log line
stays small). The reply is `{"submission_id": N, "status": …}`, without `matches_canon` (the proposal's §9 item 6
default). A midout claim id posted to the old `/submit` answers 400 "Invalid claim_id", from unchanged code
[measured].

**The scheduled jobs** (`jobs/src/main.rs:152`, `:475`; `common/src/db_util/midout_jobs.rs`):

- the per-base loop skips every base with a `midout_bases` row. Without the skip, `--full` writes a midout base's
  row as unsearched with `minimum_cl` 255 (main's jobs do that on a database with midout rows [measured]);
- progress: each chunk holding a field with a submission since the credit cursor (every chunk under `--full`), and
  every chunk without fields, is recomputed from its fields' current levels: `n_count` at level ≥ 1 and ≥ 2, and the
  lowest level, the last only when its fields' `n_count` sums to the chunk's range; otherwise the chunk is shown as
  unsearched and an ERROR line names it (`midout_jobs.rs:214`). The base's `bases` row follows from its chunks;
- credit: each qualified submission adds its field's `n_count` to the daily totals as mode `midout`, through its own
  exact cursor, in windows committed with it, behind the same 10,000-id margin as the n-range totals (`:347`).
  `--full` re-adds the midout credit up to that cursor after deleting every total, holding the cursor's lock from
  before the delete (`common/src/db_util/cache.rs:106`; without it a `--full` beside an incremental run counted a
  window twice: reproduced by the review, fixed, tested);
- findings: one totals line per run over the whole tables (`midout_jobs.rs:472`: fields with a disagreeing check,
  submissions with nice numbers, searched fields whose canon row is missing); new disagreements (ERROR) and new nice
  numbers (WARN) once, for the submissions between the findings cursor and a watermark read under a `SHARE` lock
  that waits for inserts in flight (so no lower id can commit later), the cursor moved in the same transaction
  (`:622`); a missing canon row at ERROR on every run until the field is reset.

What they deliberately do not do, as the proposal has it (`DECISIONS.md` item 7 puts three of these to you): change
a field's level (levels change only at submit time, so a disagreement, a disqualification or a deleted canon leaves
the field as it was); copy a nice number into `bases.numbers` or anywhere the site reads; count the newest 10,000
submissions' credit (with one machine at the start, about 3.5 days before any midout credit shows at 30 s a field, 7
at 60 s [judged]). Progress is not held back.

**Inserting a base** (`scripts/insert_midout_fields.rs`; its core `plan_midout_base` and `insert_midout_base_rows`,
`db_util/midout.rs:535`, `:602`): one field of one quantum for every value of the fixed digits (262,144 at base 64,
274,625 at base 65), each checked with `Coord::field_digits` and `Coord::n_count`, grouped into 100 chunks of
consecutive quanta, written with the base's `bases` and `midout_bases` rows in one transaction, in batches of
10,000, the base's row locked so that two insertions cannot both pass the overlap check. Refused with nothing
written: a second insertion (as overlapping), another coordinate, a base with n-range rows, a base with chunks and
no fields, and a base no client searches (`CLIENT_BASES`) unless `--any-coordinate` is given. **The fields cover
each base exactly** [proven by computation, by the independent soundness pass, `G2/BUILD/s4b/cover.py`: from the
definitions of the range and the coordinate, not from the code, every inserted `(v_start, v_size, n_count)` of base
64 (262,144) and base 65 (274,625) equals the independently computed value; the fields are contiguous with no gap,
their counts sum to the range, and every field lies in its chunk]. A test compares the rows of bases 10, 13 and 25
with an enumeration that visits every n of the range [measured].

**Cost at base 64's size** [measured, 2026-12-02, `G2/BUILD/NOTES-S2.md` §6; all in cache on an idle database, so
lower bounds for production]:

- **Rows**: 262,144 fields and 100 chunks, inserted in 8.7 s. `midout_fields` with its indexes 55 MB (29 heap, 26
  indexes; the proposal estimated about 55); 85 MB once half the base has been claimed and submitted (both updates
  rewrite every index entry; 55 again after `VACUUM FULL`). Submissions 1.1 kB a row with the real client's
  telemetry (134 rows on the cards, §8; the proposal assumed 1.7 kB): about 0.3 GB per base at one submission a
  field.
- **One claim** (the API's statement, `EXPLAIN ANALYZE`, custom / generic plan): base untouched 0.67 / 0.28 ms (an
  index scan reading 4 buffers); behind 10,000 live claims 7.6 / 6.6 ms (the scan passes each live claim at the
  front); half the base searched, the first claim after the 131,072 updates 40 ms (it marks their dead index
  entries), the next 1.0 ms, after a `VACUUM` 0.42 / 0.13 ms.
- **8 threads × 1,000 claims**, each thread on its own connection: 5.8 s from the start (1,387 claims/s, p99 12 ms);
  11.5 s behind 10,000 live claims (p99 22 ms); 5.7 s with half the base searched. 8,000 distinct fields each time.
- **The jobs** (release build, half the base searched, 131,072 submissions; at `ad3dbac6`, before the fix rounds
  added the findings lines and the field-less chunks; at `02b1916a` on 13 submissions both runs took ≤ 0.4 s, which
  says nothing about size): the first incremental run 0.7 s, the next 0.1 s, `--full` 0.3
  s. The review measured the dirty-chunk query at 63 ms per 10,000-submission window (a sequential scan of the 55 MB
  table, not the primary-key read the proposal describes) and `--full`'s re-add of 121,072 submissions at 0.63 s.

**Rollout, each step with its undo** (the operator's notes, `common/src/midout/mod.rs:67`, printed by the insertion
script's `--help` and repeated in the migration's header; a test keeps the two equal). Undo runs in reverse order,
and for a base (B) starts by closing it, since clients may still be running:

1. The migration, between jobs runs. *Undo:* drop the six tables and delete the `midout` credit, only once step 4 is
   undone for every base (else the jobs take the leftover `bases` rows for n-range bases); then `just jobs-full`.
2. The API (204 until a base exists). *Undo:* the previous binary; midout clients then stop on 404.
3. The jobs, before any insertion. *Undo:* the previous binary, only once no midout rows remain: a jobs binary from
   before the pass rewrites a midout base's row as unsearched and deletes the midout credit on `--full` [measured].
4. The insertion, base 64 first. *Undo, after closing B:* in one transaction, lock B's fields (`FOR UPDATE`), delete
   its submissions, claims, fields, chunks, `midout_bases` and `bases` rows; then `just jobs-full`.
5. First claims from one machine, then the client release. *Undo, after closing B:* in one transaction, lock B's
   fields, delete its submissions and claims, put its fields back to level 0 and leave them closed; then
   `just jobs-full`.

*Closing B* (the second fix round's step 0): its level-0 fields get a claim time of 9999-12-31, so none is handed
out; a claim already out is recorded until the undo runs, and one submitted during the undo waits for it, then gets
503 and, retried, 404 (the client stops). The notes give the SQL to reopen. The reviewer's `'infinity'` would
have broken the API (it cannot read the value, so every submit to such a field would answer 503 for ever) [measured in
the fix round]. A test takes each SQL block from the notes' own text and runs it on two bases while three client
loops claim and submit throughout: no claim lands on a closed base, the base is empty after each undo, and the loops
see no other error [measured, `common/tests/midout_insert_and_jobs.rs`; also run over HTTP with two client loops].

Hazards the soundness pass found in operator steps [measured on copies], and what changed: a canon deleted before
its field was reset left the field searched and made a later submission answer 503 "retry" (now 409, and every jobs
run reports it at ERROR); a field reset to level 0 leaves its chunk shown as searched until a `--full` (the notes
say to run it); a field deleted by hand left its chunk shown as searched (now shown as unsearched, with an ERROR
line); disqualifying a faulty client version removes its credit but not its fields' level (the notes give the SQL
that puts that version's fields back to unsearched); the undo recipes deleted under running clients (now: close the
base, lock its fields, then delete; the second review's finding).

---

## 8. The CPU reference and the tests

- `midout/cpu.rs`: the join, exact, generic over the base (3–128) and the mask word (`u64`, `u128`), slow. It is the
  oracle for the device and for audits, not a route. Its nice numbers equal production's `process_range_niceonly` on
  whole bases 10–29; its survivors equal brute force on every field of bases 10–25 in one or two shapes each; its
  roots equal production's residue filter for bases 3–128 [measured]. Of 27 mutants of it, **2 survive the tests,
  both changing only work counters** (since 2026-11-22: deep-shape tops against their definition and the prefilter
  at its exemption boundary kill the one that mattered) [measured].
- **The algorithm is proved in Lean** (fork branch `lean/midout`, `lean-midout/`, its own README; 2026-11-22 to 24).
  The reference is written again as Lean functions and agrees with tables from this Rust code on 102,603 comparisons
  (9,411 slices at bases 10–25, whole slices at 30, 40, 50, the final check on 21,077 numbers, residue classes of
  bases 3–128, the components at 64 and 65). Proved (246 theorems, no `sorry`, standard axioms, Lean's independent
  checker; audited independently): **for every base 3–128, every accepted coordinate and every set of whole-quanta
  fields covering the range, a number is nice exactly when some field's search returns it**
  (`isNice_iff_mem_fields`, `searchField_complete_wq`, `searchField_sound`); each nice number is reported once; and
  `lake exe coverage` (2.6 s for base 64) decides whether accepted fields cover the base, its "yes" proved to be the
  theorem's hypothesis. **Not covered:** the Rust, its 384-bit arithmetic, the bit-sliced word (the model states its
  meaning), mask widths, the kernels and drivers, and whether the searches ran.
- Device against CPU: 1,073 real base-64 slices equal n for n in an independent sweep (on the branch as it was on
  2026-11-18, before the accounts and the 5–7 coordinate) [measured]; since then, 100 of them again, the range's
  first and last slices, and every slice of one field under both coordinates [measured].
- Three test tiers (`mod.rs:35–61`): (a) ordinary CPU tests in every `cargo test`, among them the client mode's 22
  tests (`client/src/midout_route/tests.rs`: options and refusals, the loop with stand-ins, and four end to end: the
  real loop and HTTP client against the development server on 127.0.0.1, searching with the CPU reference on bases
  10 and 20, on Unix with `python3`); (b) nine device tests named `cubecl_midout_*` that CI's lavapipe jobs select
  (both compilers, WGSL and SPIR-V; 3.1–3.7 minutes each on a 5-CPU box, not timed on a GitHub runner), also run on
  the cards of §9; (c) card-only and long tests behind the feature `midout-box-tests`, which CI compiles (`just
  lint`, since `f5a82640`) and never runs.
- **Added on 2026-11-27/28** (`B65/FIXES-NOTES.md`, `B65/HOOKS-NOTES.md`): the split faults of §4 (tier b),
  `F_ANC_DROP`; the wide shared parents against brute force n for n, clipped ends included; the wide slice test
  compares the tops.
- **Added on 2026-11-29** (`AUD2/FIXES-NOTES.md`), one per gap of §4 and path, tier (c) but the first: a nice number
  in the sampled slice is reported once (base 10; tier b); a field-run-only fault with the survivor count kept, a
  wrong input to the check, and a spurious transpose bit (sampled check off; also on 1 slice in 64 or 65) each fail;
  a wrapped telemetry counter passes with the clean outcome and a wrapped survivors counter fails; every slice of
  the small-base shapes with clipped range ends (1,976) passes the rerun's comparison on a production join (no entry
  came back clipped, so the clip rule's other direction rests on reading). From the audit, a group of 128 equals 128
  groups of 1 and the CPU reference (420 slices, six seeds, `AUD2/AUDIT.md` §5; its test passed again at 64 lanes on
2026-12-03, below). All pass through
  CUDA and Vulkan (RTX 3060) and Metal (M4) at `ed701d6d`, the middle-out code of `90d58d81`, and the brute-force
  test of bases 10–25 on a GTX 1060 [measured]. On 2026-12-01 (`7f210a01`) the wrap tests also assert that the word
  wrapped, the fault tests end with a clean run, and the transpose test runs once with the sampled check on; 19 of
  19 runs pass through CUDA and Vulkan on the RTX 3060 [measured, `AUD2/NOTES-NOTES.md`].
- **The reference against brute force at bases 64 and 65 themselves** (2026-11-29, `AUD2/BRUTE.md`; C and Python on
  exact digits, no repository code): on 16 intervals (1.8·10^10 n: each range's ends, seeded draws, the survivor-
  bearing intervals nearest the ends) the reference keeps every n a sound join must, and an independent
  re-derivation of the shape's predicate gives exactly its sets (14,575 survivors, 408 prefiltered) [measured]. Not
  covered: the device, the full check (no nice n there), and clipping in use (the end intervals hold no survivor,
  provably).
- **CI** [measured, fork runs]: on `90d58d81` the device run (lavapipe through WGSL and SPIR-V, the macOS runner's
  Metal) and the whole cross-platform matrix (i686, armv7, arm-musl, aarch64 and both macOS among its jobs, 16 at
  `c16d48e9`) passed (runs 46267203179, 46267205747); `just lint` clean at `ed701d6d`. The lint step (in the device
  run) dumps the WGSL of every middle-out kernel at bases 64 and 65 (plane widths 32, 64 and the device's; both
  builds) and fails if a required kernel is missing or the Apple division pattern appears: 71 shaders, none flagged,
  on `87620a18`. **At `02b1916a`** (runs 46845340475, 46845345828, dispatched 2026-12-02 08:52 UTC; `G2/BUILD-B.md`
  log, 12:47 UTC): the device run is green, lavapipe and Metal (Metal on the third attempt; the earlier attempts and
  the runs on `09f1c641` were cancelled on GitHub's side, its macOS runners interrupted or not picking the jobs up);
  the cross-platform run is green in every job but `Build macOS-x86_64`, which GitHub cancelled in the queue and
  which was re-queued. At 14:14 UTC that run's fourth attempt shows the same job cancelled again and the run
  concluded "failure"; no job has failed on its own. The Metal job's limit was raised from 30 to 45 minutes
  (`eb4df1fc`): slow macOS runners need about 33 minutes for its unchanged tests (`G2/BUILD/NOTES-S5CI.md`). **At
  `caec0a8a`** (runs 46924834356, 46924836814; `G2/BUILD-B.md` log, 19:02 UTC, after one rerun) every job passed
  except the two macOS jobs, the Metal job and `Build macOS-x86_64`, cancelled for lack of runners. **At
  `f5a82640`** (46988331768, 46988336438; `G2/BUILD-B.md` log, 2026-12-03 04:22 UTC, after one rerun) every job
  passed except the Metal job and the macOS-aarch64 build, cancelled for runner capacity. **On the series** (fork,
  `G2/PRS/STATE2.md`, director's section of 08:31 UTC): the device-parity workflow passed in both jobs, lavapipe on
  Linux and Metal on GitHub's macOS runner, on the five base-64 device branches: 03 `9198fda7` (run 47056228964),
  04 `0179e8db` (47056233172), 05 `f2a2eaa9` (47060158129), 06 `90294af1` (47060183640), 07 `cfa452c1`
  (47064194883). **The wide branches and `dd8d9188`** (dispatched 08:45–10:05 UTC on 2026-12-03, each macOS job
  that never got a runner rerun once): the parity workflow passed in both jobs on 16 `e1ddddc9` (run 47069569566),
  17 `b8a2d4d6` (47069597063), 18 `11f2a5c2` (47074882445) and 20 `b226f8d7` (47082509332; its tree is `dd8d9188`'s:
  Metal 31 minutes, lavapipe 21); on 19 `330cb38b` (47074911559) the lavapipe job passed and the Metal job never got
  a macOS runner in two attempts. On `dd8d9188` itself (47069528470, 47069532984) every job passed except the Metal
  job and `Build macOS-x86_64`, which never got a runner in two attempts; `Build macOS-aarch64` passed there.

**The server's tests** (real PostgreSQL, skipped unless `NICE_TEST_DATABASE_URL` is set; CI has no database, so they
run by hand; all pass at `02b1916a`, `f5a82640` and `dd8d9188`; how to run them is in the operator's notes since
`f5a82640`):

- **Database** (`common/tests/midout_queries.rs`): claims in `(base, id)` order; 8 threads × 100 claims on their own
  connections get 800 distinct fields; claims older than an hour are freed, younger ones held, a searched field
  never re-issued; the claim's plan is an index scan whose rows passed equal the live claims; ten kinds of
  overlapping insertion refused with nothing written; a coordinate change refused while the base has fields.
- **API** (`api/src/midout.rs`, through Rocket's client): one test per row of §7's table; a midout id on the old
  `/submit`; a write failing inside the submit transaction (503, nothing written; the same body is then the canon);
  503 without a database; the ERROR and WARN lines of §4; 65 nice numbers refused, and a body of 100,000 numbers
  with 150 kB of padding giving one ERROR line under 1,000 bytes; a NUL in the telemetry recorded with the telemetry
  dropped and a WARN.
- **Jobs** (`jobs/tests/midout_pass.rs`, the jobs binary itself on 20,000 base-64 fields and 13,000, then 16,000
  submissions): incremental runs equal `--full` (credit, chunks, `bases` rows, cursor); each submission counted once
  across runs and windows; `--full` keeps the midout credit and base 64's row; an edit by hand seen by `--full`
  only; without the midout tables the n-range work runs and the pass is skipped; a check and a number reported once,
  not again on the next incremental run or on `--full`, and, when a trigger makes a run fail before its commit,
  again by the next run. With the skip or the re-add removed, the test fails.
- **Insertion and credit** (`common/tests/midout_insert_and_jobs.rs`): bases 10, 13, 25 equal an independent
  enumeration, refusals write nothing; the `--full`-beside-incremental race made deterministic (it failed with the
  credit doubled before the fix); chunks whose fields do not hold their range shown as unsearched; findings reported
  once, a run failing before its commit leaving them to the next, and the watermark waiting for an open insert (or
  giving up after 2 s); the operator notes' SQL, taken from the notes' text, run on two bases while three client
  loops claim and submit (§7).
- Whole workspace at `02b1916a`: 365 passed, 0 failed, 52 ignored (the device tiers); `just lint` clean [measured,
  2026-12-02, `G2/BUILD/NOTES-S4FIX2.md`]. The same at `f5a82640` (365 / 0 / 52, no test skipped; the database
  integration tests 5 of 5), `just lint` clean with its new step [measured, eventeo, 2026-12-02 18:09–19:38 UTC,
  `G2/PRS/STATE2.md` log]. Again at `dd8d9188`: 365 / 0 / 52, the database integration tests 5 of 5 [measured,
  eventeo, 2026-12-03 07:54 UTC, `STATE2.md` runner 6, `srcP6db`].

**End to end without a card** [measured, 2026-12-02, `G2/BUILD/NOTES-S3A.md`; the first two items rerun at
`02b1916a`, `NOTES-S4FIX2.md`; every address 127.0.0.1]:

- **35 fields of bases 10, 12 and 13**, inserted by the script, through the real API binary, database and jobs,
  searched by the mode's own loop, HTTP client and submission code with the CPU reference as the searcher: every
  field one canon, its counters and nice numbers equal to a brute force written in the test that shares no function
  with the join; **69 recorded at base 10**, read back from the database and through PostgREST, and reported once by
  the jobs; chunks and base rows after the jobs equal to the fields.
- **79 refusal and race cases over HTTP** (`G2/BUILD/s3a/refusals.py`; 74 at `09f1c641`: the second fix round added
  the 64-number cases and turned a NUL in the telemetry from a 400 into a canon recorded without its telemetry):
  every row of §7's table, the tables checked unchanged after each refusal; a first holder submitting late becomes
  the canon and the second a check; both holders submitting at the same moment, ten times: one canon and one check
  each time. Separately, the database cut off under a running API: 503, then the canon once it is back.
- **The API killed twice** with SIGKILL during a run (each commit slowed to a second, so the kills land inside
  commits): replies are lost, the resubmissions come back `already_recorded`, claims whose reply was lost hold their
  field until it ages, and every field ends with exactly one canon.
- **The old paths:** main's client binary against main's API and against this API on the same data: every answer
  identical except the text of `/` and of 404s (they now list the new paths) and which field a detailed claim gets
  (random in the old API itself); main's and this branch's jobs equal on one input except the midout bases' rows,
  which main's jobs zero.
- **The site** in Chromium against a local PostgREST: the completion chart draws base 64's chunks with a caption;
  the nice-only charts add the midout credit; with no midout rows, and with no midout tables, the screenshots are
  byte-identical to main's page on the same data.

**The client binary on the cards against the server** [measured, 2026-12-02; every address loopback; base 64
inserted in full by the script; the sampled CPU check on in every run]. Two runs, at two heads:

*At `ad3dbac6`* (05:20–07:55 UTC, eventeo and the M4; `G2/BUILD/NOTES-S3B.md`, raw data in `G2/BUILD/e2e-cards/`),
before the two fix rounds of §7 (they changed refusals, log lines, the jobs' findings and the operator notes, not
how a field is claimed or a valid result recorded [by reading]):

- **134 submissions on four backends.** 22 consecutive fields through CUDA on the RTX 3060 under `--repeat`, every
  one a canon with 4,096 slices and the stored counters equal to the client's log; 81 more canons from the later
  runs; and **31 second results, every one agreeing with its canon counter for counter**: 21 through Vulkan on the
  RTX 3060, 5 through Metal on the M4, 5 through CUDA on the GTX 1060 (fields 1–5 have three each). None disagreed.
  The checks' claims were issued ahead and aged in SQL (the server hands out only unsearched fields); the search,
  body and submission were the real path.
- **The known field 77777** through the real path (CUDA, RTX 3060, its own database holding only that field):
  48,216,914,309 survivors, 1,384,731,444 checked, the counts of every earlier run. No second backend went through
  the server on it (once searched it is never handed out again); the bench at the same head gives the same counts
  through CUDA and Vulkan.
- **Interruptions:** one client killed mid-field and two stopped by SIGTERM left six fields claimed; each came back
  after the real hour and was recorded as canon. The API stopped and restarted mid-field: the clients retried and
  every result was recorded. The database stopped for 41 s: the API answered 503 after its 5 s pool timeout, which
  equals the client's 5 s request timeout, so the direct client saw timeouts, not 503 (retried either way). Two
  cards at once never got the same field. 144 claims, 134 submissions, no refusal.
- **Jobs:** chunks and the base row equal to the fields, unchanged by `--full`; no credit, all of it inside the
  10,000-submission margin at 134 submissions, so credit has been checked only by the jobs test's synthetic
  submissions.
- **Defects found:** a submission recorded just before a stop signal was never logged by the client (`ffcf859c`);
  the bench's help text named the wrong group size (`b7a06c72`). Both are merged into `02b1916a`.

*At `02b1916a`* (smoke test, 08:57–09:29 UTC, RTX 3060 on eventeo, a database built from the head's
`schema.sql` alone; `G2/BUILD/NOTES-S3C.md`, raw data in `G2/BUILD/e2e-cards/smoke-02b1916a/`):

- **The same fields give the same counts.** Fields 1–5 through CUDA: five canons whose survivors, checked and
  slices equal the `ad3dbac6` rows; the same five through Vulkan as checks, every one agreeing; two more canons.
- **A crafted disagreeing check** (field 1, survivors + 1, posted by hand): answered `check`, stored with
  `matches_canon` false, the field kept its level, the API logged an ERROR with both results; the next jobs run
  reported it once at ERROR, the run after and `--full` did not (the findings cursor went 0 → 11 → 13).
- **Stops and a restart:** a SIGTERM just after a recorded submission now logs the reply before the stop line,
  through CUDA and through Vulkan (`ffcf859c` on a card). An API restart mid-field: the client retried and the
  result was recorded. Jobs incremental and `--full` give identical chunk rows.
- **Finding, not fixed:** the Vulkan client exited with status 139 (SIGSEGV) after a clean stop, where CUDA gives
  143; seen once; nothing was lost (the submission was recorded and logged). The same exit-time crash appears in the
  device tests through Vulkan since November. A supervisor reading the exit status would see a crash. (Explained
  and, for stops, fixed at `dd8d9188`: below.)

*At `f5a82640`, and on the series as it was then* (the round before the last, 2026-12-02 18:00–22:24 UTC; `G2/PRS/STATE2.md`, section "RUNNER
3" and its log; raw logs under `~/research/prs3/runs/` on eventeo and `~/claude/runs/` on the M4) [measured]:

- **Device tests at `f5a82640` on the RTX 3060** (eventeo, 20:07–21:19 UTC), through CUDA and through Vulkan: the
  nine `cubecl_midout_*` tests and the card-only set (`gpu_slices_equal_cpu`, `field_parent_sharing`,
  `field_only_defect`, `check_input_defect`, `transpose_bit`, `counter_wrap`, `accounts_faults`,
  `field_485_equals_496`, and the `wide_` counterparts of these at base 65): every one passed, none failed. Three
  Vulkan test processes exited with status 139 after printing their passing result (the exit-time crash above).
- **CPU at `f5a82640`** (eventeo): lint with its new step; the default members' tests 306 passed, 0 failed, 9
  ignored; the GPU library's tests 314 passed, 77 ignored; both client builds; clippy of both device feature sets
  and of the bench examples. The database tests are in the list above.

*At `dd8d9188`, and on the final series* (2026-12-03 04:24–08:41 UTC; `G2/PRS/STATE2.md`, the FINAL table at its
top and the sections of runners 5 and 6; `G2/BUILD/NOTES-EXIT139.md`; raw logs under `~/research/prs3/runs/` on
eventeo and `~/claude/runs/` on the M4) [measured]:

- **How the client ends, before the fix** (eventeo, RTX 3060, NVIDIA driver 550.163.01, Vulkan through the EGL
  loader; 10 runs per cell; one real base-64 field against a local `nice_api` and PostgreSQL; SIGTERM 30 s after
  start, mid-field). The series' client at branch 20 `56b2fc87` (tree equal to `f5a82640`'s): through Vulkan, normal
  end 8 × 0 and 2 × 139, SIGTERM **10 × 139**; through CUDA 10 × 0 and 10 × 143. `main`'s client (`4c4432fa`, its
  offline `niceonly --benchmark`): through Vulkan normal end 9 × 0 and 1 × 139, SIGTERM 10 × 143; through CUDA 10 × 0
  and 10 × 143. Every 139 came after the run's last log line, and the cores show the same thing: an exit handler of
  NVIDIA's EGL library unloads the driver while a thread still runs in it, at the same code address in both clients.
  At a stop the series' client reached that handler through `std::process::exit` with a device call always in
  flight, hence every time; `main`'s, which has no handler, is ended by the kernel and runs none.
- **After the fix, at `dd8d9188`** (same machine and set-up; each run's ending read as "died by a signal" or "exited"):
  through Vulkan and through CUDA alike, SIGTERM mid-field 10 of 10 ended by SIGTERM (shell 143), SIGINT 3 of 3 by
  SIGINT (130), `--repeat` with SIGTERM at 95 s 2 of 2 by SIGTERM; **no stop ended with 139, no core**. Both stop
  lines were each run's last; a stopped field's claim stayed without a submission (claimable again when it expires),
  and under `--repeat` the first field was recorded as canon before the stop.
- **The normal end through Vulkan still crashes, in the driver** (a known limitation that `main`'s client shares):
  the fixed client and the pre-fix one (tree `f5a82640`) run alternately, 10 fields each, one per process: pre-fix
  2 × SIGSEGV, fixed 1 × SIGSEGV, every field recorded; 10 of 10 earlier while the machine was loaded (load about 5).
  The cores fault inside `libnvidia-eglcore` while the main thread is in libc's exit path; nothing is lost, the
  server holds every field, but a supervisor reading the status sees a crash. CUDA never crashed.
- **CPU at `dd8d9188`** (eventeo): lint; the default members' tests 306 passed, 0 failed, 9 ignored; the GPU
  library's tests 314 passed, 77 ignored; both client builds; clippy of both device feature sets and the bench
  examples; the client's tests 50 of 50 with `gpu,midout-fault` and with `gpu,cubecl-spirv`. The database tests are
  in the list above.
- **The real client on the RTX 3060** (eventeo, own database and API of the branch): at branch 13 `4954442a` (base 64,
  inserted by 14's script) one field through CUDA in 67.24 s and one through Vulkan in 61.47 s; at 14 `e7c1d43f`
  65.99 / 60.83 s; at 18 `11f2a5c2` base 65, CUDA 102.00 s (69,504,455,263 survivors, 2,219,452,781 checked) and
  Vulkan 96.01 s; all recorded, every exit status 0 except branch 13's Vulkan client, 139 after recording (the
  driver's crash above).
- **The Apple M4** (macOS 27.2, Metal through wgpu, WGSL): the parity workflow's macOS test step at branch 07
  `cfa452c1`, 47 passed, 0 failed, 150 s after a 124 s build; at branch 20, run at its earlier commit `1b97bc7f` on the
  same `common/` tree as the final one, 52 passed, 0 failed, 174 s. With the real client against the branch's API
  (on eventeo, over a forwarded port): at branch 13 `4954442a` two base-64 fields in 242.22 s and 234.68 s
  (47,956,803,400 / 1,376,600,006 and 48,153,982,105 / 1,382,847,834 survivors / checked), both canon, counts equal
  to the RTX 3060's at 13; at branch 18 `11f2a5c2` one base-65 field in 310.25 s, 4,225 slices, counts equal to the
  RTX 3060's at 18; its first reply timed out at 5 s and the retry was answered `already_recorded` (one submission).
- **The series' per-branch checks** (FINAL table): all passed. 01–12 at their final commits: lint, tests, GPU
  library tests, both client builds; database tests at 09–12; device tests through CUDA and Vulkan on the RTX 3060 at
  03–07, the WGSL lint at 06, the bench at 07. 13–20 at their final commits: lint, the default members' tests, both
  client builds; their device and database runs were made on the same trees of `common/`, `api/`, `jobs/`, `schema/`,
  `web/` and `scripts/` before the fix (which changed only `client/` and one line of `Cargo.lock`) and stand by tree
  hash. Vulkan device-test processes still exit 139 after printing their passing result (the driver's crash).

*At 64 lanes, at `dd8d9188`* (2026-12-03, card work 12:25–12:57 UTC, the RTX 3060's follow-up to 13:09; the RX 9070 XT
on demoux, Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V, every device log reporting `W 64`; the server on eventeo;
`…/G2/BUILD/NOTES-W4.md`, raw logs, tables and scripts in `…/G2/window_2026-12-03/`; the production API never
contacted) [measured]. Every step passed; no test or check failed and nothing was repeated:

- **Device tests, 20 of 20 runs passed**, one process each, every test binary exit 0. Base 64: `gpu_slices_equal_cpu`
  on five slices (712012851, 270093339, 116403413, 0, 1073741823; two drawn from seed 20261203) without and with
  shared lists, `cubecl_midout_check_rebuilds_the_survivors`, `accounts_faults_are_loud` (`F_PF_DROP` caught by the
  sampled check), `field_parent_sharing_is_exact_and_loud`, the transpose, check-input, field-only and counter-wrap
  tests, and `group128_equals_group1_and_cpu` (seed 20261203, field t 85019, slices 2688..2816: "128 slices' counts
  and 8 lists n for n equal the CPU's", 374 s). Base 65 and the wide path: `wide_slices_equal_cpu` without and with
  shared lists, `wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud`, the four wide twins of the
  defect tests, `cubecl_midout_wide_b10_sampled_nice_reported_once`, `wide_sampled_rerun_with_clipping_equals_cpu`.
  Every fault was loud with the RTX 3060's messages through Vulkan, line for line with digits masked (13 tests, 0
  differing lines; references at `f2a2eaa9` and `7f210a01`).
- **Two cards through one server** (database `nice_smoke`, the API of `dd8d9188`; the RX 9070 XT's client through a
  loopback forward): fields 12–21, canons of the RTX 3060 (CUDA), checked by the RX 9070 XT; fields 22–31, canons of
  the RX 9070 XT, checked by the RTX 3060. **20 canons, 20 agreeing checks, 0 disagreeing**, every field at level 2,
  survivors, checked and slices (4,096) equal between the cards in every row; the server's rows equal each client's
  log. Jobs incremental and `--full` exit 0, reporting only field 1's check crafted by hand on 2026-12-02.
- **Exit statuses on RADV:** a normal end 0; SIGTERM under `--repeat` 1.64 s after a recorded submission, and SIGTERM
  8 s into a field, each ended by the signal (143) with both stop lines; no 139 in any run, and no core in the runs'
  empty working directories (`core_pattern` `core`, `ulimit -c unlimited` requested; whether the hard limit allowed
  cores was not recorded).
- **A whole base-65 field** (77777, `midout_wide_bench --cpu-check`): survivors 69,601,522,205, checked
  2,222,575,676, equal to the RTX 3060's; the sampled slice equal, the host waited 0.0 s; the warm-up field 13731's
  counts equal to the card's run of 2026-11-25.

Seconds per field through the real path are in §9.

The runs without a card (the list before these) use the mode's loop with a test searcher, not the `nice_client`
process, because the binary refuses every base but 64 and 65.

---

## 9. What is measured, and where

All end to end: tops, parents, kernel, expansion, check and the accounts on the card, whole fields of 2^57 n,
against v3.4.8's join (`be9cc923`, which is v3.4.8 plus a version bump; no join code changed between `7e0113fc` and
it) in the same session.

| card, base | middle-out | v3.4.8's join | ratio | date, conditions | exactness evidence | raw data |
|---|---|---|---|---|---|---|
| RX 9070 XT, b64 | **0.99 fs** (runs 0.995, 1.005, 0.971; median) | 4.762 fs | **×4.79** (best ×4.90) | 2026-11-19 13:55–14:29; trunk `66259bb0` (before the cleanup), RADV 64 lanes, 2.82–2.88 GHz, 303 W; five fields per run after a warm-up | 7 slices n for n at 64 lanes (4 through shared lists), wide b40 and b65, fault test, one field with the sampled check; counters equal the 3080's | `G2/build4s/window_1119/` |
| RX 9070 XT, b64, cleaned head | **1.063 fs** (five rounds of five fields: 1.030, 1.004, 1.107, 1.063, 1.099) | 4.794 fs (four bracket fields) | **×4.51** (×4.33–4.78; rounds 1–2 alone ×4.71) | 2026-11-25 03:56–05:52; head `66305ada`, RADV 64 lanes, 2.85–2.93 GHz, 299–303 W (production 3.10–3.13 GHz, 304 W); the desktop in use (load about 3), rounds 3–5 6–10 % slower at the same clock | 7 slices n for n with and without shared lists, parent-sharing test, narrow and wide fault tests, wide b40 and b65, whole field 77777 under (4, 8, 5) and (4, 9, 6) with the sampled check; every count equal to 2026-11-19's | `G2/window_1125/`, `G2/WINDOW3-RESULTS.md` |
| RX 9070 XT, b65, cleaned head | 4.78–4.89 fs, **off the operating point** (1.53 GHz, 112 W): not a result | none | | 2026-11-25 04:16; the same command as 2026-11-19; time outside device waits 7.8 s per field against 1.6 s then | counts equal 2026-11-19's; the sampled check equal and never waited for | `G2/window_1125/out/w65_*.log` |
| RTX 3060 (CUDA), b64 | **3.231 fs** (10 warm fields, 3.206–3.239) | 13.33 fs [two bracket fields, 254.45 s and 287.37 s, scaled by the RX 9070 XT's base mean] | **×4.12** | 2026-11-26 02:47–03:26; head `f61cf79e` (`dev/mo-mode`), an FX-6300 host with five host threads; card 98 % busy, 157 W | the whole card tier on CUDA; counts equal the other devices'; six fields through the real `midout` client with a clean audit | `…/2026-10-research-program/EVENTEO/runs/r1-3060/` |
| RTX 3060 (Vulkan through wgpu, WGSL), b64 | 3.296 fs (one warm field, 60.3 s) | | | 2026-11-26 03:55; the same head and machine; W 32; card 156 W | tier (b) through Vulkan passes; the field's sampled check equal | `…/EVENTEO/runs/r2-vulkan/` |
| GTX 1060 3 GB (CUDA), b64 | 8.774 fs (one field) | not measured | | 2026-11-26; the same head; fits in 3 GB | the field's sampled check equal; counts equal | `…/EVENTEO/runs/r1-1060/` |
| Apple M4 (Metal), b64 | **12.94 fs** (one warm field) | 50.2 fs [one bracket field, 968.92 s, scaled] | **×3.88** | 2026-11-26 02:38–03:05; the same head; macOS 27.2, W 32 | the same six test groups as on CUDA, all pass | `…/MAYALARAN/runs/` |
| RTX 3080 240 W, b64 | **1.619 fs** | 6.615 fs | **×4.09** | 2026-11-19 09:20–09:42; trunk with parent sharing; ten fields at 0.05–0.95 of the base; sampled check on | counts equal with and without sharing, field for field; every sampled slice equal | `G2/build5l/raw/m2/` |
| RTX 3080 240 W, b64, cleanup | head `5a048669` 1.6269 against trunk `66259bb0` 1.6242 (+0.17 %) | | | 2026-11-19 13:58–14:44; four alternating runs each | survivors, checked equal in all eight runs; 80 of 80 sampled checks | `G2/build6c/raw/ten_head`, `ten2_head` |
| RTX 3080 240 W, b65 | **3.468 fs** (×2.17 of b64's 1.600 in the same session) | none (production has no join above 64) | | 2026-11-19 10:21–10:33; five warm fields; sampled check off | slices n for n against the CPU reference incl. both range ends; whole small bases against brute force | `G2/build5l/raw/m4/` |
| RTX 3080 240 W, b65, a day later | **3.290 fs** against 3.655 fs for the head of the day before (−10.0 %) | none | | 2026-11-20 09:41–09:57; head `10ddbf17` against `c2152084`, five warm fields, alternating, on a box 5 % slower than the one above; sampled check on (4 threads) | counts equal in every run; slices n for n incl. both range ends; wide fault test | `G2/build9w/raw/five_d/` |
| RTX 3080 240 W, b64, a day later | 1.769 fs against 1.807 fs for `c2152084` (−2.1 %: device time equal; the threaded check no longer makes the host wait on this box) | | | 2026-11-20, same session | counts equal | `G2/build9w/raw/` |
| RX 9070 XT, b65 | **3.12 fs** (two fields incl. warm-up; 3.02 the warm one) | none | | 2026-11-19 14:16; wide path untuned for this card (since fitted to it offline: predicted 2.4–3.0 fs [judged]; at `dd8d9188` 2.029 fs, two rows below) | b40 and b65 slices at 64 lanes | `…/window_1119/w_65.log` |
| RX 9070 XT, b64, head `dd8d9188` | **0.963 fs** (20 fields through the real client: median 17.63 s, 17.45–18.39) | not measured | | 2026-12-03 12:36–12:43; RADV 26.1.6, 64 lanes, 2,819 MHz median, 303 W (680 of 700 samples ≥ 90 % busy); sampled check on; the desktop in use (load about 2–3) | every field equal to the RTX 3060's through the server, counter for counter; the device tests of §8 | `…/G2/window_2026-12-03/` |
| RX 9070 XT, b65, head `dd8d9188` | **2.029 fs** (field 77777, 32.07 s; the warm-up field 13731 33.10 s) | none | | 2026-12-03 12:43–12:44; the same card and driver, 2,906 MHz, 304 W; `midout_wide_bench --cpu-check` | counts equal to the RTX 3060's; the sampled slice equal | `…/window_2026-12-03/demoux/out/s4_w65.log` |
| RTX 3060, b65 | CUDA 6.30, 6.44 fs; Vulkan (SPIR-V) 6.32, 6.36 (trunk `66259bb0`: 6.98, 7.12 and 7.33, 7.25) | none | | 2026-11-26 05:49–08:00; head `f61cf79e`; field 77777 after a warm-up; sampled check off; quiet host | counts equal in every run and to the RX 9070 XT's of 2026-11-25 | `…/B65/runs/`, `B65/RESULTS.md` |
| RTX 3060, b65, reads batched | Vulkan (SPIR-V) quiet 6.191, 6.172 fs (6.381 before); six busy host threads **6.35** (14.25 before) | none | | 2026-11-26 08:03–09:19; `0b6e22e1` against `4fff25e7` | counts equal; wide tests and fault messages identical through CUDA, WGSL, SPIR-V | `…/B65/runs/reads-*`, `B65/READS-RESULTS.md` |
| RTX 3060, b64 and b65, code of 2026-11-28 | CUDA: b64 3.294 fs (mean of 5), b65 **6.019, 6.021**; Vulkan (SPIR-V): b64 3.265 (mean of 5), b65 **5.759, 5.759** (at `0b6e22e1` on 2026-11-27: b65 6.427, 6.424 and 6.201, 6.202) | none | | 2026-11-28 05:52–09:34; `6abf5743` (the kernels and drivers of `23823929`; 16 slices per group); field 77777 after a warm-up; sampled check off; quiet host | counts equal to every earlier run; the device tests through CUDA and Vulkan; on the M4 a b65 field with the sampled check | `…/B65/runs/hooks/`, `B65/HOOKS-NOTES.md`, `B65/LEVERS-RESULTS.md` |
| RTX 3060 (Vulkan, SPIR-V), slices per group 16 / 64 / 128 / 256 | six busy host threads: b64 3.42–3.43 / 3.320 / **3.290** / 3.272 fs; b65 5.944 / 5.822 / **5.772** / 5.763. Quiet host: b64 3.22–3.28, b65 5.75–5.77 at every size | none | | 2026-11-28 09:34–11:56; `6abf5743`, the benches' `--group`; "busy" = six shell loops | counts equal in every cell; card memory +18 MiB at 128 | `…/B65/runs/group/`, `group2/`; EXPERIMENTS B65.8, B65.10 |
| GTX 1060 3 GB, b64, code of 2026-11-28 | CUDA 8.976 fs (16 per group), 9.144 (256, a warmer card; one run each); Vulkan: the allocation fails at start, loudly | none | | 2026-11-28; `6abf5743` | | `…/B65/runs/group2/` |
| RTX 3060, the checks of 2026-11-29, field time | against `6abf5743`: b64 CUDA 59.93, 59.98 → 59.10, 60.20 s; Vulkan 59.39, 59.47 → 59.00, 58.92; b65 CUDA 95.23, 95.25 → 95.77, 96.53 (**+1.0 %**); Vulkan 90.62, 90.61 → 90.69, 90.69. The transpose count alone, b64 against its parent `66cfa903`: CUDA 59.52 → 60.20 s (**+1.15 %**), Vulkan 59.57 → 58.86 (−1.2 %) | none | | 2026-11-29; the tree of `a5e44146` (the series before the review); field 77777 after a warm-up, 128 per group, sampled check off; two alternating rounds | counts equal in every run (48,216,914,309 / 1,384,731,444 and 69,601,522,205 / 2,222,575,676) | `…/AUD2/runs-fixes/eventeo/fin/`, `t5/`; `AUD2/FIXES-NOTES.md` |
| RTX 3060, the sampled rerun with the check compared | rerun per field b65 0.54 → 0.66–0.67 s CUDA, 0.58–0.59 → 0.73–0.74 Vulkan; b64 0.278 → 0.408–0.409 CUDA, 0.28–0.31 → 0.45–0.46 Vulkan: **0.13–0.26 % of a field**; 0.4–0.5 s once per process | none | | 2026-11-29; `ed701d6d` against `6abf5743`; fields 2–3 of three-field processes, 128 per group, sampled check on | counts equal in all 18 field runs | `…/AUD2/runs-fixes/eventeo/gtime/` |

**Seconds per base-64 field through the real path** (the `nice_client midout` binary against the server, sampled
CPU check on, the client's "searched in"; 2^57 n a field) [measured, 2026-12-02, eventeo and the M4]:

| backend | head | fields | median (min–max) | conditions | source |
|---|---|---|---|---|---|
| CUDA, RTX 3060 | `ad3dbac6` | 22 | **60.00 s** (59.45–65.48) | alone; the bench at the same head 60.63 / 60.89 s (fields after the first) | `G2/BUILD/NOTES-S3B.md` §6 |
| CUDA, RTX 3060 | `ad3dbac6` | 63 | 60.65 s (60.26–65.35) | with the GTX 1060 running in the same host | same |
| Vulkan (SPIR-V), RTX 3060 | `ad3dbac6` | 23 | **58.39 s** (58.27–62.07) | the bench 59.32 / 59.18 s | same |
| CUDA, GTX 1060 3 GB | `ad3dbac6` | 21 | **184.45 s** (182.23–185.00) | | same |
| Metal (wgpu, WGSL), M4 | `ad3dbac6` | 5 | **234.24 s** (233.75–242.27) | macOS 27.2 | same |
| CUDA, RTX 3060 | `02b1916a` | 7 | 61.40 s (60.74–74.23; steady state 61.20) | another agent's build at load 10–11 on the 6 host cores | `G2/BUILD/NOTES-S3C.md` §6 |
| Vulkan (SPIR-V), RTX 3060 | `02b1916a` | 5 | 59.59 s (59.44–65.59) | the same load | same |
| CUDA, RTX 3060 | branches 13 `4954442a`, 14 `e7c1d43f` (2026-12-03) | 2 | 67.24 s, 65.99 s | the first field of each process (kernel compile included); other builds on the host | `G2/PRS/STATE2.md` runner 6, `p6r13`, `p6r14` |
| Vulkan (SPIR-V), RTX 3060 | the same | 2 | 61.47 s, 60.83 s | the same | same |
| Metal (wgpu, WGSL), M4 | branch 13 `4954442a` (2026-12-03) | 2 | 242.22 s, 234.68 s | macOS 27.2; API on eventeo over a forwarded port | same, `p6c13` |
| Vulkan (SPIR-V), RX 9070 XT, 64 lanes | `dd8d9188` (2026-12-03) | 20 | **17.63 s** (17.45–18.39; the first 18.39) | RADV 26.1.6, 2,819 MHz, 303 W; API on eventeo over a loopback forward; the desktop in use | `…/G2/BUILD/NOTES-W4.md` |
| CUDA, RTX 3060 | `dd8d9188` (2026-12-03) | the same 20 | 59.1–63.5 s | the other card's checks and canons | same |

The real path is as fast as the bench: it overlaps the next claim and the previous submission with the search. The
2 % at `02b1916a` is put down to the loaded host (the sampled check shares its cores) [judged; no bench was run
beside it]. The first field of a process includes the kernel compile. Claim and submit took 5 and 8 ms median in the
API's log at `ad3dbac6`. Through the pull-request branches against the development server (not the server):
field 77777 67.9 s through CUDA and 77778 62.0 s through Vulkan at branch 11; two base-65 fields 98.4 s and 91.0 s
at branch 18 (`G2/PRS/STATE.md`; one field per backend).

**Slices per group on the RX 9070 XT** [measured, 2026-12-03 12:44–12:57 UTC, `dd8d9188`, RADV 26.1.6, 64 lanes;
`…/G2/window_2026-12-03/step5_table.md`]: `midout_bench`, base 64, the sampled check on as on the route, fields
13107 and 131072 after a warm-up (4095, dropped), one process per run, two rounds; "busy" is ten spinning `sh` loops
on the host; the desktop in use for every run. Fs per admissible n:

| host | group | round 1 | round 2 | mean | against 128 | sclk MHz / W (samples ≥ 90 % busy), rounds 1, 2 |
|---|---|---|---|---|---|---|
| quiet | 16 | 1.1355 | 1.0088 | 1.0721 | 1.100 | 2886/300 (22 such samples), 2829/304 |
| quiet | 128 | 0.9894 | 0.9607 | 0.9750 | 1.000 | 2804/303, 2798/303 |
| quiet | 256 | 0.9731 | 0.9735 | 0.9733 | 0.998 | 2800/304, 2792/304 |
| ten busy threads | 16 | 1.2635 | 1.3086 | 1.2860 | 1.076 | 2553/226, 2801/272 |
| ten busy threads | 128 | 1.1729 | 1.2167 | 1.1948 | 1.000 | 2816/296, 2836/300 |
| ten busy threads | 256 | 1.1301 | 1.0880 | 1.1091 | 0.928 | 2828/302, 2827/302 |

Quiet, 128 and 256 are equal within noise; with ten busy host threads 256 is about 7 % faster than 128. The first
round's quiet group-16 run was mostly off the operating point. The choice between 128 and 256 is left open.

**What the numbers mean for the choice of base** [judged from measured rates and the project's published odds model;
table in `~/projects/nice/scratchpad/2026-10-research-program/YIELD/yield2.txt`, corrected 2026-11-28: an earlier
version of this paragraph left out the model's residue factor and had the two bases the wrong way round]. Base 65
has about the same admissible work as base 64 (4.34e21 against 4.80e21 n) but only one residue class where base 64
has eight, so 0.37 times its expected count of nice numbers (λ 3.2e-4 against 8.5e-4). It runs on the wide path at
about three times the time per admissible n on the RX 9070 XT (1.8–2.2 times on an RTX 3060 or 3080). So **base 64
holds 73 % of the odds still within reach in 27 % of the RX 9070 XT's time** (about 56 days of that card), **and
base 65 the other 27 % in 73 % of it** (about 150 days; on an RTX 3060 the split of time is 37 / 63 %); per card-day
base 64 yields 7.3 times what base 65 does on the RX 9070 XT and 4.5 times on an RTX 3060. Base 68 costs 19 times
more per unit of odds than base 65 and nothing after it is within reach. Consequences: base 64 runs first on every
card; a percent gained on base 64's path buys 2.7 times the odds per day that a percent on the wide path does, and a
percent gained on the wide path shortens the whole run 2.7 times as much as one on base 64's. (At `dd8d9188` on
2026-12-03 the RX 9070 XT measured base 65 at 2.029 and base 64 at 0.963 fs per admissible n, nearer twice
than three times; the split above has not been recomputed from these.)

**A store the SPIR-V compiler dropped** [measured, 2026-11-29, `AUD2/FIXES-NOTES.md` S3]: the wide kernel stored one
value into both common-digit masks in one block, and the SPIR-V module kept only the first (7 atomic stores at
`a5e44146`, 8 after the split). So through Vulkan each base-65 instance's first round ran with the second mask
uninitialised; it is only ANDed, so it can lose skips, never add one [proven], and field 77777's kept-chunk count
(703,165,505,469) and every other count were equal before and after. The split costs +0.6 % at base 65 through
Vulkan (90.56, 90.92 → 91.17, 91.44 s), not explained by skipping. No other store in either file has that shape.

How the baselines were measured: on the 3080, production's client against a local stub, the same ten 1e17 fields
three times in a day (6.615 fs each time). On the RX 9070 XT, production's join throughput harness: the ten-field
mean of 2026-11-18 (4.707 fs, `7e0113fc`) scaled by two bracket fields of the same session (×1.0118). Dividing by
admissible n puts fields over the whole leading range and 1e17 ranges on one scale [judged]. Base 64 on the RX 9070
XT alone at 0.99 fs: about 55 days, against about 266 at 4.76 fs [judged arithmetic].

**Earlier figures that were wrong** (reported before 2026-11-18 evening): ×8.3–10 (the first model, optimistic unit
costs; a review corrected it to ×5) and ×4.6–5.5 (kernels plus an assumed 0.1 fs for tops and checks, which measured
0.45 fs on the card; the first end-to-end number was ×3.78 on the 3080). The size of the branch was reported as
6,500–7,000 lines; it was 13,525 insertions in 21 files at `5a048669` against v3.4.8's `be9cc923`, 20,439 in 29 at
`90d58d81` against `fdbe07d3`, with the server side at `09f1c641` 26,964 in 50 against `4c4432fa`, at `02b1916a`
28,201 in 50, at `f5a82640` 27,970 in 51 (101 lines removed), and at the head `dd8d9188` 28,000 in 51 (101
removed) [measured by `git diff --stat`].

---

## 10. What is not done, or not known

- **The server has met one machine's clients for about two hours at `ad3dbac6`, and for half an hour at `02b1916a`**
  (§8: four backends then; at `02b1916a` the RTX 3060 alone, through CUDA and Vulkan), and since then for single
  fields and stop tests on the series and at `dd8d9188` (§8: the RTX 3060 and the M4, each against its own local
  server), and on 2026-12-03 two machines' cards through one server, 20 fields between 12:36 and 13:09 UTC (§8:
  the RX 9070 XT and the RTX 3060). Not tried: many clients, runs of days, a restart of
  the database (only a 41 s stop), credit with real clients past the 10,000-submission margin, a second search of a
  field by the server's own choice (checks arise only by accident). By reading the client [judged]: a searched
  field's result is held in memory only, so a crash or a server down for over an hour loses it and the field is
  searched again; nothing wrong is recorded.
- **What can only be seen on the real database** (the proposal's §6; nothing here contacted it): the migration's
  lock beside a running jobs transaction under production load; the claim's and the jobs' plans at production
  statistics beside the 130M-row tables; whether autovacuum keeps the claim's index clean (locally the first claim
  after a burst of 131,072 updates took 40 ms, then 1 ms); PostgREST's schema reload for the new tables; the API's
  request-size limit as deployed.
- **Four choices left to you** (`DECISIONS.md` item 7), each built as the proposal has it until you answer: whether
  a found nice number is copied where the site shows it; a credit margin of 100 submissions instead of 10,000;
  whether a check must come from another user; whether a check that disagrees sends its field back to unsearched.
- **CI** (§8): at `02b1916a` the device run passed (Metal on its third attempt) and the cross-platform run's `Build
  macOS-x86_64` was cancelled by GitHub on every attempt; at `caec0a8a` every job passed except the two macOS jobs,
  cancelled for lack of runners; at `f5a82640` every job passed except the Metal job and the macOS-aarch64 build,
  cancelled for runner capacity. The parity workflow passed in both jobs, Metal included, on the five base-64 device
  branches 03–07 of the series. On the wide branches it passed in both jobs on 16, 17, 18 and 20 (the last has the head's
  tree, so the final code has passed lavapipe and Metal on GitHub's runners); on 19 only the Metal job is missing
  (no macOS runner in two attempts). On `dd8d9188` itself the Metal job and `Build macOS-x86_64` never got a runner
  in two attempts; everything else passed (§8).
- **No pull request is open.** The twenty review branches are on the fork (§11); none is opened, by your
  instruction.
- **The Vulkan client can crash at a normal end, in NVIDIA's driver** (§8): on the RTX 3060 with driver 550.163.01,
  1–2 normal ends in 10 when the machine is quiet and up to 10 in 10 under load end with status 139 after the field
  is recorded; `main`'s client shows the same crash (1 in 10). Nothing is lost, but a supervisor sees a crash. Not
  seen through CUDA. On RADV (RX 9070 XT, Mesa 26.1.6, 2026-12-03) one normal end gave 0 and two stops 143, no 139
  (§8); three runs, not a rate. Stops no longer crash since `dd8d9188`.
- **At 64 lanes, what the run of 2026-12-03 left out** (§8; the RX 9070 XT at `dd8d9188`, where every step passed):
  the brute-force tests (`wide_whole_small_bases_vs_brute_force`), the 485-against-496 tests on both paths, the
  tier-(b) tests other than the check rebuild and the base-10 nice number, the lint's dumps on that card, base 65
  through the real client, and the benches' other options (`MIDOUT_STOP`, `--narrow`, `--pf-digits`,
  `--host-tops`). One card and one driver (RADV 26.1.6), the desktop in use. **Base 65 there** is one field
  (2.029 fs at 2,906 MHz), below the offline fit's prediction of 2.4–3.0 fs [judged then]; base 64 0.963 fs
  through the real client, 0.975 in the bench at 128 per group (§9), against 0.99 on 2026-11-19 and 1.063 on
  2026-11-25. **128 or 256 slices per group on that card is measured and not chosen** (§9: equal on a quiet host,
  256 about 7 % faster with ten busy host threads); the route uses 128.
- **What the checks of 2026-11-29 leave uncovered** (§4; `AUD2/FIXES-NOTES.md`): a transpose bit stored at a wrong
  position or a false common digit from correct registers (sampled check only; a weighted count would see the first,
  estimated at another 1–3 % through CUDA [judged], not built); a miscompile of the check's hits variant alone, and
  the write of a found number (nothing); a field-run-only defect that keeps the sampled slice's counts (compared by
  counts, not n for n). The transpose count fails a whole group without naming a slice.
- **The clipped ends of base 65's range are tested at small bases only.** Base 64's range is aligned to its tops;
  base 65's first top is clipped. At the real bases the end intervals hold no survivor (`AUD2/BRUTE.md` §5), and at
  bases 12–25 no entry ever came back clipped (§8), so the clip rule has never met a clipped entry.
- **Further base-65 gains** [judged; `B65/LEVERS-RESULTS.md`, `B65/HOOKS-NOTES.md`]: the main kernel is about 63 %
  of a base-65 slice (RTX 3060, CUDA, `f503a13c`); the tops stage is compute-bound in `wtops1`'s certificate
  arithmetic, so batching its launches would not help. Hoisting the wide expansion's per-record lookups gave −2.3 %
  of a field through CUDA, −0.26 % through Vulkan, nothing on Metal: under the bar, not merged.
- **Metal: exact on an Apple M4** (macOS 27.2, WGSL, plane width 32; 2026-11-26): the device tier, base-64 slices n
  for n, the fault tests, parent sharing, wide parity at 40 and 65; whole fields at 12.94 fs, about ×3.9 against
  production's join there [measured; one bracket field]; on 2026-11-29 at `ed701d6d` the tier and the new tests
  pass; on 2026-12-03 the device tests of branches 07 (47 of 47) and 20 (52 of 52), and whole base-64 and base-65
  fields with the real client, counts equal to the RTX 3060's (§8); GitHub's macOS runner passed the parity
  workflow's Metal job on branches 03–07. The mode's refusal of Metal is a
  warning at start. Not checked: other Apple GPUs, older macOS (the Metal
  compiler defect of 2026 miscompiled some divisions by a constant; fixed in the OS), CubeCL's own MSL compiler. The
  project's WGSL lint for that defect covers the middle-out kernels since `c16d48e9` and **flags nothing** (§8; a
  scratch build with the old form was flagged); not under it: plane width 16, bases 66–70, naga's MSL.
- **The sampled check at base 65 depends on free CPUs.** The CPU slice runs on up to 4 threads (33 s on a 5-CPU box
  against a 57 s field; one thread 106 s), costing base 65 +0.7 % of device time [measured]. Since 2026-11-29 it
  also does the host's side of the check comparison (31.4 → 32.1 s against a 95 s field on the RTX 3060's FX-6300
  host; the card never waited) [measured]. Thread priority is not lowered.
- **Bases 66–70: partly.** Base 68 was exact on two slices before the paths were merged (2.13 fs on a 20 GB card)
  and has not run since; it needs a 2D tops grid on Vulkan, and its shared lists have no fallback to unshared. Bases
  69 and 70 have never run; 70 needs the (4, 11) shape and a 64-bit slice key. The mode refuses 66–70
  (`route.rs:38–61`).
- **A base-64 field does not fit a 3 GB card through Vulkan** (GTX 1060: the allocation fails at start, loudly); it
  does through CUDA. No base-65 field fits 3 GB [measured, EXPERIMENTS B65.4, B65.10].
- **Fault bits are a runtime kernel argument** (`fault: u32`, 0 in production), except the split-plane and transpose
  faults, compiled out of production's kernels (§4); those added on 2026-11-29 for the check's input, the field
  run's prefilter and the counters are host-side. Making the rest compile-time would change every faultable kernel's
  code and need the same verification again. No test switch can reach a release build [measured by reading].
- **Both field definitions are in the code**: `K9`, the coordinate (4, 9, 6), is known at bases 64 and 65 beside the
  default (4, 8, 5); whether it is dropped there waits for the choice of the field's definition, left open by you on
  2026-11-25 (`DECIDED.md`).
- **Smaller:** `run_slice` and `run_slice_dev` are public and return one slice, not a field; lavapipe at 16 lanes
  aborts in lavapipe itself; the shared lists are sized for 3.4M roots each (an overrun is an error; the longest
  seen is 1.89M); the mode does not refuse a software renderer (that refusal comes with upstream #277, which this
  branch predates); Vulkan test processes on the RTX 3060 segfault at exit after printing their results (the
  driver's exit-time crash above); five
  commits of the branch's history (`364776b1`..`8b34cd68`) do not compile (fixed by `ed701d6d`), which matters only
  to a bisect.

---

## 11. Where the code is, and how to run it

**Branch** `dev/mo-server` on the fork `wasabipesto-bot/nice`, head `dd8d9188` (2026-12-03, pushed 08:41 UTC;
`02b1916a` plus three cleanup commits that change no behaviour: `8fa1b88d`, wording and changelog, 8 files, 33 lines
added and 43 removed; `caec0a8a`, an uncalled query function and a stale attribute removed, 16 lines; `f5a82640`,
the cleanup items of the head note, 17 files, 134 lines added and 339 removed; then one fix, `dd8d9188`, the stopped
client ends by the signal instead of `exit()` (§6.11), 3 files, 36 lines added and 6 removed): `dev/mo-mode` at
`7f210a01` (the join and the client mode, on the cleanup `dev/mo-clean` `66305ada`), `main` at `4c4432fa` merged in
(`5cdb1746`), fourteen commits of the server side, one of them CI-only (`c8f77cea..09f1c641`), then the two client
fixes of the card run merged (`74b11cd7`) and three commits of the second fix round (`..02b1916a`); worktree
`~/projects/nice/.worktrees/mo-server`. Against `main` (`4c4432fa`, also the merge base), at `dd8d9188`: 51 files,
28,000 lines added, 101 removed. The history before the cleanup stays on `dev/middle-out-join`.

**Cut for review** (`…/G2/PRS/STATE2.md`, the FINAL table at its top; descriptions in `…/G2/PRS/bodies2/`, with
`00-series-overview.md`): twenty stacked branches `prs3/midout-NN-…` on the fork, one commit each, the first on
`main` `4c4432fa`; **the tree of the last equals `dd8d9188`** (`git diff` empty, checked again for this document).
01–12 were pushed at 07:13 UTC and 13–20 at 08:45 UTC on 2026-12-03, after the fix was folded into 13 and 14–20
re-cut on it. The series was cut three times because two independent reviews of it (`G2/PRS/REVIEW.md`,
`REVIEW2.md`) each asked for changes to the source and to where things are placed; the two earlier cuts are on the
fork as `prs/midout-…` (19 branches) and `prs2/midout-…` (01 and 02 only) and are superseded. **None of the twenty
is opened as a pull request**, by your instruction (`DECIDED.md`). Their commit ids and each branch's checks are in
`STATE2.md` (§8 says which have passed). *Device code* = the kernels and their drivers (`gpu.rs`, `gpu_wide.rs`,
`audit.rs`, `cubecl_join.rs`).

| # | branch | what it adds | device code |
|---|---|---|---|
| 01 | `prs3/midout-01-coord` | the field coordinate (no table, no wire) | no |
| 02 | `prs3/midout-02-cpu-reference` | the exact CPU reference of the join, against brute force | no |
| 03 | `prs3/midout-03-device-tops` | base 64 on the device: the tops of a slice | yes |
| 04 | `prs3/midout-04-device-slice` | one slice: parents, main kernel, expansion, check, accounts, faults | yes |
| 05 | `prs3/midout-05-device-field` | whole fields: groups of slices, parents shared across digit 8, the sampled CPU check | yes |
| 06 | `prs3/midout-06-kernel-lint` | the WGSL lint of the base-64 kernels in CI | a test only |
| 07 | `prs3/midout-07-bench` | the base-64 bench | yes (timing, behind `midout-bench`) |
| 08 | `prs3/midout-08-wire` | the wire types of the mode's two endpoints (library side) | no |
| 09 | `prs3/midout-09-schema-queries` | server: tables, migration, queries | no |
| 10 | `prs3/midout-10-endpoints` | server: `GET /claim/midout`, `POST /submit/midout`, the submission's checks | no |
| 11 | `prs3/midout-11-jobs` | server: the jobs' skip and midout pass | no |
| 12 | `prs3/midout-12-dev-server` | the development server and its audit | no |
| 13 | `prs3/midout-13-client-mode` | the client mode `nice_client midout` and its route (base 64) | comments only |
| 14 | `prs3/midout-14-insert-script` | server: insertion script, operator notes, the loop against a local API | no |
| 15 | `prs3/midout-15-site` | the site: progress and credit | no |
| 16 | `prs3/midout-16-wide-slice` | base 65: the wide device path, one slice, its check kernel | yes |
| 17 | `prs3/midout-17-wide-lint` | the WGSL lint of the wide kernels in CI | a test only |
| 18 | `prs3/midout-18-wide-field` | base 65: wide fields, and base 65 in the client | yes |
| 19 | `prs3/midout-19-wide-bench` | the wide bench | yes (timing, behind `midout-bench`) |
| 20 | `prs3/midout-20-audit-extras` | the long card-only audits, compiled in `just lint`; can be declined | tests only |

Order: the wire before the server, the development server before the client mode (the mode's tests start it), base
65 last; 08 needs only 01, 09–11 only 01, 02 and 08, 15 only 09 and 11 (`00-series-overview.md`).

**The files at `dd8d9188`:**

| file | lines | what |
|---|---|---|
| `common/src/midout/mod.rs` | 219 | module map; the three test tiers; the operator's notes for the server tables |
| `common/src/midout/coord.rs` | 687 | the work unit: coordinate, quantum, field ↔ fixed digits, `n_count`, membership; `CLIENT_BASES` |
| `common/src/midout/cpu.rs` | 1,610 | the exact CPU reference: shape, certificates, parents, slice join, prefilter, brute-force predicates |
| `common/src/midout/arith.rs` | 138 | 384-bit arithmetic and nice-ness for the reference (re-implemented on purpose) |
| `common/src/midout/mask.rs` | 75 | digit masks generic over `u64` / `u128` |
| `common/src/midout/gpu.rs` | 5,628 | base-64 device path: kernels (`kernels`, `prep`, `post`, `dtops`), driver `GpuJoin`, `search_field`, tests |
| `common/src/midout/gpu_wide.rs` | 6,306 | two-word-mask device path for bases 65–70 (and small bases in tests), its own check kernel |
| `common/src/midout/audit.rs` | 911 | parity sweep and fault injection (tests only) |
| `common/src/midout/route.rs` | 180 | one entry point per base for the client mode, with telemetry |
| `common/src/midout/wire.rs` | 487 | the mode's endpoints, typed claim, submission and reply, their answers; the ordinary-route guard |
| `common/src/midout/validate.rs` | 681 | the server's reading of a submission: the body, and its checks against the claim's field |
| `common/src/db_util/midout.rs` | 960 | the midout tables: insertion, the claim, the submit transaction |
| `common/src/db_util/midout_jobs.rs` | 696 | the jobs' midout pass: progress, credit, the totals, findings reported once |
| `common/src/db_util/cache.rs`, `job_state.rs`, `mod.rs` | +17, +16, +6 | `--full` re-adds the midout credit under its cursor's lock; the safety margin made shared |
| `api/src/midout.rs` | 1,495 | `GET /claim/midout`, `POST /submit/midout`, their log lines (capped); the API tests |
| `api/src/main.rs`, `helpers.rs`, `field_queue.rs` | +9/−2, +20, +3 | the routes mounted and listed; 409 and 413 helpers; a test lock shared with the old queue's test |
| `jobs/src/main.rs` | +151/−16 | the skip of midout bases and the midout pass |
| `schema/migrations/2026-12-02_midout.sql`, `schema/schema.sql` | 234, +83 | the six tables, applied by hand; `schema.sql` to match |
| `scripts/insert_midout_fields.rs` | 119 | inserts a base's fields and chunks |
| `web/index.html` | +69/−29 | the completion chart draws midout chunks; the nice-only charts add the midout credit |
| `common/tests/midout_queries.rs`, `midout_insert_and_jobs.rs`, `jobs/tests/midout_pass.rs` | 411, 1,063, 574 | the server's database tests (§8) |
| `common/src/cubecl_join.rs` | +2/−2 | two constants (`CHECK_CUBES`, `RAN_WORDS`) made `pub(crate)` so the check's grid and account are shared, not copied |
| `common/src/client_api_async.rs` | +147/−4 | the mode's claim and submit with their retries; the ordinary claim refuses a coordinate-space field |
| `common/src/lib.rs`, `Cargo.toml` | +1, +19 | `pub mod midout`; features `midout-bench`, `midout-box-tests`, `midout-fault` |
| `common/examples/midout_bench.rs`, `midout_wide_bench.rs`, `support/args.rs` | 314, 300, 145 | whole-field timing (feature `midout-bench`); one option reader for the three examples |
| `common/examples/midout_fields.rs` | 88 | a work list of fields for the development server |
| `client/src/midout_route.rs`, `midout_route/tests.rs`, `tests/local_api.rs` | 979, 1,220, 911 | the mode: options, the loop, guards, stop on a signal, panic hook; its tests; the loop against a local API (§8) |
| `client/src/main.rs`, `bench.rs`, `Cargo.toml`; `README.md`; `CHANGELOG.md` | +90/−11, +7/−6, +11/−1; +6; +6 | the mode on the command line (`ClientMode`); `libc` and `signal-hook-registry` for the stop; the README's lines on it; one line per change |
| `scripts/midout_coordinator.py` | 591 | the development server (standard library, 127.0.0.1; durable records, a lock, the proposal's checks) |
| `scripts/midout_audit.py` | 206 | checks a development server's state directory against its work list |
| `scripts/wgsl-lint.py`, `.github/workflows/gpu-parity.yml`, `justfile` | +45/−19, +55/−11, +3 | the lint reads the middle-out kernels' base and comptime values; CI's lint step dumps and requires them; the Metal job's 45 minutes; `just lint` compiles the `midout-box-tests` tests |

**Run it on one machine** (the `gpu` feature set, as a GPU release; `auto` takes CUDA where it starts, else the wgpu
device):

```sh
cargo build --release -p nice_client --features gpu
cargo build --release -p nice_common --example midout_fields
target/release/examples/midout_fields --base 64 --spread 12 > work.json
python3 scripts/midout_coordinator.py --worklist work.json --state ./mo-state --port 8471
target/release/nice_client midout --api-base http://127.0.0.1:8471 --repeat --username NAME
python3 scripts/midout_audit.py --worklist work.json --state ./mo-state
```

Records land in `mo-state/claims.jsonl` and `mo-state/submissions.jsonl`; `GET /status` gives counts. The timing
bench: `cargo build --release -p nice_common --features cubecl-cuda,midout-bench --example midout_bench`, then
`midout_bench --cuda --fields 13107,77777` (sampled check on by default). Tier (b) tests on a software device:
`cargo test --release --features cubecl -p nice_common -- --ignored cubecl_midout`.

**With the server instead of the development server** (each step as the build ran it on 2026-12-02, against a
database built from main's `schema.sql`):

```sh
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f schema/migrations/2026-12-02_midout.sql
DATABASE_URL=… ROCKET_ADDRESS=127.0.0.1 ROCKET_PORT=18500 target/release/nice_api
DATABASE_URL=… target/release/nice_jobs                     # before any insertion; then as scheduled, or --full
DATABASE_URL=… rust-script scripts/insert_midout_fields.rs --base 64
target/release/nice_client midout --api-base http://127.0.0.1:18500 --repeat --username NAME
```

The server's tests (as the operator's notes say since `f5a82640`): on a scratch PostgreSQL built from
`schema/schema.sql`, `NICE_TEST_DATABASE_URL=postgres://… cargo test --release --workspace`, then `cargo test
--release -p nice_common --features database --test '*'` (they truncate and reset what they use; without the
variable they say they skip and pass). The client's tests on a local stack
(`client/src/midout_route/tests/local_api.rs`) also need the five `NICE_TEST_MIDOUT_*` variables that file names.

**Terms.** *Slice*: every n sharing digits 4–8. *Unit*: digit 9 (`d`). *Top*: a lead value and unit, i.e. the prefix
n div 64^4 under a slice, with its certified digit mask. *Bottom*: n mod 64^10. *Parent*: a depth-9 bottom (digits
0–8). *Child*: a parent plus a unit digit. *Class*: residue mod 63. *Job*: (class, unit), one cube. *Probe*: a top
run against a job's children. *Chunk*: 64 consecutive children of a class. *Record*: one nonzero 64-pair word.
*Survivor*: a (top, child) pair with disjoint masks and compatible classes. *Quantum*: the smallest field, 2^57 n at
base 64. *Coordinate*: the renumbering v of n that makes fields ranges. *Admissible n*: n whose residue mod b − 1
can be a nice number's. *Canon*: a field's first accepted submission. *Check*: any later one.

**For the long version** (all under `~/projects/nice/scratchpad/2026-10-research-program/`): in `G2/`, `RESULTS.md`
(the original design and its costs), `REVIEW.md` (its first review), `BUILD-NOTES.md` (the build), `AUDIT-MO.md`
(the first soundness audit), `fs/REVIEW.md` (the field structure), `MODE-NOTES.md` (the client mode),
`BUILD-NOTES-WIDE.md` and `WIDE2-NOTES.md` (bases above 64), `CLEAN-NOTES.md` (the cleanup), `MAINTAINABILITY.md`,
`PR-PLAN.md`, `PR12-REVIEW.md`, `CARRYBACK-NOTES.md` (the proposed pull requests, their review and its fixes);
`MODE2/` (the mode's review and fixes); `B65/` (base 65 on the RTX 3060, the wide path's changes since 2026-11-27,
their review, the per-lane counts, the pause between groups); `LINT/NOTES.md`; `AUD2/` (the audit of 2026-11-29, its
fixes, their review, brute force at bases 64 and 65); `G2/PROPOSAL-B.md`, `G2/BUILD-B.md` and `G2/BUILD/` (the
server's specification, plan and build notes, its reviews and soundness pass, the card runs); `G2/PRS/` (the cut for
review: `STATE.md`, the drafted bodies); `G2/WINDOW4-PLAN.md` and `G2/BUILD/NOTES-W4.md` (the 64-lane run of 2026-12-03 and its record); and `EXPERIMENTS.md` for every
number with its raw data.

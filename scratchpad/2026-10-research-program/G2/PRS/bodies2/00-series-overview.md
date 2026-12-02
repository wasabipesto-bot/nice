## The middle-out series: an overview

**The mode.** A middle-out field is a range of a per-base coordinate that fixes a few middle digits of n
(digits 5–7 at base 64) instead of a range of n. The device search pairs a top and a bottom of each n, so it can stay
inside such a field; one base-64 field (2^57 numbers) took ⟨p3r13: seconds⟩ on an RTX 3060. The client gets a
`midout` mode, the API two endpoints, the jobs a pass for progress and credit.

**Order (20 stacked pull requests).**
- Coordinate and reference: 01 the field coordinate, 02 the exact CPU reference.
- Base 64 on the device: 03 tops, 04 one slice, 05 whole fields with shared parents, 06 the kernels' WGSL lint
  in CI, 07 the base-64 bench.
- Wire: 08 the types of the two endpoints.
- Server: 09 tables and queries, 10 endpoints, 11 jobs.
- Client: 12 a development server, 13 the client mode.
- Operator's side: 14 the insertion script and the operator's notes.
- Site: 15 progress and credit on the site.
- Base 65: 16 the wide device path on one slice, 17 its WGSL lint, 18 wide fields and base 65 in the client,
  19 the wide bench.
- Long audits: 20 the card-only audits and memory tests, compiled in `just lint`; it can be declined.

**Read independently.** 08 needs only 01; 09–11 only 01, 02 and 08; 15 only 09 and 11. Each device piece
(03–07, 16–19) builds on the one before.

**What ran where** (Linux x86_64, RTX 3060, unless named). Every branch: lint, the default members' tests,
the GPU library's tests, both client builds. Device tests through CUDA and Vulkan: 03–07, 16–20. Database tests
(`--workspace`, PostgreSQL; CI has none): 09–15. The real client against the real API on real fields: 13, 14,
18. The parity workflow's macOS step on an Apple M4 (macOS 27.2): 07, 20. ⟨Check against the runs.⟩

**Not run anywhere:** 64 lanes (requested on the maintainer's RX 9070 XT);
the fork's parity workflow on these branches (it runs when they are pushed); CubeCL's MSL compiler
(`cubecl-metal`); execution on Windows.

**A merge must not:** apply `schema/migrations/2026-12-02_midout.sql` to production before the schema has been
reviewed; insert fields (`scripts/insert_midout_fields.rs`) before the field definition is agreed (bases 64 and
65 also accept the (4, 9, 6) coordinate `K9` because that choice is still open).

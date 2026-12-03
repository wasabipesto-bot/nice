## The middle-out series: an overview

**The mode.** A middle-out field fixes a few middle digits of n (digits 5–7 at base 64) instead of being a
range of n. The device search pairs a top and a bottom of each n, so it stays inside a field; a base-64 field (2^57 numbers) takes about a minute on an RTX 3060. The client gets a
`midout` mode, the API two endpoints, the jobs a pass for progress and credit.

**Order (20 stacked pull requests).**
- Coordinate and reference: 01 coordinate, 02 exact CPU reference.
- Base 64 on the device: 03 tops, 04 one slice, 05 whole fields with shared parents, 06 WGSL lint
  in CI, 07 bench.
- Wire: 08 the types of the two endpoints.
- Server: 09 tables and queries, 10 endpoints, 11 jobs.
- Client: 12 a development server, 13 the client mode.
- Operator's side: 14 the insertion script and operator's notes.
- Site: 15 progress and credit.
- Base 65: 16 the wide device path on one slice, 17 its WGSL lint, 18 wide fields and base 65 in the client,
  19 its bench.
- Long audits: 20 card-only audits and memory tests, compiled in `just lint`; declinable.

**Read independently.** 08 needs only 01; 09–11 only 01, 02 and 08; 15 only 09 and 11. Each device piece
(03–07, 16–19) builds on the one before.

**What ran where** (Linux x86_64, RTX 3060, unless named). Every branch: lint, default-member tests,
GPU-library tests, both client builds. Device tests through CUDA and Vulkan: 03–07, 16–20. Database tests
(`--workspace`, PostgreSQL; CI has none): 09–15. Real client, API and fields: 13, 14,
18. Apple M4 (macOS 27.2, WGSL): the parity workflow's macOS tests at 07 and 20; real fields at 13 and 18, equal
to the RTX 3060's. AMD RX 9070 XT (Mesa RADV, Vulkan through wgpu, 64 lanes), with the series' final tree: the
device tests named at 04, 05, 16 and 18, both benches (07, 19), and the real client (13) exchanging checks with an
RTX 3060 through one API, 20 of 20 agreeing. Stopped mid-field (13 times per runtime), the client ends by the
signal; after a normal end NVIDIA's Vulkan driver may crash at exit (139), as with `main`'s client; on RADV a
normal end gave 0.

The fork's parity workflow (lavapipe on Linux, Metal on macOS) passed in both jobs on nine of the ten device
branches, the last among them; on 19 its Metal job never got a runner.

**Not run anywhere:** CubeCL's MSL compiler (`cubecl-metal`); execution on Windows.

**A merge must not:** apply `schema/migrations/2026-12-02_midout.sql` to production before the schema has been
reviewed; insert fields (`scripts/insert_midout_fields.rs`) before the field definition is agreed (bases 64 and
65 also accept the (4, 9, 6) coordinate `K9` because that choice is still open).

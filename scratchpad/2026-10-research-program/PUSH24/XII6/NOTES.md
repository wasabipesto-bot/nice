# XII-6 notes: a compiled exact bridge for conjecture 12, measured (2026-12-13, 14:07–14:45 UTC, ivory)

Files: `SKETCH.md` (scheme and digit derivations), `bridge.c` (single file, `cc -O2`, libc only; `Makefile`),
`run.sh` (restartable chunks), `merge_check.py` (merge and verify), `timing.sh`, `wordcheck.py`, `val/` (all
validation and timing outputs). `bridge_v1.c` is the unoptimised first version, kept for the timing comparison.

## Scheme, and why it is exact

Per base (b ≢ 1 mod 5, m = b − 1, L = ⌈b/5⌉, h = ⌈L/2⌉): a pair a ≠ c with K(a) + J(c) ≥ L has one end ≥ h.
**Pass 1** sieves every digit at cut h on both ends; survivors get their exact end from the definitional
recurrences (C12's carry sequences and long division, in `__int128`, own code). **Pass 2** (only when pass 1 left
a digit with end ≥ h on one side, 5–9 % of bases) re-sieves the other side at L − (max end found), so every possible
partner is listed with its exact end. All pairs with K(a) + J(c) ≥ L are then printed, every word [a]^u [c]^v with
u ≤ K(a), v ≤ J(c), u + v = L goes through the digit-sum congruence, and the survivors get an exact full-digit
check of n² and n³ (m·n = a b^L − (a − c) b^v − c is a sparse polynomial in b, so every digit of n², n³ comes from
one `__int128` carry recurrence with a built-in self-check that the expansion terminates).

The sieve **discards a digit only on an exhibited collision** of two digit values inside the window (square–cube via
the inverse of the square progression, or square–square by its period); a collision among the first E₀ digits
proves end < E₀. The only thing that could make a discard wrong is a wrong closed form for a digit; the forms are
re-derived in `SKETCH.md` (b ≡ 1 mod m turns b^{±k} mod m³ into a quadratic in k) and tested below against the
definitional digits. Output per base: `E` (digits with end ≥ h, exact), `P` (end-passing pairs with K, J), `W`
(words through the congruence, `not`/`NICE`), `S` (counts, cuts, survivors, FNV-1a checksum of E/P/W + counts).

## Validation (all passed; every comparison is byte-for-byte)

| test | scope | result |
|---|---|---|
| closed-form digits vs definitional recurrences (`digtest`) | every digit × 60 positions (both ends, square and cube) of 11 bases 101–9,998; every digit × 30–40 positions of b = 65,537 and 100,002; 300 random digits × 400 positions at b = 10⁵, 10⁶, 4·10⁶, 7,940,197, 8·10⁶, 2²⁵ | 0 mismatches in 2.7·10⁷ values |
| sieve soundness (`sievetest`: every digit, sieve decision vs exact end) | every digit of every base 101–3,000 at cuts m/10, 3m/40, m/16, m/30 (4.5·10⁶ digits each); every digit of b = 99,532 (m/30), 100,002–100,003 (m/10), 199,998–199,999 (m/16) | 0 false discards |
| `E` lines at ⌈3m/40⌉ vs XII5's Python enumeration (`enum` mode) | every base 101–30,001 | identical, 34,811 lines |
| production `run` vs `brute` (exact ends of every digit, same pair/word logic) | every base 101–4,200; bases 12005, 13305, 14469, 15957, 17637, 19205, 19973, 19997, 99532 | identical (171,274 lines + samples) |
| words through the congruence vs `halfblock` CAND lines (C12) | every base 101–20,000 | identical, 11,403 words; none nice |
| exact word check vs Python big integers (`wordcheck.py`) | 298 random words, b ≤ 60,000, all 2L + 3L digits | 0 mismatches; 69 in base 10 reported NICE |
| cut-independence | 100,000–100,999 at cuts h (two-pass), 3m/40, m/16 | identical canonical outputs |
| `merge_check.py` | recomputes every checksum; a one-digit corruption of one `P` line | VERIFIED on real outputs, FAILED on the corrupted one |

**Re-verification 101–100,000 (second implementation of C12's search):** see the addendum at the end.

## Timing (this host: AMD EPYC-Rome, 2.5 GHz, shared, `nice -n 19`; process CPU time, single thread)

Single bases (`timing.sh` → `val/timing_h.out`, six bases per size; ns per digit-end = time / 2m):

| b | s per base (range of 6) | ns/digit-end | probes/digit-end |
|---|---|---|---|
| 10⁵ | 0.024–0.043 | 113–171 | 7.5–10 |
| 2·10⁵ | 0.054–0.077 | 120–187 | 8–18 |
| 5·10⁵ | 0.13–0.19 | 125–172 | 7.4–10.4 |
| 10⁶ | 0.24–0.36 | 118–179 | 7–10.9 |
| 2·10⁶ | 0.46–0.64 | 115–159 | 8–11.9 |
| 4·10⁶ | 0.96–1.35 | 119–169 | 7.5–11.6 |
| 8·10⁶ | 1.89–2.49 | 118–155 | 7–10.5 |

Contiguous blocks (real mix including pass-2 bases; three blocks ran concurrently): 100,000–101,999: 45.6 s for
1,600 bases (28.5 ms/base); 1,000,000–1,000,249: 57.5 s for 200 (0.287 s); 8,000,000–8,000,029: 58.2 s for 24
(2.43 s). **Per-base cost T(b) = k·b with k = 2.82, 2.87, 3.03·10⁻⁷ s: exponent 1.017 per base**, so the total
over a range is ∝ B_hi² − B_lo² (not b^2.5: the work per digit is constant, ≈ 1/α probes). Memory: 72 MB at 8·10⁶.

**Estimate** (Σ over b ≢ 1 mod 5 of k·b, k interpolated; extrapolated from the measured blocks):

| range | this host, core-hours | M4-class core (≈ 3× faster, earlier measurement, not re-measured) |
|---|---|---|
| 10⁵ … 10⁶ | **31** | ≈ 10 |
| 10⁶ … 8·10⁶ | **2,070** (2,040 to B₁ = 7,940,196) | ≈ 690 |
| 10⁵ … 8·10⁶ | **2,100** | ≈ 700 |

Error: ±20 % (host contention: concurrent processes on a shared host; per-base spread ±25 % from the factor
structure of m; the pass-2 fraction is inside the block averages). The XII5 guess of 1–4·10³ core-hours was right;
the measured speed-up over Python is ≈ 50×. Wall time for 10⁵…8·10⁶: the M4's 4 performance + 6 efficiency cores
are perhaps 6 "M4 core" equivalents → ≈ 5 days; to 10⁶: ≈ 2 h on the M4, ≈ 10 h on ivory at 3 threads.

**Where the time goes (b = 10⁶):** pass-1 probe loop ≈ 85 %, the per-base gcd/inverse tables ≈ 10 %, pass 2 a few %
on average (it doubles the cost of the 5–9 % of bases that have an end ≥ h), exact ends and words < 1 %.

**Optimisations tried (single base b = 1,000,002, ns/digit-end):** v1 249–300 → incremental cube phases in x by
finite differences (no 128-bit division per digit): no measurable change (≈ 265; setup was not the bottleneck) →
one 32-bit extended Euclid instead of gcd + inverse, and no 128-bit modulo per probe: 215 → a single candidate
square value per probe (the square digit is A + [A ≥ T], so the inverse is one comparison): 163 → per-base tables of
inv(x²) by Montgomery batch inversion over the units (one Euclid per base) and one Euclid per non-unit: **116**.
Total 2.1–2.6×. `-O3`: nothing. **Cut:** two-pass at h is best (100,000–100,999: 22.7 s) against one pass at 3m/40
(25.7 s, still needs pass 2 in 40 bases) and at m/16 (28.1 s, never needs it). Residue conditions on the first
positions are not a separate win: each probe already tests one cube digit against the whole square window, and a
digit dies after ≈ m/E₀ probes; I see no cheaper proved condition. Not tried: interleaving several digits per loop
for ILP, a GPU port (the loop is pure 64-bit integer work, embarrassingly parallel over digits and bases).

## What a completed bridge would and would not prove

- **Would:** together with C12 (every base ≤ 10⁵) and the reduction (proved), "conjecture 12 holds in every base
  ≤ B_hi" — unconditionally, independent of the classification lemma.
- **Would not:** anything above B_hi. It closes the range up to B₁ for a full proof only if (i) the classification
  lemma of `XII5/PROOF.md` is correct (not yet independently checked; its B₁ = 7,940,196 for α = 3/40 may move if the
  check changes a constant), and (ii) every class it names is closed above B₁ — the G3 core, G4′, G9/G9″, G8, the
  other small-g classes and the mixed pairs are open (`XII2/ROADMAP4.md`). Until both hold, 2,000 core-hours buy only a
  larger verified range.

## Recommendation

Run **to 10⁶ now**: 31 core-hours here, ≈ 10 M4 core-hours (≈ 2 h on the M4 when it is free on ≈ 12-16, or ≈ 10 h on
ivory at 3 threads). It gives "every base ≤ 10⁶" by a second implementation (shares only the definitions with
C12's `halfblock.c`). Hold the run to B₁ (≈ 700 M4 core-hours, ≈ 5 days of the M4) until the classification lemma
is checked and its B₁ is final; it is affordable, but only worth it as part of a proof.

## Command lines (any Unix with a C compiler; outputs are machine-independent text)

    cc -O2 -o bridge bridge.c                       # or: make
    nohup nice -n 19 ./run.sh 100001 400001 5000 &   # one process per range; start one per core on disjoint ranges
    nohup nice -n 19 ./run.sh 400001 600001 5000 &   # (cost per base ∝ b: give later ranges fewer bases)
    ...
    python3 -I merge_check.py 100001 1000001 out/b_*.out    # exit 0 and "VERIFIED" iff complete and consistent

Balanced split of [lo, hi) into k ranges: boundaries at √(lo² + i(hi² − lo²)/k). `run.sh` is restartable (a chunk is
complete iff its last line is `DONE lo hi`). One base: `./bridge run b b+1`; timing: `./bridge time b`.

## Addendum: re-verification 20,001–100,000

14:31–14:38 UTC, three processes (≈ 0.3 core-hours, as the model predicts). `merge_check.py 20001 100001` VERIFIED:
64,000 bases, 3,598 with a pass 2, 2,872 end-passing pairs, 67 words through the congruence, none nice. With
101–20,000 above: **every base 101–100,000 re-checked by this second implementation; its 11,470 words through the
congruence are byte-identical to all of C12's CAND lines (b > 100); no nice two-run root.** So the C12 range no longer
rests on one program (the two share only the definitions of J, K and the congruence).

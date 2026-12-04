# Your key-major join and our middle-out join: the same design, and where it stands (2026-12-04)

A separate note from `FOR-DAN.md` (which is about the conjectures). Written after reading your commits of
2026-12-02 at `68f8d8c` (`attack/key-major-join`, `attack/key-major-gpu`, `attack/gpu-ceiling`). Nothing of
yours was built or run. Our side is a client mode and a server side that are built and tested but not yet
published by the maintainer; the design document is `scratchpad/2026-11-midout-design/DESIGN.md` on the
`research-program` branch of `wasabipesto-bot/nice`. Full comparison with line references:
`scratchpad/2026-11-external/dan-1204-REVIEW.md`.

**1. It is the same join, found independently.** Key digits 4–8, the digit-8 parent sharing, the affine last
bottom digit and the digit-sum class pairing are identical. You run the shape (9, 9); we run (9, 10), the one your
frontier ranks best and your port cannot form (key above 2³¹).

**2. How (9, 10) runs with 32-bit keys.** The sixth shared digit is not part of the key: it is a unit digit d
inside the job. Depth-9 parents are built per key; a parent's children for digit 9 are affine in d and are made
inside the pairing kernel by two additions, never stored. That keeps words full where your CPU (9, 10, 3) fell to
5 % block fill.

**3. Your sampled frontier agrees with our exact counts.** At base 62, shape (9, 10): pairs per admissible n
4.18×10⁻³ (yours, sampled) against 3.9×10⁻³ (ours, exact); survivors 3.78×10⁻⁶ against 3.3×10⁻⁶.

**4. Measured, base 64, per admissible n** (8/63 of all n):

| device | production client | middle-out | ratio |
|---|---|---|---|
| RX 9070 XT (Vulkan) | 4.76 fs | **0.963 fs** (17.6 s per 2⁵⁷ n) | ×4.8–4.9 |
| Apple M4 (Metal) | 50.2 fs | 12.8 fs | ×3.9 |

Your port on an M4 at base 62 is 48.3 fs per admissible n (from your 6.3×10¹⁴ n/s); at equal base ours is about
×2.1–2.5 faster [estimate: base 62 costs 1.5–1.8× base 64 per admissible n].

**5. Under your ceiling.** Your realistic cost model applied to our counts predicts 0.47 fs per admissible n; we
measure 0.963. The gap is not shape: only 60.5 % of lane slots do work, because chunks skipped by the common-mask
test keep their lanes. Three attempts to close it measured below ×1 on this card (wider words ×0.73, shared loads
×0.85) or ×1.18 at best. A perfect skip would be worth ×1.99, which is the 2× you concede.

**6. One idea of yours we have not priced on a card:** four-Russians tables over tops with children probing (your
CPU orientation). It needs the same bytes per pair as ours (about 1), fills every lane, and puts about 118 KB of
tables per job outside shared memory. Unmeasured; at most ×1.25 per field by count.

**7. What a production version needs that yours lists as missing** exists here: a work-unit coordinate (fields
of 2⁵⁷ n with digits 5–7 fixed at base 64), exact handling of the range ends at base 65, per-field accounts with
two conservation laws, and a sampled CPU re-check of every field.

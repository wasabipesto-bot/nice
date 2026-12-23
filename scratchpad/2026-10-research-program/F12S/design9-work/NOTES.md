# Design round 9: working notes

- eventeo `~/research/f12s-design9/` (src, build, logs, compile.sh wrapper: lock, nice -n 19, timeout 120,
  LEAN_PATH read-only on f12s-r6/build and f12s-layeri/build; `lean-toolchain` copied from f12s-r6).
- Compiles 20:29–20:37 UTC: R9Defs, R9Layer, R9Final, R9Probe, R9ReqN all exit 0 in their last versions; three
  earlier exits non-zero (toolchain file, `open F12S.R8`, a comment swallowing `:`), fixed.
- Probe `tl2.py` (copy here; eventeo `probe/`, 20:34 UTC, < 2 s, floating point): the sketch's C2, W5, W6
  reproduce TL §2's table (origin 11,667 vs 11,666; C 885 vs 886; (5) 6,776 vs 6,777; μ 4,006 / 8,884 / 9,978 /
  10,037 vs 4,004 / 8,884 / 9,977 / 10,037 ppm).
- Counterexamples behind the changes to `zero9`: (L, n, t, y) = (4, −1, 1, 8): 64·1 − 64 = 0, gcd(4, −1) = 1, L ≠ 1;
  (1, 0, 0, 1): 0 + 0 = 0, gcd(1, 0) = 1, n ≠ −c².
- The round-8 cut (a) for `c12_67` is wrong (DESIGN-ROUND9 §1.3).

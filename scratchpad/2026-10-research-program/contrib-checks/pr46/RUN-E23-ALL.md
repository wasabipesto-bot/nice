# The row b − 1 = 2^e at e = 23: an all-digit exhaustive check of the end bound

Recorded by the research coordinator (2026-12-15; started 16:51 UTC, output read 17:41 UTC). This exponent is
outside pull request 46's claim (e ≥ 24). The referees' runs had checked the end bound at e = 23 only for the
digits with 4 ∤ x; the published record then covered the digits with 4 | x by an inference from the contribution's
§1. This run replaces that inference by a computation.

Program: referee B's own (`contrib-checks/pr46/B/`, `ends3.c`: exact ends J(x), K(x), capped at E = ⌈m/10⌉, for
EVERY digit of base 2^e + 1, all residues of x modulo 4; checked by that referee against exact long division for
every digit at e = 4–11). Run by the coordinator, unchanged, as `./ends3 23`:

    SUMMARY e=23 m=8388608 E=838861 x in [1,8388608) skip4=0 digits=8388607 longJ=0 longK=0
    maxJ<E=524299 (x=4194302, 0.06250 m) maxK<E=524291 (x=2692812, 0.06250 m)

So at e = 23 (b = 8,388,609) every low and high end of every digit 1 ≤ x < m is below ⌈m/10⌉ (the longest are
about m/16), and base 8,388,609 has no nice two-run number. With the verification of every base ≤ 1,000,000
(e ≤ 19), referee B's all-digit runs at e = 20, 21, 22, and the contribution for e ≥ 24, the row b − 1 = 2^e is
settled for every e.

# A second kernel for our Lean proofs, round 2: four more targets (2026-12-21)

**Recorded by the director on 2026-12-21 07:26 UTC from the replay agent's returned text** (the harness declined the agent's own
write of this file; see the header of `REPORT.md`). Times are from `date -u` on eventeo, 07:16–07:26 UTC; same
tools and checks as round 1 (`REPORT.md`), on 4 threads. Nothing was rebuilt; no package was missing on eventeo.

| theorem | verdict | axioms | nanoda time | peak memory | statement against the package's claim |
|---|---|---|---|---|---|
| `F12S.conj12_of_remaining11` (the package after round INT10) | accepted | the three standard | 38 s | 409 MiB | matches: `Remaining11 → Niceness.conj12`, 20 fields (a derivation from hypotheses, not a proof of conjecture 12) |
| `MixedLedger` alone (its 591 `decide +kernel` proofs) | accepted | `propext`, `Quot.sound` | 18.6 s (67 s of CPU) | 134 MiB | not applicable |
| `F5C.conj5_holds` | accepted | the three standard | 15 s | 249 MiB | matches: `Niceness.conj5` |
| `DigitSum.digit_sum_local_limit_pow2_best` | accepted | the three standard | 27 s | 474 MiB | matches the source and its notes |
| `Edge.LLN` | accepted | the three standard | 16 s | 352 MiB | matches the source |
| `Edge.E1` | accepted | the three standard | 15 s | 320 MiB | matches the source |

For comparison, Lean itself needed 135 s and 9.4 GiB to compile `MixedLedger`. Every declaration an export shares
with Dan Stoyell's pinned statements file is identical.

With round 1, the independent checker has accepted the main theorem of every Lean package cited on the public
page `RESULTS.md`, except the full `Conj6Full.conj6constructive` (52.6 GB of compiled files; its reduction theorem
was replayed). This sentence is the director's reading of the two reports, not the agent's. Not checked
separately: that the names the page cites for the packages `F12` and `F12C` (`F12.conj12_prime`,
`F12C.conj12_ge`) are the main theorems replayed in round 1, and whether `F12S.propV_holds` lies in the closure of
the conjecture 12 package's main theorem.

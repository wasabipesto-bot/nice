# Notes of builder 3, round 15 of `conj12s` (a Lean check of the assembly of a written proof from hypotheses, not a Lean proof of conjecture 12)

Hold file on eventeo: `~/research/keep-up.f12s-r15-b3` (created 2026-12-25 00:51 UTC).


## Adapted legs (written 2026-12-25 00:57 UTC; all five DONE)

Each file: the stub's header replaced by a "PROVED leg" header, the placeholder replaced by the proof, helper
lemmas above the statement; `diff` against `sketch/round15/` removes only the header lines and the placeholder
line (statement, imports, namespace and `open` lines untouched). No added import, no `set_option`, none of
admit/axiom/native_decide/opaque/implemented_by/extern/unsafe; the placeholder's keyword occurs nowhere. Compiled
through `compile.sh` with `EXIT 0`; source on ivory and on eventeo have the same sha256 (checked after the compiles).

| leg | file | lines (wc -l) | compile wall (compile.sh) | sha256 | note |
|---|---|---|---|---|---|
| V2 | R15V2Arc.lean | 224 | 6.7 s | db5ba6b06abbfca3a8dc1e71f2a2628fda1fed5d95978ea92dbb472c37446b0e | DONE; period one with `m = 3·2^24·T`; helpers `v2_*41`; 4 deprecation warnings (`if_pos`/`if_neg`, as in the model) |
| V1 | R15V1Shape.lean | 168 | 26.4 s | 4ccbee25e07048c902e0c4ac7652893ec1a27fb387fd5995b31ad0a9111953af | DONE; helpers `v1b_mod3`, `v1b_core` |
| F1b | R15F1Tested.lean | 86 | 4.7 s | d94d39f3b618d5180d29a3dd8cf5348d8110c5af213455010e4a13884e7de60c | DONE; helpers `f1b_E`, `f1b_mbig`, `f1b_row` |
| S2 | R15S2Seg.lean | 85 | 6.4 s | 72514ee358244cb49ca8cbb846f7ca44a7b7cb901cb322fe2b5b2140256af2db | DONE; no helper |
| S1 | R15S1Seg.lean | 91 | 6.6 s | 1c45af937bbb41fcf24fc602224478098a69ce22830d9fbf38e6e68f92131018 | DONE; no helper |

## Copies (2026-12-25 00:51 UTC)

All 33 `runs/` and `sketch/round15/` entries of `design15-work/SHA256SUMS` checked OK with `sha256sum -c`; copied (cp -p) into `src/`:
R15N1bCore, R15N1bTab, R15V2T58 (from design15-work/runs/); R15Defs, R15Local (byte for byte, first line kept), R15F3Short, R15F4Int,
R15F8Half, R15F9Half, R15F9Field, R15Check, R15Dump, R15Axioms (from sketch/round15/); also my stubs R15S1Seg, R15S2Seg, R15F1Tested,
R15V1Shape, R15V2Arc, R15W0Digits, R15W1Three. Not compiled.

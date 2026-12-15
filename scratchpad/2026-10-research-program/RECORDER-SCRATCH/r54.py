import sys, pathlib
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def rep(p, old, new):
    t = files.get(p) or (R/p).read_text()
    assert t.count(old) == 1, (p, old[:70], t.count(old))
    files[p] = t.replace(old, new)
SRC = "`REVERIFY/2026-12-15-conj8-9-recount.md`, `REVERIFY/c89/`"
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
CUBE2 = f"""## CUBE.2 Conjecture 9: an independent recount by separate code; lower bound and candidate tiling in full, upper bound supported by random samples (3.2 %); no disagreement (2026-12-15, to 09:18 UTC; eventeo; {SRC})

- **Code:** written from the pinned Lean definitions without reading this program's counting code; only the
  published output (per-chunk `C` lines, hit lists) was read. 9.03 core-hours over two verifiers (shared with C8.2).
- **Record:** S = 97 + 1,743 + 509 = 2,349 against ΣE₃ = 2,338.16 (N₃, β₃, E₃ agree to the last digit); the pinned
  `conj9` (bases 27, 28, 30) holds iff 2,105 ≤ S ≤ 2,571.
- **Lower bound, proved independently:** all 2,349 listed hits are pandigital cubes in range, so S ≥ 2,105.
- **Candidate sets and coverage, checked independently** (`c89/tiling.py`): recomputed from the definition (base 27:
  195,528,140,641 candidates; base 28: 7,181,322,244,728; base 30: 13,808,714,635,451); the published chunk records
  tile each set exactly (183, 6,696 and 12,900 chunks; no gap, no overlap). This checks the records, not the
  computation inside each chunk.
- **Upper bound, supported by samples, not proved:** uniformly random published chunks recounted; in every one the
  hit count equals the published one and the hits equal the listed hits: base 27, 15 of 183 chunks, 8.24 % of the
  candidates, 8 = 8 hits; base 28, 213 of 6,696, 3.19 %, 45 = 45; base 30, 405 of 12,900, 3.14 %, 15 = 15; pooled
  633 chunks, 3.20 %, 68 = 68. Breaking the upper bound needs M ≥ 223 missed hits; if they were placed at random,
  the chance of seeing none in the sample is at most 0.0007 pooled (≤ 0.0008 if all in base 28, ≤ 0.0009 if all in
  base 30, ≤ 5·10⁻⁹ if all in base 27). This says nothing about an error confined to a small structured set of
  candidates that the random chunks avoid.
- **Not done:** a full independent recount (about 2 more core-hours for base 27, about 100 and 190 for bases 28
  and 30). Planned here on the M4 (plan line RC9).
- **Trust:** conjecture 9 is counted exhaustively by this program's code; the lower bound is independently proved;
  the upper bound rests on this program's own count, with the samples as support.

"""
C82 = f"""## C8.2 Conjecture 8: an independent recount by separate code; bases 24 and 26 in full, base 30 by a 1 % sample; no disagreement (2026-12-15; eventeo; {SRC})

- **Code:** written from the pinned Lean definitions without reading this program's counting code; it reproduces
  the published Q_j at bases 12 to 20.
- **Recounted in full:** base 24: 60, 2,040, 12,198, 19,780, 9,455, 1,150, 23; base 26: 91, 3,651, 25,944, 53,086,
  35,740, 7,370, 350; equal level by level, root lists equal.
- **Base 30, sampled:** 30 random chunks (1 % of the candidates), every chunk equal at every level; all 51,686
  listed base-30 roots are correct, so Q₁ ≥ 50,820. Falsifying the conjecture at base 30 would need more than 40 %
  of the level-1 roots to have been missed.
- **Not done:** base 30 beyond 1 %.
- **Trust:** counted exhaustively by this program's code; bases 24 and 26 independently recounted in full; base 30
  supported by the 1 % sample and the 40 % margin.

"""
rep(E, HDR, HDR + C82 + CUBE2)
rep(E, """- **Independent recount, interim** (2026-12-15, in progress; an interim record, not yet published): bases 24 and 26
  recounted in full by separate code written from the pinned definitions, equal level by level; base 30 sampled, equal.
""", """- **Independent recount** (2026-12-15, final: C8.2): bases 24 and 26 recounted in full by separate code written from
  the pinned definitions, equal level by level; base 30 by a 1 % sample, equal; no disagreement.
""")
rep(E, """- **Independent recount, interim** (2026-12-15, in progress; an interim record, not yet published): every listed hit
  verified by separate code; the upper bound so far supported by samples only.
""", """- **Independent recount** (2026-12-15, final: CUBE.2): every listed hit verified by separate code and the candidate
  tiling checked; the upper bound supported by random samples (3.2 % of the candidates, every hit matched), not
  recounted in full; no disagreement.
""")
T8 = "counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, C8.2): bases 24 and 26 in full, base 30 by a 1 % random sample (all equal) and a check of all 51,686 listed base-30 roots"
T9 = "counted exhaustively by this program's code; independently recounted by separate code (2026-12-15, CUBE.2): the lower bound in full (all 2,349 listed hits verified), the candidate sets and their exact tiling by the published chunks; the upper bound rests on this program's own count, supported by random recounted chunks (8.2 %, 3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched)"
P = "PUBLIC/README.md"
rep(P, "and each level to 0.6 % | count | [`C8/`](C8/) |", f"and each level to 0.6 % | count; {T8} | [`C8/`](C8/), [`REVERIFY/c89/`](REVERIFY/c89/) |")
rep(P, "| **true:** 2,349 (ratio 1.005) | count | [`CUBE/`](CUBE/) |", f"| **true:** 2,349 (ratio 1.005) | count; {T9} | [`CUBE/`](CUBE/), [`REVERIFY/c89/`](REVERIFY/c89/) |")
D = "DAN12/README.md"
rep(D, "every step of the ladder at the model's rate except the last, which is 2.1 σ low on 866 exact hits |",
    f"every step of the ladder at the model's rate except the last, which is 2.1 σ low on 866 exact hits; {T8} |")
rep(D, "rules fixed before the count, every hit re-verified |", f"rules fixed before the count, every hit re-verified; {T9} |")
rep(D, "| an independent recount by his counter would make it two implementations at these bases |",
    "| a full independent recount of the count (about 300 core-hours; planned here on the M4, RC9) |")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C8.2, CUBE.2 recorded**: independent recount of #8 (bases 24, 26 in full; 30 at 1 %) and #9 (lower bound and tiling in full; upper bound by 3.2 % samples); no disagreement.\n")
F = "DAN12/FOR-DAN.md"
rep(F, "| exhaustive count with an independent counter | a computation, not a proof object |\n| 9 |",
    f"| exhaustive count with an independent counter; {T8} | a computation, not a proof object |\n| 9 |")
rep(F, "| **true**: 2,349 against 2,338.16 expected | exhaustive count with an independent counter |",
    f"| **true**: 2,349 against 2,338.16 expected | exhaustive count with an independent counter; {T9} |")
O = "PUBLIC/OPEN.md"
rep(O, """a second code path at k = 25–27, and the witnesses and
  certificates of the other conjectures.""", """a second code path at k = 25–27, and the witnesses and
  certificates of the other conjectures. Conjectures 8 and 9 (`REVERIFY/2026-12-15-conj8-9-recount.md`): done, by
  separate code, conjecture 8 at bases 24 and 26 in full and at base 30 by a 1 % sample; conjecture 9's lower bound
  and candidate tiling in full and its upper bound by random samples (3.2 % of the candidates). Open: a full
  independent recount of conjecture 9's count (about 300 core-hours; **planned here** on the M4 after its current
  count ends) and conjecture 8 at base 30 beyond 1 %.""")
import re
t = files[O]; t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
PP = "PUBLIC/publish.py"
rep(PP, """    ("REVERIFY/c12-second", "REVERIFY/c12-second"),   # c89/: not recorded yet""",
    """    ("REVERIFY/c12-second", "REVERIFY/c12-second"),
    ("REVERIFY/2026-12-15-conj8-9-recount.md", "REVERIFY/2026-12-15-conj8-9-recount.md"), ("REVERIFY/c89", "REVERIFY/c89"),""")
PL = "PLAN-2026-12-13.md"
rep(PL, "\n\nNot to start without the user's word:", "\n| **RC9** | a full independent recount of conjecture 9's count with the verifier's code in `REVERIFY/c89/` on the M4 (inside `~/claude` only, nice 19, at most six processes, one per range) | after the base-32 count is collected (about 2026-12-16) | none (a count); if it disagrees anywhere, find out which code is right before anything else |\n\nNot to start without the user's word:")
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C8.2, CUBE.2 recorded** (recorder): independent recount of #8/#9 (`REVERIFY/2026-12-15-conj8-9-recount.md`), no disagreement; trust clauses on rows 8, 9 (both READMEs, FINDINGS); OPEN 3(e); `REVERIFY/c89/` published; plan line RC9 added.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

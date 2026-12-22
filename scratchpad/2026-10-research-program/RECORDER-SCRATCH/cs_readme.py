import sys; sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/RECORDER-SCRATCH")
from cs_lib import Doc
from cs_common import COMMON
d = Doc("PUBLIC/README.md")
for o, n, c in COMMON: assert d.t.count(o) >= 1, o[:60]; d.rep(o, n, c, n=d.t.count(o))

# conjecture 1
d.rep("**C1.1 (2026-12-16; measured: exact count, one program validated beforehand, one machine; roots re-verified by separate code; no second full count):** the base-32 count for (n, n²) is finished: ",
      "**C1.1 (2026-12-16; measured: exact count, one program validated beforehand, one machine; roots re-verified by separate code; no second full count):** the base-32 count for (n, n²): ")
d.rep("Data at one base; the conjecture (large b = 2ᵏ) stays open.", "Data at one base; the conjecture (large b = 2ᵏ) is open.")
d.rep("- **Contributed (2026-12-21):** **C1.2 (2026-12-21,", "- **Contributed:** **C1.2 (2026-12-21,")
d.rep("Nothing about the counts Q₀, Q₁; conjecture 1 stays open.", "Nothing about the counts Q₀, Q₁; conjecture 1 is open.")
# conjecture 2: Read line to the end of the section
d.rep("- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), [`FINDINGS.md`](FINDINGS.md#conjecture-2-what-the-statement-can-mean),\n  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.\n", "")
d.rep("- **Contributed (2026-12-21):** **C2.2 (2026-12-21,", "- **Contributed:** **C2.2 (2026-12-21,")
d.rep("no power saving for about b simultaneous tests (δ ≤ 2^(−k)); conjecture 2 is not reopened.\n",
      "no power saving for about b simultaneous tests (δ ≤ 2^(−k)); conjecture 2 is not reopened.\n- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), [`FINDINGS.md`](FINDINGS.md#conjecture-2-what-the-statement-can-mean),\n  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.\n")
# conjecture 3
d.rep("- **Contributed (2026-12-20):** **C3.1 (2026-12-20,", "- **Contributed:** **C3.1 (2026-12-20,")
d.rep("**Conjecture 3 stays open**: exterior distinctness", "**Conjecture 3 is open**: exterior distinctness")
d.rep("- **Contributed (2026-12-21):** **C3.2 (2026-12-21,", "- **Contributed:** **C3.2 (2026-12-21,")
d.rep("a limit of the Fourier route in the model; nothing about actual roots; C3.1 unchanged.",
      "a limit of the Fourier route in the model; nothing about actual roots; it does not affect C3.1.")
# conjecture 4
d.rep("- **Contributed (2026-12-21):** **C4.2 (contributed by Lumen,", "- **Contributed:** **C4.2 (contributed by Lumen,")
d.rep("no conflict with C4.1; the conjecture stays open.", "no conflict with C4.1; the conjecture is open.")
d.rep("- **Contributed (2026-12-21):** **C4.1 (2026-12-21,", "- **Contributed:** **C4.1 (2026-12-21,")
# conjecture 6
d.rep("- **Status:** both pinned statements are proved in Lean: the existence form `Niceness.conj6` and, since 2026-12-16,\n  the constructive form `Niceness.conj6constructive`.",
      "- **Status:** both pinned statements are proved in Lean: the existence form `Niceness.conj6` and the constructive form\n  `Niceness.conj6constructive` (2026-12-16).")
d.rep("improving the written (5/6 − o(1))·b of C6A; vacuous at small k (it says something from about k = 26 and exceeds 5/6 only from about k = 37); even k not treated. The conjecture was already settled.",
      "against the written (5/6 − o(1))·b of C6A; vacuous at small k (it says something from about k = 26 and exceeds 5/6 only from about k = 37); even k not treated. It is a constant beyond the settled conjecture.", claim=True, note="'improving' and 'already settled' are narration; the comparison with C6A is kept")
d.rep("- **What a reader must know about the constructive proof:** the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head\n  `2c578d2`),",
      "- **What a reader must know about the constructive proof:** the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, the same at head\n  `2c578d2`),")
d.rep("- **Open:** nothing for the two pinned statements. Still worth doing: an explicit program below 36,",
      "- **Open:** nothing for the two pinned statements. Worth doing: an explicit program below 36,")
# conjecture 9
d.rep("3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched). Since 2026-12-18 recounted in full by separate\n  code on another machine (CUBE.3):",
      "3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched), and recounted in full by separate code on\n  another machine (2026-12-18, CUBE.3):")
# conjecture 10: one current text
t = d.t; a = t.index("- **In writing:** c = 0.79 (any c < √(2/π)) for every k ≥ 36369 with 4 ∤ k;"); b = t.index("- **Read:** [`LEAN610/conj10/`]", a)
old = t[a:b]
c103 = old[old.index("**C10.3 (2026-12-20"):old.index("**C10.2 (2026-12-20")]
c102 = old[old.index("**C10.2 (2026-12-20"):old.index("\n- **Since 2026-12-20:**")]
c104 = old[old.index("**C10.4 (2026-12-20"):old.index("**C10.5 (2026-12-20")]
c105 = old[old.index("**C10.5 (2026-12-20"):old.index("**C10.6 (2026-12-20")]
c106 = old[old.index("**C10.6 (2026-12-20"):old.index("\n- **Since 2026-12-20 (later):**")]
c107 = old[old.index("**C10.7 (contributed"):].rstrip("\n")
n103 = c103.replace("conjecture 10's written cutoff lowered from k = 36369 to k = 353 at c = 0.79 (b = 2^k, 4 ∤ k); 353 is exactly the cutoff of this argument; nothing changes for the Lean theorem. Claim 115 (Lumen: a Lean proof of its §2) is open (`contrib/lumen/half-353/`). ",
                    "the written cutoff k = 353 at c = 0.79 (b = 2^k, 4 ∤ k); 353 is exactly the cutoff of this argument; its §2 is in Lean (C10.4) (`contrib/lumen/half-353/`). ")
assert n103 != c103
n104 = c104.replace("§§1 and 3–6 of C10.3 and its cutoff remain written", "§§1 and 3–6 of C10.3 and its cutoff are written")
assert n104 != c104
n105 = c105.replace("conjecture 10's WRITTEN cutoff lowered from k = 353 to k = 125 (b = 2^k", "conjecture 10's WRITTEN cutoff k = 125 (b = 2^k").replace("`Lift.lean` has no analytic content. Nothing changes for the Lean theorem (`contrib/lumen/cubic-cutoff/`). ", "`Lift.lean` has no analytic content (`contrib/lumen/cubic-cutoff/`). ")
assert n105.count("cutoff k = 125") == 1 and "Nothing changes" not in n105
n102 = c102.replace("asymptotic only (ineffective; no threshold may be quoted).", "asymptotic as proved there (ineffective); explicit thresholds exist only conditionally (C10.6).")
assert n102 != c102
n106 = c106.replace("C10.2's earlier ln b ≈ 1.1·10⁵ becomes ≈ 125–135 (`contrib/lumen/explicit-intervals/`).",
                    "With it C10.2's threshold is ln b ≈ 125–135; without it, ln b ≈ 1.1·10⁵ (`contrib/lumen/explicit-intervals/`).")
assert n106 != c106
n107 = c107.replace(" A refinement; the status does not change.", " A refinement of the proved statement.")
assert n107 != c107
new = ("- **In writing:** any c < √(2/π) for every k ≥ 36369 with 4 ∤ k, the probability being √(2/(πb))·(1 + o(1)); c = 0.79\n"
       "  in every residue class for every k ≥ 125 with 4 ∤ k (contributed, C10.5; 125 is exact for that argument). The Lean\n"
       "  theorem does not depend on these cutoffs.\n"
       "- **Contributed:** " + n103 + n104 + n105.rstrip() + "\n"
       "- **Contributed, general bases:** " + n102.strip() + " " + n106.strip() + " " + n107.strip() + "\n")
d.claims.append({"old": "In writing: c = 0.79 (any c < √(2/π)) for every k ≥ 36369 with 4 ∤ k; the probability is √(2/(πb))·(1 + o(1)).",
                 "new": new.split("\n- **Contributed:**")[0], "note": "the written cutoff stated as the current one (125, C10.5); the contributed items merged"})
for o_, n_ in ((c103, n103), (c104, n104), (c105, n105), (c102, n102), (c106, n106), (c107, n107)):
    d.claims.append({"old": o_.strip()[:400], "new": n_.strip()[:400], "note": "conjecture 10 contributed item"})
d.t = t[:a] + new + t[b:]; d.n += 1

# conjecture 12
d.rep("- **Every base, by size:**\n  - none with b − 1 ≥ 10⁹ (C12.63: contributed, written, each input checked twice; below);\n"
      "  - none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below);\n"
      "  - none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;\n    below);\n"
      "  - none with b − 1 ≥ 2·10¹⁷ unless b − 1 is heavy-smooth:",
      "- **Every base, by size:**\n  - none with 16,000,000 < b − 1 < 10⁹ (C12.72) and none with b − 1 ≥ 10⁹ (C12.63: contributed, written, each input checked twice; below);\n"
      "  - by other routes, each with its own label: none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below);\n"
      "    none with b − 1 ≥ 10¹⁴ (C12.53: contributed, written, each input checked twice, the logic of each synthesis by two;\n    below);\n"
      "    none with b − 1 ≥ 2·10¹⁷ unless b − 1 is heavy-smooth:", claim=True, note="the list by size leads with the present range (C12.72, C12.63); the larger thresholds are kept as other routes")
d.rep("  | d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice; in Lean since 2026-12-20 (F12S.3) |",
      "  | d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice; in Lean (F12S.3) |")
d.rep("100 random bases). Since 2026-12-16\n  every base ≤ 16,000,000 with b mod 5 ≠ 1, the others by Proposition V (next bullet).",
      "100 random bases). Every\n  base ≤ 16,000,000 with b mod 5 ≠ 1 by the exact run (C12.44), the others by Proposition V (next bullet).")
d.rep("  What it does not give: it does not settle conjecture 12 for any new base by itself: it classifies which digits can have a long end;\n"
      "  pairs of such digits, and the window between about 1.6·10⁷ and 10¹⁶, remain. Its §13 (end-length laws, the\n"
      "  general-divisor wall, Conjectures L and P) is not proved there (walls for every divisor and Theorems L and P are\n"
      "  proved since in `PUSH24/XII16/`, next sentences). The earlier uniform result (b − 1 ≥ 10^72,000, contributed)\n"
      "  is not superseded: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶.",
      "  What it does not give: by itself it settles no base: it classifies which digits can have a long end; pairs of such\n"
      "  digits, and the bases between about 1.6·10⁷ and 10¹⁶, are handled by the contributed results below. Its §13 (end-length\n"
      "  laws, the general-divisor wall, Conjectures L and P) is not proved there (walls for every divisor and Theorems L and P\n"
      "  are proved in `PUSH24/XII16/`, next sentences). The uniform result for b − 1 ≥ 10^72,000 (contributed) is of another\n"
      "  kind: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶.",
      claim=True, note="'remain' replaced by where they are handled; 'not superseded' rephrased")
d.rep("with the exact run (C12.44), conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴. It supersedes in range C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, which stays the lowest threshold in Lean).",
      "its range contains those of C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, the lowest threshold in Lean).",
      claim=True, note="the superseded 'open only for 16,000,000 < b − 1 < 10¹⁴' removed")
d.rep("consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**. It supersedes C12.53 in range.",
      "consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**; its range contains that of C12.53.")
d.rep("the chain at 9·10¹² and the reduction C12.59 were then read a third time as well", "the chain at 9·10¹² and the reduction C12.59 were read a third time as well")
d.rep("So what remains of conjecture 12 is one statement: the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹².",
      "Its hypothesis, the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹², is established by C12.61–C12.71 below.",
      claim=True, note="'what remains' (superseded) replaced by where the hypothesis is established")
d.rep("with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (superseded in range by C12.63, kept as an independent route)",
      "with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (an independent route inside the range of C12.63)")
d.rep("**no nice two-run number in any base with b − 1 ≥ 10⁹**. It supersedes C12.55 in range.",
      "**no nice two-run number in any base with b − 1 ≥ 10⁹**; its range contains that of C12.55.")
d.rep("a third reading then read the chain at 10⁹", "a third reading read the chain at 10⁹")
d.rep("with completeness outside its candidate digits re-checked by a different program at 355 bases; whether the classification over 16,000,000 < b − 1 < 10⁹ could be covered by computation is an open question.",
      "with completeness outside its candidate digits re-checked by a different program at 355 bases.", claim=True,
      note="the open question removed: the classification over 16,000,000 < b − 1 < 10⁹ is proved (C12.64–C12.71)")
d.rep("no upper bound on m; branch (ii) of C12.66 is no longer needed", "no upper bound on m; with it branch (ii) of C12.66 is not needed")
t = d.t; a = t.index(" Weakest inputs: (i) the computations of C12.16 for b\n" if False else " Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P"); b = t.index("[this list superseded 2026-12-20: see Where it stands].", a) + len("[this list superseded 2026-12-20: see Where it stands].")
d.claims.append({"old": t[a:b].strip(), "new": "Weakest inputs: see Where it stands.", "note": "a superseded list replaced by the pointer"})
d.t = t[:a] + " Weakest inputs: see Where it stands." + t[b:]; d.n += 1
d.rep("- **Rows without a large prime factor** (contributed, checked twice or three times; computations re-run here):\n  2^e: every e (e ≥ 24 contributed, the rest by our computations). 3^e: e ≥ 16 (e ≤ 15 inside the exact run to\n  16,000,000; e ≤ 12 already covered by the verification to 10⁶).",
      "- **Rows without a large prime factor** (contributed, checked twice or three times; computations re-run here):\n  2^e: every e (e ≥ 24 contributed, the rest by our computations). 3^e: e ≥ 16 (e ≤ 15 inside the exact run to\n  16,000,000; e ≤ 12 also inside the verification to 10⁶).")
# side results, layout
d.rep("| Digit sum of cubes, growing and fixed base | The earlier forms of the first row for P = X³ (superseded by it, kept as its history) |",
      "| Digit sum of cubes, growing and fixed base | The first row's statement for P = X³ alone, in a growing and in a fixed base (contained in the first row) |")
d.save()
d = Doc("PUBLIC/README.md")
d.rep("15,400 words), and since 2026-12-11 a Lean proof of the theorems exactly as stated there;", "15,400 words), and a Lean proof (2026-12-11) of the theorems exactly as stated there;")
d.rep("XII-series. Still weak: (i) below 16,000,000", "XII-series. Weak points: (i) below 16,000,000")
d.rep("its design (`F6R/BLUEPRINT-F6R.md`) and the earlier assessment (`F6R/ASSESSMENT.md`;", "its design (`F6R/BLUEPRINT-F6R.md`) and the assessment before it (`F6R/ASSESSMENT.md`;")
d.rep("(`contrib/lumen/full-separation/`; conjecture 3 stays open);", "(`contrib/lumen/full-separation/`; conjecture 3 is open);")
d.save()

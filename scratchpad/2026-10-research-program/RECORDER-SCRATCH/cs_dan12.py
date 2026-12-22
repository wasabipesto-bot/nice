import sys; sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/RECORDER-SCRATCH")
from cs_lib import Doc
from cs_common import COMMON
d = Doc("DAN12/README.md")
for o, n, c in COMMON:
    assert d.t.count(o) >= 1, o[:60]; d.rep(o, n, c, n=d.t.count(o))
def R(o, n, claim=False, note="", cnt=1): d.rep(o, n, claim, n=cnt, note=note)
R("`conjectures/README.md` and, since 2026-12-01, `conjectures/lean/`", "`conjectures/README.md` and `conjectures/lean/`")
# conjecture 1
R("(C8.1: last step 0.93 of the edge model, 2.1 σ low [note 2026-12-16: the 2.1 σ is the ratio R(30) against the model, 0.895 ± 0.031 against 0.960; the level-0 hits against the model, 0.934 ± 0.034, are 1.9 σ low];",
  "(C8.1: last step 0.934 ± 0.034 of the edge model, 1.9 σ low; the ratio R(30), 0.895 ± 0.031 against 0.960, is 2.1 σ low;",
  True, "the dated correction merged into the record line")
# conjecture 3
R("- **Angles not yet tried:** a count at small bases as calibration (cheap from the detailed data only if the per-number digits are stored: check)",
  "- **Angles not yet tried:** the exterior clause by itself: the two digit trees produce 2L of the 4L exterior letters, and for the other 2L there is no lower bound of any kind (`OPEN.md` 2(g)); a count at small bases cannot calibrate (every admissible b ≤ 32 counted, `DEAD-ENDS.md` §3a)",
  True, "the superseded untried angle replaced by the open core named in OPEN.md 2(g)")
# conjecture 4
R("- **Contributed (2026-12-21):** **C4.2 (contributed by Lumen,", "- **Contributed:** **C4.2 (contributed by Lumen,")
R("no conflict with C4.1; the conjecture stays open.", "no conflict with C4.1; the conjecture is open.")
R("- **Angles not yet tried:** use what the lists are: prefix-closed digit trees with certificates. Is there a join that walks both trees and prunes on the interior block's possible values over a subtree (interval arithmetic on the block mod B gives nothing until the subtree is one n; is there a p-adic or mixed bound that does)?",
  "- **Angles not yet tried:** an algorithm that uses the forced digits or the structure of the actual lists (C4.1); a join that walks both prefix-closed digit trees and prunes on the interior block over a subtree is answered no (Lemma 3 of C2.1, X2, `E3`)",
  True, "the open question replaced by its answer (the agenda's map, AG.1) and the remaining direction (C4.1)")
# conjecture 5
R("  - before that, **2026-12-12 (C5.1,", "  - **2026-12-12 (C5.1,")
R("  - earlier assessment: out of reach: it needs a local limit theorem for the whole digit-count vector of (n², n³).",
  "  - the analytic route needs a local limit theorem for the whole digit-count vector of (n², n³) (judged out of reach, 2026-12-12; the conjecture is proved by the construction).",
  True, "a superseded assessment restated as the assessment of the analytic route")
R("- **Angles tried:** none on the conjecture itself; the digit-sum analogue for cubes (C10S3, C10F)",
  "- **Angles tried:** the construction (C5.3, C5.5, C5.7; in Lean from b = 20); the analytic route (C5.1, conditional on `MinorArcBound`); the digit-sum analogue for cubes (C10S3, C10F)",
  True, "'none on the conjecture itself' contradicted the record (proved)")
R("- **Angles not yet tried:** the count vector; small bases",
  "- **Angles not yet tried:** an explicit k-nice number; any bound on K(b); Lean for 2 ≤ b < 20; the estimate `MinorArcBound`",
  True, "small bases are done in writing (C5.7); the open items of the PUBLIC README used")
# conjecture 6
R("  - with C6M and the witnesses at k = 3, 5, 6, 7, not settled only at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}; C6W.1",
  "  - C6W.1", True, "a superseded 'not settled at' list removed")
R("so a root exists at every k of the family; the single program of `conjectures6constructive` is verified only for k ≥ 36 (C6R.2)**".replace("conjectures6", "conj6"),
  "so a root exists at every k of the family; the explicit program covers k ≥ 36 (C6R.2)**", True, "'verified only' superseded by C6R.4")
R("; C6R.1 (assessment): the pinned `conj6constructive` is not provable in Lean at present (k = 17–27 beyond the kernel; k = 11, 14, 15 had no root then)",
  "", True, "a superseded assessment (C6R.1) removed: the pinned statement is proved in Lean (C6R.4)")
R("; so in Lean every admissible k ≤ 25, and the pinned statement then followed from roots at k = 26, 27 alone**", "**")
R("; so in Lean every admissible k ≤ 26, and the pinned statement now follows from a root at k = 27 alone; still not proved**", "**", True, "'still not proved' superseded by C6R.4")
R("- **Angles not yet tried:** a Lean proof of `conj6` (large: Weyl differencing, Fejér smoothing, digit bookkeeping; needs the user's yes); raising θ (the probe gives 0.66 with s near L; needs the greedy bound refined for 6 ∣ b); a literature search; whether the low-digit control gives anything constructive for b = 2ᵏ",
  "- **Angles not yet tried:** Lean for the written existence constants θ < 0.7793 (C6E.2) and for the designed roots C6B.1, C6B.2 (`OPEN.md` P8, P9); an explicit program for k < 36; a literature search",
  True, "done items (Lean proof of conj6, raising θ, constructive control) removed; open items from OPEN.md added")
# conjecture 8, 9
R("- **Angles not yet tried:** base 32 on a card (3.4 × 10¹⁴ candidates) would add about 1,400 exact hits and decide whether the last step carries a penalty of a few percent",
  "- **Angles not yet tried:** none needed for the statement; the base-32 count (C1.1) is recorded under conjecture 1", True, "the base-32 count is done (C1.1)")
t = d.t; i = t.index("### Conjecture 9:"); j = t.index("### Conjecture 10:")
s = t[i:j]
s2 = s.replace("- **Status:** true (counted, partly recounted).", "- **Status:** true (counted, recounted in full).").replace(
    "- **Angles not yet tried:** a full independent recount of the count (about 300 core-hours; planned here on the M4, RC9) [done 2026-12-18: CUBE.3]",
    "- **Angles not yet tried:** none needed for the statement")
assert s2.count("recounted in full).") == 1 and "[done" not in s2
d.claims.append({"old": "Status: true (counted, partly recounted).", "new": "Status: true (counted, recounted in full).", "note": "matches the table line and CUBE.3"})
d.t = t[:i] + s2 + t[j:]; d.n += 2
# conjecture 10
R("- **Angles not yet tried:** a Lean proof (large; needs the user's yes); **done 2026-12-06: the extension to 2ʲ blocks (Theorem J, C10J.1) and the literature search (none found)**; not yet: bases that are not powers of two; the digit sum (arcs around j/(b − 1) become main terms)",
  "- **Angles not yet tried:** odd bases in Lean or with explicit constants (asymptotically in writing: C10.2); bases b ≡ 1 (mod 5); the digit sum (arcs around j/(b − 1) become main terms)",
  True, "done items removed (Lean proof, 2ʲ blocks, literature); the open items restated")
# conjecture 12 records
R("by two independent programs since 2026-12-13 (C12.7)**", "by two independent programs (C12.7, 2026-12-13)**")
R("100 random; none nice); not proved for every base", "100 random; none nice)", True, "'not proved for every base' superseded")
R("C12.4 (checked once; M3 checked twice since 2026-12-15):", "C12.4 (checked once; M3 checked twice):")
R("; open: the G3 core, the rest of g = 4, mixed pairs, g = 9, g = 8, the effective long-end lemma.", "; left open by it: the G3 core, the rest of g = 4, mixed pairs, g = 9, g = 8, the effective long-end lemma.")
R("C12.5 (checked twice since 2026-12-15): G3–F pairs need m = 3·2^f; roadmap: the classification is open (a new class g = 9, 2x³ ≡ −27 appeared), bridge ≈ 850 core-hours to 10⁶; no complete proof in sight.",
  "C12.5 (checked twice): G3–F pairs need m = 3·2^f; its roadmap left the classification open (a new class g = 9, 2x³ ≡ −27), bridge ≈ 850 core-hours to 10⁶.",
  True, "'no complete proof in sight' removed (C12.72)")
R("C12.6 (checked twice since 2026-12-15):", "C12.6 (checked twice):")
R("≈ 2,100 to 8·10⁶; the classes still have to be closed; no complete proof in sight.", "≈ 2,100 to 8·10⁶.", True, "superseded 'still to be closed' removed")
R("the primes 100,001 < b − 1 < 6,880,923 not yet covered (since C12.9: 10⁶ < b − 1 < 6,880,923);", "the primes 100,001 < b − 1 < 6,880,923 are covered by C12.9 and C12.44;", True, "'not yet covered' superseded")
R("; prime b − 1 uncovered only in (10⁶, 6,880,923).", "; the primes in (10⁶, 6,880,923) by C12.44.", True, "superseded")
R("Theorem P's computation extended to 2²⁴ − 2; prime b − 1 still uncovered in (10⁶, 6,880,923).", "Theorem P's computation extended to 2²⁴ − 2.", True, "superseded")
R("111,119 ≤ M ≤ 999,983 not run; goal (every M ≥ M₀) not reached.", "111,119 ≤ M ≤ 999,983 inside the exact run (C12.44).", True, "superseded by C12.44 and C12.13")
R("Corollary 5 to 1,777,777); 111,119 ≤ M ≤ 999,983 not run.", "Corollary 5 to 1,777,777); 111,119 ≤ M ≤ 999,983 inside the exact run (C12.44).", True, "superseded by C12.44")
R("; d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 open.**", "; d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 by C12.28–C12.34 below.**", True, "'d = 4, 7, 8 open' superseded")
R("(in writing except d = 1); the ranges below each threshold open except where the exact runs reach.**",
  "(in writing except d = 1); below each threshold the exact run to 16,000,000 (C12.44) closes d ≤ 10 for every prime.**", True, "'open below each threshold' superseded")
R("the same conditional now holds for d = 8.**", "with the exact run to 16,000,000 (C12.44), d = 8 is closed for every prime.**", True, "'the same conditional now holds' made explicit")
R("and the verification to 10⁶, the row 2^e was then settled except e = 23.** **Since 18:51 UTC: e = 23 by an all-digit run of referee B's program by the coordinator (`contrib-checks/pr46/RUN-E23-ALL.md`; replaces the earlier inference), so the row 2^e is settled for every e.**",
  "the verification to 10⁶ and an all-digit run at e = 23 (referee B's program, `contrib-checks/pr46/RUN-E23-ALL.md`), the row 2^e is settled for every e.**",
  True, "the two-step narration merged")
R("4·3^j for j ≥ 14 (supersedes C12.36)", "4·3^j for j ≥ 14 (contains C12.36)")
R("Rows without a large prime factor now: 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21 (the rest inside the exact run to 1.6·10⁷); 3·2^i claimed (issue 57).**",
  "Rows without a large prime factor: 2^e every e; 3^e from e = 16; 4·3^j from j = 14; 9·2^i from i = 21; 3·2^i from i = 23 (C12.41); the rest inside the exact run to 1.6·10⁷.**",
  True, "'3·2^i claimed' superseded by C12.41")
R("when b − 1 ≥ 10^72,000, the lowest threshold so far (in writing)**", "when b − 1 ≥ 10^72,000 (in writing)**")
R("**C12.22 (2026-12-15, Lean, audited; superseded in range by C12.24): `F12B.conj12_large`, no nice two-run root for every b ≥ 10^(10⁹) + 1 (formalises C12.17; `conj12` itself not proved, reduced in Lean to 2 ≤ b ≤ 10^(10⁹)).**",
  "**C12.22 (2026-12-15, Lean, audited; its range lies inside that of C12.24): `F12B.conj12_large`, no nice two-run root for every b ≥ 10^(10⁹) + 1 (formalises C12.17; reduces `conj12` in Lean to 2 ≤ b ≤ 10^(10⁹)).**")
R("so no nice two-run root there (threshold lowered from 10^(10⁹)); #12 open, finitely many bases remain.**", "so no nice two-run root there (below the 10^(10⁹) of C12.17).**", True, "'#12 open' superseded")
_o = "(Theorems R, D, C + bridge + range A, verified by separate code; under Theorem E); 333,334 ≤ M < 3,700,000 not yet computed."
R(_o, _o.replace("not yet computed.", "inside the exact run (C12.44)."), True, "superseded by C12.44")
R("Proof for every base **not attempted** (kill criterion met):", "By this reduction alone no proof for every base was attempted (kill criterion met):", True, "scoped to the reduction (the conjecture is settled, C12.72)")
R("i ≤ 22 inside the exact run). Rows now:", "i ≤ 22 inside the exact run). Rows:")
R("in Lean (integer form); in writing still: the rational reading", "in Lean (integer form); in writing: the rational reading")
# the same contributed sentences as in the PUBLIC README
R("with the exact run (C12.44), conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴. It supersedes in range C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, which stays the lowest threshold in Lean).",
  "its range contains those of C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, the lowest threshold in Lean).", True, "the superseded 'open only for 16,000,000 < b − 1 < 10¹⁴' removed")
R("consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**. It supersedes C12.53 in range.", "consequence: **no nice two-run number in any base with b − 1 ≥ 9·10¹²**; its range contains that of C12.53.")
R("the chain at 9·10¹² and the reduction C12.59 were then read a third time as well", "the chain at 9·10¹² and the reduction C12.59 were read a third time as well")
R("So what remains of conjecture 12 is one statement: the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹².",
  "Its hypothesis, the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹², is established by C12.61–C12.71 below.", True, "'what remains' (superseded) replaced by where the hypothesis is established")
R("(superseded in range by C12.63, kept as an independent route)", "(an independent route inside the range of C12.63)")
R("**no nice two-run number in any base with b − 1 ≥ 10⁹**. It supersedes C12.55 in range.", "**no nice two-run number in any base with b − 1 ≥ 10⁹**; its range contains that of C12.55.")
R("a third reading then read the chain at 10⁹", "a third reading read the chain at 10⁹")
R("no upper bound on m; branch (ii) of C12.66 is no longer needed", "no upper bound on m; with it branch (ii) of C12.66 is not needed")
t = d.t
if " Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P" in t:
    a = t.index(" Weakest inputs: (i) the computations of C12.16 for b − 1 = 3P"); b = t.index("[this list superseded 2026-12-20: see Where it stands].", a) + len("[this list superseded 2026-12-20: see Where it stands].")
    d.claims.append({"old": t[a:b].strip(), "new": "Weakest inputs: see Where it stands.", "note": "a superseded list replaced by the pointer"})
    d.t = t[:a] + " Weakest inputs: see Where it stands." + t[b:]; d.n += 1
R("XII-series. Still weak: (i) below 16,000,000", "XII-series. Weak points: (i) below 16,000,000")
d.save()
d = Doc("DAN12/README.md")
def R(o, n, claim=False, note="", cnt=1): d.rep(o, n, claim, n=cnt, note=note)
R("**Conjecture 3 stays open**: exterior distinctness", "**Conjecture 3 is open**: exterior distinctness")
R("C10.2's earlier ln b ≈ 1.1·10⁵ becomes ≈ 125–135", "With it C10.2's threshold is ln b ≈ 125–135; without it, ln b ≈ 1.1·10⁵", True, "narration removed; the two thresholds kept")
R("Claim 115 (Lumen: a Lean proof of its §2) is open (`contrib/lumen/half-353/`).", "Its §2 is in Lean (C10.4) (`contrib/lumen/half-353/`).", True, "the delivered claim 115 stated as its result")
R(" and by Proposition V in the others [Correction 2026-12-20: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).];",
  " with C12.1 and C12.9 below 10⁶ (no base skipped), and by Proposition V in the others (`F12S/AUDIT-STATEMENTS.md`);", True, "the dated correction folded in")
d.save()

import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-16"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
HS = ("heavy-smooth: m of the form (α′) 2^e·H′ with H′ odd ≤ 2,177, (β′) 3^f·W with 3 ∤ W ≤ 10,560, or (γ′) 2^e·3^f·H with\n"
      "  gcd(H, 6) = 1, H ≤ 2,688 (so m divided by its powers of 2 and 3 is at most 10,560)")
OPENS = ("(i) the heavy-smooth family above 2·10¹⁷ (of which the rows 2^e, 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21),\n"
         "  3·2^i (i ≥ 23) are settled by contributed proofs, and the family 2^i·3^j as a whole is claimed, issue 59; the forms\n"
         "  with a small extra factor are open); (ii) every base with 1.6·10⁷ < b − 1 < 2·10¹⁷ outside the settled families (no\n"
         "  method; computation reaches 1.6·10⁷); (iii) the range up to 1.6·10⁷ once the exact run is merged. Also open inside\n"
         "  the proof's own list: the class (4; 2; 16) is not sharp; the bars below 1/10")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C1243 = f"""## C12.43 Conjecture 12: no nice two-run number for every base with b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (Corollary 12), with the walls for every divisor, Law B′, Theorem L and Theorem P (written, checked twice; a third reading is in progress) (2026-12-16 05:39–07:37 UTC; ivory and eventeo; `PUSH24/XII16/`)

- **Results** (`PUSH24/XII16/PROOF.md`, m = b − 1): walls for every divisor D of m at integral and half-integral centres
  (Proposition 4, Corollary 5 (a)–(e), Proposition 6) and **Law B′** (Theorem B′): an explicit upper bound for the ends
  of a digit of a class (g; Q; |τ|) in terms of the divisors of m/g; tight on the data (largest ratio 0.99999).
  **Theorem L:** for m ≥ 2·10¹⁷ with 5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ exists only if
  m ∈ {{3P, 4P, 8P, 9P}}, P prime, or m is {HS}; with a table class by class; Theorem L⁺ without the congruences;
  Theorem L₀ (the wall part from m ≥ 1.02·10¹⁰ without Theorem S); Proposition M; **Theorem P** (an end-passing pair only
  at those m).
- **Corollary 12: for every base with b − 1 ≥ 2·10¹⁷ that is not heavy-smooth there is no nice two-run number.** It uses
  C12.42 (Theorem S (a), (b)), the feasibility facts for 5 | m and m ≡ 2 (mod 4) (Proposition V), and for m = 3P, 4P,
  8P, 9P the earlier cofactor theorems (C12.16 with C12.15, C12.32, C12.34, C12.13), whose statements both readings
  opened and found to cover every prime in range with no further hypothesis.
- **Readings:** reading A (`READING-A.md`, written by the coordinator from the referee's returned text: the harness
  refused the referee's own write; scripts in `readA/`) re-derived every lemma and the ledger and wrote an independent
  table; reading B (`READING-B.md`, `readB/`) attacked the case split and hunted counterexamples on about 3.6 million
  wall checks and 90,000 exact ends: none. All their corrections were applied (revision of 07:37; list at the end of
  `PROOF.md`, checks in `rev1216/`); no statement changed. **A third reading is in progress.**
- **What it means:** the uniform exclusion that started at b − 1 ≥ 10^72,000 (contributed, C12.26) now starts at
  2·10¹⁷ outside the heavy-smooth family. Conjecture 12 remains OPEN: {OPENS}.
- **Trust:** written proof, checked twice; not in Lean; no human has read it; the cited earlier theorems were not
  re-proved by these readings (each was checked when recorded); exact ends were computed only up to m ≈ 10⁶–10⁷, far
  below the theorem's range.

"""
rep(E, HDR, HDR + C1243)
rep(E, "  Conjecture P holds (largest exception m = 768); the general-divisor wall holds at every tested centre, also with the\n  weaker hypothesis q·D ≥ 2;",
    "  Conjecture P holds (largest exception m = 768); the general-divisor wall holds at every tested centre, also with the\n  weaker hypothesis q·D ≥ 2 (FALSE, see the correction below);")
t = get(E); i = t.index("## XII15.E2 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + ("\n- **Correction** (2026-12-16): the finding \"[W-D] holds with the weaker hypothesis q·D ≥ 2\" is FALSE for the pairs\n"
  "  c ∓ qD, c ∓ 2qD: 135 counterexamples among 310,755 walls for b ≤ 2,200, the first at b = 70, x = 7, q = 2, τ = −4,\n"
  "  D = 1, c = 3 (confirmed by both readings of C12.43 from the digits). The correct statements are Corollary 5 (a)–(e) of\n"
  "  `PUSH24/XII16/PROOF.md` (C12.43).\n\n") + t[j+1:]
F = "DAN12/FOR-DAN.md"
t = get(F); i = t.index("**Theorem S: a classification of long ends uniform in the factorisation of b − 1"); j = t.index("\n\n", i)
files[F] = t[:j] + f"""

**No nice two-run number above 2·10¹⁷ outside a thin family (written proof, checked twice, 2026-12-16; `PUSH24/XII16/`;
not in Lean).** Walls for every divisor D of m at integral and half-integral centres, and Law B′, an explicit bound for
the ends of a digit of each class in terms of the divisors of m/g (tight on the data). Theorem L: for m ≥ 2·10¹⁷ with
5 ∤ m and m ≢ 2 (mod 4) a digit with an end ≥ ⌈m/10⌉ exists only if m ∈ {{3P, 4P, 8P, 9P}}, P prime, or m is
{HS.replace(chr(10)+'  ', chr(10))}; Theorem P: an end-passing pair only at those m. **Corollary 12: for every base with b − 1 ≥ 2·10¹⁷
that is not heavy-smooth there is no nice two-run number**, using Theorem S, the feasibility facts for 5 | m and
m ≡ 2 (mod 4), and for m = 3P, 4P, 8P, 9P the earlier cofactor theorems, whose statements both readings opened and found
to cover every prime in range. Two readings (one re-derived every lemma and wrote an independent table; one hunted
counterexamples on about 3.6 million wall checks and 90,000 exact ends: none); all corrections applied, no statement
changed; not in Lean; no human has read it; exact ends were computed only up to m ≈ 10⁶–10⁷. So the uniform exclusion
that started at 10^72,000 (contributed) now starts at 2·10¹⁷ outside the heavy-smooth family. Conjecture 12 remains
open: {OPENS.replace(chr(10)+'  ', chr(10))}.""" + t[j:]
rep(F, "| open; reduced to finitely many bases; many rows settled |", "| open; settled above 2·10¹⁷ outside a thin family |")
rep(F, "XII15.E1, C12.42, XII15.E2, C8.2,", "XII15.E1, C12.42, XII15.E2, C12.43, C8.2,")
t = get(F); a = "3·2^i from i = 23 (the rest of each row inside the exact run to 16,000,000)."
assert t.count(a) == 1
files[F] = t.replace(a, a + " Since 2026-12-16 (written, checked twice): no nice two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (C12.43).")
for P in ["PUBLIC/README.md", "DAN12/README.md"]:
    rep(P, "| open; reduced to finitely many bases; many rows settled |", "| open; settled above 2·10¹⁷ outside a thin family |")
P = "PUBLIC/README.md"
rep(P, """- **Status:** open; reduced to finitely many bases; many families of bases settled. **Not proved:** the rest of the
  finite range; a bound small enough for a computation to meet. Details in [`FINDINGS.md`](FINDINGS.md), section on
  conjecture 12.
- **Every base, by size:**
""", f"""- **Status:** open; settled for every base with b − 1 ≥ 2·10¹⁷ outside a thin heavy-smooth family; many families of
  smaller bases settled. Details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 12.
- **Every base, by size:**
  - none with b − 1 ≥ 2·10¹⁷ unless b − 1 is {HS} (written, checked twice, 2026-12-16; Corollary 12 of
    `PUSH24/XII16/`, using Theorem S and the cofactor theorems below);
""")
rep(P, "- **Data (observations, not results):**", f"""- **Walls and single long ends** (written, checked twice, 2026-12-16; not in Lean): walls for every divisor D of m at
  integral and half-integral centres, and Law B′, an explicit bound for the ends of a digit of each class in terms of
  the divisors of m/g (tight on the data). Theorem L: for m ≥ 2·10¹⁷ with 5 ∤ m and m ≢ 2 (mod 4) a digit with an end
  ≥ ⌈m/10⌉ exists only if m ∈ {{3P, 4P, 8P, 9P}}, P prime, or m is heavy-smooth; Theorem P: an end-passing pair only at
  those m. Exact ends were computed only up to m ≈ 10⁶–10⁷, far below this range.
- **Open:** {OPENS}.
- **Data (observations, not results):**""")
rep(P, "[`PUSH24/XII15/`](PUSH24/XII15/);", "[`PUSH24/XII15/`](PUSH24/XII15/), [`PUSH24/XII16/`](PUSH24/XII16/);")
D = "DAN12/README.md"
rep(D, "- **Status:** open; reduced to finitely many bases; many rows settled.", "- **Status:** open; settled above 2·10¹⁷ outside a thin family.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **C12.43 (2026-12-16, written, checked twice; a third reading running): Corollary 12, no nice two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (m₆ ≤ 10,560 by Proposition L′), with walls for every divisor, Law B′, Theorems L, L⁺, L₀, P; open: the heavy-smooth family above 2·10¹⁷ (rows settled, 2^i·3^j claimed), 1.6·10⁷ < b − 1 < 2·10¹⁷ outside the families, the range to 1.6·10⁷ until the exact run is merged.** XII15.E2's \"[W-D] with q·D ≥ 2\" corrected (false; Corollary 5 is right).\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.43 recorded**: #12 settled above 2·10¹⁷ outside the heavy-smooth family (written, checked twice); XII15.E2 corrected.\n")
O = "PUBLIC/OPEN.md"
rep(O, """- **(f) Conjecture 12, the layer above Theorem S (the walls, the theorem on single long ends, the pair theorem): in progress
  here.** Theorem S itself: `PUSH24/XII15/` (C12.42).""", """- **(f) Conjecture 12, the layer above Theorem S: done as far as Corollary 12** (`PUSH24/XII16/`, C12.43: no nice
  two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth; written, checked twice). In progress here: a third
  reading. Theorem S itself: `PUSH24/XII15/` (C12.42).""")
rep(O, """  writing). Open: the gap between about 1.6·10⁷, where the exact computation in progress will end, and 10^72,000 (in
  writing; 10^5,592,406 in Lean), by a smaller bound or by families;""", """  writing), and since 2026-12-16 from 2·10¹⁷ outside the heavy-smooth family (C12.43, written, checked twice). Open: the
  gap between about 1.6·10⁷, where the exact computation in progress will end, and 2·10¹⁷ (outside the settled families;
  10^5,592,406 in Lean), and the heavy-smooth family above 2·10¹⁷;""")
rep(O, "the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d)).\n",
    """the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d)).
- **(r) Conjecture 12, the heavy-smooth forms with a small extra factor** above 2·10¹⁷: m = 2^e·H′ (H′ odd ≤ 2,177),
  3^f·W (3 ∤ W ≤ 10,560), 2^e·3^f·H (gcd(H, 6) = 1, H ≤ 2,688) with H′, W, H not 1 (the pure 2^i·3^j family is claimed,
  section 1(d)); `PUSH24/XII16/PROOF.md`, Theorem L and Proposition L′.
- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/` (they are elementary: Lemmas 1–3, Proposition 4).
- **(t) Sharper thresholds for Corollary 12:** the 2·10¹⁷ comes only from the unit-digit half of Theorem S; the walls
  need only 10¹⁰ (Theorem L₀ from 1.02·10¹⁰).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-16 \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "are settled by other, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40, C12.41).",
    "are settled by other, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40, C12.41), and since 2026-12-16\nevery base with b − 1 ≥ 2·10¹⁷ outside a thin heavy-smooth family is settled by a written proof (C12.43).")
PP = "PUBLIC/publish.py"
rep(PP, '    ("PUSH24/XII15", "PUSH24/XII15"),', '    ("PUSH24/XII16", "PUSH24/XII16"),   # walls, Law B′, Theorems L and P, Corollary 12 (C12.43), readings, tests, readA/, readB/, rev1216/; binaries skipped\n    ("PUSH24/XII15", "PUSH24/XII15"),')
rep(PP, '"C12.42", "XII15.E1", "XII15.E2",', '"C12.42", "XII15.E1", "XII15.E2", "C12.43",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f"; **{DAY} {ST} UTC: C12.43, Corollary 12: no nice two-run number for every b − 1 ≥ 2·10¹⁷ not heavy-smooth (written, checked twice; a third reading running)** |"
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("- **In flight:** `PUSH24/XII16/` (the layer above Theorem S);")
files[J] = t[:i] + f"- **Then ({ST} UTC): C12.43, Corollary 12 of `PUSH24/XII16/`:** no nice two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (walls for every divisor, Law B′, Theorems L and P; written, checked twice, a third reading running). XII15.E2's \"[W-D] with q·D ≥ 2\" corrected (false; 135 counterexamples).\n" + t[i:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.43 recorded** (recorder): EXPERIMENTS (XII15.E2 corrected), FINDINGS, both READMEs (#12 table line and section: Every base, Walls and single long ends, Open (i)–(iii)), OPEN (1(f); 2(d); 2(r)–(t)), DEAD-ENDS, publish.py (PUSH24/XII16 published), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

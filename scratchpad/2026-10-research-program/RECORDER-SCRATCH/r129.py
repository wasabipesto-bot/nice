import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-25"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
ENTRY = (
"## C4.13 Conjecture 4 at e = 1: the rectangles on the columns B/3 and 2B/3 that meet several fibres, derived and proved (Lemma T, Lemma F3a, Theorem F3: size (4/3)·2^(ℓ−1)·(1 − 1/b)·b^s in 2^ℓ fibres); a necessary condition for three columns in (B/t)ℤ (Lemma T3); in an exact search over columns in (B/t)ℤ nothing beats this family or comes near b^(s+1/3); (MF) is NOT proved and its constant is at least 0.46027 (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 13:26–13:44 UTC, referee 13:46–13:52 and 14:18–14:19 UTC; `W3/C4-M10.md`, files `W3/c4m10/`; referee `W3/C4-M10-REFEREE.md`, files `W3/c4m10-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved at any base. What is proved concerns the two\n"
"  exact columns B/3, 2B/3 (Theorem F3), a necessary condition for three columns in (B/t)ℤ (Lemma T3, which by the author's own\n"
"  sentence does not bound |X| uniformly in t), and prime bases (no column shared across fibres is a multiple of B/t with\n"
"  t < √B). Theorem F3 (d), the maximality for these two columns, is proved only for B ≥ 27b: at b = 21, s = 2 it is data. That\n"
"  Y(X₀) has exactly two columns is data, not proved and not claimed. **\"Nothing beats the family\" is [computed]:** an exact\n"
"  search over rectangles whose columns ALL lie in (B/t)ℤ, for t ≤ T dividing B (T from 12 to 48 by base), at 20 sets (s = 2\n"
"  for b = 6 to 168, s = 3 for b = 12, 24); rectangles with a column outside (B/t)ℤ are not in this search (for those the\n"
"  exhaustive enumerations of C4.12 stand, with their ranges). The second family is not derived. The counts labelled [J] in §4 of\n"
"  the report are not proved. Every \"falls with b\" is a statement about the range computed, except the family's ratio, which\n"
"  is proved to tend to 0.\n"
"- **Where it comes from.** The family is the referee's finding of C4.12; the director's lead (at y = kB/3 the number is\n"
"  (B/3)(3x + k), so the window depends on (3x + k)³ modulo 27b; primitive cube roots of unity modulo a prime ≡ 1 (mod 3)) and\n"
"  its prediction of about 2.66·b^s at b = 273 were checked by the author and independently by the referee: 99,008 × 2 =\n"
"  2.6569·b^s from all windows, four fibres.\n"
"- **The statements** (`W3/C4-M10.md` §2, §4, §5), each with the referee's verdict. **Lemma T** (proved; t | B, 0 ≤ k < t, every\n"
"  s ≥ 1): \"w(x, kB/t) = ⌊B·((tx + k)³ mod t³b)/(t³b)⌋; equal windows ⇔ equal residues when B ≥ t³b\". **Lemma F3a** (proved):\n"
"  for valid x, x′, the congruences (3x′ + 1)³ ≡ (3x + 1)³ and (3x′ + 2)³ ≡ (3x + 2)³ (mod 27b), b = 3^a·m, 3 ∤ m, hold if and\n"
"  only if (i) x′ ≡ x (mod 3^(a+1)), and (ii) for every p^e ∥ m: x′ ≡ x (mod p^e), or p ≡ 1 (mod 3), u² + u + 1 ≡ 0 (mod p^e) with\n"
"  u = 3x + 1, and x′ ≡ −1 − x (mod p^e). **Theorem F3** (3 | b, s ≥ 2, ℓ ≥ 1 primes ≡ 1 (mod 3) dividing b; x₀ with 3x₀ + 1 a\n"
"  primitive cube root of unity modulo every such p^e; X₀ the valid x with x ≡ x₀ (mod 3^(a+1)), x ≡ x₀ at the other p^e ∥ m,\n"
"  and x ≡ x₀ or −1 − x₀ at those p^e): (a) X₀ × {B/3, 2B/3} is a (W\\*) rectangle; (b) X₀ is exactly 2^ℓ classes mod 3b, meeting\n"
"  2^ℓ classes mod b and 2^ℓ fibres; (c) |X₀||Y| = (4/3)·2^(ℓ−1)·(1 − 1/b)·b^s exactly; (d) for B ≥ 27b only, every X with these two\n"
"  columns lies in a set of this form, so X₀ is the largest (proved; (a)–(c) confirmed from the windows at b = 21, 39, 42, 63,\n"
"  147, 273). Which bases: exactly those with 3 | b and a prime factor ≡ 1 (mod 3); powers of 3 do not matter, and p^e with\n"
"  e ≥ 2 counts once. The ratio to b^(s+1/3) has supremum 0.46027 (b = 21, every s) and tends to 0 along the family; **(MF)\n"
"  needs C ≥ 0.46027** (the referee: the argument gives 0.46027; the author wrote 0.4602). **Lemma T3** (proved; a harmless\n"
"  sign slip): with three columns k_iB/t in Y and B ≥ t³b, t²b | 3Π(x′ − x), Π = (k₂ − k₁)(k₃ − k₂)(k₃ − k₁); so X lies in one\n"
"  class modulo t²b/gcd(t²b, 3Π), and meeting two fibres needs a prime p | b with v_p(3Π) > 2v_p(t); it does not bound |X|\n"
"  uniformly in t. **At prime bases** (proved, from Lemma X of C4.12): no column shared across fibres is a multiple of B/t with\n"
"  t < √B.\n"
"- **[computed], the referee's exact search** (the record; `col4.c`): the t = 3 family is the largest rectangle wherever it\n"
"  exists (b = 21, 42, 84, 168 in the search; 1.270 to 1.325·b^s); with four or more columns the largest is a second family on\n"
"  the columns (B/9)·{1, 3, 5, 7} at every base with 12 | b (about 0.57 to 0.59·b^s when 24 | b, about 0.27 to 0.29·b^s\n"
"  otherwise; 82 × 4 at b = 24 is exhaustively the largest for t ≤ 36); at b = 168 both families, and no combination larger; a\n"
"  two-column rectangle at b = 96 in 8 fibres (2703 × 2, 0.587·b^s); the largest ratio to b^(s+1/3) in the whole search is\n"
"  0.4603 at b = 21; with four or more columns the ratio falls with b (0.197 at b = 24 to 0.107 at b = 168). Not covered: t > T\n"
"  at each base. The author's own data: Theorem F3's size by residues at 14 family bases up to b = 160797 = 3·7·13·19·31 (ℓ = 4:\n"
"  10.67·b^s, 0.196·b^(s+1/3)); columns near B/3 carry nothing (one column moved by 1 at b = 21 drops the group from 280 to 7 or\n"
"  8; with 3 ∤ b at most 5).\n"
"- **False as stated:** the author's (MC) (\"there are absolute c₁, T such that every (W\\*) rectangle at e = 1 meeting two\n"
"  fibres with |X| ≥ c₁ has all its columns in (B/t)ℤ for some t ≤ T\"): b = 14 with {45, 98}, b = 21 with {1, 294}; the\n"
"  referee's groups are one larger than the author's (15 × 2 and 16 × 2). (MC′), the size-restricted form (\"every such\n"
"  rectangle with |X||Y| ≥ c₂·b^s has all its columns in (B/t)ℤ for some t ≤ T\"), is an unproved statement; data: with\n"
"  c₂ = 0.16, T = 12 it fits b = 12, 14, 15, 18, 20, 21 (s = 2), the largest exception-carrying rectangle being 0.153·b^s.\n"
"- **What is open, exactly:** as in C4.12 ((MF); (NF) with an absolute c₀; (S2p); (MFp); (F0); composite bases and s = 1), and\n"
"  now: a derivation of the second family; whether Y(X₀) is exactly two columns; (MC′); a bound for rectangles with all columns in\n"
"  (B/t)ℤ that is uniform in t.\n"
"- **Who checked what; slips.** The referee read `W3/C4-M10.md` whole, compared the four dated notes in `W3/C4-M9.md` by diff,\n"
"  and read none of the author's files. Slips: the author's runs had two programs append to one file (lines attributed by\n"
"  their products), and a header comment of one program overstates its exactness; the referee made busy counts in a shared\n"
"  call (repeated alone), and placed a copy of its session transcript in its M4 folder for a text comparison, deleted in the\n"
"  same call (not to be done again: the director's judgement).\n"
"\n")
t = get(E); i = t.index("## C4.12 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.13 inserted above C4.12", "times": 1})
rep(E, "the referee's reading [J], not derived.", f"the referee's reading [J], not derived [{DAY}: derived and proved, Theorem F3 of C4.13].")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.12;", "- **Separated families (C4.5–C4.13;")
rep(RM, "(the statements (MF) and (F0), composite bases, s = 1). No\n  rectangle beats b^(s+e/3) in the exact ranges.",
        "(the statements (MF) and (F0), composite bases, s = 1). No\n  rectangle beats b^(s+e/3) in the exact ranges; the largest known ones meeting several fibres are an explicit proved\n"
        "  family, at most 0.46·b^(s+1/3) (C4.13).")

OP = "PUBLIC/OPEN.md"
rep(OP, "    |X| ≤ C·b^(s+1/3). The carry-resolution statement (K)",
        "    |X| ≤ C·b^(s+1/3). Any constant in (MF) is at least 0.46027 (C4.13: an explicit family at b = 21 and further composite\n"
        "    bases). Also open: a derivation of a second family on the columns (B/9)·{1, 3, 5, 7}, and a size-restricted form (MC′)\n"
        "    of the statement that large rectangles meeting two fibres have all their columns in (B/t)ℤ with t bounded. The carry-resolution statement (K)")
rep(OP, "`W3/C4-M8.md`, `W3/C4-M9.md`.)", "`W3/C4-M8.md`, `W3/C4-M9.md`, `W3/C4-M10.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); anchor = "- [P/C] **Counting through kub at e = 1 (C4.9).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [C] **Two shortcuts around the family on the columns B/3, 2B/3 (C4.13).** (a) The statement (MC), that every large rectangle\n"
    "  meeting two fibres has all its columns in (B/t)ℤ with t bounded, is false as stated (b = 14 with columns {45, 98}; b = 21\n"
    "  with {1, 294}); only a size-restricted form (MC′) is open. (b) There is no approximate version of the family at columns near\n"
    "  B/3 and 2B/3: moving one column by 1 at b = 21 drops the group from 280 prefixes to 7 or 8, and with 3 ∤ b the nearest\n"
    "  columns carry at most 5. `W3/C4-M10.md` §5.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one item (C4.13)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M10.md", "W3/C4-M10-REFEREE.md", "W3/c4m10", "W3/c4m10-ref"]
rep(PP, '("W3/c4m9-ref", "W3/c4m9-ref"),', '("W3/c4m9-ref", "W3/c4m9-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.12", "F12S.22"', '"C4.12", "C4.13", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.13); ID C4.13", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.13 recorded (conjecture 4 at e = 1: the B/3, 2B/3 family derived and proved, Theorem F3, at most 0.46027·b^(s+1/3); (MF) not proved, its constant ≥ 0.46027; Lemma T3; (MC) false; written, refereed once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 129):** C4.13 recorded (one report at e = 1, refereed once: Lemma T, Lemma F3a, Theorem "
    "F3 deriving the referee's family; (MF) needs C ≥ 0.46027; Lemma T3; (MC) false; exact search over columns in (B/t)ℤ: nothing beats the family); "
    "pointer in C4.12; README, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 129 done).** C4.13 recorded; one dated pointer in C4.12; README label and clause, OPEN,\n"
    "  one DEAD-ENDS item; 4 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25h.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r129_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

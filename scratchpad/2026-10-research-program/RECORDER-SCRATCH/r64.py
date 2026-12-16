import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-16"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
THM = ("with m = b − 1 and g = gcd(x², m): (a) for every m ≥ 10¹⁶, whatever its factorisation, every non-unit digit x with\n"
       "  an end J(x) or K(x) ≥ ⌈m/10⌉ has 2 ≤ g ≤ 9 and satisfies Q·x³ = g·m·A + τ with gcd(Q, A) = 1, τ ≠ 0 and\n"
       "  2Q + |τ|/g ≤ 10, and lies in one of 15 explicit classes (g; Q; |τ|) (11 when 5 ∤ m and m ≢ 2 mod 4), with no\n"
       "  exceptional digits; (b) for every m ≥ 2·10¹⁷ no unit digit has such an end (the proof includes a finite table of\n"
       "  17,656 residue classes computed exactly); (c) Theorem S′: the same at the bar 3m/40 for non-unit digits, m ≥ 10²⁰,\n"
       "  25 classes")
NOT = ("it does not settle conjecture 12 for any new base by itself: it classifies which digits can have a long end;\n"
       "  pairs of such digits, and the window between about 1.6·10⁷ and 10¹⁶, remain. Its §13 (end-length laws, the\n"
       "  general-divisor wall, Conjectures L and P) is NOT proved. The earlier uniform result (b − 1 ≥ 10^72,000, contributed)\n"
       "  is not superseded: it excludes nice two-run numbers outright there; this theorem is a structure statement from 10¹⁶")
ORIGIN = ("the route came from an outside consultation as a sketch (the consultation files are not published); every lemma\n"
          "  was proved here, and the unit-digit part and the second pass are not the sketch's")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
EX2 = """## XII15.E2 Conjecture 12: the unproved §13 of Theorem S's text tested on exact data (an experiment, not a result) (2026-12-16 04:02–05:36 UTC; eventeo; `PUSH24/XII15/exp2/`)

- **Data:** every base to 2·10⁵ including 5 | m (a copy of the bridge with the 5 | m skip removed, validated against
  exact big-integer ends), the long-end data to 10⁶ (5 ∤ m), families to 1.6·10⁷ (`RESULT.md` has the table of ranges).
- **Observations:** no kill. Conjecture L holds from m = 784 (bases with a long end are 3P, 4P, 8P, 9P or 2^i·3^j);
  Conjecture P holds (largest exception m = 768); the general-divisor wall holds at every tested centre, also with the
  weaker hypothesis q·D ≥ 2; a second family of walls at half-integral centres appears in the data ([W-D½], not
  proved); Law B′ is tight in seven classes. Of the four open items, G = 7 and the balanced semiprime cofactor look
  like artefacts; the heavy-smooth family (2^i·3^j) is the one real obstacle.
- **What it is not:** observations on exact data; nothing here is proved.

"""
C1242 = f"""## C12.42 Conjecture 12: Theorem S, a classification of long ends uniform in the factorisation of b − 1 (written, checked twice; it settles no new base by itself) (2026-12-16 01:39–04:07 UTC; ivory and eventeo; `PUSH24/XII15/`)

- **Theorem S** (`PUSH24/XII15/PROOF.md` §0) {THM}.
- **Readings:** reading A (`READING-A.md`, written by the coordinator from the referee's returned text: the harness
  refused the referee's own write; scripts in `readA/`) re-derived every ledger line with its own program and recomputed
  the table: (a), (b), (c) PROVED AS STATED, no gap. Reading B (`READING-B.md`, `readB/`) hunted counterexamples on
  adversarial bases and found none, and recomputed the table. The readings' corrections were applied (revision of
  04:07; list at the end of `PROOF.md` and in `rev1216/`); two requested corrections were declined with reasons; no
  statement or threshold changed.
- **Origin:** {ORIGIN}.
- **What it does not give:** {NOT}.
- **Trust:** written proof, checked twice; not in Lean; no human has read it.

"""
EX1 = """## XII15.E1 Conjecture 12: every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m, and how it is excluded (an experiment, not a result) (2026-12-16 01:49–02:37 UTC; eventeo; `PUSH24/XII15/exp1/`)

- **Data:** 28,301 end-passing ordered pairs in 16,053 bases (5 ∤ m; the pair lists are the bridge's, every end
  recomputed by own code with 0 disagreements; exhaustive own run to b = 20,000).
- **Observations:** every pair occurs at m = G·P with G ∈ {3, 4, 6, 8, 9} and P the largest prime factor; above
  m = 31,622 exactly 12 classes, all same-prime; every split is excluded by a collision between the two ends within
  17·√m positions. The consultation's cross-end gap test is uninformative on real data (it fires only at m ≤ 1,432) and
  is dropped.
- **What it is not:** observations on exact data; nothing here is proved.

"""
rep(E, HDR, HDR + EX2 + C1242 + EX1)
rep(E, "- **Measured fact** (every base 1,001–10⁶, the all-digit runs; first consultation's log):",
    "- **Measured fact** (every base 1,001–10⁶ with 5 ∤ m, 799,200 bases (the all-digit runs skip 5 | m; corrected 2026-12-16, see\n  below); first consultation's log):")
rep(E, "- **Soundness tests:** A1, every base 1,001–10⁶ (799,200 bases)", "- **Soundness tests:** A1, every base 1,001–10⁶ with 5 ∤ m (799,200 bases)")
t = get(E); i = t.index("## C12.14 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + ("\n- **Correction** (2026-12-16): the long-end data behind the measured fact come from `PUSH24/XII6/bridge.c`, which skips every\n"
  "  base with 5 | m (they have no nice number at all, by the digit count modulo 5); \"every base 1,001–10⁶\" meant every base\n"
  "  with 5 ∤ m. In bases with 5 | m long ends of class (5; 1; 25) do occur (reading B of C12.42; XII15.E2).\n\n") + t[j+1:]
F = "DAN12/FOR-DAN.md"
rep(F, "every base 1,001–10⁶ (the all-digit runs): a digit with an end ≥ m/10 occurs only for",
    "every base 1,001–10⁶ with 5 ∤ m (the all-digit runs skip 5 | m, where no nice number exists; in those bases long ends of\nclass (5; 1; 25) do occur): a digit with an end ≥ m/10 occurs only for")
t = get(F); i = t.index("**A fifth row: b − 1 = 3·2^i from i = 23"); j = t.index("\n\n", i)
files[F] = t[:j] + "\n\n**Theorem S: a classification of long ends uniform in the factorisation of b − 1 (written proof, checked twice,\n2026-12-16; `PUSH24/XII15/`; not in Lean).** " + THM.replace("\n  ", "\n")[0].upper() + THM.replace("\n  ", "\n")[1:] + ". Two independent\nreadings: one re-derived every ledger line with its own program and recomputed the table, the other hunted\ncounterexamples on adversarial bases and found none; their corrections were applied and no statement or threshold\nchanged. Origin: " + ORIGIN.replace("\n  ", "\n") + ". **What it does not give:** " + NOT.replace("\n  ", "\n") + ". Two experiments on exact\ndata (observations, not results): every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m occurs at m = G·P with\nG ∈ {3, 4, 6, 8, 9} and is excluded by a collision between the two ends within 17·√m positions; and the unproved §13\nsurvives every test to 2·10⁵ (including 5 | m) and on families to 1.6·10⁷, the heavy-smooth family 2^i·3^j being the\none real obstacle. No human has read the proof." + t[j:]
rep(F, "C6W.9, C6R.4, C12.41, C8.2,", "C6W.9, C6R.4, C12.41, XII15.E1, C12.42, XII15.E2, C8.2,")
P = "PUBLIC/README.md"
rep(P, "- **Verified ranges:** every base ≤ 1,000,000 (two programs to 10⁵;",
    "- **Verified ranges:** every base ≤ 1,000,000 (the programs skip the bases with 5 | b − 1, which have no nice number at\n  all by the digit count modulo 5; two programs to 10⁵;")
rep(P, "- **Partial theorems (in writing):** M2, M3, MixGF, C.\n",
    f"""- **Structure, uniform in the factorisation** (Theorem S, written, checked twice, 2026-12-16; not in Lean): {THM}.
  It does not give: {NOT}. The route came from an outside consultation as a sketch; every lemma was proved here.
- **Data (observations, not results):** every end-passing pair for 1,001 ≤ m ≤ 10⁶ with 5 ∤ m occurs at m = G·P with
  G ∈ {{3, 4, 6, 8, 9}} and P the largest prime factor, and is excluded by a collision between the two ends within 17·√m
  positions; the unproved end-length laws of Theorem S's last section survive every test to 2·10⁵ (including 5 | m) and
  on families to 1.6·10⁷; the heavy-smooth family 2^i·3^j is the one real obstacle seen.
- **Partial theorems (in writing):** M2, M3, MixGF, C.
- **Elsewhere:** the conjectures page credits two elementary filters by D. Zelenskii: if c³ < b then v < c; and if
  u = v, every prime p > 3 dividing b − 1 divides a + c, or n ≡ −1 (mod p).
""")
rep(P, "[`PUSH24/XII12/`](PUSH24/XII12/), [`PUSH24/XII13/`](PUSH24/XII13/), [`PUSH24/XII14/`](PUSH24/XII14/);",
    "[`PUSH24/XII12/`](PUSH24/XII12/), [`PUSH24/XII13/`](PUSH24/XII13/), [`PUSH24/XII14/`](PUSH24/XII14/), [`PUSH24/XII15/`](PUSH24/XII15/);")
D = "DAN12/README.md"
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **C12.42 (2026-12-16, written, checked twice): Theorem S, long ends classified uniformly in the factorisation of b − 1: non-unit digits from m ≥ 10¹⁶ (15 classes; 11 when 5 ∤ m, m ≢ 2 mod 4), no unit digit from 2·10¹⁷, Theorem S′ at 3m/40 from 10²⁰ (25 classes); settles no new base by itself; §13 not proved. Experiments XII15.E1, XII15.E2: data only.** Elsewhere: two filters by D. Zelenskii credited on his page (`58492d5`).\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.42, XII15.E1, XII15.E2 recorded**: #12 Theorem S (written, checked twice); his repository at `58492d5` (credits two filters on #12 by D. Zelenskii; no statement changed).\n")
O = "PUBLIC/OPEN.md"
rep(O, "- **(e) Nothing is under check here now.**", "- **(f) Conjecture 12, the layer above Theorem S (the walls, the theorem on single long ends, the pair theorem): in progress\n  here.** Theorem S itself: `PUSH24/XII15/` (C12.42).\n- **(e) Nothing is under check here now.**")
t = get(O); a = t.index("- **(f) Conjecture 12, the layer above Theorem S"); b = t.index("- **(e) Nothing is under check here now.**")
blk = t[a:b]; files[O] = t[:a] + t[b:]
t = files[O]; k = t.index("\n", t.index("- **(e) Nothing is under check here now.**")); k = t.index("\n- ", k) if t.find("\n- ", k) < t.find("\n\n", k) else t.index("\n\n", k)
files[O] = t[:k+1] + blk.rstrip("\n") + "\n" + t[k+1:] if t[k:k+2] != "\n\n" else t[:k] + "\n" + blk.rstrip("\n") + t[k:]
rep(O, "- **(p) An all-digit exact run of one base inside Theorem U's range** (m ≈ 5·10⁷ or above; about 10¹² steps); the\n  readings tested the classes and samples only.\n",
    "- **(p) An all-digit exact run of one base inside Theorem U's range** (m ≈ 5·10⁷ or above; about 10¹² steps); the\n  readings tested the classes and samples only.\n- **(q) A Lean formalisation of Theorem S** (`PUSH24/XII15/PROOF.md`, C12.42: the classification of long ends uniform in\n  the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d)).\n")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[56] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
PP = "PUBLIC/publish.py"
rep(PP, '    ("F6FULL", "F6FULL"),', '    ("PUSH24/XII15", "PUSH24/XII15"),   # Theorem S (C12.42), readings, tests, readA/, readB/, rev1216/, exp1/, exp2/; .gz and binaries skipped\n    ("F6FULL", "F6FULL"),')
rep(PP, '    (re.compile(r"`ASSESS/CONJ5-ALL\\.md`"), "an internal assessment (not published)"),\n',
    '    (re.compile(r"`ASSESS/CONJ5-ALL\\.md`"), "an internal assessment (not published)"),\n'
    '    (re.compile(r"`?ADVISOR/2026-12-16-c12uniform[A-Za-z0-9_.\\-]*`?"), "an outside consultation (not published)"),\n')
rep(PP, '"C6W.9", "C6R.4", "C12.41",', '"C6W.9", "C6R.4", "C12.41", "C12.42", "XII15.E1", "XII15.E2",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); idx = next(i for i, l in enumerate(lines) if l.startswith("| XII-3 |"))
lines.insert(idx + 1, f"| XII-15/XII-16 | **Conjecture 12, structure uniform in the factorisation of b − 1**: Theorem S (`PUSH24/XII15/`, C12.42: long ends classified for non-unit digits from m ≥ 10¹⁶, none for unit digits from 2·10¹⁷, the bar 3m/40 from 10²⁰; written, checked twice), experiments XII15.E1, XII15.E2 (data); next layer (walls, single long ends, the pair theorem) in `PUSH24/XII16/` | T3 theory (DAN12) | active | a pair theorem from 10¹⁶, then the window 1.6·10⁷ … 10¹⁶ | written proofs, two readings each; eventeo | a counterexample to a proved lemma, or no pair theorem after two rounds | {DAY} {ST} UTC |")
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-15, 05:44 UTC: cycle 36")
entry = f"""## {DAY}, {ST} UTC: cycle 37: the pinned constructive conjecture 6 in Lean; five rows and a uniform structure theorem for conjecture 12

- **In Lean and audited since the last cycle:** C6W.6–C6W.9 (kernel-checked roots at k = 17–27), C6A.3 (the root property from k = 29), C6R.3 (the program part, conditionally) and **C6R.4: the pinned `Niceness.conj6constructive`, unconditionally** (`Conj6Full.conj6constructive`; for k < 36 a table of stored roots, for k ≥ 36 the explicit program; C = 5191, exponent 3; no human has checked it; nothing submitted to Dan). With `conj6`, both #6 statements are in Lean. Also C5.8 (#5 in Lean from b = 20).
- **Conjecture 12:** contributed by Lumen and checked here: the cofactors 4, 7, 8 down to the boundary of the exact run (C12.28–C12.34) and five rows without a large prime factor (C12.35–C12.41: 2^e every e, 3^e from 16, 4·3^j from 14, 9·2^i from 21, 3·2^i from 23). Ours: **C12.42, Theorem S** (a classification of long ends uniform in the factorisation of b − 1, from 10¹⁶; written, checked twice; it settles no new base by itself), with two experiments on exact data (XII15.E1, E2). The long-end data to 10⁶ skip 5 | m; C12.14's wording corrected.
- **Outside consultation:** one, for the route of Theorem S ($2.66; December $32.12 of $40).
- **Watched repositories:** Dan's at `58492d5` (credits two filters on #12 by D. Zelenskii; no statement changed); the other watched repository's new batch has no hit (`L7/2026-12-16-heads.md`).
- **Machines:** the M4's base-32 count (#1) at piece 659 of 720 at 04:34 UTC, due about 18:00 UTC today; the prime run on eventeo 62.4 % done, due 2026-12-17 08:11 UTC.
- **Usage:** 49 % all-models and 45 % Fable at 05:43 UTC.
- **In flight:** `PUSH24/XII16/` (the layer above Theorem S); issue 59 (a uniform treatment of 2^i·3^j, claimed by Lumen).

"""
files[J] = t[:i] + entry + t[i:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.42, XII15.E1, XII15.E2 recorded** (recorder): EXPERIMENTS (C12.14 corrected to 5 ∤ m), FINDINGS, both READMEs (#12 section: structure, data, Elsewhere, verified-range note), OPEN (1(f) in progress; 2(q) Lean for Theorem S), publish.py (PUSH24/XII15 published; .gz and binaries skipped; the consultation path rewritten), LEDGER (XII-15/XII-16), JOURNAL (cycle 37), Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

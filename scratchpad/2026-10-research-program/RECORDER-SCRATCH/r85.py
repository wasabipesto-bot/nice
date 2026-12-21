import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-21"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:80], c); files[p] = t.replace(old, new)
def entry(p, head):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5) + 1; return t, i, j
def bullet(p, head, start, new):
    """replace the bullet that starts with `start` inside the entry `head` (up to the next bullet or entry end)"""
    t, i, j = entry(p, head); s = t[i:j]; assert s.count(start) == 1, (head, start, s.count(start))
    a = s.index(start); b_ = s.find("\n- **", a + 3)
    if b_ < 0: b_ = len(s.rstrip("\n"))
    files[p] = t[:i] + s[:a] + new.rstrip("\n") + s[b_:] + t[j:]
def section(p, head):
    t = get(p); i = t.index(head); j = min([x for x in (t.find("\n### ", i + 5), t.find("\n## ", i + 5), t.find("\nLog (newest first):", i + 5)) if x > 0] + [len(t)])
    return t, i, j
def addline(p, head, after_prefix, line):
    t, i, j = section(p, head); s = t[i:j]; a = s.index(after_prefix); b_ = s.index("\n- **", a) + 1
    files[p] = t[:i] + s[:b_] + line + "\n" + s[b_:] + t[j:]

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
NOTP = "This is not a Lean proof of conjecture 12."
C6BCOMMON = ("- **Trust:** a written proof in two parts (`C6B/PROOF-PART1.md`, `C6B/PROOF-PART2.md`) by two provers of this program; two\n"
  "  independent AI checkers, both \"PROVED AS STATED\" for both theorems: A line by line against `C6A/PROOF.md`, every constant\n"
  "  recomputed for odd k from 21 to 2001, n rebuilt from the text at k = 21, 23; B from the foundations, n rebuilt from the text\n"
  "  alone, exact digits at k = 21 to 29, side conditions for odd k to 4001. NOT in Lean; not read by a person. Two slips of\n"
  "  notation in Part 2 (κ₀, κ₂ name two things; one unused table row) are noted by the checkers and not yet corrected in the\n"
  "  proof file.\n"
  "- **Design and evidence:** line A of the research agenda (AG.1). The agenda's first table (13/15 for unequal lane counts)\n"
  "  was a model's error, withdrawn the same day; step 1 (`AGENDA/LINE-A-STEP1.md`) found the three-lane members; the kill\n"
  "  tests compared the digit formulas with exact big-integer digits at k = 25, 27, 29 (`AGENDA/line-a-test/RESULT.md`:\n"
  "  1,229,690,374 used positions of the members, zero mismatches) before any proof was written.\n")
T6A = f"""## C6B.2 Designed roots, Theorem A1: for every odd k ≥ 25 an explicit root in base 2^k whose exterior digits take at least 4b/5 − 281·b^(2/3) distinct values (ours; written, checked twice; NOT in Lean) ({DAY} 16:30–18:20 UTC; `C6B/`, `AGENDA/LINE-A-STEP1.md`, `AGENDA/line-a-test/`)

- **Statement:** for every odd k ≥ 25, b = 2^k, the canonical three-lane member with ℓ₀ = −1 (phases (⌊53p/180⌋, ⌊67p/180⌋))
  is an n ∈ I_b with at least 4b/5 − 281·b^(2/3) distinct digit values among its exterior positions (every position of n²
  and n³ except the cube positions [L, 2L)); the sharper count 4E − 54s − 2o − 3m − 3 is in the text.
- **Against the record:** the first explicit object of the kind conjecture 3 asks about (exterior distinct up to o(b)
  defects). It proves nothing about conjecture 3: one root, with o(b) defects, where the conjecture asks for
  e^(−0.85b)·|A_b| roots with every exterior letter distinct.
- **Limits:** vacuous at small k; the first inequality also holds at k = 21 and 23 (checker B), the theorem is stated from 25;
  even k not treated.
{C6BCOMMON}
"""
T6B = f"""## C6B.1 Designed roots, Theorem A2: for every odd k ≥ 21 an explicit root in base 2^k with at least 9b/10 − 311·b^(2/3) distinct digits (ours; written, checked twice; NOT in Lean) ({DAY} 16:30–18:20 UTC; `C6B/`, `AGENDA/LINE-A-STEP1.md`, `AGENDA/line-a-test/`)

- **Statement:** for every odd k ≥ 21, b = 2^k, the canonical three-lane member (ℓ₀ = 1, phases (⌊56p/180⌋, ⌊68p/180⌋)) is an
  explicit n ∈ I_b, computable in O(b·k²) bit operations, with D(n) ≥ 9b/10 − 311·b^(2/3); the sharper explicit bound
  D(n) ≥ (9/10)b − 30b/m − (326/3)s − (6 + 9/(4(1 − τ)))m² − 14.5m + 2.6 is Lemma 8(b) of Part 2.
- **Against the record:** it improves the written (5/6 − o(1))·b of C6A. Conjecture 6 itself was already settled (C6R.4).
- **Limits:** the bound is numerically vacuous at small k: it says something from about k = 26 and exceeds 5/6 only from
  about k = 37. For the canonical member D(n)/b swings between about 0.70 and 0.80 at k = 21 to 29 (exact). The exact
  value 0.8526 at k = 29 belongs to a tuned member of the design (another j, optimised phases), not to the theorem's member.
  Even k is not treated. That 9/10 is the ceiling of this skeleton is an argument at model level, not a theorem.
{C6BCOMMON}
"""
def ent(ident, pr, d, title, body):
    return (f"## {ident} {title} ({DAY}; pull request {pr}, `contrib/lumen/{d}/`; checks `contrib-checks/pr{pr}/CHECK-A.md`, "
            f"`CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21b.md`; Lean compiles `contrib-checks/compile-2026-12-21/REPORT.md`)\n\n" + body.strip("\n") + "\n\n")
T155 = ent("C4.2", 155, "window-list", "Conjecture 4, a dense-list relative with a shortened window can be listed at cost poly(b)·(1 + M^(2−δ) + Z), δ = 1/16 and 1/40, asymptotically (contributed by Lumen; PROVED AS STATED in writing by both referees; no saving at any computable base)", """
- **Statement (B's):** with Dan's `JoinPasses` restricted to a window of w cube digits at positions L + o, …, L + o + w − 1
  (everything else kept), for (o = 0, w ≤ s/2, δ = 1/16) and (any o, w ≤ s/3, δ = 1/40) there are a deterministic program and
  constants C, k such that for every b and all lists with Dan's `JoinInput` and M ≥ B^(19/20), the passing pairs are listed
  at cost ≤ C·b^k·(1 + M^(2−δ) + Z).
- **Referees:** A and B: "PROVED AS STATED" (in writing). B's own implementation agreed with a brute-force join on 415
  instances at bases 2 to 34 (431,443,610 pairs).
- **Caveats:** the factor 2^b is absorbed into M^(1/100) only for ln b above about 730, so there is no saving at any
  computable base; there is no RAM program, the cost is a written argument; at base 64 it would cost far more than the
  search's present join. No conflict with C4.1. `ListWindow.lean` compiled (arithmetic lemmas only).
- **For the conjectures:** 2 and 4 stay open. It closes line E of the agenda (AG.1) with a negative answer for the search.
""")
T157 = ent("C12.86", 157, "generated-lean", "Conjecture 12, the contributor's generated Lean files for pull requests 138 and 140 and the accepted-key list of pull request 144, in the repository and checked (contributed by Lumen)", f"""
- **What:** the generated files (`MixedLedger.lean`, `OddCert.lean` and three others) are hash-matched to the original build
  scripts of pull requests 138 and 140, statement-identical to the package's own (the same 591 bases and digits; independent
  witnesses), and compiled: all 19 files of the two pull requests, exit 0, the three standard axioms; the ledger 127.7 s and
  9.15 GiB. `passed.txt` (45,382 keys of pull request 144) is confirmed by two independent exact covering tests; it is a
  strict subset of the 45,526 keys that referee B of 144 found.
- **Effect:** the qualifications of C12.82, C12.83 and C12.85 about missing generated files are lifted. The Lean package
  keeps the generated files it was audited with (F12S.14). The covering argument of 144 remains written and computed; about
  12,000 keys stay uncovered. {NOTP}
""")
T158 = ent("TB.2", 158, "tail-tree", "The tree bound in Lean for primes; in writing for every prime power and asymptotically for every base (contributed by Lumen; problem P1)", """
- **Lean (prime b):** `Lumen.Tail.prime_tree`, `prime_nice`, `level_one`: for every prime b ≥ 3 and k ≥ 1, T_1 = b − 2 and
  T_k ≤ (b − 2)·∏_{i=1}^{k−1}(b ∸ 2i), and #{n ∈ I b : n nice} ≤ (b − 2)·∏_{i=1}^{L−1}(b − 2i); compiled unmodified against
  Dan's pinned `Basic`, the three standard axioms; the statements are P1 as posed (and slightly more).
- **Written, checked by two referees ("PROVED AS STATED"):** for every prime power b = p^a and 1 ≤ k ≤ b/2,
  T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i), the first factor exact (it answers TB.1's open question for prime powers,
  2^m included); for every base, T_L ≤ b^L·e^(−c·b + O(1)), c = ½(0.4 + 0.6·ln 0.6), as an asymptotic statement: the error
  constant is not given (about 1.4·10⁴ along the notes' route, measured peak about 89), so it is below the main term only
  for large b.
- **Open:** the exact product bound for composite bases that are not prime powers. Conjecture 2 is unchanged.
""")
rep(E, HDR, HDR + T6B + T6A + T158 + T157 + T155)

# TB.1: trust and open lines, current state
bullet(E, "## TB.1 ", "- **Trust:**",
  "- **Trust:** a three-line proof by the agenda's designer, re-proved by one independent referee (\"PROVED, WITH A NARROWER\n"
  "  STATEMENT\"); exact counts at the primes 7 to 37 never exceed it. In Lean for primes since TB.2 (contributed, compiled\n"
  "  against Dan's pinned definitions). New to our record when written: earlier entries have lower bounds on the same tree\n"
  "  only (W1 of `PUSH24/III/NOTES.md`, C6E.1).\n")
bullet(E, "## TB.1 ", "- **Not proved for composite b or b = 2^m:**",
  "- **Other bases:** the per-node step fails for some composite b (first at b = 10; among powers of two at b = 16), yet the\n"
  "  total bound holds: for every prime power b = p^a with first factor b − p^⌊a/2⌋ − 1 (TB.2, written, checked twice), and\n"
  "  for every base asymptotically, T_L ≤ b^L·e^(−c·b + O(1)) (TB.2). Open: the exact product bound for composite bases that\n"
  "  are not prime powers; it held in every count made (every composite b ≤ 36 and b = 39, 40, 45, 49, 64).\n")
# AG.1: line A and line E, current state
bullet(E, "## AG.1 ", "- **The lines, ranked, each with a kill criterion fixed in advance:**",
  "- **The lines, ranked, each with a kill criterion fixed in advance:** A, designed roots (the tiling of the alphabet in the\n"
  "  block-reset construction of conjecture 6; ours): A1 and A2 are proved in writing and checked twice (C6B.2, C6B.1); A3 is not\n"
  "  pursued (its bar 0.97 is not met); B, the two ends as theorems (TB.1; in Lean for primes and in writing for prime powers,\n"
  "  TB.2; the tail law posed as P2–P3); C, single labels by the product method (posed as P4); D, no further congruence (posed\n"
  "  as P6); E, the dense-list claim of issue 153: closed by C4.2 with a negative answer for the search.\n")
# C12.82, C12.83, C12.85, F12S.14: generated files and key list, current state
bullet(E, "## C12.82 ", "- **Qualification:**",
  "- **Generated ledger:** the finite part imports a generated `MixedLedger.lean`. The contributor's file is in the repository\n"
  "  and compiled (C12.86); the package keeps the file of its audit, made by referee A's own certificate finder (every\n"
  "  certificate checked by `decide +kernel`), which is statement-identical to the contributor's.\n")
bullet(E, "## C12.83 ", "- **Qualification:**",
  "- **Generated certificates:** the proof imports a generated `OddCert.lean`. The contributor's file is in the repository and\n"
  "  compiled (C12.86); the package keeps the file of its audit, from referee A's own generator; referee B proved twelve own\n"
  "  certificates for every j ≥ 14 by exact polynomial inequalities.\n")
bullet(E, "## C12.85 ", "- **Limits:**",
  f"- **Limits:** the list of accepted keys (`passed.txt`, 45,382 keys) is in the repository and confirmed by two independent\n"
  f"  exact covering tests (C12.86); about 12,000 keys (12,089 claimed) fail and stay with the original certificate. The covering\n"
  f"  argument is written and computed; Lean proves only the step identities and two integer arc lemmas. No field of the\n"
  f"  package is discharged. {NOTP}\n")
o = ("from the referees' own\n  generators (referee A of 138 and of 140), which reproduce them byte for byte; the contributor's generated files are\n"
     "  not in the repository, and the request to add them stays open.")
rep(E, o, "from the referees' own\n  generators (referee A of 138 and of 140), which reproduce them byte for byte; the contributor's own generated files,\n"
          "  added to the repository afterwards and compiled, are statement-identical (C12.86).")
# C12.81, C12.44, C12.72: the second run, current state
SAMPLE = ("the second program was run on a 1 % sample of 121,712 bases (120,000 random, stratified over the range, plus 1,712 near\n"
          "  the top where the first run recorded a pair or word line) on our own machine and agrees with the first run at every\n"
          "  one: nice = 0 in both, 6,770 low-end lines identical, 68 words with the same verdict, 67 first-run words excluded by the\n"
          "  second program's length rule, no failure. It is not a second full run: everything below 16,000,000 still rests on one\n"
          "  full run; a defect of the first run affecting more than about one base in 25,000 would very likely have shown. The\n"
          "  machine restarted once during the run (a power cut); the run was resumed and lost nothing\n"
          "  (`PUSH24/XII6/run2/sample1pct/RESULT.md`, `compare_final.txt`).")
t, i, j = entry(E, "## C12.81 "); s = t[i:j]; h_end = s.index("\n")
s = ("## C12.81 Conjecture 12, a second program for the exact computation 1,000,001 ≤ b ≤ 16,000,000 (b mod 5 ≠ 1): `c12x.c` "
     "version 4 reviewed and a cluster package built and tested; not run on the cluster; a 1 % sample run, agreeing at every base "
     "(2026-12-20 14:53–21:40 UTC and 2026-12-21; the M4 and eventeo; `PUSH24/XII6/run2/`: `DESIGN.md`, `IMPLEMENTATION.md`, "
     "`REVIEW.md`, `REVIEW-V2.md`, `REVIEW-V3.md` (with \"Version 4\"), `PUSH24/XII6/run2/anvil2/README.md`, "
     "`PUSH24/XII6/run2/anvil2/NOTES.md`, `PUSH24/XII6/run2/sample1pct/`)" + s[h_end:])
a = s.index("- **Status: prepared; NOT RUN.**"); b_ = s.index("\n- **", a + 3)
s = (s[:a] + "- **Status:** not run on the cluster (the user's decision: no defect is known in the first program). Instead " + SAMPLE
     + s[b_:])
files[E] = t[:i] + s + t[j:]
bullet(E, "## C12.44 ", "- **Since** (2026-12-20 21:36 UTC): a second run of this computation",
  "- **Since** (2026-12-21): a second, independent program (C12.81) re-ran a 1 % sample of 121,712 of these bases and agrees at\n"
  "  every one; it is not a second full run, and this entry remains the only full run.\n")
bullet(E, "## C12.72 ", "- **Since** (2026-12-20 21:36 UTC), to the weakest-inputs paragraph",
  "- **Since** (2026-12-21), to the weakest-inputs paragraph (item (i)): below 16,000,000 the record rests on one full run (C12.44);\n"
  "  bases re-run by an independent program: 355 + 121,712 (the latter a 1 % sample by the second program of C12.81, all\n"
  "  agreeing; not a second full run).\n")

# ---------------- READMEs, FOR-DAN
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
OLDW = "(355 bases with all digits, 600 bases on every reported value; a second full run with an independent program was prepared (C12.81) and will not be run; a random 1 % of the bases is being run with it on a local machine)"
NEWW = "(355 bases with all digits and, by the independent second program of C12.81, a 1 % sample of 121,712 bases, all agreeing; 600 bases on every reported value; not a second full run)"
for p in (P, D, F): rep(p, OLDW, NEWW)
RUN2 = ("a second program sharing no code with the first, reviewed over four versions, with a tested cluster package in "
        "`PUSH24/XII6/run2/`; not run on the cluster. Instead " + SAMPLE.replace("\n  ", " "))
for p, pre in ((P, "- **Second exact run below 16,000,000 (C12.81):** "), (D, "  - **Second exact run below 16,000,000 (C12.81):** ")):
    t = get(p); a = t.index(pre); b_ = t.index("\n", a)
    files[p] = t[:a] + pre.replace("Second exact run below 16,000,000", "A second program below 16,000,000") + RUN2 + t[b_:]
TBL = ("**An upper bound on the count (TB.1, TB.2):** for prime b ≥ 3 there are at most (b − 2)·∏_{i=1}^{L−1}(b − 2i) = "
       "b^L·e^(−c·b + O(1)) nice numbers, c = ½(0.4 + 0.6·ln 0.6) = 0.04675…, below |I_b| from the prime 59 on (ours in writing; "
       "in Lean, contributed); for every prime power b = p^a the same with first factor b − p^⌊a/2⌋ − 1, and for every base "
       "b^L·e^(−c·b + O(1)) asymptotically (contributed, in writing, checked twice; the constant not given); the exact product "
       "bound for other composite bases is open")
for p in (P, D):
    t = get(p); a = t.index("- **An upper bound on the count (TB.1"); b_ = t.index("\n", a)
    files[p] = t[:a] + "- " + TBL + "." + t[b_:]
L6 = ("**Designed roots (C6B.1, ours; written, checked twice; not in Lean):** for every odd k ≥ 21, b = 2^k, an explicit "
      "n ∈ I_b with D(n) ≥ 9b/10 − 311·b^(2/3), improving the written (5/6 − o(1))·b of C6A; vacuous at small k (it says "
      "something from about k = 26 and exceeds 5/6 only from about k = 37); even k not treated. The conjecture was already settled")
L3 = ("**One designed root (C6B.2, ours; written, checked twice; not in Lean):** for every odd k ≥ 25, b = 2^k, an explicit "
      "n ∈ I_b whose exterior positions carry at least 4b/5 − 281·b^(2/3) distinct digit values: the first explicit object of "
      "the kind the conjecture asks about. It proves nothing about conjecture 3 (one root, o(b) defects)")
L4 = ("**Contributed (2026-12-21):** **C4.2 (contributed by Lumen, pull request 155; both referees: proved as stated, in "
      "writing):** a dense-list relative with a shortened window is listed at cost poly(b)·(1 + M^(2−δ) + Z), δ = 1/16 and 1/40, "
      "asymptotically: no saving at any computable base (the factor 2^b is absorbed only for ln b above about 730), no RAM "
      "program, and at base 64 far dearer than the search's present join; no conflict with C4.1; the conjecture stays open")
for p in (P, D):
    addline(p, "### Conjecture 6:", "- **Status:**", "- " + L6 + ".")
    addline(p, "### Conjecture 3:", "- **Shared obstruction**", "- " + L3 + ".")
    addline(p, "### Conjecture 4:", "- **Shared obstruction**", "- " + L4 + ".")
rep(P, "(`contrib/lumen/window-ov/`); each checked twice here. All seventy-five contributed by Lumen.",
    "(`contrib/lumen/window-ov/`); each checked twice here.; conjecture 4, a dense-list relative with a shortened window "
    "(`contrib/lumen/window-list/`); conjecture 12, the generated Lean files of pull requests 138 and 140 and the key list "
    "of 144 (`contrib/lumen/generated-lean/`); the tree bound in Lean for primes and in writing for prime powers and every "
    "base (`contrib/lumen/tail-tree/`); each checked twice here. All seventy-eight contributed by Lumen.")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C6B.1, C6B.2, TB.2, C12.86, C4.2 recorded**: designed roots in base 2^k (A2: D(n) ≥ 9b/10 − 311·b^(2/3); A1: an exterior with 4b/5 − 281·b^(2/3) distinct values; ours, written, checked twice); the tree bound in Lean for primes, in writing for prime powers; generated Lean files and key list in the repository; a dense-list relative of #4 (no saving at computable bases). The 1 % sample of the second program agrees at all 121,712 bases.\n")
rep(F, "CMP.1, TB.1, AG.1,", "CMP.1, TB.1, AG.1, C6B.1, C6B.2, TB.2, C12.86, C4.2,")

# ---------------- OPEN.md
block_s = None
def block(p, start, end, new):
    t = get(p); assert t.count(start) == 1, (p, start[:60], t.count(start)); i = t.index(start); j = t.index(end, i + len(start))
    files[p] = t[:i] + new + t[j:]
block(O, "- **(b) Conjecture 12, exact computations: done to 16,000,000**", "- **(c) Conjecture 1.**",
      "- **(b) Conjecture 12, exact computations: done to 16,000,000** (C12.44, 2026-12-16: every base ≤ 16,000,000 merged and\n"
      "  verified, none nice; with the recorded theorems every base with b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows\n"
      "  are closed). The prime run 10⁶ < b − 1 < 6,880,923 on a second machine agrees with the cluster run base by base at all\n"
      "  390,565 bases. A second program with no code in common (C12.81, `PUSH24/XII6/run2/`) re-ran a 1 % sample of 121,712\n"
      "  bases and agrees at every one; it is not a second full run. Program: `PUSH24/XII6/bridge.c`.\n")
block(O, "- **(P1) The tree bound, in Lean.**", "- **(P2) The tail law.**",
      "- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing).** TB.1 (ours, in writing) and TB.2\n"
      "  (contributed, pull request 158): for prime b the bound T_k(b) ≤ (b − 2)·∏_{i=1}^{k−1}(b − 2i) and #{n ∈ I b : n nice} ≤\n"
      "  (b − 2)·∏_{i=1}^{L−1}(b − 2i) are proved in Lean on the pinned definitions; for every prime power b = p^a,\n"
      "  T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i) in writing; for every base, T_L ≤ b^L·e^(−c·b + O(1)) in writing, asymptotically.\n"
      "  *Still open:* the exact product bound for composite bases that are not prime powers (it held in every count made,\n"
      "  `AGENDA/CHECK-B.md` §3); an explicit constant in the every-base bound; the prime-power bound in Lean.\n")
rep(O, "- **(P7) Conjecture 1, rigidity sharp.**",
    "- **(P8) Designed roots in Lean.** Theorems A1 and A2 of `C6B/` (C6B.1, C6B.2: for odd k, explicit roots in base 2^k with\n"
    "  D(n) ≥ 9b/10 − 311·b^(2/3), and with at least 4b/5 − 281·b^(2/3) distinct exterior digits) in Lean, on the existing\n"
    "  packages `F6A/` and `F6X/` (the lane calculus of `C6A/` is there for the bound 3b/4). *Done:* the two theorems in Lean,\n"
    "  with the pinned D(n) of `F6A/conj6a/Check.lean`.\n"
    "- **(P9) Designed roots, even exponents.** The same two statements for even k (not treated in `C6B/`), or a reason they fail.\n"
    "- **(P7) Conjecture 1, rigidity sharp.**")
block(O, "- **(e) Claims and checks.**", "- **(f) Conjecture 12, the layer above Theorem S",
      "- **(e) Claims and checks.** No claim is open. Under check: nothing. Pull requests 46 to 158 are checked and recorded;\n"
      "  every claim up to issue 156 was delivered and is closed, the generated Lean files of pull requests 138 and 140 among\n"
      "  them (C12.86). Third readings done: the chain in the gap (`contrib-checks/pr104/CHECK-C.md`), at 10⁹\n"
      "  (`contrib-checks/pr88/CHECK-C.md`), at 9·10¹² (`contrib-checks/pr76/CHECK-C.md`), the whole chain at 10¹⁴\n"
      "  (`contrib-checks/pr72/CHECK-C.md`), and pull request 60's analytic inputs (C12.45).\n")
rep(O, "from 7 tests on. Dense lists: claimed (issue 153, item 1(e)).\n",
    "from 7 tests on. Dense lists with a shortened window: C4.2, asymptotic only (no saving at any computable base).\n")
rep(O, "    set has no M^(2−δ) algorithm (C4.1), so an algorithm must use the forced digits or the lists' structure. Dense lists\n"
       "    are claimed (issue 153); a delivered method is priced against the record's benchmark (k certified digits per low\n"
       "    entry for less than b^⌈k/2⌉, `DEAD-ENDS.md` §1).\n",
    "    set has no M^(2−δ) algorithm (C4.1), so an algorithm must use the forced digits or the lists' structure. On dense lists\n"
    "    with a shortened window an asymptotic M^(2−δ) algorithm exists (C4.2, δ = 1/16 and 1/40), with no saving at any\n"
    "    computable base and far dearer than the present join at base 64.\n")
rep(O, "    other 2L there is no lower bound of any kind (not e^(−Cb)·|A_b| for any C, nor one root with all 4L exterior letters\n"
       "    distinct in a large base).",
    "    other 2L there is no lower bound of any kind (not e^(−Cb)·|A_b| for any C); one explicit root in every base 2^k, k odd\n"
    "    ≥ 25, has at least 4b/5 − 281·b^(2/3) distinct exterior values (C6B.2), but not all 4L distinct.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|2[01]) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------------- publish.py
PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"contrib-checks/pr155/", "contrib-checks/pr157/", "contrib-checks/pr158/",[^\n]*', "", t); assert n == 1
t, n = re.subn(r'\n[ ]*"PUSH24/XII6/run2/sample1pct/",[^\n]*', "", t); assert n == 1
files[PP] = t
rep(PP, '                    "contrib-checks/pr132/B/elines_hits.txt",',
    '                    "contrib-checks/pr132/B/elines_hits.txt",\n'
    '                    "contrib-checks/pr157/B/keys_rows_bits.txt",   # raw output, 1.4 MB\n'
    '                    "PUSH24/XII6/run2/sample1pct/run1_lines.txt.gz",   # the first run\'s extracted lines (raw)')
rep(PP, '    ("C6A", "C6A"),', '    ("C6A", "C6A"),\n    ("C6B", "C6B"), ("AGENDA/line-a-test", "AGENDA/line-a-test"),')
rep(PP, '"TB.1", "AG.1",', '"TB.1", "AG.1", "C6B.1", "C6B.2", "TB.2",')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C6B.1, C6B.2 (designed roots in base 2^k: A2, D(n) ≥ 9b/10 − 311·b^(2/3); A1, exterior ≥ 4b/5 − 281·b^(2/3); ours, written, checked twice, not in Lean); TB.2 (tree bound in Lean for primes; written for prime powers and every base), C12.86 (generated files and key list in the repository), C4.2 (dense-list relative of #4; no saving at computable bases). The 1 % sample of the second program agrees at all 121,712 bases (not a second full run). Since round 84: a sampler (twice), a prober (twice), two provers, two checkers, six referees, a compiling agent. Usage estimate 42 % / 41 % at 18:36 UTC.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C6B.1 and C6B.2 (Theorems A2 and A1, designed roots in base 2^k; ours, written, "
    "checked twice, not in Lean), TB.2 (pull request 158), C12.86 (157), C4.2 (155; line E closed), the 1 % sample of the second program "
    "(121,712 bases, all agreeing; not a second full run; C12.81, C12.44, C12.72 rewritten to the current state). The batch's Lean "
    "compiles (`contrib-checks/compile-2026-12-21/REPORT.md`: all 21 contributed files, exit 0, standard axioms) were deferred by a power "
    "cut at the maintainer's home at about 15:19 UTC (their word): one machine restarted (the sample run resumed and lost nothing), the "
    "other could not be woken until they powered it on at about 18:07 UTC. The harness declined the compiling agent's write of its report; "
    "the director wrote it from the returned text. Since round 84: a sampler (twice), a prober (twice), two provers, two checkers, six "
    "referees, a compiling agent. Usage estimate 42 % / 41 % at 18:36 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

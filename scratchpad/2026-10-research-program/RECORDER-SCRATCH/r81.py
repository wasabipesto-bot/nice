import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-20"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
RD = "`PUSH24/XII6/run2/`"
T81 = f"""## C12.81 Conjecture 12, PREPARATION of a second run of the exact computation 1,000,001 ≤ b ≤ 16,000,000 (b mod 5 ≠ 1) with an independent program: program `c12x.c` version 4 reviewed and a cluster package built and tested; NOT RUN (2026-12-20 14:53–21:40 UTC; the M4 and eventeo; {RD}: `DESIGN.md`, `IMPLEMENTATION.md`, `REVIEW.md`, `REVIEW-V2.md`, `REVIEW-V3.md` (with "Version 4"), `PUSH24/XII6/run2/anvil2/README.md`, `PUSH24/XII6/run2/anvil2/NOTES.md`)

- **Status: prepared; NOT RUN.** Nothing was submitted to the cluster; whether it runs is the user's decision. Nothing about
  conjecture 12 changes: below 16,000,000 the record still rests on the one run of C12.44.
- **Why:** everything below 16,000,000 rests on one run of one program (`bridge.c`, C12.44). The design's finding about that
  run: `bridge.c` uses no classification theorem (Theorem L is not used); the completeness of its sieve rests on the
  correctness of the digit closed forms and of the inversion, and on the pigeonhole step max(K(a), J(c)) ≥ ⌈L/2⌉.
- **The program:** `c12x.c` version 4, sha256 `c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326`: the
  independent implementation of 2026-12-15 (`REVERIFY/c12-second/`) lifted to 128 bits, with a linear-time sieve and a
  linear-time exact word check through the repunit identity n = c·R_v + a·b^v·R_u. No line of code in common with
  `bridge.c` or its package. **Caveat (the design's own):** the sieve was written by an author who had read `bridge.c`,
  so it is independent in code, not in authorship; every digit's closed forms are checked against definitional digits
  at run time.
- **Review** (one reviewer who had not read the first program), over four versions:

  | version | change | reviewer's verdict |
  |---|---|---|
  | v1 | — | fit to run after one change: the word check was quadratic (about 26 h per word near the top on the M4; the packager found it independently, about 56 h on eventeo) |
  | v2 | linear word check | fit to run as it is |
  | v3 | every word's digit strings checked modulo 2⁶¹ − 1 and 2⁶¹ − 31 | fit to run; no defect |
  | v4 | every digit < b | fit to run |

  The reviewer proved every step of the chain from the definition (every discard rule and closed form), checked the
  integer ranges at b ≤ 16,000,000, ran fault injection (mutants), and wrote an own brute force: every two-run word in
  bases 2 to 300 (611,953,325 words; the only nice one is 69 in base 10), and exact ends and survivor sets at every base
  101 to 10,000 and ten larger bases (0 mismatching bases).
- **Certified at run time for each word that reaches the word check (the reviewer's words):** "The two strings consist of
  digits in [0, b)"; their lengths are ≤ 2L and ≤ 3L with non-zero top digits; they agree with n² and n³ modulo
  p₁p₂ ≈ 2¹²², "unless a wrong value agrees with the true one modulo both primes", "a coincidence of probability about
  2⁻¹²² per word". **Not certified at run time:** "that the word is the intended one (enumeration, L, the cuts); that
  discarded digits and words were rightly discarded (the sieve, LOW/HIGH/AM); the verdict logic itself". These rest on
  the proofs, the closed-form self-checks and the tests.
- **Agreement with the first run:** at 320 word-bearing bases, 213 words in both runs with the same verdict, 163 first-run
  words excluded by this program's length rule (confirmed by exact lengths), none only in the new program; 309 further
  bases compared line by line by `compare12.py`: the runs agree. ASan and UBSan builds: no report.
- **The package** `PUSH24/XII6/run2/anvil2/` (package version 2; tarball sha256
  `9b459be3dc2744c4fbb1eb0b5366b55ba624ddebbed2a2da7899ad3b8b7f0451`; 21,000 blocks with its own block rule and merge;
  `compare12.py` for the base-by-base comparison with the first run; the allocation is a placeholder):

  | tested | how |
  |---|---|
  | with program v4 | end to end in a Rocky Linux 8 container with Python 3.6 (setup, checksums, audit, reduced calibration, a miniature run with killed workers, a time limit and the merge); sanitizers on eventeo |
  | only with earlier program versions | the seven refusal paths and the halt on a failing block; the gcc 8.5 build; `compare12.py` on its 309 bases |
  | not testable from here | the scheduler, the cluster's filesystem, compiler and Python, 128 workers at once, a full production block |

- **Cost:** about 7,000 core-hours (4,900 to 9,400) by the package's model. The first program's own calibration on the
  cluster came to 8,504; this program measured 0.965 times the first on the same x86 machine. The calibration job refuses
  above 10,000.

"""
rep(E, HDR, HDR + T81)
since(E, "## C12.44 ", f"- **Since** ({DAY} {ST} UTC): a second run of this computation with an independent program is PREPARED, not run (C12.81, {RD}: program `c12x.c` v4 reviewed over four versions, cluster package tested in a container); whether it runs is with the user. This entry is still the only full run.")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC), to the weakest-inputs paragraph (item (i), which still names the single run C12.44): a reviewed second program and a tested cluster package for a full second run below 16,000,000 exist (C12.81); it has not been run.")

P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
LINE = (f"**Second exact run below 16,000,000 (C12.81, prepared {DAY}, NOT RUN):** a second program sharing no code with "
        "the first, reviewed over four versions, and a tested cluster package (about 7,000 core-hours) are ready in "
        "`PUSH24/XII6/run2/`; whether it runs is with the user. Below 16,000,000 the record still rests on one run (C12.44).")
t = get(P); i = t.index("- **In Lean, since 2026-12-20 19:08 UTC:**"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + "- " + LINE + "\n" + t[j:]
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - " + LINE + "\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.81 recorded**: a second exact run below 16,000,000 with an independent program PREPARED (program reviewed, package tested), not run; the user decides.\n")
rep(F, "F12S.13, C12.78, C12.79, C12.80, C2.1,", "F12S.13, C12.78, C12.79, C12.80, C2.1, C12.81,")
rep(O, "cross-machine check only. [Done 2026-12-17: merged and verified, and identical base by base to the cluster run at all 390,565 bases.]",
    f"cross-machine check only. [Done 2026-12-17: merged and verified, and identical base by base to the cluster run at all 390,565 bases.] [{DAY} {ST} UTC: a second full run 1,000,001–16,000,000 with an independent program is prepared, not run (C12.81, `PUSH24/XII6/run2/`); whether it runs is with the user.]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

PP = "PUBLIC/publish.py"
rep(PP, '                    "PUSH24/XII6/run2/",   # an assessment in progress; not published\n',
    '                    # run 2 (C12.81): published except raw outputs and mutant sources\n'
    '                    "PUSH24/XII6/run2/out/", "PUSH24/XII6/run2/v2/mut/", "PUSH24/XII6/run2/v3/mut/",\n'
    '                    "PUSH24/XII6/run2/v2/pred1.out", "PUSH24/XII6/run2/v2/plain_run_101_3000.out",\n')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| C12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.81: a second exact run 1,000,001–16,000,000 with an independent program PREPARED (`c12x.c` v4 reviewed over four versions; cluster package tested in a container; about 7,000 core-hours); NOT RUN; the user decides. Since round 80 about ten agent turns (implementer three times, reviewer three times, packager three times). Usage estimate 19 % / 16 % at 21:33 UTC; eventeo powered off at 21:33 UTC.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-20"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.81: the preparation of a second exact run below 16,000,000 with an independent program (`c12x.c` v4, sha256 c8bb3af4…f22326; four reviewed versions; package `PUSH24/XII6/run2/anvil2/`, tarball sha256 9b459be3…7f0451). NOT RUN; nothing submitted; whether it runs is with the user. `PUSH24/XII6/run2/` is now published except `out/`, the mutant directories `v2/mut/`, `v3/mut/` and two raw outputs of `v2/`; the tarball itself is skipped as binary, as for the first package. Since round 80 about ten agent turns (implementer three times, reviewer three times, packager three times). Usage estimate 19 % / 16 % at 21:33 UTC. eventeo powered off at 21:33 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

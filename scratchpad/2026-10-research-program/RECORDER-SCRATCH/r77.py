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

REC4 = ("**C10.4 (2026-12-20, contributed by Lumen, pull request 116; A: proved in Lean as stated; B: the statements are (2) "
        "and (3), some stronger, none false, tested numerically):** §2 of C10.3, equations (2) and (3), proved in Lean (five "
        "theorems in `Lumen.Quadratic`, on our package `LEANC/weyl-top/` taken unmodified; `quadratic_inverse` is a stronger "
        "form). §§1 and 3–6 of C10.3 and its cutoff remain written (`contrib/lumen/quadratic-inverse/`).")
REC5 = ("**C10.5 (2026-12-20, contributed by Lumen, pull request 118; A and B: proved as stated):** conjecture 10's WRITTEN "
        "cutoff lowered from k = 353 to k = 125 (b = 2^k, 4 ∤ k, at least 0.79·|A|/√b in every residue class); 125 is exact for "
        "this argument (binding inequality (11)); `Lift.lean` has no analytic content. Nothing changes for the Lean theorem "
        "(`contrib/lumen/cubic-cutoff/`).")
REC6 = ("**C10.6 (2026-12-20, contributed by Lumen, pull request 120; A: proved as stated, given; B: proved, given):** explicit "
        "thresholds for C10.2's joint law (from 2^192 at δ = .001, 2^256 at δ = .010, 2^2048 at δ = .040), the half-count bound "
        "0.79/√b from 2^256 in any integer base on any nonempty union of classes, every fixed δ < 1/20 eventually, and "
        "conditional digit patterns; each CONDITIONAL on the argument of pull request 118 re-run at other parameters (it reuses "
        "118's argument, not its theorem). The 2^192 row is nearly vacuous there; 256 and 2048 are chosen floors (the first B "
        "where the conditions hold is 192, 225, 1587). C10.2's earlier ln b ≈ 1.1·10⁵ becomes ≈ 125–135 "
        "(`contrib/lumen/explicit-intervals/`).")
RECS = [REC4, REC5, REC6]
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T6 = f"""## C10.6 Explicit thresholds for C10.2 and three further statements, each conditional on the argument of pull request 118 re-run at other parameters: a contributed written proof (Lumen, pull request 120), checked twice here (2026-12-20; `contrib/lumen/explicit-intervals/`, `contrib-checks/pr120/`)

- **Statements** (A, "PROVED AS STATED, GIVEN" the inputs [118-§3], [118-§4], [118-§5] re-run at the exponents of 120,
  not vouched for there; B, "PROVED, GIVEN the named inputs from #118"): (J) the joint law (2) with explicit tests, with
  m = 45, γ = .047: δ = .001 from b ≥ 2^192, δ = .010 from 2^256, δ = .040 from 2^2048; (H) from b ≥ 2^256, on any nonempty
  union of residue classes of the length interval, in any integer base: an interval of ⌊b/2⌋ or ⌈b/2⌉ labels occurs exactly
  ⌊b/2⌋ times with probability ≥ .79/√b; for every fixed δ < 1/20, (2) for all large b; (C) the conditional law (3), up to
  ⌊b^.39⌋ prescribed interior digits, given (2).
- **Conditional, exactly as the referees say:** it reuses 118's argument (§3 initial block, lifting and assembly; §4 the
  coverage table; §5 (9)) re-run at other exponents, not 118's theorem; 120 replaces every base-specific item by its own.
- **The thresholds** (B): the δ = .001 row is nearly vacuous at its endpoint (at b = 2^192, b^δ = 1.14: every edge partition
  is a single interval, no two-part partition or half interval is eligible); 256 and 2048 are valid but chosen floors (the
  first B where the conditions hold is 192, 225 and 1587); the useful explicit statement is (H), through δ = .010.
- **What C10.2's earlier figure becomes** (A): C10.2 as written needed ln b ≈ 1.1·10⁵ (G ≤ b^(1/900)); with 118's coverage
  table the slope is 21, so γ ≈ 1/21 suffices, which brings ln b down to ≈ 125–135 (B ≈ 178–192 at δ = .001).
- **Trust:** a written proof by an outside contributor, read twice here, conditional on 118's argument; Lean only for
  `Relative.lean` (compiled by A). Contributed by Lumen.

"""
T5 = """## C10.5 Conjecture 10's written cutoff lowered from k = 353 to k = 125 at c = 0.79: a contributed written proof (Lumen, pull request 118), checked twice here; nothing changes for the Lean theorem (2026-12-20; `contrib/lumen/cubic-cutoff/`, `contrib-checks/pr118/`)

- **Statement** (B): for every b = 2^k with k ≥ 125 and 4 ∤ k, on any residue class of the length interval,
  |P(S = b/2) − P(S_mod = b/2)| < 2b⁻², hence √b·P(S = b/2) > 0.79 in every class, and so on the sieve.
- **Referees:** A: PROVED AS STATED; every margin at k = 125 in exact arithmetic; the binding inequality (11),
  G^21.05 ≤ b, gives G^21.05/b ≈ 0.7412 at k = 125 and fails at every k ≤ 124: **125 is exactly the cutoff of this
  argument**; four conservative slips; `Lift.lean` compiled (no analytic content). B: PROVED AS STATED; §§2–6 re-derived;
  margin at 125 is 0.30 in ln b.
- **Trust:** a written proof by an outside contributor, read twice here; Lean only for the lifting identity. The Lean
  theorem `Conj10.conj10_holds` and its witnesses are unchanged. Contributed by Lumen.

"""
T4 = """## C10.4 §2 of C10.3 (equations (2) and (3)) proved in Lean: five theorems in `Lumen.Quadratic` on our `LEANC/weyl-top/` taken unmodified (Lumen, pull request 116), checked twice here (2026-12-20; `contrib/lumen/quadratic-inverse/`, `contrib-checks/pr116/`)

- **What it is:** `spacing` (equation (2), with zero tolerance also allowed), `leading`, `linear_transfer`,
  `quadratic_inverse` (a stronger form of (3): M ≥ 512/d⁴, B-numerator 3104) and `c10_3_eq3` (equation (3) exactly).
- **Referees:** A: PROVED IN LEAN AS STATED; all four files compiled against `WeylTop.Basic` and `WeylTop.VanDerCorput`
  unmodified, standard axioms only. B: the five statements are (2) and (3) of C10.3 §2, some stronger; none refuted in about
  18 million parameter cases (and 46 billion (n, q) pairs for `linear_transfer`).
- **What remains written:** §§1 and 3–6 of C10.3 and its cutoff.
- **Trust:** Lean, compiled and statement-audited by two referees. Contributed by Lumen.

"""
rep(E, HDR, HDR + T6 + T5 + T4)
since(E, "## C10.2 ", f"- **Since** ({DAY} {ST} UTC): explicit thresholds, conditional on the argument of pull request 118 re-run at other\n  parameters (C10.6): from 2^192 (δ = .001, nearly vacuous there), 2^256 (δ = .010), 2^2048 (δ = .040); the earlier ln b ≈ 1.1·10⁵\n  becomes ≈ 125–135.")
since(E, "## C10.3 ", f"- **Since** ({DAY} {ST} UTC): its §2 is in Lean (C10.4); its written cutoff is superseded by 125 (C10.5).")
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
SENT10 = ("Since 2026-12-20: §2 of C10.3 is in Lean (C10.4); the written cutoff is now k = 125 (C10.5, exact for that "
          "argument; the Lean theorem unchanged); explicit thresholds for C10.2, conditional on C10.5's argument re-run at "
          "other parameters (C10.6).")
rep(P, "- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/),",
    "- **Since 2026-12-20:** " + SENT10 + " " + " ".join(RECS) + "\n- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/),")
rep(P, " All fifty-six contributed by Lumen.",
    "; conjecture 10: §2 of the cutoff 353 in Lean (`contrib/lumen/quadratic-inverse/`), the written cutoff 125"
    " (`contrib/lumen/cubic-cutoff/`) and explicit thresholds, conditional (`contrib/lumen/explicit-intervals/`), each checked"
    " twice here. All fifty-nine contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 10:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C10.4–C10.6 recorded**: #10's C10.3 §2 in Lean; written cutoff 125; explicit thresholds for C10.2 (conditional on 118's argument). Claim: issue 121.\n")
t = get(F); i = t.index("**The written cutoff 353 and the interval law in large bases"); j = t.index("\n\n", i)
files[F] = t[:j] + "\n\n**The cutoff 125, §2 in Lean, explicit thresholds (contributed by Lumen, pull requests 116, 118, 120, each read twice; 2026-12-20).** " + " ".join(r.replace("**", "") for r in RECS) + t[j:]
rep(F, "C10.2, C10.3,", "C10.2, C10.3, C10.4, C10.5, C10.6,")
rep(O, "**Claimed: a Lean proof of §2 of `contrib/lumen/half-353/` (issue 115, the contributor\n  Lumen, acknowledged).**",
    f"[Delivered {DAY}: issue 115, C10.4.] **Claimed: item 2(f), the distinct-digit central limit theorem on residue classes\n  and after conditioning (issue 121, the contributor Lumen, acknowledged).**")
rep(O, "Open: below k = 353; an explicit threshold for C10.2.]",
    f"Open: below k = 353; an explicit threshold for C10.2.] [{DAY} {ST} UTC: C10.3's §2 in Lean (C10.4); the written cutoff is\n  now k = 125 (C10.5, exact for that argument); explicit thresholds for C10.2 from 2^192 / 2^256 / 2^2048, conditional on C10.5's\n  argument re-run (C10.6). Still open: the Lean theorem's own cutoff; a written cutoff below 125 needs a new argument.]")
rep(O, "105, 107, 109, 111 and 113 were delivered and are closed.", "105, 107, 109, 111, 113, 115, 117 and 119 were delivered and are closed.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"contrib-checks/pr116/", "contrib-checks/pr118/", "contrib-checks/pr120/",[^\n]*', "", t); assert n == 1; files[PP] = t
rep(PP, '"C10.2", "C10.3",', '"C10.2", "C10.3", "C10.4", "C10.5", "C10.6",')
Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: #10: C10.3 §2 in Lean (C10.4); written cutoff 125 (C10.5); explicit thresholds, conditional (C10.6).** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C10.4–C10.6 (Lumen, pull requests 116, 118, 120, merged 05:12 UTC; six referees, none negative; findings posted 05:25, 05:31, 05:32 UTC): C10.3's §2 in Lean; conjecture 10's written cutoff 125 (exact for that argument); explicit thresholds for C10.2, conditional on 118's argument re-run. Issues 115, 117, 119 closed; claim 121. eventeo on 05:13–05:26 UTC. Deviations as reported: B of 116, sub-second sed/python file edits on ivory; A of 120, two one-second python string edits on ivory; B of 118 wrote FIRST.md after reading the proof (statement and proof in one file). Usage at 05:32 UTC: 92 % / 79 % (estimates).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))

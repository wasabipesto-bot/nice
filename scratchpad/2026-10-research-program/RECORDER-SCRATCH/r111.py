import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"; B14 = sys.argv[2]
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
TL2 = f"""## TL.2 The weak tail law at b = 2q for every depth d ≤ b/16 (ours; written proofs; refereed once with the referee's own enumeration, three wording defects repaired and confirmed; the one outside ingredient replaced by a base-free estimate of ours, written by the referee and read a second time by an independent reader; large bases only: ln b ≥ 2,760; the range b/16 < d ≤ b/5 that an existence proof needs is NOT covered; not in Lean) ({DAY}, report repaired 09:40 UTC, referee 09:25–09:41 UTC, second reading of Proposition TV 09:51 UTC (tests completed by 10:18 UTC); `W3/TL-2Q-PE.md`, `W3/tl2q-pe/`, `W3/TL-2Q-PE-REFEREE.md` (§§1–9), `W3/tl2q-pe-ref/`, `W3/TL-2Q-TV-READER.md`, `W3/tl2q-tv-reader/`)

- **Limits first.** Large bases only: ln b ≥ 2,760, a base of about 1,200 decimal digits; nothing is claimed below it. The threshold
  comes from Proposition TV's hypothesis τ(P) ≤ b^(m/16) and the constants of the chain, not from an attempt to make it small; every
  base of TL.1's tables is far below it, so the data and the theorem do not overlap. Depths d ≤ b/16 only. **Not proved:** the
  inequality (B′) (the count of nodes whose letter set is not balanced); hence the tail law for b/16 < d ≤ b/5, and b/5 is what an
  existence argument needs: **no existence statement for bases 2q follows.** Also not proved: the tail law in form (a) with the
  constant (b − 4)/(b − 1) seen in TL.1's data; items 1 (beyond the Laplace identity), 2, 3, 4 of the report's §5 (judgements and routes,
  read, not refereed). Only bases b = 2q with q ≥ 5 prime. Who checked what: one prover, one referee with its own programs, one second
  reader for the referee's own proposition; no Lean; no second referee for Lemma C and Theorem A.
- **Theorem A** (the referee: "proved as stated"; with Proposition TV without [L]): for every prime q with ln(2q) ≥ 2,760 and every
  1 ≤ d ≤ b/16 (b = 2q), |T_d(2q)/M_d(2q) − 1| ≤ 3·q^(−1/6): the weak tail law on a linear range of depths (TL.1 had it for d = o(√b),
  Lemma Z, which covers the depths below 12·log₂ q here). The threshold 2,760: the reader's §4 recomputation with Proposition TV's
  constant (2,759.7 at d = 41, the maximum over 41 ≤ d ≤ 10⁵).
- **Lemma C (the contraction)** (proved as stated): for n ≥ 2, |U| = 2j, F′ = b − 2j − 2(n − 1), f_min ≥ 2n and every class c mod 2^n,
  g_n(U; c) = g_(n−1)(U; c mod 2^(n−1))·(F′(F′ − 1)/b²)·(1 + θ), with |θ| ≤ Λ·(2D/F′ + max(D², F′)/(F′(F′ − 1))), Λ a product of n − 1
  factors, one per level 2^h, each of size (imbalance of the free letters between sibling classes mod 2^h)/(number of free letters);
  proved by a sign-reversing involution on the lower digits. The referee's own enumeration (written from the statement only): every
  even-size U and every class at b = 10, n = 2 (416 cases) and b = 14, n = 2 (35,968), adversarial cases at b = 14, 22, 26 with n = 3, 4:
  0 failures, |θ|/bound ≤ 0.60; a mutation of the involution fails in 20 of 20 cases, so the checks are not vacuous.
- **Theorem R′** (TL.1's Theorem R with any block length 1 ≤ n ≤ m − 1), **Corollary A1** ((PE) of TL.1: |η_(j,n)| ≤ 7·q^(−1/6) for
  42 ≤ j + n ≤ b/16), **Corollary A2** (for d ≤ b^(1−δ) the ratio T_d/M_d is frozen from depth 12·log₂ q on, up to b^(−A) for every A):
  proved as stated. **Theorem B and Corollary B′ (i), (ii)**: proved as stated, as CONDITIONAL statements: given
  **(B′ on J) #{{v ∈ N_j(2q): U(v) is not κ-balanced}} ≤ q^(−2−2log₂(1/ε))·M_j(2q) for every j ∈ J and all b = 2q ≥ b₁**
  (quoted from the report), on J = [b/16 − n_κ, (1 − ε)q], the bound |T_d/M_d − 1| ≤ 4·q^(−1/6) holds for every 1 ≤ d ≤ (1 − ε)q (and
  (PE) with 9·q^(−1/6)); "(B′) is the missing inequality of this route, not shown to be necessary". The exact Laplace identity: proved.
- **Proposition TV** (the referee's, its §3): let b ≥ 3, m ≥ 1, 5m ≤ r ≤ 5m + 5, B = b^m, P = b^r, x uniform in [0, P), a = x mod B,
  C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B; if τ(P) ≤ b^(m/16), then the total-variation distance of (a, C(x)) from uniform on (ℤ/B)³ is at most
  16·b^(−m/16); at b = 2q this holds for every m ≥ 1 once ln b ≥ 77. The outside paper on conjecture 3 proves an estimate of this kind
  in its prime-power section only and uses the prime power only in a divisor count. Written by the referee of this line and READ A
  SECOND TIME, line by line, by an independent reader: "Proposition TV: proved as stated [P]. Every step holds as written; the
  constants are right, and the final 16 is reached (the sum is 15.43). No repair is needed." (The reader remarks that about 10.8
  would do; it does not propose to change the statement.) The reader's tests (own programs, 0 failures): exact energies two ways at
  b = 6, 8, 9 (= 3 with m = 2), 10, and {B14}; the Gauss bound for every P ≤ 400 (21,413,400 cases) and sampled larger P, with a mutation
  that fails; gcd facts, the Fejér tail, the constants. The final inequality cannot be tested where it is non-vacuous.
- **The effect on TL.1:** the statements labelled "[P given L]" there (Theorem R, Corollary R, the chain) hold without [L], with the
  thresholds of the reader's §4 (Corollary R: ln b ≥ 10,106 for d ≥ 12, ln b ≥ 2,586 for d ≥ 42). The labels inside the reports stay
  "[P given L]" (the director's dated notes at their heads say why); the record says proved, with who read what above.
- **Not covered by the referee:** §5 items 1 (beyond the identity), 2, 3, 4; the model estimate of the (B′) paragraph; Lemma Z with a
  forbidden list; the author's programs; η_(j,n) on exact trees at n = 3, 4; an explicit b₀ for Theorem B and Corollary A2; a numerical
  test of Theorem A (impossible at b ≥ e^2760). Not covered by the reader: the rest of Theorem R/R′, Lemma C and the rest of Theorem A.

"""
t = get(E); a = t.index("## F12S.16 ")
files[E] = t[:a] + TL2 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TL.2 added above F12S.16", "times": 1})
SUP = f" [Superseded {DAY}: [L] is proved here, see TL.2; (PE) is proved for 42 ≤ j + n ≤ b/16, and the weak tail law for every d ≤ b/16, for ln b ≥ 2,760.]"
rep(E, "- **Not proved:** the parity statement (PE); the tail law at b = 2q in any range beyond k = o(√b); the converse arrows of the chain\n  below; §4 of the report was not refereed; the statement of §2 (form (a)) is a conjecture [J], with observed constants [C].",
       "- **Not proved:** the parity statement (PE); the tail law at b = 2q in any range beyond k = o(√b); the converse arrows of the chain\n  below; §4 of the report was not refereed; the statement of §2 (form (a)) is a conjecture [J], with observed constants [C]." + SUP)
rep(E, "  T ≤ d ≤ q, b ≥ b₀). [L] = S3's total-variation estimate, taken as stated.",
       "  T ≤ d ≤ q, b ≥ b₀). [L] = S3's total-variation estimate, taken as stated." + SUP)

O = "PUBLIC/OPEN.md"
rep(O, "at b = 2q the weak tail law T_k/M_k = 1 + O(k²/b) is proved for\n  k = o(√b) and the tail law to depth ≈ b/5 is reduced to the parity statement (PE) of `W3/TL-2Q.md` §3.3, which is open: TL.1);",
       "at b = 2q (q prime) the weak tail law |T_d/M_d − 1| ≤ 3·q^(−1/6) is\n  proved for every depth d ≤ b/16 when ln b ≥ 2,760 (TL.2, with TL.1); open: the count (B′) of `W3/TL-2Q-PE.md` §4, \"#{v ∈ N_j(2q):\n  U(v) is not κ-balanced} ≤ q^(−2−2log₂(1/ε))·M_j(2q)\" for b/16 − n_κ ≤ j ≤ (1 − ε)q, which would give the range b/16 < d ≤ b/5; small b;\n  the tail law in form (a));")
rep(O, "(an upper bound; the two-sided count at b = 2q is proved only at short depth,\n  TL.1).",
       "(an upper bound; the two-sided count at b = 2q is proved for d ≤ b/16 at\n  large b only, TL.1, TL.2).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

RM = "PUBLIC/README.md"
rep(RM, "two-sided, at b = 2q, T_k/M_k = 1 + O(k²/b) for k = o(√b) only, the tail law beyond that reduced to an unproved parity statement (TL.1).",
        "two-sided, at b = 2q, |T_d/M_d − 1| ≤ 3·q^(−1/6) for every depth d ≤ b/16 at large bases (ln b ≥ 2,760) only (TL.1, TL.2; written, refereed once; the range up to b/5 is open).")

D = "PUBLIC/DEAD-ENDS.md"
rep(D, "  cannot prove the parity statement (PE) either: the 2-adic frequencies on a dual line survive it, one scale down (§3.5, [J]).\n  `W3/TL-2Q.md` §§3.2, 3.5.",
       "  cannot prove the parity statement (PE) either: the 2-adic frequencies on a dual line survive it, one scale down (§3.5, [J]).\n"
       "  `W3/TL-2Q.md` §§3.2, 3.5. A dead end of that averaging, not of the statement: the contraction lemma of TL.2 reaches (PE) by\n  another route for depths up to b/16.")

PP = "PUBLIC/publish.py"
rep(PP, '"W3/TL-2Q-PE", "W3/tl2q-pe",', '', log=False)
rep(PP, '("W3/tl2q-ref", "W3/tl2q-ref"),   # TL.1 (the -PE report and folders stay out)',
        '("W3/tl2q-ref", "W3/tl2q-ref"),   # TL.1\n'
        '    ("W3/TL-2Q-PE.md", "W3/TL-2Q-PE.md"), ("W3/TL-2Q-PE-REFEREE.md", "W3/TL-2Q-PE-REFEREE.md"), ("W3/tl2q-pe", "W3/tl2q-pe"), ("W3/tl2q-pe-ref", "W3/tl2q-pe-ref"),\n'
        '    ("W3/TL-2Q-TV-READER.md", "W3/TL-2Q-TV-READER.md"), ("W3/tl2q-tv-reader", "W3/tl2q-tv-reader"),   # TL.2', log=False)
rep(PP, '"F12S.16", "F12S.17", "TL.1",', '"F12S.16", "F12S.17", "TL.1", "TL.2",', log=False)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: TL.2 (weak tail law at b = 2q for every d ≤ b/16, ln b ≥ 2,760; written, refereed once, the outside "
            "estimate replaced by Proposition TV read twice; (B′) and b/16 < d ≤ b/5 open; no existence statement). OPEN.md, README clause, "
            "DEAD-ENDS updated.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 111):** round 110 published (`d6542dc7`) and synced. TL.2 recorded: the weak tail law at "
    "b = 2q for every depth d ≤ b/16 at large bases (ln b ≥ 2,760); the range up to b/5, and with it any existence statement for bases 2q, "
    "stays open behind the count (B′).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 111 done).** TL.2 recorded; TL.1 superseded notes; OPEN.md (N3 item, P1 clause), README clause, DEAD-ENDS;\n"
    "  RESULTS.md unchanged; log `RECORDER-SCRATCH/clerk-2026-12-24i.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r111_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

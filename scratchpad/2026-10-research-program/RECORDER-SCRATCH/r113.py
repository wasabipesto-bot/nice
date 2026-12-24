import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
TL3 = f"""## TL.3 The weak tail law at b = 2q for every depth d ≤ 0.085·b, by counting the parity-unbalanced nodes (ours; written proofs; refereed in two rounds by one referee with its own enumerations; large bases only: ln b ≥ 2,760; a PARTIAL range: the depth b/5 that an existence proof needs is NOT reached, and this method cannot reach it; not in Lean) ({DAY}, report to 11:50 UTC (repairs 11:13–11:36 UTC), referee round 1 to 11:12 UTC, round 2 11:51–11:56 UTC; `W3/TL-2Q-BP.md`, `W3/tl2q-bp/` (without the superseded copy of the report kept there by the referee, not published), `W3/TL-2Q-BP-REFEREE.md`, `W3/tl2q-bp-ref/`)

- **Limits first.** Large bases only (ln b ≥ 2,760; nothing for smaller b). A partial range: d ≤ 0.085·b; the method's own limit is
  near 0.09·b (c < 0.0878 recomputed by the referee; c < 0.0901 with the distinctness bound, the author's computation, not
  recomputed); b/5 is not reached, and **no existence statement for bases 2q follows.** **Not proved:** the range above 0.085·b up to
  b/5; the hypotheses of Corollary B‴ and (B″); the two inequalities (W1), (W2) of the weight route; the arithmetic of §5 and §8.4 is
  [J] (each "fails" follows from a stated accounting and is not a proof that no route closes); the author's judgement that b/5 needs a
  joint control of square and cube letters, [J]. Who checked what: one prover, one referee (two rounds, its own programs for Lemma C″,
  Lemma P1 and Proposition P2); no second referee; no Lean. False statements met on the way, for the record: the first report's premise
  in §5 (the referee's D1, repaired); two statements of a lead on Lemma P1 (the case i = 1; an exact formula for the distinctness of
  the letters, refuted by enumeration).
- **Theorem P** (the referee: "proved as stated"): |T_d(2q)/M_d(2q) − 1| ≤ 4·q^(−0.0158) for every 1 ≤ d ≤ 0.17q = 0.085·b once
  ln b ≥ 2,760, with the referee's corrected numbers (D7: F = 0.004195, not 0.004200, the room condition holding from q ≥ 6,458; D8:
  δ₃ = 0.015782, written rounded up as 0.0158, the proof having room). It rests on Theorem A′ (hence TL.2's Theorem A, Theorem R′ and
  Proposition TV) and on Lemma P1, Propositions P2, P3, Corollary C♮1, Proposition U♮ and Corollary B^par. **New in kind**, in the
  referee's words: "it is the first range in this line beyond the worst-case limit (2 − √3)/4·b, and it gets there by bounding the
  number of parity-unbalanced nodes through a large-deviation count over all residues (the digit parities of N², N³ form a nearly fair
  chain given the 2-adic part, Lemma P1), not by a bound valid for every letter set." TL.2's bound 3·q^(−1/6) remains the better one for
  d ≤ b/16.
- **Lemma P1** (proved as stated; q ≥ 5 prime, b = 2q, e ∈ {{2, 3}}, μ mod 2^j fixed, ρ uniform on the units mod q^j, N = CRT(μ, ρ), d_i the
  base-b digits of N^e mod b^j, π_i their parities): (a) π_i is determined by μ and the lower digits; (b) for 1 ≤ i ≤ j − 1, given the
  lower digits, d_i is uniform on the q letters of parity π_i; (c) for 2 ≤ i ≤ j − 1, π_i is flipped by bit 1 of the previous letter
  (π_i = β_i ⊕ (k_(i−1) mod 2)), so it is 0 with conditional probability (q ± 1)/(2q). The exclusions i = 0 in (b) and i = 1 in (c) are
  necessary (the referee's mutation test fails there, 16 + 16 failures). **Proposition P2** (proved as stated): the two Chernoff bounds
  for the signed parity sum S, P(S ≥ s) ≤ m(λ)^(j−2)·e^(−λ(s−2)) and, with the distinctness of the letters, the same times
  exp(−κ_q(λ)·[(j² + s²)/4 − 3j/2]/q). **Proposition P3** (proved as stated): for 3 ≤ j ≤ y₁q, #{{v ∈ N_j : |u₀ − u₁| > aq}} ≤ 4e^(2λ+2)·
  e^(−f₁q)·M_j when F(y₁, a, λ) = f₁ > 0 (the constant could be 4e^(2λ+1)).
- **The reductions and tools, each "proved as stated"**: Proposition W (Theorem R′ with weights below the top block and a forbidden list
  on it); Lemma C″; Proposition U (the one-step relation in additive form, no lower bound on T); Corollary B″ with
  **(B″) #{{v ∈ N_j : I_h(S(v)) > q/1600 for some 2 ≤ h ≤ n″}} ≤ q^(−2)·M_j for b/16 − n″ < j ≤ b/5 − n″** and "(B′) implies (B″)" (after a
  notational repair); **Theorem A′**: |T_d/M_d − 1| ≤ 3·q^(−1/30) for every d ≤ 0.066·b, PE's worst-case method at its limit
  (2 − √3)/4; Lemma C♮; Corollary C♮1 (parity alone suffices below depth q/3); Corollary C♮2; Proposition U♮; Corollary B^par (the weak
  tail law for d ≤ y₁q from the one count (P_par)); **Corollary B‴, CONDITIONAL**: if **(B‴) #{{v ∈ N_j : |u₀ − u₁| > q/50, or I_2(S(v)) >
  q^(0.7), or I_3(S(v)) > q^(0.7)}} ≤ q^(−3)·M_j for ⌊0.066·b⌋ − n < j ≤ 0.4q − n**, then |T_d/M_d − 1| ≤ 4q^(−1/30) for every d ≤ b/5 (at most
  eleven linear statistics); Lemma C^ω.
- **[C]** The reach of the method: y₁ < 0.1757 (c < 0.0878), recomputed by the referee; with the distinctness bound y₁ < 0.1803
  (c < 0.0901), the author's computation, NOT recomputed. Lemma P1 and Proposition P2 enumerated by the author and by the referee's own
  program (written from the statements only): every μ mod 2^j and every unit ρ mod q^j at (q, j) = (5, 6), (7, 5), (11, 4), (13, 4),
  (17, 3) and further small pairs, "0 failures"; P2's bounds against the exact tails, "0 violations" (largest ratio 0.857); the mutation
  test fails as it must. The referee's Lemma C″ checks (small parameters and n = 3 at b = 34, 38: 0 failures). The author's exact counter
  at b = 22, 26, 34 equals the recorded counts; its balance statistics (§6) were not recomputed.
- **Not covered by the referee:** the F_κ route and its reach; the scripts of §8.4 and their outputs; the model bound of §8.2 in detail;
  §9.4's own enumeration and the ratios of the false formula; §9.5 (leads); §6's balance statistics; Hoeffding's inequality [L]; an
  explicit b₀ beyond "ln b ≥ 2,760 and large enough".

"""
t = get(E); a = t.index("## F12S.18 ")
files[E] = t[:a] + TL3 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TL.3 added above F12S.18", "times": 1})
rep(E, "  inequality (B′) (the count of nodes whose letter set is not balanced); hence the tail law for b/16 < d ≤ b/5, and b/5 is what an\n  existence argument needs: **no existence statement for bases 2q follows.**",
       "  inequality (B′) (the count of nodes whose letter set is not balanced); hence the tail law for b/16 < d ≤ b/5, and b/5 is what an\n  existence argument needs: **no existence statement for bases 2q follows.** [Superseded 2026-12-24: the proved range is now\n  d ≤ 0.085·b, see TL.3; TL.2's bound stays the better one for d ≤ b/16.]")

O = "PUBLIC/OPEN.md"
rep(O, "at b = 2q (q prime) the weak tail law |T_d/M_d − 1| ≤ 3·q^(−1/6) is\n  proved for every depth d ≤ b/16 when ln b ≥ 2,760 (TL.2, with TL.1); open: the count (B′) of `W3/TL-2Q-PE.md` §4, \"#{v ∈ N_j(2q):\n  U(v) is not κ-balanced} ≤ q^(−2−2log₂(1/ε))·M_j(2q)\" for b/16 − n_κ ≤ j ≤ (1 − ε)q, which would give the range b/16 < d ≤ b/5; small b;\n  the tail law in form (a));",
       "at b = 2q (q prime) the weak tail law is proved for every depth\n  d ≤ 0.085·b when ln b ≥ 2,760 (|T_d/M_d − 1| ≤ 3·q^(−1/6) for d ≤ b/16, TL.2; ≤ 4·q^(−0.0158) for d ≤ 0.085·b, TL.3); open: the range\n"
       "  0.085·b < d ≤ b/5, for example from the hypothesis (B‴) of `W3/TL-2Q-BP.md` §8.2, \"#{v ∈ N_j : |u₀ − u₁| > q/50, or I_2(S(v)) > q^(0.7),\n"
       "  or I_3(S(v)) > q^(0.7)} ≤ q^(−3)·M_j for ⌊0.066·b⌋ − n < j ≤ 0.4q − n\", or by any other route (by the report's judgement it needs a joint\n  control of square and cube letters); small b; the tail law in form (a));")
rep(O, "two-sided count at b = 2q is proved for d ≤ b/16 at\n  large b only, TL.1, TL.2).", "two-sided count at b = 2q is proved for d ≤ 0.085·b at\n  large b only, TL.1 to TL.3).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

rep("PUBLIC/README.md", "two-sided, at b = 2q, |T_d/M_d − 1| ≤ 3·q^(−1/6) for every depth d ≤ b/16 at large bases (ln b ≥ 2,760) only (TL.1, TL.2; written, refereed once; the range up to b/5 is open).",
    "two-sided, at b = 2q, the weak tail law for every depth d ≤ 0.085·b at large bases (ln b ≥ 2,760) only (TL.1 to TL.3; written, refereed; the range up to b/5 is open).")

D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **The tail law at b = 2q beyond 0.085·b: routes that stop (TL.3; nearest earlier item: the averaging item above).** (a) A longer\n"
      "  top block does not help: the levels above log₂ b do not contract [P]. (b) Tilts by forbidden lists, the grid of depths and moment\n"
      "  recursions for the count of unbalanced nodes fail by the report's stated accounting [J]: for notions without a parity condition\n"
      "  (`W3/TL-2Q-BP.md` §5) and for notions with one (§8.4); none of this is a proof that no route closes. (c) The letters of N² alone are not\n"
      "  an exactly solvable urn: the exact formula for the distinctness of the letters given the parity pattern is false, by enumeration\n"
      "  (§9.4). Theorem P stops near 0.09·b; b/5 needs, by the report's judgement, a joint control of square and cube letters.\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", DP + "## 2. Building a nice or nearly nice root instead of searching")

PP = "PUBLIC/publish.py"
rep(PP, '"W3/BRIEF", "W3/H1-",', '"W3/BRIEF", "W3/tl2q-bp/TL-2Q-BP.before-repairs.md", "W3/H1-",', log=False)
rep(PP, '("W3/TL-2Q-TV-READER.md", "W3/TL-2Q-TV-READER.md"), ("W3/tl2q-tv-reader", "W3/tl2q-tv-reader"),   # TL.2',
        '("W3/TL-2Q-TV-READER.md", "W3/TL-2Q-TV-READER.md"), ("W3/tl2q-tv-reader", "W3/tl2q-tv-reader"),   # TL.2\n'
        '    ("W3/TL-2Q-BP.md", "W3/TL-2Q-BP.md"), ("W3/TL-2Q-BP-REFEREE.md", "W3/TL-2Q-BP-REFEREE.md"), ("W3/tl2q-bp", "W3/tl2q-bp"), ("W3/tl2q-bp-ref", "W3/tl2q-bp-ref"),   # TL.3 (the before-repairs copy excluded)', log=False)
rep(PP, '"F12S.18",', '"F12S.18", "TL.3",', log=False)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: TL.3 (weak tail law at b = 2q for every d ≤ 0.085·b, ln b ≥ 2,760, by counting parity-unbalanced nodes; "
            "written, refereed in two rounds; b/5 not reached, no existence statement). OPEN.md, README clause, DEAD-ENDS updated.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 113):** round 112 published (`a6cd86ea`) and synced. TL.3 recorded: the weak tail law at "
    "b = 2q for every depth d ≤ 0.085·b at large bases (Theorem P), beyond the worst-case limit by counting parity-unbalanced nodes; the "
    "method stops near 0.09·b; b/5 and any existence statement for bases 2q stay open.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 113 done).** TL.3 recorded; TL.2 superseded note; OPEN.md, README clause, DEAD-ENDS; RESULTS.md unchanged;\n"
    "  log `RECORDER-SCRATCH/clerk-2026-12-24k.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r113_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

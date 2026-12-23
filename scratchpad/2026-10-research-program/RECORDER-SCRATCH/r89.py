import sys, pathlib, re, json
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:90], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

CR = "zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`"
LEMMAQ = ("**Lemma Q (quadratic digital sums along cubes; a conjecture):** let b run through admissible prime powers and fix τ > 0 and K > 0. "
          "For every set S of at least τL middle indices in [.01L, .99L], every choice of units c_i mod b (i ∈ S), and arbitrary digit factors of "
          "modulus ≤ 1 at all other square and cube positions, |E_(n∈A_b) ∏_(i∈S) e(c_i·d_(L+i)(n³)²/b)·∏_(other positions) f_j(digit_j)| ≤ e^(−Kb) "
          "for b ≥ b₀(τ, K).")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
EX2 = f"""## EX.2 The full-permutation rational-phase lemma (Lemma 2 of the consultation's third turn): holds with changes (one checker, by reading) ({DAY} 04:45 UTC; `EX/LEMMA2-CHECK.md`, `EX/b/`; source `ADVISOR/2026-12-23-exist.astra63-3.txt`)

- **Statement (as checked):** for an alphabet E ⊆ {{0, …, b − 1}} of size M ≥ μb whose Fourier bias max_(1≤h<b) |φ_E(h/b)| is at most a
  small constant ε₀(C, μ) (any bias tending to 0 suffices), σ a uniform bijection from M positions onto E and S_σ = Σ_j b^j·σ(j):
  the sum over the projection's reduced fractions θ (denominator ≤ e^(Cb), coprime to b) with (b − 1)θ ∉ ℤ of |E_σ e(θ·S_σ)| is
  O(b^(−2)) + e^(−cb + o(b)), uniformly in E.
- **Checked by:** one checker, by reading, line by line: **holds with changes**: the hypothesis is the alphabet's Fourier bias
  at most a small constant ε₀ with M ≥ μb; the grid-to-real step needs an L²-truncated expansion; the bound is O(b^(−2)). The
  application to the actual unused alphabet had a gap (ends and guards remove about 4 % of D); the checker repaired it with a
  pointwise large-sieve bound and the paper's end estimate. The repair has not been checked by a second reader.
- **Experiment (the M4, exact):** the kill criterion is not met (the sum falls about 50× from M = 7 to 13 at density 0.22 at fixed
  Q); inconclusive at Q = e^(0.1b) at these sizes; alphabets inside one residue class mod 3 give |E| = 1, so typicality is
  necessary.
- **Unconditional corollary** (uniform permutations only, nothing about roots): S_σ mod q is equidistributed in total variation
  apart from the class forced mod gcd(q, b − 1).
- **What it does not give:** Lemma 2 alone says nothing about actual roots; it is step 5 of the route posed as P13.

"""
EX1 = f"""## EX.1 The route's key lemma F′ cannot be proved by the outside paper's dense estimate; F′ not refuted; Lemma Q stated (one agent, by reading and exact computation) ({DAY} 04:44 UTC; `EX/CONFIGURATION.md`, `EX/a/`)

- **Lemma F′ (the route's key statement, a conjecture):** on roots, a product of single-digit functions bounded by 1 with at least
  τL interior middle factors of Fourier supremum at most (log b)^(−1/4) has average at most e^(−Kb) for every fixed K, uniformly
  against the exterior and end tests (true in the uniform model).
- **Finding (verified by reading the paper's Sections 11–15 and by exact computation):** the reduction there ends in a Gowers norm
  U^(s+2), s + 2 ≥ 3, of the target word, on which quadratic digit phases cancel identically; quadratic digit words keep
  U³ ≈ 0.88^(k−1) and U⁴ ≈ 0.92^(k−1) for b = 5, 7, 11, 13, independent of b (exact). The flatness level (log b)^(−1/4) also fails
  at U² against the paper's carry-lifting loss. So F′ is dead by this route.
- **Not refuted:** exact averages over all roots at b ≤ 29 of quadratic, cubic, the four-window pattern and random flat products
  sit at the noise floor or at the model value.
- {LEMMAQ} If Lemma Q is false, F′ is false; neither the paper's Section 15 nor its Section 17 covers it.
- **Trust:** one agent (EX-A); its computations on the M4; not refereed.

"""
AG3 = f"""## AG.3 Consultation on existence of a nice number past conjecture 3 (leads and judgments, not results) ({DAY} 03:59–04:33 UTC; `ADVISOR/2026-12-23-exist.md` with its prompt, replies, answers and tests)

- **The consultation:** three turns with the outside model, $2.328 (December advisor spend about $36.91 of $40). The question: a
  route from the outside proof of conjecture 3 ({CR}) to the bijection event, an obstruction, or a reachable intermediate event.
- **The claimed route** (read by the liaison; the chain has not been checked line by line by anyone): (1) the torus formula for the
  bijection indicator, compared uniformly in θ, integrated, then evaluated, so every error is absolute; (2) a decomposition of
  each digit factor at ε = (log b)^(−1/3) into a low-weight smoothing (weight b^(o(1))) and a Fourier-flat remainder (read by the
  liaison; its interpolation step only skimmed); (3) Lemma F′ for the flat part (a conjecture; EX.1); (4) the paper's sparse
  comparison for weight b^(o(1)) per digit (verified by the liaison by reading the paper's §17 (6)); (5) the full-permutation
  rational-phase lemma (EX.2: holds with changes).
- **Verified by the liaison:** the four-window quadratic resonance (windows x, x + h, x + 2h, x + 3h with flat quadratic factors
  (c_j) = (1, −3, 3, −1) average at least c^M; exhaustive at b = 97); the turn-1 construction and its finite prediction at b = 97
  (exact); the positive-smoothing obstruction of turn 3 (by reading).
- **Read by the liaison, not refereed:** the interval-quadratic obstruction: the outside proof's present output classes cannot
  certify a single permutation.
- **Untested leads:** the middle digit-sum local limit statement Pr(X, Y, Σ = ΣD) = (1 + o(1))·√(6/(πL))·Pr(X, Y); the
  orthogonality of coarsened-digit quadratics to every fixed-degree polynomial phase.
- **Refuted:** the liaison's Bohr decomposition with power-small weight (by the outside model's Lemma 1, verified by reading); the
  turn-2 gadget as written (|D| = 18, not 20; the phenomenon holds with disjoint shifts); the reduction of Lemma F to a named binary
  problem (that sequence is Gowers-uniform).
- **The director's notes, as corrected (verified by exact computation):** cancellation budgets e^(1.2785L) (inclusion–exclusion),
  e^(0.4114L) (sign averaging), e^(0.0896L) (torus); the partition-mixture weight goes by the number of distinct letters per block.
  The framing that these budgets are the obstruction is withdrawn: with absolute errors the issue is which products the dense
  estimate accepts.
- **Line EX:** EX.1 and EX.2 checked the route's first two open steps; the route is posed as P13.

"""
rep(E, HDR, HDR + EX2 + EX1 + AG3, log=False)

O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P13) Existence past conjecture 3.**"); b_ = t.index("- **(P14)", a)
old = t[a:b_]
new = ("- **(P13) Existence of a nice number past conjecture 3.** *Target:* a nice number in every large admissible prime-power\n"
       "  base, at the model rate (in the model the event is the conjecture-3 event times about (b − 1)·L!/L^L). *A claimed route*\n"
       "  (from a consultation of an outside model, AG.3), in five steps: (1) write the bijection indicator as an integral over a\n"
       "  torus of products of single-digit phases, compare uniformly in the phases, integrate, then evaluate, so that every error\n"
       "  is absolute; (2) split each digit factor into a smoothing of weight b^(o(1)) (Bohr rank ε^(−2), ε = (log b)^(−1/3)) and a\n"
       "  remainder of Fourier supremum at most (log b)^(−1/4); (3) Lemma F′ for the remainders: on roots, a product of single-digit\n"
       "  functions bounded by 1 with at least τL interior middle factors of Fourier supremum at most (log b)^(−1/4) averages at\n"
       "  most e^(−Kb), for every fixed K, uniformly against the exterior and end tests; (4) the outside proof's sparse comparison\n"
       "  (" + CR + ", its Section 17) for the smoothed terms; (5) the full-permutation rational-phase lemma, which makes the\n"
       "  projected bijection count the model's. *Checked:* step 5 by one checker, holds with changes (EX.2); step 2 read by the\n"
       "  liaison; step 4 (weight b^(o(1)) uniformly in the phases) read, not checked line by line. *Open:* Lemma F′ is a conjecture;\n"
       "  it cannot be proved by the outside paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance. The chain\n"
       "  \"F′ implies existence\" has not been checked line by line by anyone and is not claimed. *First statement:* " + LEMMAQ.replace("**", "") + "\n"
       "  *Kill criteria:* a Fourier-flat product over the cube's middle digits whose root average is far above the model's at some\n"
       "  base (F′ false); or a proof that every reduction to linear windows retains a Gowers cube of dimension ≥ 3 (no route of this\n"
       "  family). Files: `EX/`, `ADVISOR/2026-12-23-exist.md`.\n")
LOG.append({"file": O, "line": t[:a].count("\n") + 1, "old": old.strip(), "new": new.strip(), "times": 1, "mech": False})
files[O] = t[:a] + new + t[b_:]
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

DE = "PUBLIC/DEAD-ENDS.md"
sec = ("## 3b. Existence of a nice number past conjecture 3: routes closed (problem P13)\n\n"
       "- [P/M] **Lemma F′ via the outside paper's dense estimate (its Sections 11–15).** The reduction ends in ‖F‖_(U^(s+2)(ℤ/Kℤ)) of\n"
       "  the k-digit target word, s ≈ 1.2·10¹¹ = the number of eliminated windows, a full Gowers cube; it needs per-digit U^j ≤ b^(−a)\n"
       "  for all j ≤ s + 2. Fourier-flat factors do not give this: e(c d²/b) has per-digit U³ = 1 and its k-digit word has\n"
       "  U³ ≈ 0.88^(k−1) for b = 5–13 (exact). F′ itself is not refuted (no resonance at b ≤ 29) (EX.1).\n"
       "- [J] **Redoing the (log b)^(−1/3) torus decomposition against U^(s₀).** The structured part then has weight b^(Θ(1)), which the\n"
       "  outside paper's sparse comparison (its Section 17) does not accept (EX.1).\n"
       "- [P, claimed by the outside model, read once here, not refereed] **The outside proof's present output classes cannot certify a\n"
       "  single permutation:** power-saving dense products with factors small in every U^j, relative estimates on Fourier-uniform\n"
       "  mask products, the sparse comparison with low-weight factors, and fixed-label moments are all matched by a law with an\n"
       "  interval-quadratic hidden statistic that changes the permutation count (AG.3, turn 2).\n"
       "- [M/J] **The cancellation budget of exact product formulas** (inclusion–exclusion e^(1.2785L), sign averaging e^(0.4114L),\n"
       "  torus e^(0.0896L)) is not the obstruction when errors are kept absolute; the obstruction is which products the dense\n"
       "  estimate accepts (AG.3).\n\n")
rep(DE, "## 4. Conjecture 10: routes left behind on the way to the proof", sec + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": DE, "line": 0, "old": "(before §4)", "new": "added §3b with four entries (text in the file)", "times": 1, "mech": False})

PP = "PUBLIC/publish.py"
rep(PP, '    ("ADVISOR/2026-12-22-wall-tests", "ADVISOR/2026-12-22-wall-tests"),',
    '    ("ADVISOR/2026-12-22-wall-tests", "ADVISOR/2026-12-22-wall-tests"),\n'
    '    ("ADVISOR/2026-12-23-exist-tests", "ADVISOR/2026-12-23-exist-tests"),\n'
    '    ("EX/CONFIGURATION.md", "EX/CONFIGURATION.md"), ("EX/a", "EX/a"), ("EX/LEMMA2-CHECK.md", "EX/LEMMA2-CHECK.md"), ("EX/b", "EX/b"),   # line EX (not BRIEF.md)', log=False)
rep(PP, '    "2026-12-22-wall.astra63-3.txt",',
    '    "2026-12-22-wall.astra63-3.txt",\n'
    '    "2026-12-23-exist.md", "2026-12-23-exist.prompt.txt", "2026-12-23-exist.reply2.txt", "2026-12-23-exist.reply3.txt",\n'
    '    "2026-12-23-exist.astra63-1.txt", "2026-12-23-exist.astra63-2.txt", "2026-12-23-exist.astra63-3.txt",', log=False)
rep(PP, '"Z3.1", "Z3.2", "Z3.3", "Z3.4",', '"Z3.1", "Z3.2", "Z3.3", "Z3.4", "AG.3", "EX.1", "EX.2",', log=False)

# mechanical edits
CL = "a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md`"
for p, o, nn in [("ADVISOR/2026-12-23-exist.md", "`../2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", CL),
                 ("ADVISOR/2026-12-23-exist.md", "The brief's of 2026-12-12 03:06 UTC: `openai/gpt-6.3-astra`, $8/M in, $40/M out.", "The brief's of 2026-12-12 03:06 UTC: the outside model, $8/M in, $40/M out."),
                 ("ADVISOR/2026-12-23-exist.md", "- **Model and effort.** `openai/gpt-6.3-astra`, effort high, three turns.", "- **Model and effort.** The outside model, effort high, three turns."),
                 ("EX/CONFIGURATION.md", "`2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", CL),
                 ("ADVISOR/2026-12-23-exist-tests/turn1.log", "model openai/gpt-6.3-astra provider OpenAI ", "model (the outside model) "),
                 ("ADVISOR/2026-12-23-exist-tests/turn2.log", "model openai/gpt-6.3-astra ", "model (the outside model) "),
                 ("ADVISOR/2026-12-23-exist-tests/turn3.log", "model openai/gpt-6.3-astra ", "model (the outside model) ")]:
    rep(p, o, nn, mech=True)
for p in ("ADVISOR/2026-12-23-exist.md", "EX/CONFIGURATION.md", "EX/LEMMA2-CHECK.md"):
    t = get(p)
    for nme in ("OPEN.md", "README.md", "RESULTS.md", "DEAD-ENDS.md"):
        o = f"`PUBLIC/{nme}`"
        if o in t: rep(p, o, f"`{nme}`", n=t.count(o), mech=True); t = get(p)

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: line EX (existence past conjecture 3) started: AG.3 (consultation, $2.328; December advisor spend about $36.91 of $40), EX.1 (F′ not provable by the outside paper's dense estimate, not refuted; Lemma Q), EX.2 (permutation phase lemma holds with changes); P13 rewritten. Subagent tokens: liaison 294 k, EX-A 169 k, EX-B 197 k; the M4 for two short exact computations.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC:** the daily outside watch was set up on the maintainer's instruction (`L7/watch_daily.py`, described "
    "in `L7/WATCH.md` part 1). Line EX started: one consultation (AG.3) proposed a route to a nice number past conjecture 3; EX.1 found its key "
    "lemma F′ not provable by the outside paper's dense estimate (not refuted; Lemma Q stated) and EX.2 found the permutation phase lemma to hold "
    "with changes. The route is posed as P13; the chain is not claimed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r89_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

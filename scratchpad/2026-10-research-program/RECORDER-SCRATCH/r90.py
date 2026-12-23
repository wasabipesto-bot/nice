import sys, pathlib, json, shutil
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
H1 = ("there is b₀ such that for every admissible prime power b ≥ b₀ (b mod 5 ≠ 1, b mod 4 ≠ 3; L = ⌈b/5⌉): if φ_j "
      "(j over the digit positions of n² and n³) are functions [b] → ℂ with |φ_j| ≤ 1, and a set 𝒥 of cube positions L + i with "
      ".01L ≤ i < .99L has |𝒥| ≥ c\\*L and F(φ_j) ≤ η_b for j ∈ 𝒥, then |E_(n∈A_b) ∏_j φ_j(digit_j(n², n³))| ≤ e^(−Kb); here "
      "c\\* = 5·10⁻¹⁸, η_b = (log b)^(−1/4), F(φ) = sup_(β∈ℝ) |mean_(d<b) φ(d)e(βd)|, and any fixed K > 1 + 2.2·ln 2 ≈ 2.53 "
      "suffices (K = 3 in the text)")
H3 = ("the outside paper's §8 (1), §8 (3a), §10 (2e), §10 (3e) (= §17 (2)), §17 (3), (5), and the proofs of §17 (4), (6), "
      "with (6) re-proved for low-weight complex factors")

# 1. CONDITIONAL.md: keep the refereed copy, apply the two cosmetic corrections, one head line
C = "EX/CONDITIONAL.md"
dst = R/"EX/c/CONDITIONAL-refereed-2026-12-23.md"
if not dst.exists(): shutil.copy2(R/C, dst)
rep(C, "the flatness threshold may be raised to η_b = 2ε_b(6 + 2 log(1/ε_b))",
       "the flatness threshold may be lowered to η_b = ε_b(6 + 2 log(1/ε_b))")
rep(C, "log log b ≳ 10²⁶ for\ncase A", "log log b > 8·10²⁶ for\ncase A")
rep(C, "**[R]** read only; **[S]** a source's claim, unchecked by me; **[J]** my judgement.\n",
       "**[R]** read only; **[S]** a source's claim, unchecked by me; **[J]** my judgement.\n"
       "*The two corrections of the referee's report (`EX/REFEREE-CONDITIONAL.md`, verdict 1 (a), (b)) were applied after the report; the refereed text is `EX/c/CONDITIONAL-refereed-2026-12-23.md`.*\n")

# 2. EXPERIMENTS: EX.3 new, EX.2 rewritten
E = "EXPERIMENTS.md"
t = get(E); a = t.index("## EX.2 "); b_ = t.index("## EX.1 ", a); old2 = t[a:b_]
EX2 = f"""## EX.2 The full-permutation rational-phase lemma (Lemma 2 of the consultation's third turn): holds with changes (two independent readers, by reading) ({DAY} 04:45 and 05:59 UTC; `EX/LEMMA2-CHECK.md`, `EX/b/`, `EX/LEMMA2-SECOND.md`, `EX/e/`; source `ADVISOR/2026-12-23-exist.astra63-3.txt`)

- **Statement (as signed by the second reader):** fix C > 0 and μ ∈ (0, 1]; Q = ⌊e^(Cb)⌋, Θ = the reduced fractions mod 1
  with denominator ≤ Q coprime to b. There are ε₀(C, μ) > 0, c(C, μ) > 0 and b₀(C, μ) such that for b ≥ b₀ and every
  E ⊆ {{0, …, b − 1}} with |E| = M ≥ μb and max_(1≤h<b) |φ_E(h/b)| ≤ ε₀, with σ a uniform bijection {{0, …, M − 1}} → E and
  S_σ = Σ_j b^j·σ(j): Σ_(θ∈Θ, (b−1)θ∉ℤ) |E_σ e(θS_σ)| ≤ O(b^(−2)) + e^(−cb + o(b)). Companion bound, for every E with M ≥ 2ℓ,
  ℓ = min{{ℓ : b^ℓ ≥ 10Q²}}: Σ_(θ∈Θ) |E_σ e(θS_σ)| ≤ 1.1·b^ℓ/ℓ! = e^(o(b)). Constants ineffective.
- **Checked by:** two independent readers, each by reading line by line; the second formed a verdict on every step
  before opening the first report. Both: **holds with changes** (bias at most a small constant ε₀ at the grid frequencies,
  a truncated expansion with an L² tail for real frequencies, only the first ≈ ξM pairs exposed in the dense swaps, bound
  O(b^(−2))); no step fails. The first checker's treatment of atypical unused alphabets (the companion bound plus the
  paper's §10 (2e)) is correct by the second reader; §10 (2e) itself was read, not checked.
- **Experiment (the M4, exact, first checker):** the kill criterion is not met (the sum falls about 50× from M = 7 to 13 at
  density 0.22 at fixed Q); inconclusive at Q = e^(0.1b); alphabets inside one residue class mod 3 give |E| = 1, so
  typicality is necessary.
- **Unconditional corollary** (uniform permutations only): S_σ mod q is equidistributed in total variation apart from the
  class forced mod gcd(q, b − 1).
- **Use:** it is hypothesis H2 of EX.3, which needs only o(b); alone it says nothing about actual roots.

"""
LOG.append({"file": E, "line": t[:a].count("\n") + 1, "old": "EX.2 entry (one checker; repair unchecked by a second reader)", "new": "EX.2 entry rewritten: two independent readers, statement as signed by the second, repair confirmed", "times": 1, "mech": False})
EX3 = f"""## EX.3 Conditional existence theorem: Lemma F′ (product form), the permutation lemma and named statements of the outside paper imply nice numbers in every large admissible prime-power base (written proof, one prover, one independent referee) ({DAY} 05:52 and 06:01 UTC; `EX/CONDITIONAL.md`, `EX/c/`, `EX/REFEREE-CONDITIONAL.md`, `EX/d/`)

- **Theorem (conditional):** under H1, H2 and H3, for every sufficiently large admissible prime power b (b mod 5 ≠ 1,
  b mod 4 ≠ 3), #{{n ∈ A_b : n nice}} ≥ (1 − o(1))·(b − 1)·b!/b^b·|A_b|, the uniform model's count; in particular a nice number
  exists. All thresholds ineffective.
- **H1 (Lemma F′, product form; open):** {H1}.
- **H2:** the permutation phase lemma of EX.2 (only o(b) is used).
- **H3:** {H3}. The paper's dense estimate (§§11–16) is not used.
- **Proof:** the torus formula with absolute errors; the decomposition at ε = (log b)^(−1/3) into a part of weight b^(o(1))
  and a flat remainder (Lemma B, with constants); dense terms by H1 after inclusion–exclusion (2^(2.2b) signed products
  against a main term ≥ e^(−b), hence K > 2.53); sparse terms by the paper's §17 comparison; the projection of the
  bijection indicator by H2, with atypical unused alphabets bounded by the large sieve.
- **Checked by:** one prover; one independent referee who saw only the file and the paper: **the chain holds, cosmetic
  changes only**; every step checked by hand, none failed, none needed repair; the inclusion–exclusion count is right;
  nothing denser than H1 is used. The two corrections (a remark's "raised" read "lowered" with the bound ε_b(…); the
  case-A threshold log log b > 8·10²⁶) were applied after the report.
- **Reading status of H3:** §17 (3), (5) and the proofs of (4), (6) read line by line here and re-verified by the referee
  where used; §8 (1), §8 (3a), §10 (2e) and §10 (3e) with §10's general argument read once, not line by line by anyone here;
  none is in Lean for prime powers.
- **H1 is open:** it cannot be proved by the outside paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance;
  its quadratic special case is Lemma Q (EX.1). The prover's judgement: as hard as the whole problem.
- **Origin:** the route was proposed by the outside model in the consultation AG.3; written, proved conditionally and
  refereed here. Nothing unconditional about existence follows.

"""
files[E] = t[:a] + EX3 + EX2 + t[b_:]

# 3. OPEN P13
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P13) "); b_ = t.index("- **(P14)", a); old = t[a:b_]
new = ("- **(P13) Existence of a nice number past conjecture 3.** *Target:* a nice number in every large admissible prime-power\n"
       "  base, at the model rate. *Checked (one prover, one independent referee; EX.3):* a conditional theorem: if H1 below\n"
       "  holds, then for every sufficiently large admissible prime power b, #nice ≥ (1 − o(1))·(b − 1)·b!/b^b·|A_b|, the uniform\n"
       "  model's count. It also uses the permutation phase lemma (two independent readers, EX.2) and written statements of the\n"
       "  outside proof of conjecture 3 (" + CR + "): §17 (3), (5) and the proofs of (4), (6), read line by line\n"
       "  here; §8 (1), §8 (3a), §10 (2e) and §10 (3e), read once here, not line by line; none is in Lean for prime powers. The route\n"
       "  was proposed by an outside model (AG.3). *Open:* **H1 (Lemma F′, product form):** " + H1.replace("\\*", "*") + ". Its\n"
       "  quadratic special case and first statement is Lemma Q (EX.1): let τ > 0 and K > 0 be fixed; for every set S of at least\n"
       "  τL middle indices in [.01L, .99L], units c_i mod b (i ∈ S) and digit factors of modulus ≤ 1 at all other positions,\n"
       "  |E_(n∈A_b) ∏_(i∈S) e(c_i·d_(L+i)(n³)²/b)·∏ f_j(digit_j)| ≤ e^(−Kb) for b ≥ b₀(τ, K). H1 cannot be proved by the outside\n"
       "  paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance. Also open: a line-by-line reading (or Lean) of the\n"
       "  paper's §§8 and 10; effective thresholds. *Kill criteria:* a Fourier-flat product over the cube's middle digits whose\n"
       "  root average is far above the model's at some base (H1 false); or a proof that every reduction to linear windows\n"
       "  retains a Gowers cube of dimension ≥ 3. Files: `EX/`, `ADVISOR/2026-12-23-exist.md`.\n")
LOG.append({"file": O, "line": t[:a].count("\n") + 1, "old": old.strip(), "new": new.strip(), "times": 1, "mech": False})
files[O] = t[:a] + new + t[b_:]
import re
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# 4. READMEs (no "Where things stand" section exists in either; the existence sentence is made true now)
CL = ("existence is reduced, conditionally (written proof, refereed once, resting on an outside written proof), to one "
      "open analytic statement, Lemma F′ ([`OPEN.md`](OPEN.md) P13, `EX/`); nothing is proved about existence")
rep("PUBLIC/README.md", "Whether a second one exists in any base is open; the distributed search\nis",
    "Whether a second one exists in any base is open (in large prime-power bases " + CL + "); the distributed search\nis")
rep("DAN12/README.md", "Nothing is sent to Dan from here: findings worth passing on go in the daily report for the user.\n",
    "Nothing is sent to Dan from here: findings worth passing on go in the daily report for the user.\n\n"
    "Existence of a second nice number: in large prime-power bases it is reduced, conditionally (written proof, refereed once, resting on an outside written proof), to one open analytic statement, Lemma F′ (`PUBLIC/OPEN.md` P13, `EX/`); nothing is proved about existence.\n")
# FOR-DAN
rep("DAN12/FOR-DAN.md", "in writing for admissible prime powers). No\nhuman has read it.\n",
    "in writing for admissible prime powers). No\nhuman has read it. Beyond conjecture 3, existence of a nice number in large admissible prime-power bases is reduced, conditionally (written proof `EX/CONDITIONAL.md`, refereed once, resting on that outside written proof), to one open analytic statement, Lemma F′ (`PUBLIC/OPEN.md` P13); nothing is proved about existence.\n")

# 6. publish.py
PP = "PUBLIC/publish.py"
rep(PP, '("EX/b", "EX/b"),   # line EX (not BRIEF.md)',
    '("EX/b", "EX/b"),\n    ("EX/CONDITIONAL.md", "EX/CONDITIONAL.md"), ("EX/c", "EX/c"), ("EX/REFEREE-CONDITIONAL.md", "EX/REFEREE-CONDITIONAL.md"), ("EX/d", "EX/d"),\n    ("EX/LEMMA2-SECOND.md", "EX/LEMMA2-SECOND.md"), ("EX/e", "EX/e"),   # line EX (not BRIEF.md)', log=False)
rep(PP, '"AG.3", "EX.1", "EX.2",', '"AG.3", "EX.1", "EX.2", "EX.3",', log=False)
# mechanical
rep("EX/REFEREE-CONDITIONAL.md", "(`2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`)",
    "(a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md`)", mech=True)

# 7. JOURNAL, LEDGER
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: EX.3 recorded (conditional existence theorem: H1 = Lemma F′ product form, H2, named statements of the outside paper ⇒ nice numbers in every large admissible prime-power base; one prover, one referee, cosmetic changes only); EX.2 now two independent readers; P13 rewritten. Subagent tokens: EX-C 239 k, EX-D not recorded, EX-E 141 k.** |"; hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC:** line EX reached a conditional existence theorem (EX.3): Lemma F′ in product form, "
    "the permutation lemma and named statements of the outside proof of conjecture 3 imply nice numbers at the model count in every large "
    "admissible prime-power base; one prover, one independent referee (cosmetic changes only); the permutation lemma read by a second "
    "independent reader (EX.2). Lemma F′ is open; nothing is proved about existence.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r90_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

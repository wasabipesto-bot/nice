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
Z5 = f"""## Z12.5 Odd admissible prime powers (N2): the ten lemmas that replace the outside package's uses of b = 2^k are proved and refereed; the existence statement for odd prime-power bases is NOT proved, and the list of what is missing stands (ours; written; one referee with its own exhaustive checks; not in Lean) ({DAY}, referee 12:24–12:34 UTC; `Z12/N2-ODD-PRIME-POWERS.md` (§§0, 2, 4), `Z12/N2-REFEREE.md`, `Z12/n2-ref/`; of `Z12/n2/` only our programs and the check output are published)

- **Limits first.** N2's statement (there are c > 0 and B with #nice(b) ≥ c·M(b) for every odd admissible prime power b ≥ B) is not
  proved by anyone. Every statement about the outside Lean package and the outside paper in the report is [L] (read as text; nothing was
  compiled for odd p). Missing, as the report's §4.2 lists them: M1, odd-p versions of the regenerated layer's statements D1 to D6 with
  checkable proofs (D4 and the bulk of D6 not checked line by line by anyone here for any p); M2, which further statements of that layer
  are needed (D7 to D10), undetermined by text; M3, the sizes expressed through s, not re-derived; M4, the archive's own pass-through of
  the dyadic hypotheses, not re-read with p; M5, the constant, not re-derived. In the referee's judgement these, not the ten lemmas, decide
  N2: above all the second sub-digit-scale argument with q⁶ | b (the report's D10), which for b = p or p² has no analogue and no
  replacement yet; the sizes; the regenerated layer D1 to D6. Who checked what: one author, one referee; no Lean for odd p.
- **The verdict:** all ten lemmas, every part and Corollary 2.9′ "proved as stated"; "No lemma is 'not proved' and none needed a repair of
  substance." Two editorial points: u₁, u₂ are read as natural numbers in Lemma 2.5; b = p² (9, 49, 169, …) is the other case without a
  scale besides the primes. The lemma numbers run one ahead of the section numbers (§2.6 holds Lemma 2.7, and so on).
- **The lemmas that carry weight** (in the referee's sorting): **Lemma 2.7** (the count by valuations that replaces the package's low
  initialisation, which needs a scale q with q³ | b; the only new argument of substance; it costs a factor 2); **Lemma 2.10** (the net of
  dual functions with uneven blocks: no arithmetic condition on b beyond a threshold, as in the package); **Lemma 2.2** (the bands: a
  fourth band, len n² = 2L, len n³ = 3L, exactly when b ≡ 0 mod 5, and the only band for b = 5^a); **Lemma 2.9 and Corollary 2.9′** (root
  counts for the low transfer; the constant √12 at p = 3, absorbed: the package's constant 2 survives); **Lemma 2.6** (the alphabet sum
  without the even split, b ≥ 2 only). **Lemma 2.1:** which odd prime powers are admissible: p = 3 only with a ≡ 2 mod 4; every power of
  5; an odd prime p is itself a base iff p = 5 or p ≡ 9, 13, 17 mod 20. Bookkeeping: Lemmas 2.3 (a non-empty digit-sum class), 2.4
  (|A_b| ≥ b^(L−2)), 2.5 (denominators prime to p), 2.8 (valuation facts for p-scales).
- **[C] The referee's enumerations** (own program, exact integers unless stated), "0 failures" everywhere: Lemma 2.1 on 40,080 pairs
  (p, a); Lemma 2.2 at every 2 ≤ b ≤ 1200 (brute force to b = 16); Lemma 2.3 on 50,000 bases; Lemma 2.4 at 228 bases 64 ≤ b ≤ 1200
  (smallest |A_b|/b^(L−2) = 5.38); Lemma 2.5 with exact fractions; Lemma 2.6 on a grid (2,461,304 points, the equality case attained);
  Lemma 2.7 at 24 odd prime powers (658 cases); Lemma 2.8 (a)–(h); Lemma 2.9 and 2.9′ (123,248 and 457,192 cases); Lemma 2.10's steps 1, 2
  on instances. Four mutation tests are rejected, as they must be (three bands only; the wrong cube fibre; the p ≥ 5 bound at p = 3; the
  wrong residue in Lemma 2.3).
- **Not covered by the referee:** every [L] and [J] item of §2 (among them whether each Lean consumer goal is the inequality the table
  writes); §2.9 (sizes) entirely; §§1, 3, 4; the outside package and paper. Lemma 2.10 is an existence statement with a non-explicit N.
- The judgement of `Z12/CONSEQUENCES.md` §3 (N2: "yes in writing, with work; not in Lean without a new base layer") stands as a judgement.

"""
TL4 = f"""## TL.4 The exact one-step law of the tree at b = 2q (Propositions S and G: ours; proved; refereed once with the referee's own enumeration); the attempt to carry the tail law above 0.085·b did NOT close: no new range (not in Lean) ({DAY} 12:11–12:21 UTC, referee 12:24–12:26 UTC; `W3/TL-2Q-JC.md` (a dated director's note at the head of its State section carries the referee's D1 to D3), `W3/tl2q-jc/`, `W3/TL-2Q-JC-REFEREE.md`, `W3/tl2q-jc-ref/`)

- **Limits first.** Nothing above d ≤ 0.085·b is proved; TL.3 stays the range. §§4 and 5 of the report (the budget table, the
  inequality (SPLIT)) are accounting and judgement and were NOT refereed as proofs. Who checked what: one author, one referee for §§1, 2
  only; no Lean.
- **Proposition S (the one-step law)**, clause by clause as the referee lists it, each "proved as stated": (a) the digits i of the child,
  y ≡ α·x + γ (mod q), α = 3r₀/2 a unit (from depth i = 1); (b) unit nodes: the forced parities, the bijection t ↦ (x mod q, t mod 2), the
  count c(w) = Σ_(π′)(q − u_(π₂) − u_(π′) + r_(π₂π′)(γ)) − D_w; even nodes: c(w) = 2(q − u_(π₂) − u_(π₃) + r_(π₂π₃)(γ) − [π₃ = π₂]·D_w), the form
  of §1 (§0 printed it without the factor [π₃ = π₂], which is false: D1); the diagonal D_w ∈ {{0, 1}} for α ≢ 1, and D_w = f_(π₂)·[γ ≡ 0]
  when α ≡ 1; (c) the mean of the overlap r over γ; (d) for i ≥ 2, the next forced square and cube parities (it needs i ≥ 2); the twins
  (for a unit node, t and t + q have the same square letter and opposite next square parity).
- **Proposition G** ("proved as stated", for i ≥ 3; it fails at i = 2, as the statement excludes): the shift γ of the child t′ of a node of
  depth i − 1 is 3r₀ρ₁t′ + κ₃(t′) − ακ₂(t′) mod q, with ρ₁ the digit 1 of N mod q and κ₂, κ₃ explicit carries.
- **[C]** The author's enumerations (full trees at b = 10, 14, 22; Proposition G in random checks) and the referee's own program on full trees
  at b = 10, 14, 22, 26, 34 (from 337 to 23,636 nodes, up to 803,624 checks per clause, "0 failures"; the author's node counts reproduced);
  the two mutation tests fail as they must (the even-node count without the factor; Proposition G at i = 2).
- **The director's leads, as the referee judges them:** lead 1's correction is true (under the sequential measure the new square letter
  is not uniform on its free set); lead 2's correction is true (the two sets are all used letters of a parity, square and cube letters
  together); the report's statement that the shift γ is not close to uniform is NOT established (its one structural reason is false, D2:
  on the subtree ρ₁ ≡ 0 the shift depends on the new digit through the carries); what remains is data at small q and a judgement.
- **[J], labelled:** the author's accounting: the bottleneck is the split of a node's children by the next forced square parity; with a
  fair split and the crude overlap the parity count would close to y₁ = 0.218, d ≤ 0.109·b; with the exact overlap to y₁ < 1/3 (d < b/6);
  b/5 fails by far. The open inequality **(SPLIT)**: "for every θ > 0 there is q₀(θ) such that for q ≥ q₀(θ), every λ in a compact range
  and every 2 ≤ i ≤ y₁q: Σ_(w∈N_i) e^(λΔ(w))·|D(w)| ≤ θ·Σ_(w∈N_i) e^(λΔ(w))·c(w)" (with the quantifier on q, D3), which the author does not
  claim to be simpler than (P_par).
- **Not covered by the referee:** §§4–5 as proofs; the budget script; the author's programs; Proposition G beyond the depths of its
  full trees.

"""
t = get(E); a = t.index("## TL.3 ")
files[E] = t[:a] + Z5 + TL4 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "Z12.5, TL.4 added above TL.3", "times": 1})

O = "PUBLIC/OPEN.md"
rep(O, "*Open now (`Z12/CONSEQUENCES.md` §3):* odd admissible prime powers (\"yes in writing, with\n  work; not in Lean without a new base layer\", a judgement);",
       "*Open now (`Z12/CONSEQUENCES.md` §3):* odd admissible prime powers (\"yes in writing, with\n  work; not in Lean without a new base layer\", a judgement; ten replacement lemmas are proved and refereed, Z12.5; missing: M1 to M5 of\n  `Z12/N2-ODD-PRIME-POWERS.md` §4.2 and the argument D10 with q⁶ | b, which has no odd replacement);")
rep(O, "≤ 4·q^(−0.0158) for d ≤ 0.085·b, TL.3); open: the range",
       "≤ 4·q^(−0.0158) for d ≤ 0.085·b, TL.3; the exact one-step law of the tree: TL.4); open: the range")
rep(O, "or by any other route (by the report's judgement it needs a joint\n  control of square and cube letters);",
       "or by any other route (the sequential-measure route stops at the\n  inequality (SPLIT) of `W3/TL-2Q-JC.md` §5 and would reach 0.109·b at best with the crude overlap [J]);")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **The sequential measure for (P_par) at b = 2q (TL.4; nearest earlier item: the TL.3 item above).** It does not pay for the\n"
      "  distinctness of the letters, but the child weights are not constant and the new square letter is not uniform on its free set\n"
      "  (Proposition S, [P]); the count stops at the split of a node's children by the next forced square parity, the open inequality (SPLIT)\n"
      "  [J]. Three leads were wrong or unproved: the uniform new letter, the sets of square letters and of cube letters taken separately, and\n"
      "  the claim that the shift is not close to uniform. `W3/TL-2Q-JC.md` §§3–5.\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", DP + "## 2. Building a nice or nearly nice root instead of searching")

PP = "PUBLIC/publish.py"
rep(PP, '"W3/TL-2Q-JC", "W3/tl2q-jc", ', '', log=False)
rep(PP, '("W3/tl2q-bp-ref", "W3/tl2q-bp-ref"),',
        '("W3/tl2q-bp-ref", "W3/tl2q-bp-ref"),\n'
        '    ("W3/TL-2Q-JC.md", "W3/TL-2Q-JC.md"), ("W3/TL-2Q-JC-REFEREE.md", "W3/TL-2Q-JC-REFEREE.md"), ("W3/tl2q-jc", "W3/tl2q-jc"), ("W3/tl2q-jc-ref", "W3/tl2q-jc-ref"),   # TL.4\n'
        '    ("Z12/N2-ODD-PRIME-POWERS.md", "Z12/N2-ODD-PRIME-POWERS.md"), ("Z12/N2-REFEREE.md", "Z12/N2-REFEREE.md"), ("Z12/n2-ref", "Z12/n2-ref"),\n'
        '    ("Z12/n2/check.py", "Z12/n2/check.py"), ("Z12/n2/check.out", "Z12/n2/check.out"), ("Z12/n2/census.py", "Z12/n2/census.py"), ("Z12/n2/imports.py", "Z12/n2/imports.py"),\n'
        '    ("Z12/n2/interface.py", "Z12/n2/interface.py"), ("Z12/n2/reach.py", "Z12/n2/reach.py"), ("Z12/n2/uses.py", "Z12/n2/uses.py"),   # Z12.5 (the outputs that list the outside source stay out)', log=False)
rep(PP, '"TL.3",', '"TL.3", "Z12.5", "TL.4",', log=False)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: TL.4 (exact one-step law of the tree at 2q, refereed; no new range; (SPLIT) open); Z12.5 (ten odd-prime-power "
            "lemmas of N2 refereed; existence for odd prime powers NOT proved; M1–M5, D10 missing). OPEN.md P13, DEAD-ENDS.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 114):** round 113 published (`1f246baf`) and synced. TL.4 recorded (the exact one-step law of the "
    "tree at 2q, refereed; no new range; the sequential-measure route stops at (SPLIT)). Z12.5 recorded (ten replacement lemmas for odd prime "
    "powers refereed; existence there not proved).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 114 done).** TL.4, Z12.5 recorded; OPEN.md P13; DEAD-ENDS; README and RESULTS.md unchanged; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-24l.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r114_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))

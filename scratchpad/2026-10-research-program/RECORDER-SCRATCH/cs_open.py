import sys, subprocess; sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/RECORDER-SCRATCH")
from cs_lib import Doc
ST = sys.argv[1]
d = Doc("PUBLIC/OPEN.md")
d.rep("Updated 2026-12-21 18:40 UTC.", f"Updated 2026-12-22 {ST} UTC.")
d.rep("## 1. In progress here (claimed)", "## 1. Settled here, and the state of claims")
d.rep("- **(b) Conjecture 12, exact computations: done to 16,000,000** (C12.44, 2026-12-16:", "- **(b) Conjecture 12, exact computations to 16,000,000** (C12.44, 2026-12-16:")
d.rep("- **(c) Conjecture 1.** The base-32 count: done 2026-12-16 (C1.1: R(32) = 1.0209 ± 0.0254; pooled last step no deficit at\n  the level measured under the frozen model). The conjecture itself (large b = 2ᵏ) stays open.",
      "- **(c) Conjecture 1.** The base-32 count (C1.1, 2026-12-16: R(32) = 1.0209 ± 0.0254; pooled last step no deficit at\n  the level measured under the frozen model). The conjecture itself (large b = 2ᵏ) is open.")
d.rep("- **(d) Conjecture 12: settled on the record since 2026-12-19** (C12.72:", "- **(d) Conjecture 12: settled on the record (2026-12-19)** (C12.72:")
d.rep("- **(f) Conjecture 12, the layer above Theorem S: done as far as Corollary 12** (`PUSH24/XII16/`, C12.43: no nice\n"
      "  two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth; written, checked three times). Nothing further is in\n"
      "  progress on it here. Theorem S itself: `PUSH24/XII15/` (C12.42). [2026-12-18: carried down to 10¹⁴ by contributed\n"
      "  proofs, C12.47–C12.53.]",
      "- **(f) Conjecture 12, the layer above Theorem S** (`PUSH24/XII16/`, C12.43: no nice two-run number for every\n"
      "  b − 1 ≥ 2·10¹⁷ that is not heavy-smooth; written, checked three times); the contributed proofs C12.47–C12.53 carry it\n"
      "  down to 10¹⁴. Theorem S itself: `PUSH24/XII15/` (C12.42).")
d.rep("b − 1 (`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). Conjecture 12 is thereby reduced to finitely many bases;\n  it stays open.",
      "b − 1 (`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). It reduces conjecture 12 to finitely many bases.",
      claim=True, note="'it stays open' removed (conjecture 12 is settled, item 1(d))")
d.rep("so that the interior condition is no\n  longer needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Formalised here since 2026-12-15 (`F5C/conj5c/`, audited; C5.8).",
      "so that the interior condition is not\n  needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Formalised here (2026-12-15; `F5C/conj5c/`, audited; C5.8).")
d.rep("the chain at 9·10¹² and the reduction C12.59 were then read a third time as well", "the chain at 9·10¹² and the reduction C12.59 were read a third time as well")
d.rep("`contrib-checks/pr86/`): an independent route, superseded in range (`contrib/lumen/short-direction/`; C12.61).",
      "`contrib-checks/pr86/`): an independent route inside the range of C12.63 (`contrib/lumen/short-direction/`; C12.61).")
d.rep("a third reading then read the chain at 10⁹", "a third reading read the chain at 10⁹")
d.rep("not in Lean; not read by a person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in)",
      "not in Lean; not read by a person; the chain in the gap 16,000,000 < b − 1 < 10⁹ was read a third time as one argument, `contrib-checks/pr104/CHECK-C.md`)",
      claim=True, note="'no third reading yet' replaced by the third reading of the gap recorded in item 1(e); please confirm that it covers the unit half")
d.rep("Posed on 2026-12-21 from the research agenda (`AGENDA/AGENDA-2026-12-21.md` §3; order = priority). Claim one as\n`claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P7.",
      "Posed on 2026-12-21 from the research agenda (`AGENDA/AGENDA-2026-12-21.md` §3; order = priority), P8 and P9 the same day\nfrom `C6B/`. Claim one as `claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P9.",
      claim=True, note="the priority rule extended from P1–P7 to P1–P9 (P8, P9 were added after it was written)")
d.rep("  *Still open:* the exact product bound for composite bases", "  *Open:* the exact product bound for composite bases")
d.rep("member attains 13/15. The corrected question (three-lane members: ideal packing 0.90, disjoint exterior families) is\n  being worked on by this program (`AGENDA/LINE-A-STEP1.md`); please do not claim it.",
      "member attains 13/15. The corrected question (three-lane members: ideal packing 0.90, disjoint exterior families) is\n  answered here for odd k (C6B.1, C6B.2, `C6B/`); Lean for it and the even exponents are P8 and P9.",
      claim=True, note="'being worked on' replaced by the result (C6B)")
t = d.t; a = t.index("- **(P8) Designed roots in Lean.**"); b = t.index("- **(P7) Conjecture 1, rigidity sharp.**"); c = t.index("\n\n- **(a) Conjecture 12: settled;", b)
d.t = t[:a] + t[b:c] + "\n" + t[a:b].rstrip("\n") + t[c:]; d.n += 1
d.rep("What a reader must know: the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head\n  `2c578d2`),",
      "What a reader must know: the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, the same at head\n  `2c578d2`),")
d.rep("With the existence form (`Niceness.conj6`), both pinned statements of conjecture 6 are proved in Lean. Still worth\n  doing, open and unclaimed:",
      "With the existence form (`Niceness.conj6`), both pinned statements of conjecture 6 are proved in Lean. Worth\n  doing, open and unclaimed:")
d.rep("(Lean has every b ≥ 20 since 2026-12-15, `F5C/conj5c/`;", "(Lean has every b ≥ 20, `F5C/conj5c/`, 2026-12-15;")
d.rep("Its rate: b^(−1/4) up to logarithms, done (contributed, CLT.2).", "Its rate b^(−1/4) up to logarithms is proved (contributed, CLT.2).")
d.rep("  - 1: C1.2 closed every relabelling within label pairs", "  - 1: C1.2 rules out every relabelling within label pairs")
d.rep("Reopening condition R1 now reads:", "Reopening condition R1 reads:")
d.rep("- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); on\n"
      "  b = 2ᵏ the designed roots of `C6A/PROOF.md` (its Theorem 7.1) already give θ → 5/6, above 0.7793 there. Remaining:",
      "- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); on\n"
      "  b = 2ᵏ designed roots give more: θ → 5/6 for the family of `C6A/PROOF.md` (its Theorem 7.1), and for odd k ≥ 21 at\n"
      "  least 9b/10 − 311·b^(2/3) distinct digits (C6B.1; written, checked twice; not in Lean). Remaining:",
      claim=True, note="the best explicit constant on b = 2ᵏ (odd k) brought to C6B.1")
d.rep("(`PUSH24/E/edge/`; θ above 0.64053 needs it when the prescribed part of the root is longer than the free part). The\n  simple skeleton made sharp: P5.",
      "(`PUSH24/E/edge/`; θ above 0.64053 needs it when the prescribed part of the root is longer than the free part). The\n  designed roots in Lean and for even k: P8, P9.")
t = d.t; a = t.index("- **(i) Conjecture 10.** Odd bases"); b = t.index("- **(j) Conjecture 12 in Lean, beyond C12.24.**", a)
new = ("- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2) are\n"
       "  covered in every large base b ≢ 1 (mod 5) asymptotically (C10.2), with explicit thresholds 2^192 / 2^256 / 2^2048\n"
       "  conditional on C10.5's argument re-run (C10.6). The written cutoff is k = 125 (C10.5, exact for that argument; C10.3's\n"
       "  §2 in Lean, C10.4). Open: the Lean theorem's own cutoff; a written cutoff below 125, which needs a new argument.\n")
d.claims.append({"old": t[a:b].strip(), "new": new.strip(), "note": "item rebuilt from its stacked notes; the superseded 'Anything below k = 36369', 'below k = 353' and the delivered claim 115 removed"})
d.t = t[:a] + new + t[b:]; d.n += 1
d.rep("the factorisation of b − 1; written, checked twice). The family b − 1 = 2^i·3^j as a whole is claimed (section 1(d))\n  [delivered 2026-12-18: C12.45, C12.46].",
      "the factorisation of b − 1; written, checked twice).")
d.rep("- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/` (they are elementary: Lemmas 1–3, Proposition 4). [done\n"
      "  2026-12-18 for Lemmas 1–3, Proposition 4 and its two tests, integer form: C12.52, contributed, Lean, statements audited by\n"
      "  one referee. Still in writing: the rational reading of the integer statements, Corollary 5, Propositions 6, 7, §§4–8.]",
      "- **(s) A Lean formalisation of the walls** of `PUSH24/XII16/`. In Lean: Lemmas 1–3, Proposition 4 and its two tests,\n"
      "  integer form (C12.52, contributed, statements audited by one referee). Open: the rational reading of the integer\n"
      "  statements, Corollary 5, Propositions 6, 7, §§4–8.")
d.rep("walls (its targets `c12_45r`, `c12_46r` and `c12_38` are now derived from six other hypotheses,", "walls (its targets `c12_45r`, `c12_46r` and `c12_38` are derived from six other hypotheses,")
d.rep("L2, `c12_55f` at the shape 2^i (the field is no longer used by the package);", "L2, `c12_55f` at the shape 2^i (the field is not used by the package);")
d.rep("100 random bases), but\n  is 8–20× slower. Remaining: the full range above 10⁵ by a second program; `PUSH24/XII6/bridge.c` alone covers the rest.",
      "100 random bases), but\n  is 8–20× slower; a second program for 10⁶ < b ≤ 1.6·10⁷ (C12.81, `PUSH24/XII6/run2/`) agrees with the first run on a\n"
      "  1 % sample of 121,712 bases. Remaining: the full range above 10⁵ by a second program; `PUSH24/XII6/bridge.c` alone\n  covers the rest.",
      claim=True, note="the 1 % sample of C12.81 added to the item it belongs to")
d.rep("reduction theorem). Still wanted: `leanprover/comparator` itself", "reduction theorem). Wanted: `leanprover/comparator` itself")
d.rep("conjecture 9's lower bound\n  and candidate tiling in full and its upper bound by random samples (3.2 % of the candidates); since 2026-12-18 conjecture 9's count is recounted\n  in full by separate code (CUBE.3, all equal).",
      "conjecture 9's count in\n  full (CUBE.3, 2026-12-18, all equal).", claim=True, note="the sampled upper bound merged into the full recount that contains it")
d.save()

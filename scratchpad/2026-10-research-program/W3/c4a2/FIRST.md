# C4A2: my own list of the places of S §5 (lines 417 to 505) that need an argument

Written 2026-12-30 06:03 UTC (from `date -u`), after reading S (the low-sampler notes) whole, C4.60's notes, P §4 to §5,
the record entries C4.44, C4.55, C4.60 and C4-FW D1 to D6, and BEFORE reading anything the pr220 checks say about §5.
S = the low-sampler notes, P = the prefix-sampler notes. Line numbers are those of S.

L1 (434-438) The exact law under a match. Needs a counting proof that V is a uniform a-subset of E, that T_0 (= C4.60's
   W = T minus E) together with Z and the unused markers is a uniform ordered partition of C with sizes
   (z, d-a, l-m+a), and that the two are independent. C4.60 §2 has a written proof; to be compared and enumerated.
L2 (440-442) "Remaining markers R_i ∩ V, available background (R_i minus V) ∪ T_0": needs (i) on a match V ⊆ E and
   E minus V ⊆ T; (ii) on the fixed root the letters used before depth i are exactly E_i; (iii) zero lies in C only.
L3 (443-460) The line used at depth i is fixed once the root is fixed (it depends on u mod p^i only): so the only lines
   that matter are s-1 deterministic ones. S states the bound for every line of §4; say which is needed.
L4 (452-460) The mean. Needs (5) for that line with an explicit error: the four deadline tests (i,i),(i,s),(s,i),(s,s)
   of (3), inclusion-exclusion with 1_{R_i} = 1_{S_i} - 1_{S_s}, the loop (w = 1 - 1/p or 1), zero (C = S_s plus 0),
   and the identities lambda_i - lambda_s = |R_i|/b, lambda_s = |C|/b. Then the sum over four category pairs must
   reproduce exactly tau(P1)tau(P2).
L5 (458-460) Without-replacement correction: its SIGN in each category pair (RR with equal types is below the product,
   RR with mixed types is above by at most 1/(4(m-1)), RC is exact, CC is below); a = 0, a = m impossible? (a ≤ d < m),
   k = l-m+a > 0 always (k ≥ .04b). Upper bound only is needed for (E1).
L6 (461, 504-505) "Not conditioned on the types at the next step": the types at depth i are a function of V; the
   event must be defined for all four type pairs at once and the actual pair read off on the event (union bound);
   the path letters themselves sit on the line (one point, cost ≤ 1/p). Check that §6 needs nothing conditional.
L7 (467) (E1) as used in §6 needs tau ≤ f + O(eps) for the actual slot counts f: that is the LOWER side of (E2), and the
   same-type case f_{2i+2} = f_{2i+1} - 1/b.
L8 (468-470) (E2): the marker count |R_i ∩ V| is hypergeometric with mean exactly rho_i·b; the background count is
   (m-2i) - |R_i ∩ V| + (l-m+a), so one random quantity; "before deleting zero" matters only for §6's f.
L9 (475-477) (E3): Z alone is a uniform z-subset of C; zero is in C and may be in Z; the triple version of (5) needs the
   triple tests in (3) at deadline s with target w·lambda_s^3, plus the mass of triples through 0 (atom bound);
   (z)_3/(b-m)_3 ≤ (z/(b-m))^3 to get (z/b)^3 w.
L10 (479-483) Independent colours conditioned on histograms: the exact law must equal "independent colours given the
   counts" in each population, with the populations independent; the conditioning multiplies a failure probability
   by 1/Pr[target histogram].
L11 (483-490) The mode argument: are the means integers (a, m-a; z, d-a, k: yes by construction); does the move
   argument really show the mean histogram is a mode (multinomial ratio); Pr[mode] ≥ 1/(number of histograms);
   count of histograms: m+1 on E, at most (|C|+1)^2 on C, so (b+1)^3, not (b+1)^5 (an over-count, harmless).
   Zero probabilities (a = 0, d = a) must be omitted, as S says.
L12 (490) "The independent means obey the same estimates": under independent colours the pair probabilities are exact
   products, so no without-replacement term at all. To be written.
L13 (492-494) Bounded differences for a line fraction: a letter appears at most once per coordinate, so at most 2 of the
   p points: cost 2/p; at most 2p relevant letters: sum of squares ≤ 8/p. Bin count: C4.60 instead. Remaining counts:
   cost 1/b, m-2i letters: sum of squares ≤ 1/(5b).
L14 (495-496) Prefix tests: "sum of costs at most three, maximum O(1/sqrt b)": the max is P (9), an O-bound; needs an
   explicit constant from the slope condition (8) of P and the mesh; zero's atom also needed in L9.
L15 (497-502) The tail: which inequality exactly (McDiarmid / Azuma-Hoeffding with ranges), with which constant c;
   one- or two-sided.
L16 (502-503) The union: explicit count of tests (lines Q^2·p, deadlines/depths s, four type pairs; prefix tests
   O(b^23) needs an explicit count; depths for (E2)), times the histogram cost, against exp(-c p eps^2) with
   eps = p^(-1/10): needs log b = o(p^(4/5)) on S(1) with A growing; write the failure probability as a formula.
L17 (465) Simultaneity with (E0): add C4.60 (2) by a union bound; uniformity in root, V, a, i.
L18 (419) Which eps: S (3) fixes eps = p^(-1/10); C4.60 uses the same; the good root gives (3) for all §4 tests.
L19 Range: any lower threshold on p or b used (e.g. for 1/p ≤ eps, 1/b ≤ eps, max d_l ≤ 2/sqrt b) must be stated.
L20 Uniformity in i up to s-1: all errors additive and independent of i; check nothing divides by m-2i.

import R13S0Eq
import R14Chk

/-!
# Round 14, leg S0 (`R14S0Eq`): the definitions of `R14Chk` in ordinary notation

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3) WITHOUT A FROZEN STATEMENT. Core Lean only (no Mathlib): the two
import lines above are the import list of the leg. The builder adds one `rfl` lemma per definition of `R14Chk`
(`s0_E14`, `s0_E14'`, `s0_sqOK_nil`, `s0_sqOK_cons`, `s0_endsOK14`, `s0_lifts14_zero`, `s0_lifts14_succ`,
`s0_chkCT14`, `s0_chkT14_zero`, `s0_chkT14_succ`, `s0_chkJ14_zero`, `s0_chkJ14_succ`, `s0_chkU14_zero`,
`s0_chkU14_succ`), as round 13's `R13S0Eq` does for `R13Chk`; the soundness legs rewrite with them and never
unfold a raw definition by `simp`. Part of a Lean check of the assembly of a written proof from named
hypotheses, not a Lean proof of conjecture 12.
-/

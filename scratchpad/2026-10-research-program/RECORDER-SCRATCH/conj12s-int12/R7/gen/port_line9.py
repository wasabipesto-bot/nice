#!/usr/bin/env python3
"""Round 7, leg 3 (builder B): port round 6's `L4.line_ok_of_check` to the general scale `Mv` (text substitution,
checked). Usage: python3 -I port_line9.py <F12S dir>"""
import re, sys
F = sys.argv[1]
s = open(F + '/r6-work/src/R6CheckLineSound.lean').read()
i = s.index('theorem line_ok_of_check'); j = s.index('end F12S.R6.L4')
p = s[i:j]
rep = [
("theorem line_ok_of_check (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)\n    (h : checkLine sq e = true) : (decode e).OK := by",
 "theorem line_okM_of_check (Mv : ℕ) (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)\n    (h : checkLineM Mv sq e = true) : Line4.OKM Mv (decode e) := by"),
("  unfold checkLine at h\n", "  unfold checkLineM at h\n"),
("  have hel' : (0 : ℝ) < (eLo e.d e.Q e.t : ℕ) := by exact_mod_cast hel\n",
 "  have hel' : (0 : ℝ) < (eLo e.d e.Q e.t : ℕ) := by exact_mod_cast hel\n  have hMv : 0 < Mv := by\n    rcases Nat.eq_zero_or_pos Mv with h0 | h0\n    · rw [h0, Nat.mul_zero] at hfM; omega\n    · exact h0\n  have hMv' : (0 : ℝ) < (Mv : ℝ) := by exact_mod_cast hMv\n"),
("Real.sqrt (eh * e.r / 16000000)", "Real.sqrt (eh * e.r / (Mv : ℝ))"),
("Real.sqrt (eh * e.r * e.N / 16000000)", "Real.sqrt (eh * e.r * e.N / (Mv : ℝ))"),
("    rw [div_pow, div_le_div_iff₀ (by norm_num) (by positivity)]\n    have : ((eHi e.g e.d e.Q e.t * e.r * (D * D) : ℕ) : ℝ) ≤ ((e.cJ * e.cJ * M : ℕ) : ℝ) := by exact_mod_cast hcJ\n    push_cast at this; simp only [M] at this; push_cast at this; nlinarith",
 "    rw [div_pow, div_le_div_iff₀ hMv' (by positivity)]\n    have : ((eHi e.g e.d e.Q e.t * e.r * (D * D) : ℕ) : ℝ) ≤ ((e.cJ * e.cJ * Mv : ℕ) : ℝ) := by exact_mod_cast hcJ\n    push_cast at this; nlinarith"),
("    rw [div_pow, div_le_div_iff₀ (by norm_num) (by positivity)]\n    have : ((eHi e.g e.d e.Q e.t * e.r * e.N * (D * D) : ℕ) : ℝ) ≤ ((e.cI * e.cI * M : ℕ) : ℝ) := by\n      exact_mod_cast hcI\n    push_cast at this; simp only [M] at this; push_cast at this; nlinarith",
 "    rw [div_pow, div_le_div_iff₀ hMv' (by positivity)]\n    have : ((eHi e.g e.d e.Q e.t * e.r * e.N * (D * D) : ℕ) : ℝ) ≤ ((e.cI * e.cI * Mv : ℕ) : ℝ) := by\n      exact_mod_cast hcI\n    push_cast at this; nlinarith"),
("  have hT : (((e.fn : ℚ) / e.fd : ℚ) : ℝ) * 16000000 - 1 = ((e.fn * M - e.fd : ℕ) : ℝ) / e.fd := by\n    rw [Nat.cast_sub hfM.le]; push_cast; simp only [M]; push_cast; field_simp",
 "  have hT : (((e.fn : ℚ) / e.fd : ℚ) : ℝ) * (Mv : ℝ) - 1 = ((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd := by\n    rw [Nat.cast_sub hfM.le]; push_cast; field_simp"),
("  simp only [Line4.OK, decode]", "  simp only [Line4.OKM, decode]"),
("    have hM : ((M : ℕ) : ℝ) = 16000000 := by simp [M]\n    push_cast at h2\n    rw [hM] at h2\n", "    push_cast at h2\n"),
("    calc (16000000 : ℝ) * (Dr * e.fd) ^ 2 = 16000000 * (Dr * e.fd * (Dr * e.fd)) := by ring",
 "    calc (Mv : ℝ) * (Dr * e.fd) ^ 2 = (Mv : ℝ) * (Dr * e.fd * (Dr * e.fd)) := by ring"),
("(κ := eh * e.r / 16000000)", "(κ := eh * e.r / (Mv : ℝ))"),
("(κ := eh * e.r * e.N / 16000000)", "(κ := eh * e.r * e.N / (Mv : ℝ))"),
]
for a, b in rep:
    assert a in p, a[:70]
    p = p.replace(a, b)
p = p.replace('e.fn * M - e.fd', 'e.fn * Mv - e.fd')
p = p.replace('((M * (D * e.fd * (D * e.fd)) : ℕ) : ℝ)', '((Mv * (D * e.fd * (D * e.fd)) : ℕ) : ℝ)')
code = [l.split('--')[0] for l in p.split('\n')]
assert not any('16000000' in l for l in code)
assert not any(re.search(r'\bM\b', l) for l in code), [l for l in code if re.search(r'\bM\b', l)]
head = '''import R7CheckLine9
import R6CheckLineSound
import R7Defs

/-!
# Round 7, leg 3: soundness of the line checker at a general scale (`R7CheckLine9Sound`), builder B

`line_okM_of_check Mv sq e hs h : Line4.OKM Mv (decode e)` from `checkLineM Mv sq e = true` and `SideOK` (which
stays at 16·10⁶ in `Line4.OKM`). A port of round 6's `L4.line_ok_of_check` (builder B) with `16000000` ↦ `Mv`
(`gen/port_line9.py`); every helper (`axS_sound`, `l1S_sound`, `sum_le_sumS`, `final_or`, the tails) is round 6's,
imported. Instances: `line_ok9_of_check` (M = 10⁹) and `checkLineM_16` (`checkLineM 16000000 = L4.checkLine`, so the
round-6 checker is the instance `Mv = 16·10⁶`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R7.C9

open Real Finset F12S F12S.R6 F12S.R6.Enc F12S.R6.L4 F12S.R7

theorem checkLineM_16 (sq : List ℕ) (e : Line69) : checkLineM 16000000 sq e = checkLine sq e := rfl

set_option maxHeartbeats 1000000 in
/-- **Soundness of the line checker at the scale `Mv`.** -/
'''
tail = '''
/-- the instance `M = 10⁹` -/
theorem line_ok9_of_check (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)
    (h : checkLine9 sq e = true) : Line4.OKM M9 (decode e) :=
  line_okM_of_check M9N sq e hs h

end F12S.R7.C9
'''
open(F + '/r7-work/src/R7CheckLine9Sound.lean', 'w').write(head + p + tail)
print('ok')

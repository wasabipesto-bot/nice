import R12Defs

/-! Round 12, leg L23 (V2), builder 4: timing probe of 12 certificates at i = 58 (not a module of record). -/

namespace F12S.R12

theorem v2_probe_0 : ArcOK (9 * 2 ^ 58) 1 0 (1) (1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_1 : ArcOK (9 * 2 ^ 58) 1 0 (1) (-1) (0) 0 true false false := by
  decide +kernel

theorem v2_probe_2 : ArcOK (9 * 2 ^ 58) 1 1 (1) (1) (0) 0 true true false := by
  decide +kernel

theorem v2_probe_3 : ArcOK (9 * 2 ^ 58) 1 1 (1) (-1) (0) 1 false false false := by
  decide +kernel

theorem v2_probe_4 : ArcOK (9 * 2 ^ 58) 1 2 (1) (1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_5 : ArcOK (9 * 2 ^ 58) 1 2 (1) (-1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_6 : ArcOK (9 * 2 ^ 58) 4 1 (1) (1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_7 : ArcOK (9 * 2 ^ 58) 4 1 (1) (-1) (0) 0 true false false := by
  decide +kernel

theorem v2_probe_8 : ArcOK (9 * 2 ^ 58) 4 3 (1) (1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_9 : ArcOK (9 * 2 ^ 58) 4 3 (1) (-1) (0) 0 false false false := by
  decide +kernel

theorem v2_probe_10 : ArcOK (9 * 2 ^ 58) 4 5 (1) (1) (0) 1 true true false := by
  decide +kernel

theorem v2_probe_11 : ArcOK (9 * 2 ^ 58) 4 5 (1) (-1) (0) 0 true true false := by
  decide +kernel

end F12S.R12

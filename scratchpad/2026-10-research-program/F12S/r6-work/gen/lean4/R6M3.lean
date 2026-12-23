import R6Rows69OK_0
import R6Rows69OK_1
import R6Rows69OK_2
import R6Rows69OK_3
import R6Rows69OK_4
import R6Rows69OK_5
import R6Rows69OK_6
import R6Rows69OK_7
import R6Rows69OK_8
import R6Rows69OK_9
import R6Rows69All
import R6Complete69

/-! Round 6, M3 (builder D): the field `c12_69` from the kernel-checked ledger. -/

namespace F12S.R6

open C69

/-- every decoded row passes `Row.OK` -/
theorem rows69_ok : ∀ e ∈ rowsOf69 pp69 rows69, e.1.OK e.2 := by
  have key : ∀ r ∈ rows69, (decode pp69 r).OK r.surv := by
    simp only [rows69, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true, and_true]
    exact ⟨row69_0_ok, row69_1_ok, row69_2_ok, row69_3_ok, row69_4_ok, row69_5_ok, row69_6_ok, row69_7_ok, row69_8_ok, row69_9_ok, row69_10_ok, row69_11_ok, row69_12_ok, row69_13_ok, row69_14_ok, row69_15_ok, row69_16_ok, row69_17_ok, row69_18_ok, row69_19_ok, row69_20_ok, row69_21_ok, row69_22_ok, row69_23_ok, row69_24_ok, row69_25_ok, row69_26_ok, row69_27_ok, row69_28_ok, row69_29_ok, row69_30_ok, row69_31_ok, row69_32_ok, row69_33_ok, row69_34_ok, row69_35_ok, row69_36_ok, row69_37_ok, row69_38_ok, row69_39_ok, row69_40_ok, row69_41_ok, row69_42_ok, row69_43_ok, row69_44_ok, row69_45_ok, row69_46_ok, row69_47_ok, row69_48_ok, row69_49_ok, row69_50_ok, row69_51_ok, row69_52_ok, row69_53_ok, row69_54_ok, row69_55_ok, row69_56_ok, row69_57_ok, row69_58_ok, row69_59_ok, row69_60_ok, row69_61_ok, row69_62_ok, row69_63_ok, row69_64_ok, row69_65_ok, row69_66_ok, row69_67_ok, row69_68_ok, row69_69_ok, row69_70_ok, row69_71_ok, row69_72_ok, row69_73_ok, row69_74_ok, row69_75_ok, row69_76_ok, row69_77_ok, row69_78_ok, row69_79_ok, row69_80_ok, row69_81_ok, row69_82_ok, row69_83_ok, row69_84_ok, row69_85_ok, row69_86_ok, row69_87_ok, row69_88_ok, row69_89_ok, row69_90_ok, row69_91_ok, row69_92_ok, row69_93_ok, row69_94_ok, row69_95_ok, row69_96_ok, row69_97_ok, row69_98_ok, row69_99_ok, row69_100_ok, row69_101_ok, row69_102_ok, row69_103_ok, row69_104_ok, row69_105_ok, row69_106_ok, row69_107_ok, row69_108_ok, row69_109_ok, row69_110_ok, row69_111_ok, row69_112_ok, row69_113_ok, row69_114_ok, row69_115_ok, row69_116_ok, row69_117_ok, row69_118_ok, row69_119_ok, row69_120_ok, row69_121_ok, row69_122_ok, row69_123_ok, row69_124_ok, row69_125_ok, row69_126_ok, row69_127_ok, row69_128_ok, row69_129_ok, row69_130_ok, row69_131_ok, row69_132_ok, row69_133_ok, row69_134_ok, row69_135_ok, row69_136_ok, row69_137_ok, row69_138_ok, row69_139_ok, row69_140_ok, row69_141_ok, row69_142_ok, row69_143_ok, row69_144_ok, row69_145_ok, row69_146_ok, row69_147_ok, row69_148_ok, row69_149_ok, row69_150_ok, row69_151_ok, row69_152_ok, row69_153_ok, row69_154_ok, row69_155_ok, row69_156_ok, row69_157_ok, row69_158_ok, row69_159_ok, row69_160_ok, row69_161_ok, row69_162_ok, row69_163_ok, row69_164_ok, row69_165_ok, row69_166_ok, row69_167_ok, row69_168_ok, row69_169_ok, row69_170_ok, row69_171_ok, row69_172_ok, row69_173_ok, row69_174_ok, row69_175_ok, row69_176_ok, row69_177_ok, row69_178_ok, row69_179_ok, row69_180_ok, row69_181_ok, row69_182_ok, row69_183_ok, row69_184_ok, row69_185_ok, row69_186_ok, row69_187_ok, row69_188_ok, row69_189_ok, row69_190_ok, row69_191_ok, row69_192_ok, row69_193_ok, row69_194_ok, row69_195_ok, row69_196_ok, row69_197_ok, row69_198_ok⟩
  intro e he
  obtain ⟨r, hr, rfl⟩ := List.mem_map.1 he
  exact key r hr

/-- `Complete`, by the kernel -/
theorem completeOK_rows69 : completeOK rows69 = true := by decide +kernel

/-- M3: the field `c12_69` from the ledger, every piece checked by Lean -/
theorem c12_69_M3 : Field69 :=
  c12_69_of_parts pp69 rows69 rows69_ok (complete_of_ok pp69 rows69 completeOK_rows69)
    rows69_survData

end F12S.R6

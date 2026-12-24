import R6Rows69D_0
import R6Rows69D_1
import R6Rows69D_2
import R6Rows69D_3
import R6Rows69D_4
import R6Rows69D_5
import R6Rows69D_6
import R6Rows69D_7
import R6Rows69D_8
import R6Rows69D_9
import R6LinesCover

/-! Round 6, leg 12 (builder D): the list of the 199 encoded rows of `c12_69` and their survivor table. -/

namespace F12S.R6.C69

/-- the 199 encoded rows, in the order of `choices.txt` -/
def rows69 : List Row69 := [row69_0, row69_1, row69_2, row69_3, row69_4, row69_5, row69_6, row69_7, row69_8, row69_9, row69_10, row69_11, row69_12, row69_13, row69_14, row69_15, row69_16, row69_17, row69_18, row69_19, row69_20, row69_21, row69_22, row69_23, row69_24, row69_25, row69_26, row69_27, row69_28, row69_29, row69_30, row69_31, row69_32, row69_33, row69_34, row69_35, row69_36, row69_37, row69_38, row69_39, row69_40, row69_41, row69_42, row69_43, row69_44, row69_45, row69_46, row69_47, row69_48, row69_49, row69_50, row69_51, row69_52, row69_53, row69_54, row69_55, row69_56, row69_57, row69_58, row69_59, row69_60, row69_61, row69_62, row69_63, row69_64, row69_65, row69_66, row69_67, row69_68, row69_69, row69_70, row69_71, row69_72, row69_73, row69_74, row69_75, row69_76, row69_77, row69_78, row69_79, row69_80, row69_81, row69_82, row69_83, row69_84, row69_85, row69_86, row69_87, row69_88, row69_89, row69_90, row69_91, row69_92, row69_93, row69_94, row69_95, row69_96, row69_97, row69_98, row69_99, row69_100, row69_101, row69_102, row69_103, row69_104, row69_105, row69_106, row69_107, row69_108, row69_109, row69_110, row69_111, row69_112, row69_113, row69_114, row69_115, row69_116, row69_117, row69_118, row69_119, row69_120, row69_121, row69_122, row69_123, row69_124, row69_125, row69_126, row69_127, row69_128, row69_129, row69_130, row69_131, row69_132, row69_133, row69_134, row69_135, row69_136, row69_137, row69_138, row69_139, row69_140, row69_141, row69_142, row69_143, row69_144, row69_145, row69_146, row69_147, row69_148, row69_149, row69_150, row69_151, row69_152, row69_153, row69_154, row69_155, row69_156, row69_157, row69_158, row69_159, row69_160, row69_161, row69_162, row69_163, row69_164, row69_165, row69_166, row69_167, row69_168, row69_169, row69_170, row69_171, row69_172, row69_173, row69_174, row69_175, row69_176, row69_177, row69_178, row69_179, row69_180, row69_181, row69_182, row69_183, row69_184, row69_185, row69_186, row69_187, row69_188, row69_189, row69_190, row69_191, row69_192, row69_193, row69_194, row69_195, row69_196, row69_197, row69_198]

end F12S.R6.C69

namespace F12S.R6

set_option maxRecDepth 100000 in
/-- the survivor table of the rows is builder B's `survData69` (the line `R6LinesCover` waits for) -/
theorem rows69_survData : C69.rows69.map LC.survData = LC.survData69 := by decide +kernel

end F12S.R6

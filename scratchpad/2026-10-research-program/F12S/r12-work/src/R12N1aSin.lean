import R12N1aTabA
import R12N1aTabB

/-!
# Round 12, leg L12: N1a `w72_le` (the numeric interface of ND (5))

The 143 entries are `n1a_t1` … `n1a_t143` (`R12N1aTabA`, `R12N1aTabB`, from `R12N1aCore`): for `j ≤ 72` round 9's
upper bound of `|sin|` (`LayerI.abs_sin_le_sinU`) with π from below, for `j > 72` the new lower bound `n1a_sin_ge`
with π from above (`LayerI.pi_lo`, `pi_hi`: π to 10⁻²⁰; Taylor sums of degree 17 and 15).
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- N1a `w72_le` (the numeric interface of (5)): the table bounds `min(1, 2f(j/72) + 2/m₀)`, `m₀ = 9·2^58` -/
theorem w72_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 143) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) := by
  interval_cases j
  · exact n1a_t1
  · exact n1a_t2
  · exact n1a_t3
  · exact n1a_t4
  · exact n1a_t5
  · exact n1a_t6
  · exact n1a_t7
  · exact n1a_t8
  · exact n1a_t9
  · exact n1a_t10
  · exact n1a_t11
  · exact n1a_t12
  · exact n1a_t13
  · exact n1a_t14
  · exact n1a_t15
  · exact n1a_t16
  · exact n1a_t17
  · exact n1a_t18
  · exact n1a_t19
  · exact n1a_t20
  · exact n1a_t21
  · exact n1a_t22
  · exact n1a_t23
  · exact n1a_t24
  · exact n1a_t25
  · exact n1a_t26
  · exact n1a_t27
  · exact n1a_t28
  · exact n1a_t29
  · exact n1a_t30
  · exact n1a_t31
  · exact n1a_t32
  · exact n1a_t33
  · exact n1a_t34
  · exact n1a_t35
  · exact n1a_t36
  · exact n1a_t37
  · exact n1a_t38
  · exact n1a_t39
  · exact n1a_t40
  · exact n1a_t41
  · exact n1a_t42
  · exact n1a_t43
  · exact n1a_t44
  · exact n1a_t45
  · exact n1a_t46
  · exact n1a_t47
  · exact n1a_t48
  · exact n1a_t49
  · exact n1a_t50
  · exact n1a_t51
  · exact n1a_t52
  · exact n1a_t53
  · exact n1a_t54
  · exact n1a_t55
  · exact n1a_t56
  · exact n1a_t57
  · exact n1a_t58
  · exact n1a_t59
  · exact n1a_t60
  · exact n1a_t61
  · exact n1a_t62
  · exact n1a_t63
  · exact n1a_t64
  · exact n1a_t65
  · exact n1a_t66
  · exact n1a_t67
  · exact n1a_t68
  · exact n1a_t69
  · exact n1a_t70
  · exact n1a_t71
  · exact n1a_t72
  · exact n1a_t73
  · exact n1a_t74
  · exact n1a_t75
  · exact n1a_t76
  · exact n1a_t77
  · exact n1a_t78
  · exact n1a_t79
  · exact n1a_t80
  · exact n1a_t81
  · exact n1a_t82
  · exact n1a_t83
  · exact n1a_t84
  · exact n1a_t85
  · exact n1a_t86
  · exact n1a_t87
  · exact n1a_t88
  · exact n1a_t89
  · exact n1a_t90
  · exact n1a_t91
  · exact n1a_t92
  · exact n1a_t93
  · exact n1a_t94
  · exact n1a_t95
  · exact n1a_t96
  · exact n1a_t97
  · exact n1a_t98
  · exact n1a_t99
  · exact n1a_t100
  · exact n1a_t101
  · exact n1a_t102
  · exact n1a_t103
  · exact n1a_t104
  · exact n1a_t105
  · exact n1a_t106
  · exact n1a_t107
  · exact n1a_t108
  · exact n1a_t109
  · exact n1a_t110
  · exact n1a_t111
  · exact n1a_t112
  · exact n1a_t113
  · exact n1a_t114
  · exact n1a_t115
  · exact n1a_t116
  · exact n1a_t117
  · exact n1a_t118
  · exact n1a_t119
  · exact n1a_t120
  · exact n1a_t121
  · exact n1a_t122
  · exact n1a_t123
  · exact n1a_t124
  · exact n1a_t125
  · exact n1a_t126
  · exact n1a_t127
  · exact n1a_t128
  · exact n1a_t129
  · exact n1a_t130
  · exact n1a_t131
  · exact n1a_t132
  · exact n1a_t133
  · exact n1a_t134
  · exact n1a_t135
  · exact n1a_t136
  · exact n1a_t137
  · exact n1a_t138
  · exact n1a_t139
  · exact n1a_t140
  · exact n1a_t141
  · exact n1a_t142
  · exact n1a_t143

end F12S.R12

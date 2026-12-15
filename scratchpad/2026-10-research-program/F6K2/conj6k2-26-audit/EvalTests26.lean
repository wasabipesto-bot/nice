import C6K2.Roots
/-! conj6k2-26 audit, extra check 4 in the kernel: `C6K2.root26` (the package's formula) is the auditor's integer
(bit length 348,966,088; residues from the auditor's own GMP program, k26.out). Auditor's file, core Lean only.
Run with LEAN_NAT_MAX_SIZE=8589934592. -/
open C6K2
set_option maxRecDepth 100000
example : root26 >>> 348966087 = 1 := by decide +kernel
example : root26 % 2305843009213693951 = 545502469861943457 := by decide +kernel
example : root26 % 1000000007 = 249190355 := by decide +kernel
example : root26 % 1000000009 = 422786128 := by decide +kernel

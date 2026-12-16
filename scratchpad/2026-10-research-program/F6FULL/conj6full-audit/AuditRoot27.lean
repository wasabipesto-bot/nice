import C6K2.G27_r
/-! Auditor's kernel checks of the literal `C6K2.root27` (core only). The values on the right are from the
auditor's own construction of `F6A.root 27` (root_digits.c on root_params.py, F6FULL/conj6full-audit/root27.out):
bit length 724,775,726 and residues modulo five moduli. `decide +kernel`: the kernel evaluates each equation. -/
set_option maxRecDepth 100000

-- bit length exactly 724,775,726: the top bit is bit 724,775,725
example : (C6K2.root27 >>> 724775725 == 1) = true := by decide +kernel
example : (C6K2.root27 % 2305843009213693951 == 2238697619046053000) = true := by decide +kernel
example : (C6K2.root27 % 1000000007 == 146634533) = true := by decide +kernel
example : (C6K2.root27 % 1000000009 == 366500763) = true := by decide +kernel
example : (C6K2.root27 % 998244353 == 689073428) = true := by decide +kernel
example : (C6K2.root27 % 18446744073709551557 == 15348550780137516447) = true := by decide +kernel
-- a wrong residue is rejected (the check is not vacuous)
example : (C6K2.root27 % 1000000007 == 146634534) = false := by decide +kernel

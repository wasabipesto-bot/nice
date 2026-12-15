/-! Probe: kernel GMP operations at k = 27 size (numbers of about 3.76·10⁹ bits = 470 MB). -/
set_option maxRecDepth 100000
theorem s27 : ((1 <<< 3758096384) >>> 3758096383) = 2 := by decide +kernel
theorem m27 : (((1 <<< 3758096384) * 3) >>> 3758096384) = 3 := by decide +kernel
theorem a27 : ((((1 <<< 3758096384) + 5) &&& ((1 <<< 3758096384) + 6)) ^^^ (1 <<< 3758096384)) = 4 := by decide +kernel

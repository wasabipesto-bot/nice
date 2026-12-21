#!/bin/bash
cd ~/research/cmp
./check.sh weyltop 2 WeylTop.top_coefficient_inverse WeylTop.expo_props
./check.sh crude 2 DigitSum.crude_C DigitSum.crude_C_tendsto
./check.sh headline 2 DigitSum.digit_sum_local_limit DigitSum.digit_sum_local_limit_gaussian DigitSum.B0 DigitSum.cen DigitSum.sig2 DigitSum.RP DigitSum.U
./check.sh exact 2

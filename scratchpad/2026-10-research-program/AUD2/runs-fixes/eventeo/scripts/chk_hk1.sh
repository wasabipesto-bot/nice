#!/bin/bash
# after fin.sh: the same four sampled-check fields with hk1 (6abf5743): the sampled check's cost before and after.
. "$HOME/research/scripts/env.sh"; S=$R/b65/scripts
until [ -e $R/runs/fix/fin.done ]; do sleep 15; done
bash $S/run_b65.sh fix/fin chkh_cu64n hk1-bench-cuda/midout_bench cuda -- --threads 5 --fields 77777 --group 128
bash $S/run_b65.sh fix/fin chkh_vk64n hk1-bench-spv/midout_bench vk -- --threads 5 --fields 77777 --group 128
bash $S/run_b65.sh fix/fin chkh_cu65 hk1-bench-cuda/midout_wide_bench cuda -- --base 65 --fields 77777 --group 128 --cpu-check
bash $S/run_b65.sh fix/fin chkh_vk65 hk1-bench-spv/midout_wide_bench vk -- --base 65 --fields 77777 --group 128 --cpu-check
echo done > $R/runs/fix/chkh.done

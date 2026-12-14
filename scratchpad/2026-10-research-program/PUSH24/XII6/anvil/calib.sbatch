#!/bin/bash -l
# Calibration of the C12 Anvil run: one whole node, under 20 minutes (about 3 expected).
# Builds the program, checks it on 21 reference bases, measures the cost with 128 processes, and writes
# calib-JOBID.txt (send that file back). Account and partition as in the earlier nice jobs: check them.
#SBATCH -A CHANGE_ME_ALLOCATION
#SBATCH -p wholenode
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=128
#SBATCH --time=0:20:00
#SBATCH --job-name=c12-calib
#SBATCH --output=slurm-c12-calib-%j.out
cd "${SLURM_SUBMIT_DIR:-.}" || exit 1
lscpu | grep -E 'Model name|Socket|Thread|NUMA node\(s\)'
bash ./calib.sh 128 4

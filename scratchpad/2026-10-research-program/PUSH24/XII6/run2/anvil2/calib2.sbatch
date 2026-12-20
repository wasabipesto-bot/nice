#!/bin/bash -l
# Calibration of the second C12 run: one whole node, about 5-10 minutes (limit 20).
# Builds the program, self-tests it, checks it against the first run at 12 bases, times it with 128 processes,
# and writes calib2-JOBID.txt (send that file back).  Check the account and partition lines first.
#SBATCH -A CHANGE_ME_ALLOCATION
#SBATCH -p wholenode
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=128
#SBATCH --time=0:20:00
#SBATCH --job-name=c12x-calib
#SBATCH --output=slurm-c12x-calib-%j.out
cd "${SLURM_SUBMIT_DIR:-.}" || exit 1
bash ./calib2.sh 128 2 64

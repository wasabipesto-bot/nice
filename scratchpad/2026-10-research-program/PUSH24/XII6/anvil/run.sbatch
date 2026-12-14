#!/bin/bash -l
# The C12 Anvil run, one whole node (128 workers) per job:   sbatch --array=1-N --time=H:00:00 run.sbatch T1|T2
# Several jobs (array tasks) cooperate on run/; resubmit the same command after a time limit or a failed node:
# finished blocks are never redone. Progress: python3 progress.py run T1|T2. Account/partition: check them.
#SBATCH -A CHANGE_ME_ALLOCATION
#SBATCH -p wholenode
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=128
#SBATCH --time=12:00:00
#SBATCH --job-name=c12-run
#SBATCH --output=slurm-c12-run-%A_%a.out
cd "${SLURM_SUBMIT_DIR:-.}" || exit 1
bash ./runjob.sh "${1:?give the tier: T1 or T2}" 128

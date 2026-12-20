#!/bin/bash -l
# The second C12 run, one whole node (128 workers) per array task:
#     sbatch --array=1-N --time=H:00:00 run2.sbatch        (use the line printed by the calibration job)
# All tasks share run/.  After a time limit or a failed node, submit the same line again: finished blocks are
# never redone.  Progress: python3 progress2.py run.  Check the account and partition lines first.
#SBATCH -A CHANGE_ME_ALLOCATION
#SBATCH -p wholenode
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=128
#SBATCH --time=12:00:00
#SBATCH --job-name=c12x-run
#SBATCH --output=slurm-c12x-run-%A_%a.out
cd "${SLURM_SUBMIT_DIR:-.}" || exit 1
bash ./runjob2.sh 128

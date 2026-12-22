#!/bin/bash
#SBATCH --job-name=k2_build
#SBATCH --nodes=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=48gb
#SBATCH --time=8:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=errs/slurm-%x_%j.err

# source and activate conda environment
source /nas4/dgagler/conda/etc/profile.d/conda.sh
conda activate kraken2
cd "$SLURM_SUBMIT_DIR"

# build taxonomy
k2 build --db /kraken2_taxonomy



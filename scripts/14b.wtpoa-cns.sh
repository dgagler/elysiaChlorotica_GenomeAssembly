#!/bin/bash
#SBATCH --job-name=echlr_wtpoa-cns-only_v5
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=24gb
#SBATCH --time=3:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org 
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err
#POOOP
# source and activate conda environment
source /nas4/dgagler/conda/etc/profile.d/conda.sh
conda activate genome_assembly

# set variables and create results dir
cd "$SLURM_SUBMIT_DIR"
name="Elysia_chlorotica"
version="v5"
outpath="results/wtdbg2/${version}/"
mkdir -p ${outpath}

# run it
wtpoa-cns -t 32 -i ${outpath}echlr_wtdbg2_${version}.ctg.lay.gz -fo ${outpath}echlr_wtdbg2_${version}.ctg.fa


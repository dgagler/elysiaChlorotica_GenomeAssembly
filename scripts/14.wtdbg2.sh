#!/bin/bash
#SBATCH --job-name=echlr_wtdbg2_v9
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=128gb
#SBATCH --time=16:00:00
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
version="v9"
outpath="results/wtdbg2/${version}/"
mkdir -p ${outpath}
parameters="-S 1 -s 0.6 -e 4 -L 5000"

# run it
wtdbg2 -x ccs -g 520m -t 32 ${parameters} -i raw_data/ECAP-11_HiFi_merged.fastq.gz -fo ${outpath}echlr_wtdbg2_${version}
wtpoa-cns -t 32 -i ${outpath}echlr_wtdbg2_${version}.ctg.lay.gz -fo ${outpath}echlr_wtdbg2_${version}.ctg.fa


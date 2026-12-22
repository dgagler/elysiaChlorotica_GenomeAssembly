#!/bin/bash
#SBATCH --job-name=echlr_flye_v1
#SBATCH --nodes=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=128gb
#SBATCH --time=24:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org 
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# source and activate conda environment
source /nas4/dgagler/conda/etc/profile.d/conda.sh
conda activate flye

# set variables and create results dir
cd "$SLURM_SUBMIT_DIR"
version="v1"
reads="raw_data/ECAP-11_HiFi_merged.fastq.gz"
outpath="results/flye/${version}/"
mkdir -p ${outpath}
parameters="-p 0 -k 21 -s 0.3"

# run it
flye --pacbio-hifi ${reads} -g 0.54g -t ${SLURM_CPUS_PER_TASK} -o ${outpath}

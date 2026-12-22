#!/bin/bash
#SBATCH --job-name=compleasm_echlr_flye_v1
#SBATCH --nodes=1
#SBATCH --mem=50G
#SBATCH --cpus-per-task=24
#SBATCH --time=1:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# initiate conda and activate the conda environment
source ~/.bash_profile
conda activate compleasm

# set paths as variables
#path_to_asm=results/wtdbg2/v8/echlr_wtdbg2_v8.ctg.fa
path_to_asm=results/flye/v1/assembly.fasta
outdir=results/compleasm/flye_v1
mkdir -p ${outdir}

# run compleasm
compleasm run -a ${path_to_asm} -o ${outdir} -t 24 -l mollusca --odb odb12 --hmmsearch_execute_path $(which hmmsearch)

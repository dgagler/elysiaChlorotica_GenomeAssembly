#!/bin/bash
#SBATCH --job-name=sortindex
#SBATCH --nodes=1
#SBATCH --mem=30G
#SBATCH --cpus-per-task=8
#SBATCH --time=1:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# activate conda env
source ~/.bash_profile

cd "$SLURM_SUBMIT_DIR"

# sort
samtools sort -@ 8 results/minimap2/echlr_selfref_aln_sorted.bam -o results/minimap2/echlr_selfref_aln_sorted_v2.bam

# index
samtools index results/minimap2/echlr_selfref_aln_sorted_v2.bam


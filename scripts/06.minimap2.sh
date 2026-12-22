#!/bin/bash
#SBATCH --job-name=minimap2_vlitorea
#SBATCH --nodes=1
#SBATCH --cpus-per-task=12
#SBATCH --mem=24gb
#SBATCH --time=09:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org 
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# source and activate conda environment
source /nas4/dgagler/conda/etc/profile.d/conda.sh
conda activate genome_assembly

# set variables and create results dir
cd "$SLURM_SUBMIT_DIR"
mkdir -p results/minimap2

# align using pac-bio default settings
minimap2 -ax map-hifi references/vlitorea_2008/vlitorea_chloroplast_genome.fna raw_data/ECAP-11_HiFi_merged.fastq.gz > results/minimap2/Echlr_2_Vlitorea.aln.sam


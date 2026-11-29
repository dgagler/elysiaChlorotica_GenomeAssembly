#!/bin/bash
#SBATCH --job-name=blobMap
#SBATCH --nodes=1
#SBATCH --mem=48G
#SBATCH --cpus-per-task=12
#SBATCH --time=12:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# activate conda env
source ~/.bash_profile
conda activate genome_assembly

# set variables and create dirs
cd "$SLURM_SUBMIT_DIR"
mkdir -p results/minimap2
fastq=raw_data/ECAP-11_HiFi_merged.fastq.gz
ref=results/hifiasm/v1/Elysia_chlorotica.asm.bp.p_ctg.fa
outdir=results/minimap2

# mapping
minimap2 -ax map-hifi $ref $fastq -t ${SLURM_CPUS_PER_TASK} | samtools view -@ 8 -b | samtools sort -@ 8 -o ${outdir}/echlr_selfref_aln_sorted.bam

# index BAM 
#samtools index ${outdir}/echlr_selfref_aln_sorted.bam

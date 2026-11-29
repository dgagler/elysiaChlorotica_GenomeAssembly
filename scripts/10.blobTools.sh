#!/bin/bash
#SBATCH --job-name=blobTools
#SBATCH --nodes=1
#SBATCH --mem=100G
#SBATCH --cpus-per-task=32
#SBATCH --time=48:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=dgagler@amnh.org
#SBATCH --output=logs/slurm-%x_%j.out
#SBATCH --error=logs/slurm-%x_%j.err

# activate conda env
source ~/.bash_profile
conda activate blobtools

# set input vars
asm=results/hifiasm/v1/Elysia_chlorotica.asm.bp.p_ctg.fa
aln_sorted_bam=results/minimap2/echlr_selfref_aln_sorted_v2.bam
megablast=genome_cleanup/blast_out/Echlr_megablast.nt
nodes=genome_cleanup/setup_data/nodes.dmp
names=genome_cleanup/setup_data/names.dmp

# output dir
mkdir -p results/blobtools
outdir=results/blobtools

# run blobtools
blobtools create -i ${asm} -b ${aln_sorted_bam} -t ${megablast} --nodes ${nodes} --names ${names}  -o ${outdir}/Echlr_blob_results

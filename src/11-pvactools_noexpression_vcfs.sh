#!/bin/bash
#SBATCH --job-name=pvactools_noexpression_vcf
#SBATCH --partition=smp
#SBATCH --ntasks=1
#SBATCH --mem-per-cpu=16000
#SBATCH --time=72:00:00
#SBATCH --mail-user=hannah.crook@icr.ac.uk
#SBATCH --mail-type=ALL

BASE_DIR=$(dirname $(pwd))

# script to run VCFs which had no expression data and thus input used for 7- didn't work because they were empty after expression annotation
VCF="${BASE_DIR}/results/vep_annotate/P7_BL"
srun bash ${BASE_DIR}/bin/pvactools.sh $VCF
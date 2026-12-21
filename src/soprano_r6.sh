#!/bin/bash
#SBATCH --job-name=array_soprano
#SBATCH --partition=smp
#SBATCH --ntasks=1
#SBATCH --mem-per-cpu=16000
#SBATCH --time=12:00:00
#SBATCH --mail-user=hannah.crook@icr.ac.uk
#SBATCH --mail-type=ALL

# Specify samples to be run through script
BASE_DIR=$(dirname `pwd`)
vcf="$BASE_DIR/results/sobdetector/R6_BL.sobdetector.hcfiltered.adrlar.mutect2.filtered.snvsonly.vcf"

srun bash ${BASE_DIR}/bin/soprano.sh $vcf
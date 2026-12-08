#________________________________________________________________
#
#Filter4: biallelic sites "Multi-nucleotide polymorphisms, indels, complex variants, and sites with more than one alternate allele were excluded, as were sites with more than two missing genotypes. (See https://www.biostars.org/p/141156/)"
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_biallelic
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -m2 -M2 -v snps /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_DP.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_biallelic.vcf.gz


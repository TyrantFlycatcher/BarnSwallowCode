#________________________________________________________________
#North America
##Filtering Sites by Species based on missing GT thresholds. If the site has more than 3 missing genotypes, it will be filtered out.
#
#________________________________________________________________


# 3/n para el valor de F_MISSING, en este caso 3/9=0.34


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_GT_missingG_NA
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -i 'F_MISSING<.34' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_gt_GQ.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_FMISSING.vcf.gz

#________________________________________________________________
#Argentina
##Filtering Sites by Species based on missing GT thresholds. If the site has more than 3 missing genotypes, it will be filtered out.
#
#________________________________________________________________


# 3/n para el valor de F_MISSING, en este caso 3/7=0.43


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_GT_missingG_Arg
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -i 'F_MISSING<.43' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gt_GQ.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_FMISSING.vcf.gz



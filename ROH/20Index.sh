#________________________________________________________________
#
# index with bcftools North America
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_index_missing_NA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools index /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_FMISSING.vcf.gz

#________________________________________________________________
#
# index with bcftools Argentina
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_index_missing_Arg
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools index /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_FMISSING.vcf.gz

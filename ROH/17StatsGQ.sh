#________________________________________________________________
#
#stats  GQ North America
#
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_stats_GQ_NA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools stats /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_gtDP.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/swallowsNorthAmerica_gt_GQ_stats.txt


#________________________________________________________________
#
#stats  GQ Argentina
#
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_stats_GQ_Arg
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools stats /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gt_GQ.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/swallowsArgentina_gt_GQ_stats.txt


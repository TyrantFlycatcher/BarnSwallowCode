#________________________________________________________________
#
#Filter GQ North America
#
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_GQ_NorthAmerica
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools filter /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_gtDP.vcf.gz -e 'FMT/GQ<20' -S . -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_gt_GQ.vcf.gz

#________________________________________________________________
#
#Filter GQ Argentina
#
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_GQ_Argentina
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools filter /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gtDP.vcf.gz -e 'FMT/GQ<20' -S . -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gt_GQ.vcf.gz

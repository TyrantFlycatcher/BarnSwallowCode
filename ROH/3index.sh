#________________________________________________________________
#
# index  with bcftools
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=10
#SBATCH -o output_index
#SBATCH --time=30:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools index /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.vcf.gz


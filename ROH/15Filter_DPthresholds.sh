#________________________________________________________________
#Individual phenotypes based on DpThreshold North America 6 and 14
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_individual_NorthaAmerica
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools filter /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_ExHet.vcf.gz -e 'FMT/DP<6 | FMT/DP>14' -S . -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_gtDP.vcf.gz




#________________________________________________________________
#Individual phenotypes based on DpThreshold Argentina 4 and 12
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_individual_Argentina
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools filter /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_ExHet.vcf.gz -e 'FMT/DP<4 | FMT/DP>12' -S . -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gtDP.vcf.gz

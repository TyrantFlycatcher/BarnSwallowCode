#________________________________________________________________
# North America
# Run Statistics Script With 6 Thresholds
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_ROH_stats_NA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/shared/calculate_ROH_fractions.pl /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowNorthAmercia.roh.bed 6 /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/NorthAmerica_ID.txt > /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/NorthAmerica_roh_sum.txt


#go to folder in computer

scp vmg5263@submit.hpc.psu.edu:/storage/group/zps5164/default/shared/swifts/ROH2024/garlic/NorthAmerica_roh_sum.txt .



#________________________________________________________________
# Aregntina
# Run Statistics Script With 6 Thresholds
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_ROH_stats_Argentina
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/shared/calculate_ROH_fractions.pl /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowArgentina.roh.bed 6 /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/Argentina_ID.txt > /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/Argentina_roh_sum.txt

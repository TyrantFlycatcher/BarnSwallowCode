#________________________________________________________________
#North America
# filter Z and scafolds
#Remove scaffolds and chr z
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_removeZ_NA
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_FMISSING.vcf.gz --regions NC_053450.1,NC_053451.1,NC_053452.1,NC_053453.1,NC_053454.1,NC_053455.1,NC_053456.1,NC_053457.1,NC_053458.1,NC_053459.1,NC_053460.1,NC_053461.1,NC_053462.1,NC_053463.1,NC_053464.1,NC_053465.1,NC_053466.1,NC_053467.1,NC_053468.1,NC_053469.1,NC_053470.1,NC_053471.1,NC_053472.1,NC_053473.1,NC_053474.1,NC_053475.1,NC_053476.1,NC_053477.1,NC_053478.1,NC_053479.1,NC_053480.1,NC_053481.1,NC_053482.1,NC_053483.1,NC_053484.1,NC_053485.1,NC_053486.1,NC_053487.1 -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_filtered.vcf.gz

#________________________________________________________________
#Argentina
# filter Z and scafolds
#Remove scaffolds and chr z
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_removeZ_Argentina
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_FMISSING.vcf.gz --regions NC_053450.1,NC_053451.1,NC_053452.1,NC_053453.1,NC_053454.1,NC_053455.1,NC_053456.1,NC_053457.1,NC_053458.1,NC_053459.1,NC_053460.1,NC_053461.1,NC_053462.1,NC_053463.1,NC_053464.1,NC_053465.1,NC_053466.1,NC_053467.1,NC_053468.1,NC_053469.1,NC_053470.1,NC_053471.1,NC_053472.1,NC_053473.1,NC_053474.1,NC_053475.1,NC_053476.1,NC_053477.1,NC_053478.1,NC_053479.1,NC_053480.1,NC_053481.1,NC_053482.1,NC_053483.1,NC_053484.1,NC_053485.1,NC_053486.1,NC_053487.1 -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_filtered.vcf.gz



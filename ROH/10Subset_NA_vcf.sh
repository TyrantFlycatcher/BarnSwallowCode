#________________________________________________________________
#
#subset vcf
#
#
#________________________________________________________________

#subset vcf
### NORTH AMERICA

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_subset_vcf_NorthAmerica
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -s AMNH13658_SCON_R1_001,AMNH18045_SCON_R1_001,FMNH435580_SCON_R1_001,FMNH437464_SCON_R1_001,FMNH443104_SCON_R1_001,FMNH504132_SCON_R1_001,MVZ179804_SCON_R1_001,MVZ179806_SCON_R1_001,MVZ191273_SCON_R1_001 /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_biallelic.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica.vcf.gz


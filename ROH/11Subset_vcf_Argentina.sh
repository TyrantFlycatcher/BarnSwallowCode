#subset vcf
### ARGENTINA

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_subset_vcf_Argentina
#SBATCH --time=15:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -s A0079_SCON_R1_001,A0082_SCON_R1_001,A0089_SCON_R1_001,B015543_SCON_R1_001,B018070_SCON_R1_001,A0081_SEG_R1_001,A0088_SCON_R1_001 /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_biallelic.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina.vcf.gz


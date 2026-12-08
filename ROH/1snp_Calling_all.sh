#________________________________________________________________
#
#snp Calling across all GVCFs
# 
#
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_gatkAll
#SBATCH --time=72:00:00
#SBATCH --mem=500gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate gatk3_prueba
gatk3 -Xmx500g -T GenotypeGVCFs -R /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -nt 40 -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/AMNH13658_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/AMNH18045_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/FMNH435580_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/FMNH437464_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/FMNH443104_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/FMNH504132_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/MVZ179804_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/MVZ179806_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/vcf_NA/MVZ191273_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/A0079_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/A0081_SEG_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/A0082_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/A0088_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/A0089_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/B015543_SCON_R1_001.g.vcf.gz -V /storage/group/zps5164/default/shared/swifts/vcf/B018070_SCON_R1_001.g.vcf.gz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.vcf >& /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.log

#________________________________________________________________
#
#Filter1: Read Depth
# from anny's pipleine: "Filter 1: Sites with combined read depth across individuals less than 80 or greater than 193 were filtered out (these values correspond to 5th and 95th percentiles for total depth of our samples, respectively)"
#80 and 193
##
#________________________________________________________________



#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_RD
#SBATCH --time=15:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -e 'SUM(FMT/DP)<80 | SUM(FMT/DP)>193' /storage/group/zps5164/default/shared/swifts//ROH2024/Hirundo_Argentina_NorthAmerica_SiteQual.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_DP.vcf.gz


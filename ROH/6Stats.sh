#________________________________________________________________
#
#Filter1: Stats
#
#site qual
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_stats_site_qual
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools stats /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_SiteQual.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_SiteQual..txt


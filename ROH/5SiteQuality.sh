#________________________________________________________________
#
#Filter2: Site quality
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_site_qual
#SBATCH --time=25:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -i 'QUAL>=50' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica_SiteQual.vcf.gz


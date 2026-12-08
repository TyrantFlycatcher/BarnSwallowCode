#________________________________________________________________
#Centromeres
#from anny's pipeline "####Centromeres position for non-model organisms, such as warblers do not yet exist. I only did this once because all Setophaga have the same number of chromosomes. To get around this, we create a dummy centromere file with zeros and ones."
#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o dummy
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools query -f '%CHROM\n' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_gt_GQ.vcf.gz| uniq > /storage/group/zps5164/default/shared/swifts/ROH2024/chr.txt

awk '$1=$1" 0 1"' /storage/group/zps5164/default/shared/swifts/ROH2024/chr.txt > /storage/group/zps5164/default/shared/swifts/ROH2024/dummy_centro.txt

rm chr.txt


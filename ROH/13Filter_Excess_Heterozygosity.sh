#________________________________________________________________
#
#Filter
#Excess Heterozygosity
#sites with excess heterozygosity per species, defined as sites with %75 or more heterozygote genotypes called out of the samples per population were excluded.
#________________________________________________________________



#NA
#n=9, for 75%, it would be ~7


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_het_NA
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -e 'COUNT(GT="het")>=7' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_ExHet.vcf.gz


#Argentina
#n=7, for 75%, it would be ~5

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_het_Argentina
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools view -e 'COUNT(GT="het")>=5' /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina.vcf.gz -Oz -o /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_ExHet.vcf.gz


#________________________________________________________________
#
# index subsets with bcftools
#________________________________________________________________


#NA

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_index_subsetNA
#SBATCH --time=30:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools index /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica.vcf.gz

#Argentina

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_index_subsetArgentina
#SBATCH --time=30:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools index /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina.vcf.gz

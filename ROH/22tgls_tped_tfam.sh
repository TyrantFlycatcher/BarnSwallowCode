##
mkdir tgls_tped_tfam
#________________________________________________________________
#North America
# Creating tgls using Zach's python script
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_tgls_NA
#SBATCH --time=15:00:00
#SBATCH --mem=200gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/dut374/default/valentina/create_tgls_from_vcf.py /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_filtered.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica.tgls



#________________________________________________________________
#Argentina
# Creating tgls using Zach's python script
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_tgls_Argentina
#SBATCH --time=15:00:00
#SBATCH --mem=200gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/dut374/default/valentina/create_tgls_from_vcf.py /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_filtered.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina.tgls


#________________________________________________________________
# North America
# Creating tped and tfam files
#________________________________________________________________


#-chr-set sera el numero de cromosomas? yo tengon 38 chromosomas.
module use /storage/group/dut374/default/sw/modules
module load all
#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_tfam_NA
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
plink --vcf /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_filtered.vcf.gz --recode transpose --double-id --chr-set 38 --allow-extra-chr --out /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica

#ir a carpeta tgls_tped_tfam

## despues en la consola

awk '$1="swallowsNorthAmerica"' /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica.tfam > /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica_modf.tfam


#________________________________________________________________
# Argentina
# Creating tped and tfam files
#________________________________________________________________


#-chr-set sera el numero de cromosomas? yo tengon 38 chromosomas.
module use /storage/group/dut374/default/sw/modules
module load all
#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_tfam_Arg
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
plink --vcf /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_filtered.vcf.gz --recode transpose --double-id --chr-set 38 --allow-extra-chr --out /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina

#ir a carpeta tgls_tped_tfam

## despues en la consola

awk '$1="swallowsArgentina"' /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina.tfam > /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina_modf.tfam




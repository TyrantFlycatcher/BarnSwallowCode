#________________________________________________________________
#North America
#Garlic changed window size to 40
#GARLIC will generate 5 files: *.110SNPs.kde, *.error, *.freq.gz, *.log, *.roh.bed
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_garlicNA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/garlic --auto-winsize --auto-overlap-frac --winsize 40 --tped /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica.tped --tfam /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica_modf.tfam --tgls /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsNorthAmerica.tgls --gl-type GQ --resample 40 --centromere /storage/group/zps5164/default/shared/swifts/ROH2024/dummy_centro.txt --size-bounds 1000000 2000000 3000000 4000000 5000000 --out /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowNorthAmercia_gralic




#________________________________________________________________
#Argentina
#Garlic changed window size to 40
#GARLIC will generate 5 files: *.110SNPs.kde, *.error, *.freq.gz, *.log, *.roh.bed
#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_garlicArg
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/garlic --auto-winsize --auto-overlap-frac --winsize 40 --tped /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina.tped --tfam /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina_modf.tfam --tgls /storage/group/zps5164/default/shared/swifts/ROH2024/tgls_tped_tfam/swallowsArgentina.tgls --gl-type GQ --resample 40 --centromere /storage/group/zps5164/default/shared/swifts/ROH2024/dummy_centro.txt --size-bounds 1000000 2000000 3000000 4000000 5000000 --out /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowArgentina_gralic



#________________________________________________________________
# North America
#Modify bed files
#"Class A has a range of 0-1mb roh. Anything less than 0.5mb ROH is not reliable and could include a bunch of false positives. So, we want to subset the bed files by only including ROH>0.5mb. We will do this using awk"
#if column 5 has a value above 500000 OR if the line contains the word "track", print the line

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_mod_bed_NA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
cat /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowNorthAmercia_gralic.roh.bed | awk -F '\t' '$5>500000 || /track/ {print$0}' > /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowNorthAmercia.roh.bed

#________________________________________________________________
# Argentina
#Modify bed files
#"Class A has a range of 0-1mb roh. Anything less than 0.5mb ROH is not reliable and could include a bunch of false positives. So, we want to subset the bed files by only including ROH>0.5mb. We will do this using awk"
#if column 5 has a value above 500000 OR if the line contains the word "track", print the line

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_mod_bed_Argentina
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
cat /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowArgentina_gralic.roh.bed | awk -F '\t' '$5>500000 || /track/ {print$0}' > /storage/group/zps5164/default/shared/swifts/ROH2024/garlic/swallowArgentina.roh.bed


#North America


nano NorthAmerica_ID.txt

----------------------------------------------NANO---

AMNH13658_SCON_R1_001 northamerica
AMNH18045_SCON_R1_001 northamerica
FMNH435580_SCON_R1_001 northamerica
FMNH437464_SCON_R1_001 northamerica
FMNH443104_SCON_R1_001 northamerica
FMNH504132_SCON_R1_001 northamerica
MVZ179804_SCON_R1_001 northamerica
MVZ179806_SCON_R1_001 northamerica
MVZ191273_SCON_R1_001 northamerica


#Argentina


nano Argentina_ID.txt

----------------------------------------------NANO---

A0079_SCON_R1_001 argentina
A0082_SCON_R1_001 argentina
A0089_SCON_R1_001 argentina
B015543_SCON_R1_001 argentina
B018070_SCON_R1_001 argentina
A0081_SEG_R1_001 argentina
A0088_SCON_R1_001 argentina





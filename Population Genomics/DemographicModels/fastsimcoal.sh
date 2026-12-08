#!/bin/sh

#  fastsimcoal.sh
#  
#
#  Created by Valentina Gomez Bahamon on 3/5/24.
#  

#make sfs a matrix in r rows and columns indicate number of individuals times 2 because its diploid and ad 1 because derived alleles have to be included. my first pop is E =0 and Ar=1
a <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/fastsimcoal/argentina_Enorth_america_ZW.ml")
sfs <- matrix(a,nrow=15,ncol=13)
df = as.data.frame(sfs)
names(df) = c("d0_0","d0_1","d0_2","d0_3","d0_4","d0_5","d0_6","d0_7","d0_8","d0_9","d0_10","d0_11","d0_12")
row.names(df) =c("d1_0","d1_1","d1_2","d1_3","d1_4","d1_5","d1_6","d1_7","d1_8","d1_9","d1_10","d1_11","d1_12","d1_13","d1_14")

write.table(df,file ="/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/fastsimcoal/hiru2popMig.obs")




#with nano I add : 1 observations
#at the top

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=8
#SBATCH -o output_fastsimcoal1
#SBATCH --time=50:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/shared/swifts/fastsimcoal/software/fsc28_linux64/fsc28 -t /storage/group/zps5164/default/shared/swifts/fastsimcoal/hiru2popMig.tpl -n 100000 -d -e /storage/group/zps5164/default/shared/swifts/fastsimcoal/hiru2popMig.est -M -q -L 150 -c 8


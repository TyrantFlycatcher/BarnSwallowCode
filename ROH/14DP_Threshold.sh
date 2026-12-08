#________________________________________________________________
#
#Calculate DP threshold per sample and plot in R
#________________________________________________________________


#NA

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_extract_dp_NA
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/dut374/default/valentina/extractDP.py /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_ExHet.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_DP.txt


# pass to computer. go to folder first.

scp vmg5263@submit.hpc.psu.edu:/storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_NorthAmerica_DP.txt .


#Calculate DP Thresholds in R (es super pesada esa tabla)...

HIRU_dp <- as.data.frame(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/Hirundo_NorthAmerica_DP.txt"))

quantile(HIRU_dp$V5, probs = c(0.05, 0.95))
quantile(HIRU_dp$V6, probs = c(0.05, 0.95))
quantile(HIRU_dp$V7, probs = c(0.05, 0.95))
quantile(HIRU_dp$V8, probs = c(0.05, 0.95))
quantile(HIRU_dp$V9, probs = c(0.05, 0.95))
quantile(HIRU_dp$V10, probs = c(0.05, 0.95))
quantile(HIRU_dp$V11, probs = c(0.05, 0.95))
quantile(HIRU_dp$V12, probs = c(0.05, 0.95))
quantile(HIRU_dp$V13, probs = c(0.05, 0.95))

par(mfrow=c(3,3))
hist(HIRU_dp$V5)
hist(HIRU_dp$V6)
hist(HIRU_dp$V7)
hist(HIRU_dp$V8)
hist(HIRU_dp$V9)
hist(HIRU_dp$V10)
hist(HIRU_dp$V11)
hist(HIRU_dp$V12)
hist(HIRU_dp$V13)


## esta es una buena forma de mirar la distribucion de los datos para ver si hay algo raro. estas parecen todas similares.

#Individual phenotypes based on DpThreshold based historgrams = 3 and 14. para ser conservadores vamos a dejar 6 y 14? Yes 6 and 14 is more conservative.

#Argentina

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_extract_dp_Argentina
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/dut374/default/valentina/extractDP.py /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_ExHet.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_DP.txt


# pass to computer. go to folder first.

scp vmg5263@submit.hpc.psu.edu:/storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_DP.txt .


HIRU_dp_Argentina <- as.data.frame(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/Hirundo_Argentina_DP.txt"))

quantile(HIRU_dp_Argentina$V5, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V6, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V7, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V8, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V9, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V10, probs = c(0.05, 0.95))
quantile(HIRU_dp_Argentina$V11, probs = c(0.05, 0.95))


par(mfrow=c(3,3))
hist(HIRU_dp_Argentina$V5)
hist(HIRU_dp_Argentina$V6)
hist(HIRU_dp_Argentina$V7)
hist(HIRU_dp_Argentina$V8)
hist(HIRU_dp_Argentina$V9)
hist(HIRU_dp_Argentina$V10)
hist(HIRU_dp_Argentina$V11)



### lo mas conservador es 4 y 12

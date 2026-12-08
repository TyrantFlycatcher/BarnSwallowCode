#________________________________________________________________

#SAF Argentina

#________________________________________________________________

module use /storage/group/dut374/default/sw/modules
module load all

#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_saf_argentina
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/argentina_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna  -out /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x -dosaf 1 -P 20 -gl 1


#________________________________________________________________

#SAF NorthAmerica

#________________________________________________________________

module use /storage/group/dut374/default/sw/modules
module load all
#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_saf_NA
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/north_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna  -out /storage/group/zps5164/default/shared/swifts/angsd/popNA12x -dosaf 1 -P 20 -gl 1

#________________________________________________________________
 
#Create SFS I did this one unfolded because it doesen't matter for FST but the analysis further on are only with the folded sfs

#________________________________________________________________



#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=10
#SBATCH -o output_sfs
#SBATCH --time=30:00:00
#SBATCH --mem=200gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/popNA12x.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x.saf.idx -P 10 -maxIter 300 > /storage/group/zps5164/default/shared/swifts/angsd/argentina_north_america.ml


#________________________________________________________________

#Create FST

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_fst
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS fst index /storage/group/zps5164/default/shared/swifts/angsd/popNA12x.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x.saf.idx -sfs /storage/group/zps5164/default/shared/swifts/angsd/argentina_north_america.ml -P 5 -fstout /storage/group/zps5164/default/shared/swifts/angsd/FST_argentina_north_america





#________________________________________________________________

#Windowed analysis with 10kb

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_window_fst
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS fst stats2 /storage/group/zps5164/default/shared/swifts/angsd/FST_argentina_north_america.fst.idx -win 10000 -step 1000 > /storage/group/zps5164/default/shared/swifts/angsd/slidingwindow_fst_arg_na12x_10kb.tsv



#________________________________________________________________

scp ssh vmg5263@submit.hpc.psu.edu:/storage/group/zps5164/default/shared/swifts/angsd/slidingwindow_fst_arg_na12x_10kb.tsv .


#________________________________________________________________

#16f. Mannhattan plot in R

#________________________________________________________________

hiru <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/FST/slidingwindow_fst_arg_na12x_10kb.tsv",skip=1)

library(qqman)
colnames(hiru)=c("region","chromosome","window_center","Nsites","FST")

hiru$SNP=1:nrow(hiru)-1
hiru$ChrFix=as.numeric(as.factor(hiru$chromosome))

write.table(hiru,file="/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/12xsliding_withchr_order.tsv",sep="\t")

manhattan(hiru,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.75)

### cual es el numero 38 sale como si fuera una inversion

find <- subset(hiru, ChrFix==38, select=c("chromosome","ChrFix"))







###################################
###################################
### for fastsimcoal without zw ####
###################################
###################################


#######add chromosome txt -ref $ref -rf chrbla-bla.txt


#________________________________________________________________

#SAF Argentina No ZW

#________________________________________________________________

module use /storage/group/dut374/default/sw/modules
module load all

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_saf_argentina_ZW
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/argentina_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -rf /storage/group/dut374/default/swallows/angsd/chr_noWZ -out /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW -dosaf 1 -P 20 -gl 1


#________________________________________________________________

#SAF NorthAmerica No ZW

#________________________________________________________________

module use /storage/group/dut374/default/sw/modules
module load all
#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_saf_NA_ZW
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/north_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -rf /storage/group/dut374/default/swallows/angsd/chr_noWZ -out /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_ZW -dosaf 1 -P 20 -gl 1

#________________________________________________________________
 
#Create SFS No ZW

#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_sfs_ZW
#SBATCH --time=30:00:00
#SBATCH --mem=300gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS -fold 1 /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_ZW.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW.saf.idx -P 20 > /storage/group/zps5164/default/shared/swifts/angsd/argentina_north_america_ZW.ml






#________________________________________________________________

# Argentina sfs

#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_sfs_argentina
#SBATCH --time=30:00:00
#SBATCH --mem=300gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS -fold 1 /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW.saf.idx -P 20 > /storage/group/zps5164/default/shared/swifts/angsd/argentina_zw.ml



####
#in R Barplot for sfs
####

s <- scan('/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/argentina_zw.ml')
s <- s[-c(1,length(s))]
s <- s/sum(s)
barplot(s,names=1:length(s), main='SFS Argentina')


#________________________________________________________________

#Theta argentina For each site

realSFS saf2theta output.saf.idx -sfs output.sfs -outname output

#________________________________________________________________


#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_thetaAr
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS saf2theta /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW.saf.idx -sfs /storage/group/zps5164/default/shared/swifts/angsd/argentina_zw.ml -P 20 -outname /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_zw


#________________________________________________________________

#Slidding window

#________________________________________________________________

#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_theta_window_ar
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
thetaStat do_stat /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_zw.thetas.idx -win 10000 -step 10000  -outnames /storage/group/zps5164/default/shared/swifts/angsd/ARGENTINA.thetasWindow10k.gz





#________________________________________________________________

# NA sfs

#________________________________________________________________


#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_Nasfs
#SBATCH --time=30:00:00
#SBATCH --mem=300gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS -fold 1 /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_ZW.saf.idx -P 20 > /storage/group/zps5164/default/shared/swifts/angsd/north_america_zw.ml


####
#in R Barplot for sfs
####

n <- scan('/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/north_america_zw.ml')
n <- n[-c(1,length(n))]
n <- n/sum(n)
barplot(n,names=1:length(n), main='SFS North America')

#________________________________________________________________

#Theta North America For each site

#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=20
#SBATCH -o output_thetaNA
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS saf2theta /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_ZW.saf.idx -sfs /storage/group/zps5164/default/shared/swifts/angsd/north_america_zw.ml -P 20 -outname /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_zw




#________________________________________________________________

#Slidding window

#________________________________________________________________


#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_theta_window_na
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
thetaStat do_stat /storage/group/zps5164/default/shared/swifts/angsd/popNA12x_zw.thetas.idx -win 10000 -step 10000  -outnames /storage/group/zps5164/default/shared/swifts/angsd/NorthAmerica.thetasWindow10k.gz





#####Notes: nSites es dentro de ese window el numero de sitios para los que hay datos, for theta pi.


####
# Histogram of theta values in R
####

thetaAR <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/ARGENTINA.thetasWindow10k.gz.pestPG", skip=1)
##poner skip =1 si funciona en el de arriba
thetaNA <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/NorthAmerica.thetasWindow10k.gz.pestPG", skip=1)



colnames(thetaAR)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaAR$SNP=1:nrow(thetaAR)-1
thetaAR$ChrFix=as.numeric(as.factor(thetaAR$chromosome))

thetaAR$p_nsites=(thetaAR$tP/thetaAR$nSites)
thetaAR <- na.omit(thetaAR)

colnames(thetaNA)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaNA$SNP=1:nrow(thetaNA)-1
thetaNA$ChrFix=as.numeric(as.factor(thetaNA$chromosome))

thetaNA$p_nsites=(thetaNA$tP/thetaNA$nSites)
thetaNA <- na.omit(thetaNA)


library(qqman)

#fst
hiru <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/FST/slidingwindow_fst_arg_na12x_10kb.tsv",skip=1)

colnames(hiru)=c("region","chromosome","window_center","Nsites","FST")

hiru$SNP=1:nrow(hiru)-1
hiru$ChrFix=as.numeric(as.factor(hiru$chromosome))

#fst plot
manhattan(hiru,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.4,ylim=c(-0.08,1))



par(mfrow=c(2,2))
#allelic diversity NA
manhattan(thetaNA,chr="ChrFix",bp="window_center",p="p_nsites",snp="SNP",logp=F,ylab="π North America",xlab="scaffold",cex=0.4,ylim=c(-0.008,0.085))
#allelic diversity AR
manhattan(thetaAR,chr="ChrFix",bp="window_center",p="p_nsites",snp="SNP",logp=F,ylab="π Argentina",xlab="scaffold",cex=0.4,ylim=c(-0.008,0.085))
#Tajima's D NA
manhattan(thetaNA,chr="ChrFix",bp="window_center",p="Tajima",snp="SNP",logp=F,ylab="Tajima's D North America",xlab="scaffold",cex=0.4,ylim=c(-3,3))
#Tajima's D AR
manhattan(thetaAR,chr="ChrFix",bp="window_center",p="Tajima",snp="SNP",logp=F,ylab="Takima's D Argentina",xlab="scaffold",cex=0.4,ylim=c(-3,3))

par(mfrow=c(2,2))
hist(thetaAR$tW/thetaAR$nSites, xlab="theta pi", main="Argentina",col="salmon",breaks=50)
hist(thetaAR$Tajima, xlab="Tajima's D", main="Argentina",col="salmon",breaks=50)
hist(thetaNA$tW/thetaNA$nSites, xlab="theta pi", main="North America",col="deepskyblue",breaks=50)
hist(thetaNA$Tajima, xlab="Tajima's D", main="North America",col="deepskyblue",breaks=50)



###

#comparison of tajima of NA and Ar across the genomes


plot(thetaNA$Tajima,thetaAR$Tajima,col="gray",pch=19,cex=0.5)

#Error in xy.coords(x, y, xlabel, ylabel, log) :
  #'x' and 'y' lengths differ

### solo chromosome 3

##


piAr3 <-subset(thetaAR,ChrFix==3,select=c("ChrFix","window_center","p_nsites","SNP"))
piNA3 <-subset(thetaNA,ChrFix==3,select=c("ChrFix","window_center","p_nsites","SNP"))
tajAR3 <-subset(thetaAR,ChrFix==3,select=c("ChrFix","window_center","Tajima","SNP"))
tajNA3 <-subset(thetaNA,ChrFix==3,select=c("ChrFix","window_center","Tajima","SNP"))
fst3 <- subset(hiru,ChrFix==3,select=c("ChrFix","window_center","FST","SNP"))


par(mfrow=c(3,1))

#fst plot
manhattan(fst3,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.4,ylim=c(-0.08,1))
#allelic diversity NA
manhattan(piNA3,chr="ChrFix",bp="window_center",p="p_nsites",snp="SNP",logp=F,ylab="π North America",xlab="scaffold",cex=0.4,ylim=c(-0.008,0.085))
#allelic diversity AR
manhattan(piAr3,chr="ChrFix",bp="window_center",p="p_nsites",snp="SNP",logp=F,ylab="π Argentina",xlab="scaffold",cex=0.4,ylim=c(-0.008,0.085))



#fst plot
manhattan(fst3,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.4,ylim=c(-0.08,1))
#Tajima's D NA
manhattan(tajNA3,chr="ChrFix",bp="window_center",p="Tajima",snp="SNP",logp=F,ylab="Tajima's D North America",xlab="scaffold",cex=0.4,ylim=c(-3,3))
#Tajima's D AR
manhattan(tajAR3,chr="ChrFix",bp="window_center",p="Tajima",snp="SNP",logp=F,ylab="Takima's D Argentina",xlab="scaffold",cex=0.4,ylim=c(-3,3))








### solo chromosome 6

##


piAr6 <-subset(thetaAR,ChrFix==6,select=c("ChrFix","window_center","p_nsites","SNP"))
piNA6 <-subset(thetaNA,ChrFix==6,select=c("ChrFix","window_center","p_nsites","SNP"))
tajAR6 <-subset(thetaAR,ChrFix==6,select=c("ChrFix","window_center","Tajima","SNP"))
tajNA6 <-subset(thetaNA,ChrFix==6,select=c("ChrFix","window_center","Tajima","SNP"))
fst6 <- subset(hiru,ChrFix==6,select=c("ChrFix","window_center","FST","SNP"))


plot(tajNA6$Tajima,tajAR6$Tajima,col="gray")
plot(tajNA6$p_nsites,tajAR6$p_nsites,col="gray")

par(mfrow=c(3,1))





##################
##### CHR3 #######
##################


plot(tajNA3$Tajima,tajAR3$Tajima,col="gray",xlab="Tajima's D North America",ylab="Tajima's D Argentina")
abline(0,1,lty=3,lwd=2,col="salmon")

#######


plot(tajNA3$window_center,tajNA3$Tajima,cex=0.005,xlim=c(0,2e+07),xlab="Position in chromosome 3",ylab="Tajima's D")
lines(tajNA3$window_center,tajNA3$Tajima,lwd=0.5,col="deepskyblue")
lines(tajAR3$window_center,tajAR3$Tajima,lwd=0.5,col="salmon")
#abline(v=13525000,lty=3,col="gray")
par(new=TRUE)
plot(fst3$window_center,fst3$FST,pch=19,xlim=c(0,2e+07),cex=0.3,col="black",axes=FALSE,xlab="",ylab="",ylim=c(0,1))
axis(side=4, at = c(0,0.2,0.4,0.6,0.8,1))
mtext("FST", side=4, line=3)

abline(v=13525000,lty=3,col="gray",lwd=1.5)
abline(v=14525000,lty=3,col="gray",lwd=1.5)
abline(v=16065000,lty=3,col="gray",lwd=1.5)
abline(v=16925000,lty=3,col="gray",lwd=1.5)
abline(v=155000,lty=3,col="gray",lwd=1.5)
abline(v=405000,lty=3,col="gray",lwd=1.5)
abline(v=12705000,lty=3,col="gray",lwd=1.5)



#### Tajima chr 3 and 6

par(mfrow=c(1,2))

plot(tajNA3$Tajima,tajAR3$Tajima,col="gray",xlab="Tajima's D North America",ylab="Tajima's D Argentina",main="Chromosome 3")
abline(0,1,lty=3,lwd=2,col="salmon")

plot(tajNA6$Tajima,tajAR6$Tajima,col="gray",xlab="Tajima's D North America",ylab="Tajima's D Argentina",main="Chromosome 6")
abline(0,1,lty=3,lwd=2,col="salmon")







##################
##### CHR6 #######
##################

plot(tajNA6$Tajima,tajAR6$Tajima,col="gray",xlab="Tajima's D North America",ylab="Tajima's D Argentina")
abline(0,1,lty=3,lwd=2,col="salmon")

#######

#,xlim=c()

plot(tajNA6$window_center,tajNA6$Tajima,xlim=c(6.2e+07,6.35e+07),cex=0.005,xlab="Position in chromosome 6",ylab="Tajima's D")
lines(tajNA6$window_center,tajNA6$Tajima,lwd=0.5,col="deepskyblue")
lines(tajAR6$window_center,tajAR6$Tajima,lwd=0.5,col="salmon")

par(new=TRUE)
plot(fst6$window_center,fst6$FST,xlim=c(6.2e+07,6.35e+07),pch=19,cex=0.3,col="black",axes=FALSE,xlab="",ylab="",ylim=c(0,1))
axis(side=4, at = c(0,0.2,0.4,0.6,0.8,1))
mtext("FST", side=4, line=3)

#abline(v=,lty=3,col="gray",lwd=1.5)


###genome wide

plot(thetaNA$SNP,thetaNA$Tajima,cex=0.05,xlab="10kb non-overlapping window",ylab="Tajima's D",col="deepskyblue",pch=19)
points(thetaAR$SNP,thetaAR$Tajima,col="salmon",cex=0.05,pch=19)
par(new=TRUE)
plot(hiru$SNP,hiru$FST,cex=0.1,col="black",axes=FALSE,xlab="",ylab="",ylim=c(0,1))
axis(side=4, at = c(0,0.2,0.4,0.6,0.8,1))

#________________________________________________________________

#heterocigosity per ind
#________________________________________________________________

./angsd -i my.bam -anc ref.fa -dosaf 1 -fold 1

./realSFS angsdput.saf.idx >est.ml




# a while ago. but for fastsimcoal the 2d folded site frequency spectrum is not recomended from angsd because of the way angsd folds. for single species folding is ok but not for multiple species. what is recommended for multiple is species is in agsd calculate unfolded and folding it in another program like dadi

#See here: https://github.com/ANGSD/angsd/issues/78 , https://github.com/ANGSD/angsd/issues/65

#for fst unfolded site freuqency spectrum is fine becacuse it is symmetric


#Two NA populations

#Hay 6=east y 3=west




#________________________________________________________________

#Heterocigocity per individual paso 1 I FORGOT TO FOLD THEM ... but It doesn't matter for ind heterocigosity?

#________________________________________________________________

#

cd /storage/group/zps5164/default/shared/swifts/
readpair_array=( $( find bam_2pops -name "*.marked.bam" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.marked.bam//')
sample=$(basename $i)
echo "#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_het_ind1
#SBATCH --time=25:00:00
#SBATCH --mem=48gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -i /storage/group/zps5164/default/shared/swifts/bam_2pops/${sample}.marked.bam -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -out /storage/group/zps5164/default/shared/swifts/Het/$sample.heter -dosaf 1 -P 1 -gl 1" > $sample.pbs
qsub $sample.pbs
done



#________________________________________________________________

#Heterocigocity per individual paso 2

#________________________________________________________________



cd /storage/group/zps5164/default/shared/swifts/
readpair_array=( $( find bam_2pops -name "*.marked.bam" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.marked.bam//')
sample=$(basename $i)
echo "#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_het2
#SBATCH --time=25:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/Het/$sample.heter.saf.idx  -P 1 > /storage/group/zps5164/default/shared/swifts/Het/$sample.ml" > $sample.het.pbs
qsub $sample.het.pbs
done







scp -r vmg5263@submit.aci.ics.psu.edu:/gpfs/group/dut374/default/swallows/angsd/HET/mls /Users/valentinagomezbahamon/Dropbox/Mac\ \(2\)/Documents/swallows/Heterocigocity/.

#in R


a<-scan("est.ml")
a[2]/sum(a)
#and boxplot


#per year
















############################################
############################################
############################################
############################################
############## 3pops  ######################
############################################
############################################
############################################

### separar a Eastern North America y Western NA





#________________________________________________________________

#SAF East NorthAmerica

#________________________________________________________________


#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_saf_E_NA
#SBATCH --time=20:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/Enorth_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna  -out /storage/group/zps5164/default/shared/swifts/angsd/EpopNA12x -dosaf 1 -P 20 -gl 1




#________________________________________________________________

#SAF Western NorthAmerica

#________________________________________________________________


#!/bin/bash
#SBATCH --account=dut374_c
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_saf_W_NA
#SBATCH --time=20:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/Wnorth_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna  -out /storage/group/zps5164/default/shared/swifts/angsd/WpopNA12x -dosaf 1 -P 20 -gl 1

#________________________________________________________________

#SAF ARGENTINA

#________________________________________________________________


#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=10
#SBATCH -o output_saf_ARGENTINA12x_unfolded
#SBATCH --time=20:00:00
#SBATCH --mem=200gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/argentina_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -out /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/ARGENTINApopNA12x -dosaf 1 -P 10 -gl 1



#________________________________________________________________

#SAF East NorthAmerica no ZW

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_saf_E_NA_ZW
#SBATCH --time=20:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/Enorth_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -rf /storage/group/dut374/default/swallows/angsd/chr_noWZ -out /storage/group/zps5164/default/shared/swifts/angsd/EpopNA12x_ZW -dosaf 1 -P 20 -gl 1


#________________________________________________________________

#SAF West NorthAmerica no ZW

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_saf_W_NA_ZW
#SBATCH --time=20:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
angsd -b /storage/group/zps5164/default/shared/swifts/bam_2pops/Wnorth_america_bams12x.filelist -anc /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -rf /storage/group/dut374/default/swallows/angsd/chr_noWZ -out /storage/group/zps5164/default/shared/swifts/angsd/WpopNA12x_ZW -dosaf 1 -P 20 -gl 1













#________________________________________________________________
 
#Create 2D SFS folded for Arg and East NA NO ZW for fastsimcoal

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=10
#SBATCH -o output_sfs_Ar_E_ZW
#SBATCH --time=50:00:00
#SBATCH --mem=200gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/EpopNA12x_ZW.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW.saf.idx -P 10 -maxIter 300 -fold 1 > /storage/group/zps5164/default/shared/swifts/angsd/argentina_Enorth_america_ZW.ml








#________________________________________________________________
 
#Create multi SFS folded for Arg and East NA and Western NA

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_sfs_multi
#SBATCH --time=50:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/EpopNA12x_ZW.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/popARGENTINA12x_ZW.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/WpopNA12x_ZW.saf.idx -P 5 -maxIter 300 -fold 1 > /storage/group/zps5164/default/shared/swifts/angsd/multi_ZW.ml

###### MULTI NO CORRIO POR FALTS DE MEMORIA PERO PIODE ALGO COMO MAS DE 1000MB, esta raro






###### hacer fst para las dos poblaciones de NA y para ellas con Argentina otra vez. pbs tambien!



#________________________________________________________________
 
#Create SFS unfolded for East NA with zw for FST

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_east_sfs
#SBATCH --time=25:00:00
#SBATCH --mem=150gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/EpopNA12x.saf.idx -P 5 -maxIter 200 > /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/Enorth_america_unfolded.ml

#________________________________________________________________
 
#Create SFS unfolded for West NA with zw for FST

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_west_sfs
#SBATCH --time=25:00:00
#SBATCH --mem=150gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/WpopNA12x.saf.idx -P 5 -maxIter 200 > /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/Wnorth_america_unfolded.ml



#________________________________________________________________
 
#Create SFS  for Argentina with zw for FST

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_argentina.ml
#SBATCH --time=25:00:00
#SBATCH --mem=150gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/popARGENTINA12x.saf.idx -P 5 -maxIter 200 > /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/Argentina_unfolded.ml


#________________________________________________________________
 
#PBS

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_pbs
#SBATCH --time=10:00:00
#SBATCH --mem=100gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS fst index /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/popARGENTINA12x.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/EpopNA12x.saf.idx /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/WpopNA12x.saf.idx -sfs /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/argentina_E.ml  -sfs /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/argentina_W.ml -sfs  /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/E_W.ml -P 5 -fstout /storage/group/zps5164/default/shared/swifts/angsd/PBS_12x/PBS_arg_east_west


#________________________________________________________________
 
#Windowed analysis with 10kb

#________________________________________________________________

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=5
#SBATCH -o output_windowed_pbs
#SBATCH --time=10:00:00
#SBATCH --mem=25gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
source ~/.bashrc
conda activate angsd
realSFS fst stats2 /storage/group/zps5164/default/shared/swifts/angsd/PBS_arg_east_west.fst.idx  -win 10000 -step 1000 > /storage/group/zps5164/default/shared/swifts/angsd/PBS_arg_east_west_12x_10kb.tsv

#________________________________________________________________

#in R

rohNA <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/NorthAmerica_roh_sum.txt")
plot(rohNA$TOTAL,rohNA$nTOTAL,pch=21,cex=1.3,col="black",bg="deepskyblue3",xlim=c(0,4e+07),ylim=c(0,14),xlab="Total sum of ROH (SROH)",ylab="Number of ROH (NROH)")


#### Compare Argentina and NA

rohAR <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/Argentina_roh_sum.txt")
#plot(rohAR$TOTAL,rohAR$nTOTAL,pch=21,cex=1.3,col="black",bg="salmon",xlim=c(0,4e+07),ylim=c(0,14),xlab="Total sum of ROH (SROH)",ylab="Number of ROH (NROH)")

plot(1e-06*(rohAR$TOTAL),rohAR$nTOTAL,pch=21,cex=1.3,col="black",bg="salmon",xlim=c(0,30),ylim=c(0,14),xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)")


#jitter(rohNA$TOTAL,rohNA$nTOTAL,0.8)

#pch=21,cex=1.3,col="black",bg="deepskyblue3")

points(1e-06*(rohNA$TOTAL),rohNA$nTOTAL,pch=21,cex=1.3,col="black",bg="deepskyblue3")

legend(0,14,legend=c("Argentina","North America"),pch=19,col=c("salmon","deepskyblue3"))

abline(coef = c(0,1),lty=2,lwd=2,col="gray")

library(RColorBrewer)



rohAR_sizes <- matrix(c(rohAR$A,rohAR$B,rohAR$C,rohAR$D,rohAR$E,rohAR$F),ncol=6)
rohNA_sizes <- matrix(c(rohNA$A,rohNA$B,rohNA$C,rohNA$D,rohNA$E,rohNA$F),ncol=6)


par(mfrow=c(1,2))
par(mar = c(8, 4, 2, 4))
barplot(1e-06*(t(rohNA_sizes)),beside=FALSE,ylim=c(0,35),ylab="Summed ROH length (Mb)",names.arg=c("AMNH13658","AMNH18045","FMNH435580","FMNH437464","FMNH443104","FMNH504132","MVZ179804","MVZ179806","MVZ191273"),las=3,main="North America",col=brewer.pal(6,name="PuBu"))
legend(c(9,36),
       legend = c("<1", "1-2","2-3","3-4","4-5",">5"),
       fill = brewer.pal(6,name="PuBu"),box.lwd = 0)

barplot(1e-06*(t(rohAR_sizes)),beside=FALSE,ylim=c(0,35),ylab="Summed ROH length (Mb)",names.arg=c("A0079","A0082","A0089","B015543","B018070","A0081","A0088"),las=3,main="Argentina",col=brewer.pal(6,"YlOrRd"))

legend(c(9,36),
       legend = c("<1", "1-2","2-3","3-4","4-5",">5"),
       fill = brewer.pal(6,"YlOrRd"),box.lwd = 0)





#sizes <- matrix(c(rohNA$A,rohNA$B,rohNA$C,rohNA$D,rohNA$E,rohNA$F,rohAR$A,rohAR$B,rohAR$C,rohAR$D,rohAR$E,rohAR$F),byrow=TRUE,ncol=6)


#Extracting Chromosome Lengths
zcat vcf.gz | head -100 | grep "##contig=<ID=chr" >  chr_lengths.txt
sed -i 's/##contig=<ID=//g' chr_lengths.txt
sed -i 's/,length=/ /g' chr_lengths.txt
sed -i 's/>//g' chr_lengths.txt
# Extract ROH Lengths
for pop in citrina kirtlandii ruticilla; do for class in A B C D E F; do grep -v "track" ${pop}_garlic.roh.bed | awk -v OFS="\t" -v class=${class} '$4==class {print$5}' > ROHLengths/${pop}.roh${class}.lengths.txt; done; done



### from Mingzuyu simulations:

ROH10_0 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_Mig0_pop10_ROH.csv")
ROH10_e4 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_MIG1e-4_pop10ROH.csv")
ROH10_e6 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_MIG1e-6_pop10ROH.csv")
ROH6_0 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_Mig0_pop6_ROH.csv")
ROH6_e4 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_MIG1e-4_pop6ROH.csv")
ROH6_e6 <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Mingzuyu/for talk/Example_MIG1e-6_pop6ROH.csv")

#Ar pop 10
AR_ROH10_0 <- subset(ROH10_0,pop==1,select=c("nTOTAL","TOTAL"))
AR_ROH10_e4 <- subset(ROH10_e4,pop==1,select=c("nTOTAL","TOTAL"))

NA_ROH10_0 <- subset(ROH10_0,pop==0,select=c("nTOTAL","TOTAL"))
NA_ROH10_e4 <- subset(ROH10_e4,pop==0,select=c("nTOTAL","TOTAL"))

#Ar pop 6
AR_ROH6_0 <- subset(ROH6_0,pop==1,select=c("nTOTAL","TOTAL"))
AR_ROH6_e4 <- subset(ROH6_e4,pop==1,select=c("nTOTAL","TOTAL"))

NA_ROH6_0 <- subset(ROH6_0,pop==0,select=c("nTOTAL","TOTAL"))
NA_ROH6_e4 <- subset(ROH6_e4,pop==0,select=c("nTOTAL","TOTAL"))

par(mfrow=c(2,2))

#10_0
plot(1e-6*(AR_ROH10_0$TOTAL),(AR_ROH10_0$nTOTAL),pch=21,cex=1.3,col="black",bg="salmon",xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",xlim=c(0,14),ylim=c(0,26),main="Founding pop=10; no gene flow")
points(1e-6*(NA_ROH10_0$TOTAL),(NA_ROH10_0$nTOTAL),pch=21,cex=1.3,col="black",bg="deepskyblue3")
legend(10,23,legend=c("Argentina","North America"),pch=19,col=c("salmon","deepskyblue3"))
#10_e4
plot(1e-6*(AR_ROH10_e4$TOTAL),(AR_ROH10_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="salmon",xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",xlim=c(0,14),ylim=c(0,26),main="Founding pop=10; gene flow=1e-4")
points(1e-6*(NA_ROH10_e4$TOTAL),(NA_ROH10_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="deepskyblue3")


#6_0
plot(1e-6*(AR_ROH6_0$TOTAL),(AR_ROH6_0$nTOTAL),pch=21,cex=1.3,col="black",bg="salmon",xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",xlim=c(0,14),ylim=c(0,26),main="Founding pop=6; no gene flow")
points(1e-6*(NA_ROH6_0$TOTAL),(NA_ROH6_0$nTOTAL),pch=21,cex=1.3,col="black",bg="deepskyblue3")

#6_e4
plot(1e-6*(AR_ROH6_e4$TOTAL),(AR_ROH6_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="salmon",xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",xlim=c(0,14),ylim=c(0,26),main="Founding pop=6; gene flow=1e-4")
points(1e-6*(NA_ROH6_e4$TOTAL),(NA_ROH6_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="deepskyblue3")





### from Mingzuyu simulations 6 and 1e-4, and real data:


rohNA <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/NorthAmerica_roh_sum.txt")
rohAR <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/Argentina_roh_sum.txt")



par(mfrow=c(1,2))

plot(1e-06*(rohAR$TOTAL),rohAR$nTOTAL,pch=21,cex=1.3,col="black",bg="salmon",xlim=c(0,30),ylim=c(0,14),xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)")

points(1e-06*(rohNA$TOTAL),rohNA$nTOTAL,pch=21,cex=1.3,col="black",bg="deepskyblue3")
legend(0,14,legend=c("Argentina","North America"),pch=19,col=c("salmon","deepskyblue3"))



plot(1e-6*(AR_ROH6_e4$TOTAL),(AR_ROH6_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="salmon",xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",xlim=c(0,30),ylim=c(0,26),main="Founding pop=6; gene flow=1e-4")
points(1e-6*(NA_ROH6_e4$TOTAL),(NA_ROH6_e4$nTOTAL),pch=21,cex=1.3,col="black",bg="deepskyblue3")

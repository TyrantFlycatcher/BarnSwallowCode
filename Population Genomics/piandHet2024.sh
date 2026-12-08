#!/bin/sh

#  piandHet2024.sh
#  
#
#  Created by Valentina Gomez Bahamon on 7/10/24.
#  


thetaAR <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/ARGENTINA.thetasWindow10k.gz.pestPG", skip=1)
##poner skip =1 si funciona en el de arriba
thetaNA <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/thetas/NorthAmerica.thetasWindow10k.gz.pestPG", skip=1)



colnames(thetaAR)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaAR$SNP=1:nrow(thetaAR)-1
thetaAR$ChrFix=as.numeric(as.factor(thetaAR$chromosome))

thetaAR$p_nsites=(thetaAR$tP/thetaAR$nSites)
thetaAR$w_nsites=(thetaAR$tW/thetaAR$nSites)
thetaAR <- na.omit(thetaAR)

colnames(thetaNA)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaNA$SNP=1:nrow(thetaNA)-1
thetaNA$ChrFix=as.numeric(as.factor(thetaNA$chromosome))

thetaNA$p_nsites=(thetaNA$tP/thetaNA$nSites)
thetaNA$w_nsites=(thetaNA$tW/thetaNA$nSites)
thetaNA <- na.omit(thetaNA)

boxplot(thetaNA$w_nsites, at=1, xlim=c(0, 3),ylim=c(0,0.06),col="darkturquoise",ylab="Watterson's θ / n sites")
boxplot(thetaAR$w_nsites, at=2, col="salmon",add=TRUE)
axis(1, at=1:2, labels=c("North America", "Argentina"))


boxplot(thetaNA$p_nsites, at=1, xlim=c(0, 3),col="darkturquoise",ylab="π / n sites")
boxplot(thetaAR$p_nsites, at=2, col="salmon",add=TRUE)
axis(1, at=1:2, labels=c("North America", "Argentina"))

het = read.csv("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/Het/het.csv")

boxplot(het$het~het$loc,col=c("darkturquoise","salmon"),boxwex=0.35,ylab="Heterozygosity",xlab="")









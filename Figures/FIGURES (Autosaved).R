#Map showing part of the history of Hirundo rustica that begun breeding in Argentina 

library(maps)
library(maptools)
library(raster)
library(dismo)
library(rgdal)
library(maps)
library(sp)



###############################################
###############################################
###############################################
###############################################
#FIGURE1 
###############################################
###############################################
###############################################
###############################################
###############################################
###############################################


#A

#load birdlife maps
maps <- readRDS("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/Shared drives/Gomez Bahamon Lab/Birdlife_maps2020/birdmaps.RDS")

altura=raster("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/Altitude_World.tif")
altura=aggregate(altura, 5, "mean") #despues cambiar la resolucion a no hay que hacer el aggreg te para analisis asi esta bien 

Hiru <- subset(maps, SCINAME=="Hirundo rustica")
Hiru_mig <- subset(Hiru, SEASONAL==3)
Hiru_breeding <- subset(Hiru, SEASONAL==2)

ext <- extent(-200, -20, -100, 80)
altitude.crop <- crop(altura, ext)


#par(mfrow=c(1,3))
# Plot 1: North America pre-1980

plot(altitude.crop, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
plot(Hiru_breeding, col=rgb(0.5,0.8,0.8,0.9), border=rgb(0.5,0.8,0.8,1),add=T)
plot(Hiru_mig, col=rgb(0,0.3,0.7,0.2), border=rgb(0,0.3,0.7,0.2),add=T)

#legend(-120,-48,legend=c("Breeding range","Non-breeding range"),fill=c(rgb(0.5,0.8,0.8,0.9),rgb(0.5,0.2,0.7,0.2)),border=c(rgb(0.5,0.8,0.8,1),rgb(0.5,0.2,0.7,0.2)),bty="n",cex=1.5)
legend(-150,-8,legend=c("Breeding range","Wintering range"),fill=c(rgb(0.5,0.8,0.8,0.9),rgb(0,0.3,0.7,0.2)),border=c(rgb(0.5,0.8,0.8,1),rgb(0,0.3,0.7,0.2)),bty="n",cex=2.4)
text(-150,30,(expression(bold("Pre 1980's"))),cex=3.5,col=("gray"))




#Plot2: add Mar Chiquita Nests 1980

ext2 <- extent(-190, -30, -180, 19)
altitude.crop2 <- crop(altura, ext2)



#plot(altitude.crop2, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext2[1:2],ylim=ext2[3:4],axes=F,box=F,legend=F,lwd=2)
#plot(Hiru_breeding, col=rgb(0.5,0.8,0.8,0.9), border=rgb(0.5,0.8,0.8,1),add=T)
#plot(Hiru_mig, col=rgb(0.5,0.2,0.7,0.2), border=rgb(0.5,0.2,0.7,0.2),add=T)





plot(altitude.crop2, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
#plot(Hiru_breeding, col=rgb(0.5,0.8,0.8,0.9), border=rgb(0.5,0.8,0.8,1),add=T)
plot(Hiru_mig, col=rgb(0,0.3,0.7,0.2), border=rgb(0,0.3,0.7,0.2),add=T)



mar.chiquita <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/MarChiquita.csv")

points(mar.chiquita$lon,mar.chiquita$lat,pch=21,col="white",bg="indianred1",cex=3)

legend(-147,-15,legend=c("6 nests reported"),pch=21,col="indianred1",pt.bg="indianred1",bty="n",cex=2.4,pt.cex=3)


text(-150,10,(expression(bold("1980's"))),cex=3.5,col=("gray"))


#Plot 3: add expansion points 2019-2022

#nest2004 <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/nest2004.csv")
#nest2013 <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/laPampaGrandeetal.csv")
#nest2019 <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/nidosBianchini2023_2019-2022.csv")
#nest2020 <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/nestCordobaCristianTorres.csv")

all_nests <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/all_nests.csv")

wintering <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/winteringHiruAregentina.csv")

#plot(altitude.crop2, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext2[1:2],ylim=ext2[3:4],axes=F,box=F,legend=F,lwd=2)

#plot(Hiru_breeding, col=rgb(0.5,0.8,0.8,0.9), border=rgb(0.5,0.8,0.8,1),add=T)
plot(altitude.crop2, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
#plot(Hiru_breeding, col=rgb(0.5,0.8,0.8,0.9), border=rgb(0.5,0.8,0.8,1),add=T)
plot(Hiru_mig, col=rgb(0,0.3,0.7,0.2), border=rgb(0,0.3,0.7,0.2),add=T)


points(mar.chiquita$lon,mar.chiquita$lat,pch=21,col="white",bg="indianred1",cex=3)

points(all_nests$lon,all_nests$lat,pch=21,bg="white",col="tomato",cex=1.8)

#points(nest2004$lon,nest2004$lat,pch=21,bg="indianred1",col="tomato",cex=1.8)
#points(nest2013$lon,nest2013$lat,pch=21,bg="indianred1",col="tomato",cex=1.8)
#points(nest2019$lon,nest2019$lat,pch=21,bg="indianred1",col="tomato",cex=1.8)
#points(nest2020$lon,nest2020$lat,pch=21,bg="indianred1",col="tomato",cex=1.8)



polygon(wintering, col=rgb(1,0.5490196,0,0.45), border="darkorange")



legend(-170,-16,legend=c(" Expansion of nests reported"),pch=21,col="indianred1",pt.bg="white",bty="n",cex=2,pt.cex=3)
legend(-172.7,-6,legend=("New wintering range"),fill=rgb(1,0.5490196,0,0.5),border=rgb(1,0.5490196,0,0.7),bty="n",cex=2)



text(-150,30,(expression(bold("Post 1980's"))),cex=3.5,col=("gray"))


text(-150,10,(expression(bold("Post 1980's"))),cex=3.5,col=("gray"))
#FIGURE1B

#Abundance North America and Argentina 


#Raw data showing changes in barn swallows in NA based on the NA breeding survey. 

# Cite data Ziolkowski, D.J., Lutmerding, M., English, W.B., Aponte, V.I., and Hudson, M-A.R., 2023, North American Breeding Bird Survey Dataset 1966 - 2022: U.S. Geological Survey data release, https://doi.org/10.5066/P9GS9K64.



#"The 1966-2022 North American Breeding Bird Survey (BBS) dataset contains avian point count data for more than 700 North American bird taxa (species, races, and unidentified species groupings). These data are collected annually during the breeding season, primarily in June, along thousands of randomly established roadside survey routes in the United States and Canada. Routes are roughly 24.5 miles (39.2 km) long with counting locations placed at approximately half-mile (800-m) intervals, for a total of 50 stops. At each stop, a citizen scientist highly skilled in avian identification conducts a 3-minute point count, recording all birds seen within a quarter-mile (400-m) radius and all birds heard. Surveys begin 30 minutes before local sunrise and take approximately 5 hours to complete. Routes are surveyed once per year, with the total number of routes sampled per year growing over time; just over 500 routes were sampled in 1966, while in recent decades approximately 3000 routes have been sampled annually. No data are provided for 2020. BBS field activities were cancelled in 2020 because of the coronavirus disease (COVID-19) global pandemic and observers were directed to not sample routes. In addition to avian count data, this dataset also contains survey date, survey start and end times, start and end weather conditions, a unique observer identification number, route identification information, and route location information including country, state, and BCR, as well as geographic coordinates of route start point, and an indicator of run data quality."


#read the data, estimates 


barns <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/scripts/bird_survey_pop_estimates.csv")
tissues<-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/scripts/museum_tissues_dates.csv")

sampling <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/scripts/samplingyearArgentina.csv")

plot(barns$year,barns$RA, pch=19, col="dodgerblue2",cex=0.05,xlab="Year",ylab="Abundance",ylim=c(0,19), xlim=c(1966,2022),main="",cex.lab=1.6, cex.axis=1.6)
lines(barns$year,barns$RA,col="dodgerblue",lwd=2)
lines(barns$year,barns$lowCI,col="deepskyblue1",lwd=1)
lines(barns$year,barns$upperCI,col="deepskyblue1",lwd=1)


####nest in argentina 
#abline(v=1980,col="tomato1",lwd=2.5,lty=1)
points(1980,17.64,col="indianred1",pch=16,cex=2)
#MVZ tissues

#lines(tissues$year,tissues$y,col=rgb(0.5,0.1,0.9,0.6),lwd=2)
points(tissues$year,tissues$y,col="blueviolet",pch=16,cex=1.5)
points(sampling$year,sampling$y,col="orange",pch=16,cex=1.5)


legend(1965,9,legend=c("First nests in Argentina","Year of blood sample collection in Argentina","Year of North American tissue collection"),col=c("indianred1","orange","blueviolet"),pch=16,cex=1.4)


#Figure 1C

cordoba <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/scripts/Argentina_trendsCordoba2018forward.csv")
plot(cordoba$year,cordoba$active_nests,pch=16,col="indianred1",cex=1.8,xlab="Year",ylab="Active nests near Río Cuarto, Córdoba",cex.lab=1.6,cex.axis=1.6)

model <- lm(log(cordoba$active_nests)~cordoba$year)





# genetic PCA


covar=read.table("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/PCA y NGSadmix/swallow_pca_4558_noZW.cov", stringsAsFact=F) # leer la matriz


eig=eigen(covar, symm=TRUE) # Hacer el PCA
eig$val=eig$val/sum(eig$val) # Exportar las varianzas como una proporcion de la varianza total
PropVar=signif(eig$val, digits=3)*100 # HAcer un vector de las proporciones de varianzas como porcentajes con 3 cifras significativas

PC=as.data.frame(eig$vectors) # Tabla con los componentes principales
colnames(PC) <- gsub("V", "PC", colnames(PC)) # Cambiarle nombre a las columnas para que queden PC!, PC2, etc...
for(i in 1:length(colnames(PC))){colnames(PC)[i]=paste(colnames(PC)[i]," (",PropVar[i],"%)",sep="")} # Agregar los procentajes a los nombres de las columnas. De esto le sale una tabla con nombres de columna PC1(5%), PC2(3%), etc....




arg_cord=PC[1:5,]
arg_neco=PC[6:10,]
col=PC[11:18,]
west=PC[19:23,]
midwest=PC[24:28,]
east=PC[29:30,] ##revisar este

#par(mfrow=c(2,2))

plot(arg_cord[,1],arg_cord[,2],xlim=rev(c(-0.3,0.5)),ylim=c(-0.9,0.2),xlab="PC1 (7.66%)",ylab="PC2 (3.85%)",pch=19,col=rgb(0.9,0.5,0.1,0.6),cex=1.3,cex.lab=1.5,cex.axis=1.6)
points(arg_neco[,1],arg_neco[,2],pch=19,col=rgb(1,0.1,0,0.6),cex=1.3)
points(col[,1],col[,2],pch=19,col=rgb(0.1,0.1,0.9,0.6),cex=1.3)
points(west[,1],west[,2],pch=19,col=rgb(0.5,0.1,0.9,0.6),cex=1.3)
points(midwest[,1],midwest[,2],pch=19,col=rgb(0.1,0.8,1,0.6),cex=1.3)
points(east[,1],east[,2],pch=19,col=rgb(0,1,0.5,0.6),cex=1.3)

#legend(0.3,-0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (West)","USA (Midwest)","USA (East)"),pch=19,col=c(rgb(0.9,0.5,0.1,0.6),rgb(1,0.1,0,0.6),rgb(0.1,0.1,0.9,0.6),rgb(0.5,0.1,0.9,0.6),rgb(0.1,0.8,1,0.6),rgb(0,1,0.5,0.6)),cex=1.6) 

# PLot : sampling localities for PCA legend


plot(altitude.crop, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)


sampling <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/HirundowithSamplesAll.csv")


#points(sampling$lon,sampling$lat,pch=21,bg="white",col="black",cex=2)

necochea <- subset(sampling,Locality=="Necochea",select=c("lat","lon"))
pieres <- subset(sampling,Locality=="Pieres",select=c("lat","lon"))
east <- subset(sampling,Locality=="East ",select=c("lat","lon"))
west <- subset(sampling,Locality=="West",select=c("lat","lon"))
colorado <- subset(sampling,Locality=="Colorado",select=c("lat","lon"))
midwest <- subset(sampling,Locality=="MidWest",select=c("lat","lon"))


points(necochea$lon,necochea$lat,pch=21,bg=rgb(1,0.1,0,0.6),col="white",cex=2)
points(pieres$lon,pieres$lat,pch=21,bg=rgb(0.9,0.5,0.1,0.6),col="white",cex=2)
points(east$lon,east$lat,pch=21,bg=rgb(0,1,0.5,0.6),col="white",cex=2)
points(west$lon,west$lat,pch=21,bg=rgb(0.5,0.1,0.9,0.6),col="white",cex=2)
points(colorado$lon,colorado$lat,pch=21,bg=rgb(0.1,0.1,0.9,0.6),col="white",cex=2)
points(midwest$lon,midwest$lat,pch=21,bg=rgb(0.1,0.8,1,0.6),col="white",cex=2)



# fst boxplot

fst <-read.table("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Fst_3pops_12x/2023slidingwindow_swallows_PBS_arg_east_west.tsv",skip=1)
colnames(fst)=c("region","chromosome","window_center","Nsites","FST12","Wfst12","FST13","Wfst13","FST23","Wfst23")
fst$SNP=1:nrow(fst)-1
fst$ChrFix=as.numeric(as.factor(fst$chromosome))

# make a dataframe with the fst values to perform a boxplot
#1=AE
#2=AW
#3=EW

fst.box <- data.frame(
			FST=c(rep(1,8432),rep(2,8432),rep(3,8432)),
			values=c(fst$Wfst12,fst$Wfst13,fst$Wfst23)
			)


#Burbujas!
plot((jitter(fst.box$FST)),fst.box$values,pch=21,cex=1.5,bg=rgb(0.7,0.2,0.9,0.4),col=rgb(0.1,0.7,0.9,0.9), xaxt='n',xlab="",ylab="Weighted FST",cex.lab=1.5,cex.axis=1.5,ylim=c(-0.23,0.65))

text(1,-0.05,"Arg-East",cex=1.8)
text(2,-0.05,"Arg-West",cex=1.8)
text(2.98,-0.2,"East-West",cex=1.8)

#boxplot(fst.box$values~fst.box$FST, boxwex=0.5, xlab="",ylab= "Weighted FST", col=c(rgb(0.9,0.2,0.3,0.7),rgb(0.8,0.2,0.7,0.7),rgb(0,0.4,0.8,0.7)),cex.lab=1.5,cex.axis=1.3)

# PLot legend for FST




sampling <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/HirundowithSamplesAll.csv")

#Arg-East
plot(altitude.crop, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
points(-61.5,-35.5,pch=15,bg="indianred1",col="indianred1",cex=6)
points(-79,40.9,pch=15,bg=rgb(0.1,0.8,1,1),col=rgb(0.1,0.8,1,1),cex=8)

#Arg-West

plot(altitude.crop, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
points(-61.5,-35.5,pch=15,bg="indianred1",col="indianred1",cex=6)
points(-114,40.9,pch=15,bg=rgb(0.5,0.1,0.9,1),col=rgb(0.5,0.1,0.9,1),cex=8)

#West East

plot(altitude.crop, col=grey.colors(10,s=0.8,e=0,alpha=0.8), xlim=ext[1:2],ylim=ext[3:4],axes=F,box=F,legend=F,lwd=2)
points(-79,40.9,pch=15,bg=rgb(0.1,0.8,1,1),col=rgb(0.1,0.8,1,1),cex=8)
points(-114,40.9,pch=15,bg=rgb(0.5,0.1,0.9,1),col=rgb(0.5,0.1,0.9,1),cex=8)



#######low coverage

#fst <-read.table("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Fst_3pops_12x/slidingwindow_PBS_arg_east_west_10kb.tsv",skip=1)
#colnames(fst)=c("region","chromosome","window_center","Nsites","FST12","Wfst12","FST13","Wfst13","FST23","Wfst23")
#fst$SNP=1:nrow(fst)-1
#fst$ChrFix=as.numeric(as.factor(fst$chromosome))

# make a dataframe with the fst values to perform a boxplot

#fst.box <- data.frame(
			FST=c(rep("Argentina-EastNA",1079138),rep("Argentina-WestNA",1079138),rep("EastNA-WestNA",1079138)),
			values=c(fst$Wfst12,fst$Wfst13,fst$Wfst23)
			)

#boxplot(fst.box$values~fst.box$FST, boxwex=0.5, xlab="",ylab= "Weighted FST", col=c(rgb(0.9,0.2,0.3,0.7),rgb(0.8,0.2,0.7,0.7),rgb(0,0.4,0.8,0.7)),cex.lab=1.5,cex.axis=1.3)

###############################################
###############################################
###############################################
###############################################
#FIGURE2
###############################################
###############################################
###############################################
###############################################
###############################################
###############################################
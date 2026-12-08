#Map showing part of the history of Hirundo rustica that begun breeding in Argentina 

library(maps)
library(maptools)
library(raster)
library(dismo)
library(rgdal)
library(maps)
library(sp)
library(sf)
library(concaveman)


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
#legend(-150,-8,legend=c("Breeding range","Wintering range"),fill=c(rgb(0.5,0.8,0.8,0.9),rgb(0,0.3,0.7,0.2)),border=c(rgb(0.5,0.8,0.8,1),rgb(0,0.3,0.7,0.2)),bty="n",cex=2.4)

#text(-150,30,(expression(bold("Pre 1980's"))),cex=3.5,col=("gray"))
legend(-150,-8,legend=c("",""),fill=c(rgb(0.5,0.8,0.8,0.9),rgb(0,0.3,0.7,0.2)),border=c(rgb(0.5,0.8,0.8,1),rgb(0,0.3,0.7,0.2)),bty="n",cex=2.4)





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

#legend(-147,-15,legend=c("6 nests reported"),pch=21,col="indianred1",pt.bg="indianred1",bty="n",cex=2.4,pt.cex=3)

legend(-147,-15,legend=c(""),pch=21,col="indianred1",pt.bg="indianred1",bty="n",cex=2.4,pt.cex=3)


#text(-150,10,(expression(bold("1980's"))),cex=3.5,col=("gray"))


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



#legend(-170,-16,legend=c(" Expansion of nests reported"),pch=21,col="indianred1",pt.bg="white",bty="n",cex=2,pt.cex=3)
#legend(-172.7,-6,legend=("New wintering range"),fill=rgb(1,0.5490196,0,0.5),border=rgb(1,0.5490196,0,0.7),bty="n",cex=2)
legend(-148,-16,legend=c(""),pch=21,col="indianred1",pt.bg="white",bty="n",cex=2,pt.cex=3)
legend(-150.7,-6,legend=(""),fill=rgb(1,0.5490196,0,0.5),border=rgb(1,0.5490196,0,0.7),bty="n",cex=2)



#text(-150,30,(expression(bold("Post 1980's"))),cex=3.5,col=("gray"))
#text(-150,10,(expression(bold("Post 1980's"))),cex=3.5,col=("gray"))

#Estimate convex_hull

data_sf <- st_as_sf(all_nests, coords=c("lon","lat"),crs=4326) 

#crs geographic coordinates 

convex_hull <- st_convex_hull(st_union(data_sf))

convex_hull_proj <- st_transform(convex_hull, 6933)

#EPSG:6933 wold equidistant cylindrical, equal-area global. 

area_convex_km2 <- as.numeric(st_area(convex_hull_proj))/1e6

#~1.5 texases, ~1 Alaska, 1 Erhiopia. Rate is ~ 1 massechusets per year. 



#Concave Hull

concave_hull <- concaveman(data_sf)
concave_hull_proj <- st_transform(concave_hull, 6933)
area_concave_km2 <- as.numeric(st_area(concave_hull_proj))/1e6


## Supplementary plot= Convex, concave, points plot

plot(st_geometry(convex_hull),col=NA,border="tomato",lwd=3)
plot(st_geometry(concave_hull),col=NA,border="gray",lwd=3,add=TRUE)
plot(st_geometry(data_sf),add=TRUE,,pch=21,bg="white",col="tomato",cex=6.5)


legend("topright",legend=c("Convex hull=1,061,493 km2","Concave hull= 686,182.9 km2","Active nests reported"),col=c("tomato","gray","tomato"), lty=c(1,1,NA),lwd=c(2,2,NA),pch=c(NA,NA,21),bg=c(NA,NA,"white"),bty="n", cex=1.5)


#Estimate concave_hull


#FIGURE1B

#Abundance North America and Argentina 


#Raw data showing changes in barn swallows in NA based on the NA breeding survey. 

# Cite data Ziolkowski, D.J., Lutmerding, M., English, W.B., Aponte, V.I., and Hudson, M-A.R., 2023, North American Breeding Bird Survey Dataset 1966 - 2022: U.S. Geological Survey data release, https://doi.org/10.5066/P9GS9K64.



#"The 1966-2022 North American Breeding Bird Survey (BBS) dataset contains avian point count data for more than 700 North American bird taxa (species, races, and unidentified species groupings). These data are collected annually during the breeding season, primarily in June, along thousands of randomly established roadside survey routes in the United States and Canada. Routes are roughly 24.5 miles (39.2 km) long with counting locations placed at approximately half-mile (800-m) intervals, for a total of 50 stops. At each stop, a citizen scientist highly skilled in avian identification conducts a 3-minute point count, recording all birds seen within a quarter-mile (400-m) radius and all birds heard. Surveys begin 30 minutes before local sunrise and take approximately 5 hours to complete. Routes are surveyed once per year, with the total number of routes sampled per year growing over time; just over 500 routes were sampled in 1966, while in recent decades approximately 3000 routes have been sampled annually. No data are provided for 2020. BBS field activities were cancelled in 2020 because of the coronavirus disease (COVID-19) global pandemic and observers were directed to not sample routes. In addition to avian count data, this dataset also contains survey date, survey start and end times, start and end weather conditions, a unique observer identification number, route identification information, and route location information including country, state, and BCR, as well as geographic coordinates of route start point, and an indicator of run data quality."


#read the data, estimates 


barns <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/bird_survey_pop_estimates.csv")
tissues<-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/museum_tissues_dates.csv")

sampling <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/samplingyearArgentina.csv")

plot(barns$year,barns$RA, pch=19, col="dodgerblue2",cex=0.05,xlab="Year",ylab="Predicted mean count (North America)",ylim=c(0,19), xlim=c(1966,2022),main="",cex.lab=2.1, cex.axis=2.1)
lines(barns$year,barns$RA,col="dodgerblue",lwd=2)
lines(barns$year,barns$lowCI,col="deepskyblue1",lwd=1)
lines(barns$year,barns$upperCI,col="deepskyblue1",lwd=1)


####nest in argentina 
#abline(v=1980,col="tomato1",lwd=2.5,lty=1)
points(1980,17.64,col="indianred1",pch=16,cex=3)
#MVZ tissues

#lines(tissues$year,tissues$y,col=rgb(0.5,0.1,0.9,0.6),lwd=2)
points(tissues$year,tissues$y,col="blueviolet",pch=16,cex=1.5)
points(sampling$year,sampling$y,col="orange",pch=16,cex=1.5)


legend(1965,9,legend=c("First nests in Argentina","Year of blood sample collection in Argentina","Year of North American tissue collection"),col=c("indianred1","orange","blueviolet"),pch=16,cex=1.8)


#Figure 1C

cordoba <-read.csv("~/My Drive/swallow_manuscript/Scripts and Data/Argentina_trendsCordoba2018forward.csv")
plot(cordoba$year,cordoba$active_nests,pch=16,col="indianred1",cex=3.2,xlab="Year",ylab="Active nests between Achiras and Sampacho",cex.lab=2.1,cex.axis=2.1)

model <- lm(log(cordoba$active_nests)~cordoba$year)

coef(model)

pred <- exp(predict(model))

lines(cordoba$year, pred, col=rgb(0.5,0.5,0.5,0.4),lwd=3,lty=2)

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
plot((jitter(fst.box$FST)),fst.box$values,pch=21,cex=1.5,bg=rgb(0.7,0.2,0.9,0.4),col=rgb(0.1,0.7,0.9,0.9), xaxt='n',xlab="",ylab="Weighted FST",cex.lab=2.1,cex.axis=2.1,ylim=c(-0.23,0.65))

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

fst <-read.table("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Fst_3pops_12x/slidingwindow_PBS_arg_east_west_10kb.tsv",skip=1)
colnames(fst)=c("region","chromosome","window_center","Nsites","FST12","Wfst12","FST13","Wfst13","FST23","Wfst23")
fst$SNP=1:nrow(fst)-1
fst$ChrFix=as.numeric(as.factor(fst$chromosome))

# make a dataframe with the fst values to perform a boxplot

fst.box <- data.frame(
			FST=c(rep("Argentina-EastNA",1079138),rep("Argentina-WestNA",1079138),rep("EastNA-WestNA",1079138)),
			values=c(fst$Wfst12,fst$Wfst13,fst$Wfst23)
			)

boxplot(fst.box$values~fst.box$FST, boxwex=0.5, xlab="",ylab= "Weighted FST", col=c(rgb(0.9,0.2,0.3,0.7),rgb(0.8,0.2,0.7,0.7),rgb(0,0.4,0.8,0.7)),cex.lab=1.5,cex.axis=1.3)

plot(jitter(as.numeric(fst.box$FST),fst.box$values))
plot((as.factor(fst.box$FST)),fst.box$values)
class(fst.box$FST)


###########
###########
###########
##FIGURE2##
###########
###########
###########

#A. ROH

#### Compare Argentina and NA

rohAR <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/ROH2024/Argentina_roh_sum.txt")
#plot(rohAR$TOTAL,rohAR$nTOTAL,pch=21,cex=1.3,col="black",bg="salmon",xlim=c(0,4e+07),ylim=c(0,14),xlab="Total sum of ROH (SROH)",ylab="Number of ROH (NROH)")

plot(1e-06*(rohAR$TOTAL),rohAR$nTOTAL,pch=21,cex=1.3,col="black",bg="salmon",xlim=c(0,30),ylim=c(0,14),xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)")


#jitter(rohNA$TOTAL,rohNA$nTOTAL,0.8)

#pch=21,cex=1.3,col="black",bg="deepskyblue3")

points(1e-06*(rohNA$TOTAL),rohNA$nTOTAL,pch=21,cex=1.3,col="black",bg="deepskyblue3")

legend(0,14,legend=c("Argentina","North America"),pch=19,col=c("salmon","deepskyblue3"))

abline(coef = c(0,1),lty=2,lwd=2,col="gray")






#B. ROH Size classes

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



par(mfrow=c(1,3))


#C. Heterozigosity

het = read.csv("het.csv")
boxplot(het$het~het$loc,col=c("salmon","deepskyblue3"),boxwex=0.3,ylab="Heterozygosity",xlab="",cex.lab=1.7,cex.axis=1.9)



#D. Waterson theta 

thetaAR <- read.table("ARGENTINA.thetasWindow10k.gz.pestPG", skip=1)
##poner skip =1 si funciona en el de arriba
thetaNA <- read.table("NorthAmerica.thetasWindow10k.gz.pestPG", skip=1)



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

boxplot(thetaNA$w_nsites, at=2, xlim=c(0, 3),ylim=c(0,0.06),col="deepskyblue3",ylab="Watterson's θ / n sites",cex.lab=1.7,cex.axis=1.6)
boxplot(thetaAR$w_nsites, at=1, col="salmon",add=TRUE,cex.lab=1.7,cex.axis=1.6)
axis(1, at=1:2, labels=c("Argentina","North America"),cex.axis=1.9)

#E. Pi 
boxplot(thetaNA$p_nsites, at=2, xlim=c(0, 3),col="deepskyblue3",ylab="π / n sites",cex.lab=1.7,cex.axis=1.6)
boxplot(thetaAR$p_nsites, at=1, col="salmon",add=TRUE,cex.lab=1.7,cex.axis=1.6)
axis(1, at=1:2, labels=c("Argentina","North America"),cex.axis=1.9)


###########
###########
###########
##FIGURE3##
###########
###########
###########

#fastsimcoal 10 best GR models

fastData <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/Best10GrothRateFastsimcoalmodels.csv")
all <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/fastsicoal_barnswallow_results.csv")

par(mfrow=c(1,3))
#D
#gene flow 10 higher ranked AIC models with GR constrained

plot(all$m12,all$m21,xlim=c(0,2.5e-6), ylim=c(0,1.5e-6),xlab="Gene flow North America to Argentina",ylab="Gene flow Argentina to North America",pch=21,col="gray68",bg="gray90",cex=1.8,cex.lab=1.7,cex.axis=1.6)
points(fastData$m12,fastData$m21,pch=21,col=rgb(0.3,0.2,0.9,0.9),bg=rgb(0.3,0.2,0.9,0.7),cex=2)

#main="Migrants per generation estimates for higher ranked models"
points(1.62E-06,3.31E-07,pch=21,col=rgb(0.3,0.2,0.9,0.9),bg="cyan",cex=2)
abline(coef=c(0,1),lty=2,lwd=2,col="gray")

legend(0,1.5e-06,c("All models","10 highest ranked","Highest ranked"),pch=16,cex=1.7,col=c("gray90",rgb(0.3,0.2,0.9,0.7),"cyan"))

#E
#pop sizes 

plot(all$NPOP1,all$NPOP2,xlim=c(0,700000), ylim=c(0,2e5),xlab="North American population size",ylab="Argentinean population size",pch=21,col="gray68",bg="gray90",cex=1.8,cex.lab=1.7,cex.axis=1.6)


points(fastData$NPOP1,fastData$NPOP2,pch=21,col=rgb(0.3,0.2,0.9,0.9),bg=rgb(0.3,0.2,0.9,0.7),cex=2)

#main="Migrants per generation estimates for higher ranked models"
points(89688,10548,pch=21,col=rgb(0.3,0.2,0.9,0.9),bg="cyan",cex=2)
abline(coef=c(0,1),lty=2,lwd=2,col="gray")

legend(4e5,200000,c("All models","10 highest ranked","Highest ranked"),pch=16,cex=1.7,col=c("gray90",rgb(0.3,0.2,0.9,0.7),"cyan"))

#F
stripchart(all$Tdiv_years,xlim=c(45,600),pch=21,col="gray68",bg="gray90",cex=1.8,xlab="Years since divergence",cex.lab=2.0,cex.axis=1.8)

stripchart(fastData$Tdiv_years,xlim=c(45,95),pch=21,col=rgb(0.3,0.2,0.9,0.9),bg=rgb(0.3,0.2,0.9,0.7),cex=3,xlab="Years since divergence",add=TRUE)

stripchart(90,pch=21,col=rgb(0.3,0.2,0.9,0.9),bg="cyan",cex=3,add=TRUE)

legend("topright",c("All models","10 highest ranked","Highest ranked"),pch=16,cex=1.7,col=c("gray90",rgb(0.3,0.2,0.9,0.7),"cyan"))


growthrate <- read.csv("~/My Drive/swallow_manuscript/Scripts and Data/modelswithgrothrate.csv")

unconstrained <- read.csv("~/My Drive/swallow_manuscript/Scripts and Data/unconstrained.csv")
highest_growthrate <- read.csv("~/My Drive/swallow_manuscript/Scripts and Data/highestGrowthrate.csv")

hist(unconstrained$Tdiv_years, breaks=20,col=rgb(0.8,0.8,0.8,0.3), main="",xlab="Years since divergence",cex.lab=1.5,cex.axis=1.5)
hist(growthrate$Tdiv_years, breaks=10, add=TRUE,col=rgb(0.6,0.6,0.6,0.7))
hist(highest_growthrate$Tdiv_years, breaks=2, add=TRUE,col=rgb(0.6,0.1,0.8,1))
abline(v=90,lty=2,lwd=3.5, col="cyan")
abline(v=198,lty=2,lwd=3.5, col="gray80")
legend("topright", legend=c("Highest ranked growth-rate model","Highest ranked unconstrained model"), col=c("cyan","gray80"), lwd=3,lty=2,bty="n", cex=1.5)
legend(x=231,y=50, legend=c("Growth-rate models","10 highest ranked growth-rate models","Unconstrained models"), fill=c(rgb(0.6,0.6,0.6,0.7),rgb(0.6,0.1,0.8,1),rgb(0.8,0.8,0.8,0.3)), bty="n", cex=1.5)
###########
###########
###########
##FIGURE4##
###########
###########
###########

rohMSprime <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrimeAllDataFigures.csv")

#subset by initial argentina pop size
pop6 <- subset(rohMSprime,ArgPop=="6",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
pop10 <- subset(rohMSprime,ArgPop=="10",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
pop100 <- subset(rohMSprime,ArgPop=="100",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

#subset by population
na6 <- subset(pop6,pop=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
ar6 <- subset(pop6,pop=="1",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

na10 <- subset(pop10,pop=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
ar10 <- subset(pop10,pop=="1",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

na100 <- subset(pop100,pop=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
ar100 <- subset(pop100,pop=="1",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

#subset by geneflow

#6
gf0_na6 <- subset(na6,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf0_ar6 <- subset(ar6,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e6_na6 <- subset(na6,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e6_ar6 <- subset(ar6,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e2_na6 <- subset(na6,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e2_ar6 <- subset(ar6,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

#10
gf0_na10 <- subset(na10,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf0_ar10 <- subset(ar10,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e6_na10 <- subset(na10,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e6_ar10 <- subset(ar10,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e2_na10 <- subset(na10,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e2_ar10 <- subset(ar10,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

#100
gf0_na100 <- subset(na100,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf0_ar100 <- subset(ar100,geneFlow=="0",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e6_na100 <- subset(na100,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e6_ar100 <- subset(ar100,geneFlow=="1e-06",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

gf1e2_na100 <- subset(na100,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))
gf1e2_ar100 <- subset(ar100,geneFlow=="0.01",select=c("geneFlow","individualID","pop","nTOTAL","sTOTAL"))

#@#$$#@6
#@#$$#@6
#figures 

#6_0

#ARGENTINA

hexbin6_0ar <- hexbin(1e-06*(gf0_ar6$sTOTAL),gf0_ar6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_0ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_ar6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_ar6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")


#NORTH AMERICA
hexbin6_0na <- hexbin(1e-06*(gf0_na6$sTOTAL),gf0_na6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_0na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))


hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_na6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_na6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")


#6_1e-6

#ARGENTINA

hexbin6_1E6ar <- hexbin(1e-06*(gf1e6_ar6$sTOTAL),gf1e6_ar6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_1E6ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_ar6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))


ggplot(gf1e6_ar6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")




#NORTH AMERICA
hexbin6_1E6na <- hexbin(1e-06*(gf1e6_na6$sTOTAL),gf1e6_na6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_1E6na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_na6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),,xlim=c(0,14),ylim=c(0,40))


ggplot(gf1e6_na6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#6_1e-2

#ARGENTINA

hexbin6_1E2ar <- hexbin(1e-06*(gf1e2_ar6$sTOTAL),gf1e2_ar6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_1E2ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_ar6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(10,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))


ggplot(gf1e2_ar6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#NORTH AMERICA
hexbin6_1E2na <- hexbin(1e-06*(gf1e2_na6$sTOTAL),gf1e2_na6$nTOTAL,xbins=20,shape=1)
plot(hexbin6_1E2na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_na6,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),,xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e2_na6, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#10_0

#ARGENTINA

hexbin10_0ar <- hexbin(1e-06*(gf0_ar10$sTOTAL),gf0_ar10$nTOTAL,xbins=20,shape=1)

plot(hexbin10_0ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_ar10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_ar10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")
        
        
#NORTH AMERICA
hexbin10_0na <- hexbin(1e-06*(gf0_na10$sTOTAL),gf0_na10$nTOTAL,xbins=20,shape=1)
plot(hexbin10_0na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_na10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_na10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#10_1e-6

#ARGENTINA

hexbin10_1E6ar <- hexbin(1e-06*(gf1e6_ar10$sTOTAL),gf1e6_ar10$nTOTAL,xbins=20,shape=1)
plot(hexbin10_1E6ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))


hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_ar10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e6_ar10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#NORTH AMERICA
hexbin10_1E6na <- hexbin(1e-06*(gf1e6_na10$sTOTAL),gf1e6_na10$nTOTAL,xbins=20,shape=1)
plot(hexbin10_1E6na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_na10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e6_na10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#10_1e-2

#ARGENTINA

hexbin10_1E2ar <- hexbin(1e-06*(gf1e2_ar10$sTOTAL),gf1e2_ar10$nTOTAL,xbins=20,shape=1)
plot(hexbin10_1E2ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_ar10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e2_ar10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#NORTH AMERICA
hexbin10_1E2na <- hexbin(1e-06*(gf1e2_na10$sTOTAL),gf1e2_na10$nTOTAL,xbins=20,shape=1)
plot(hexbin10_1E2na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))


hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_na10,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e2_na10, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")


#100_0


#ARGENTINA

hexbin100_0ar <- hexbin(1e-06*(gf0_ar100$sTOTAL),gf0_ar100$nTOTAL,xbins=20,shape=1)
plot(hexbin100_0ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_ar100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_ar100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")
        
#NORTH AMERICA
hexbin100_0na <- hexbin(1e-06*(gf0_na100$sTOTAL),gf0_na100$nTOTAL,xbins=20,shape=1)
plot(hexbin100_0na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_na100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(12,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf0_na100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

### goes to 20! hexbinplot(nTOTAL~1e-06*(sTOTAL),gf0_na100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

#100_1e-6

#ARGENTINA

hexbin100_1E6ar <- hexbin(1e-06*(gf1e6_ar100$sTOTAL),gf1e6_ar100$nTOTAL,xbins=20,shape=1)
plot(hexbin100_1E6ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_ar100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e6_ar100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#NORTH AMERICA
hexbin100_1E6na <- hexbin(1e-06*(gf1e6_na100$sTOTAL),gf1e6_na100$nTOTAL,xbins=20,shape=1)
plot(hexbin100_1E6na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))

hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e6_na100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(12,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e6_na100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")

#100_1e-2

#ARGENTINA

hexbin100_1E2ar <- hexbin(1e-06*(gf1e2_ar100$sTOTAL),gf1e2_ar100$nTOTAL,xbins=20,shape=1)
plot(hexbin100_1E2ar,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")))


hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_ar100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"YlOrRd")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e2_ar100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "indianred1", high = "yellow1", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")


#NORTH AMERICA
hexbin100_1E2na <- hexbin(1e-06*(gf1e2_na100$sTOTAL),gf1e2_na100$nTOTAL,xbins=20,shape=1)
plot(hexbin10_1E2na,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(20,"GnBu")))


hexbinplot(nTOTAL~1e-06*(sTOTAL),gf1e2_na100,xlab="Total sum of ROH (Mb)",ylab="Number of ROH (NROH)",colramp=colorRampPalette(hcl.colors(12,"GnBu")),xlim=c(0,14),ylim=c(0,40))

ggplot(gf1e2_na100, aes(x=1e-06*(sTOTAL), y=nTOTAL) ) +
  geom_hex(bins=40) +
  xlim(0, 14) +
  ylim(0, 40) +labs(x="Total sum of ROH (Mb)")+
  scale_fill_gradient(low = "deepskyblue3", high = "cyan", na.value = NA) +
  theme_classic()+
  theme(plot.title = element_text(color="black", size=23, face="bold"),
        axis.title.x = element_text(color="black", size=23, face="bold"),
        axis.title.y = element_text(color="black", size=23, face="bold"),
        axis.text= element_text(color="black", size=23, face="bold"),
        legend.title = element_text(color = "black", size = 22), 
        legend.text = element_text(color = "black", size=22),
        legend.position = c(0.9,0.2), legend.direction = "vertical")
        
#heterozigosity and theta_pi

#6_0
het6_0 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het6/het6_0.csv")
#6_e6
het6_e6 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het6/het6_e6.csv")
#6_e2
het6_e2 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het6/het6_e2.csv")
#10_0
het10_0 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het10/Het_10_0.csv")
#10_e6
het10_e6 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het10/het10_e6.csv")
#10_e2
het10_e2 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het10/het10_e2.csv")

#100_0
het100_0 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het100/het100_0.csv")
#100_e6
het100_e6 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het100/het100_e6.csv")
#100_e2
het100_e2 <-read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/MsPrime2025/het100/het100_e2.csv")

#Plots Heterozigosity

#par(mfrow=c(3,3))
#par(mfrow=c(1,3))
#boxplot(het6_0$het~het6_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het6_e6$het~het6_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het6_e2$het~het6_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))

# Combine all the data into one data frame
combined_data <- data.frame(
  het = c(het6_0$het, het6_e6$het, het6_e2$het),
  pop = factor(c(het6_0$pop, het6_e6$pop, het6_e2$pop)),
  dataset = factor(c(rep("ahet6_0", length(het6_0$het)),
                     rep("bhet6_e6", length(het6_e6$het)),
                     rep("chet6_e2", length(het6_e2$het))))
)

# Create the combined boxplot
boxplot(het ~ pop + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.6,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Heterozygosity",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)








#boxplot(het10_0$het~het10_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het10_e6$het~het10_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het10_e2$het~het10_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))


combined_data <- data.frame(
  het10 = c(het10_0$het, het10_e6$het, het10_e2$het),
  pop10 = factor(c(het10_0$pop, het10_e6$pop, het10_e2$pop)),
  dataset = factor(c(rep("ahet10_0", length(het10_0$het)),
                     rep("bhet10_e6", length(het10_e6$het)),
                     rep("chet10_e2", length(het10_e2$het))))
)

# Create the combined boxplot
boxplot(het10 ~ pop10 + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.7,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Heterozygosity",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)








#boxplot(het100_0$het~het100_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het100_e6$het~het100_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het100_e2$het~het100_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))


combined_data <- data.frame(
  het100 = c(het100_0$het, het100_e6$het, het100_e2$het),
  pop100 = factor(c(het100_0$pop, het100_e6$pop, het100_e2$pop)),
  dataset = factor(c(rep("ahet100_0", length(het100_0$het)),
                     rep("bhet100_e6", length(het100_e6$het)),
                     rep("chet100_e2", length(het100_e2$het))))
)

# Create the combined boxplot
boxplot(het100 ~ pop100 + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.7,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Heterozygosity",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)


#Plots Theta_pi

#par(mfrow=c(3,3))

#boxplot(het6_0$theta_pi~het6_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het6_e6$theta_pi~het6_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het6_e2$theta_pi~het6_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))

combined_data <- data.frame(
  het6T = c(het6_0$theta_pi, het6_e6$theta_pi, het6_e2$theta_pi),
  pop6T = factor(c(het6_0$pop, het6_e6$pop, het6_e2$pop)),
  dataset = factor(c(rep("ahet6_0", length(het6_0$theta_pi)),
                     rep("bhet6_e6", length(het6_e6$theta_pi)),
                     rep("chet6_e2", length(het6_e2$theta_pi))))
)

# Create the combined boxplot
boxplot(het6T ~ pop6T + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.7,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Watterson's θ",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)







#boxplot(het10_0$theta_pi~het10_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het10_e6$theta_pi~het10_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het10_e2$theta_pi~het10_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))


combined_data <- data.frame(
  het10T = c(het10_0$theta_pi, het10_e6$theta_pi, het10_e2$theta_pi),
  pop10T = factor(c(het10_0$pop, het10_e6$pop, het10_e2$pop)),
  dataset = factor(c(rep("ahet10_0", length(het10_0$theta_pi)),
                     rep("bhet10_e6", length(het10_e6$theta_pi)),
                     rep("chet10_e2", length(het10_e2$theta_pi))))
)

# Create the combined boxplot
boxplot(het10T ~ pop10T + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.7,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Watterson's θ",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)



#boxplot(het100_0$theta_pi~het100_0$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het100_e6$theta_pi~het100_e6$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))
#boxplot(het100_e2$theta_pi~het100_e2$pop,ylim=c(0.0007,0.0009),col=c("salmon","deepskyblue3"))



combined_data <- data.frame(
  het100T = c(het100_0$theta_pi, het100_e6$theta_pi, het100_e2$theta_pi),
  pop100T = factor(c(het100_0$pop, het100_e6$pop, het100_e2$pop)),
  dataset = factor(c(rep("ahet100_0", length(het100_0$theta_pi)),
                     rep("bhet100_e6", length(het100_e6$theta_pi)),
                     rep("chet100_e2", length(het100_e2$theta_pi))))
)

# Create the combined boxplot
boxplot(het100T ~ pop100T + dataset, data=combined_data, ylim=c(0.0007, 0.00092),boxwex=0.7,
        col=c("salmon", "deepskyblue3"), 
        xlab="", 
        ylab="Watterson's θ",
        names=c("Founder", "Parental","Founder", "Parental","Founder", "Parental"),  cex.axis=1.5,
        cex.lab=1.5)
        text(1.5,0.00092,"Gene flow=0",cex=1.3)
        text(3.5,0.00092,"Gene flow=1e-6",cex=1.3)
        text(5.5,0.00092,"Gene flow=1e-2",cex=1.3)




###########
###########
###########
##FIGURE4##
###########
###########
###########


#A Manhattan plot
hiru <- read.table("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Scripts and Data/slidingwindow_fst_arg_na12x_10kb.tsv",skip=1)

library(qqman)
colnames(hiru)=c("region","chromosome","window_center","Nsites","FST")

hiru$SNP=1:nrow(hiru)-1
hiru$ChrFix=as.numeric(as.factor(hiru$chromosome))

write.table(hiru,file="/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/popgen_12x/12xsliding_withchr_order.tsv",sep="\t")

manhattan(hiru,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.75)


top50 <- hiru[order(hiru$FST, decreasing = TRUE)[1:50], ]
chr3 <-subset(hiru, ChrFix==3,select=c("region","window_center","FST"))
chr3_top50 <- chr3[order(chr3$FST,decreasing=TRUE)[1:50],]
#B tajimas D


# C and D: expanded of Fst Tajimas D




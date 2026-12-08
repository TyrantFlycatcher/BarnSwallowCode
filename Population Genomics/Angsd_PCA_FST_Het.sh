#________________________________________________________________

#31. qualimap

#________________________________________________________________

cd /storage/group/dut374/default/swallows/trim2/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo "#!/bin/sh

#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=5:00:00
#SBATCH -o
#SBATCH --partition=open
#SBATCH --account=open

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/qualimap_v2.2.1 bamqc - bam /storage/group/dut374/default/swallows/BAM2/$sample.marked.bam -outdir /storage/group/dut374/default/swallows/BAM2/$sample.qualimap_results" > $sample.qualimap.pbs
sbatch $sample.qualimap.pbs
done

#________________________________________________________________

#32. PCA angsd

#The scripts follow the instructions here:http://www.popgen.dk/angsd

#
#________________________________________________________________


#________________________________________________________________

#32a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)

#________________________________________________________________

echo "#!/bin/sh

#SBATCH --nodes=1

#SBATCH --ntasks=20

#SBATCH --time=20:00:00

#SBATCH --partition=open

#SBATCH --account=open

#SBATCH -o o_beagle2

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/angsd/angsd -b /storage/group/dut374/default/swallows/angsd/swallows2.filelist -ref /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /storage/group/dut374/default/swallows/angsd/GenLik_swallows2 -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"  > Beagle2.pbs
sbatch Beagle2.pbs

#________________________________________________________________

#32b. Una vez tiene su archivo puede usar pcangsd (https://github.com/Rosemeis/pcangsd) para el PCA. Ese programa es medio galludo de instalar en el cluster entonces tal vez tenga que instalarlo en su compu.

# Esto lo pasé al cluster anterior porque qué pereza tener que volver a instalar pcangsd.

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=25:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/anaconda3/bin/python /storage/work/dut374/bin/pcangsd/pcangsd.py -beagle /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows2.beagle.gz -threads 8 -o /gpfs/group/dut374/default/swallows/angsd/swallow_pca_run2 -iter 500"  >> pca_swallows_run2.pbs
qsub pca_swallows_run22.pbs


#________________________________________________________________

#32c. plot in R
# en el Bams filelist los primeros 10 son de argentina y los siguentes son de colorado

#________________________________________________________________


covar=read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/pca/swallow_pca_run2.cov", stringsAsFact=F) # leer la matriz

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
east=PC[29:32,]
par(mfrow=c(2,2))

plot(arg_cord[,1],arg_cord[,2],xlim=c(-0.4,0.6),ylim=c(-0.4,0.6),xlab="PC1 10%",ylab="PC2 3.96%",pch=19,col="orange")
points(arg_neco[,1],arg_neco[,2],pch=19,col="tomato1")
points(col[,1],col[,2],pch=19,col="blue")
points(west[,1],west[,2],pch=19,col="gray")
points(midwest[,1],midwest[,2],pch=19,col="purple")
points(east[,1],east[,2],pch=19,col="black")

#legend(0.2,0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))


plot(arg_cord[,2],arg_cord[,3],xlim=c(-0.6,0.4),ylim=c(-0.6,0.4),xlab="PC2 3.96%",ylab="PC3.57%",pch=19,col="orange")
points(arg_neco[,2],arg_neco[,3],pch=19,col="tomato1")
points(col[,2],col[,3],pch=19,col="blue")
points(west[,2],west[,3],pch=19,col="gray")
points(midwest[,2],midwest[,3],pch=19,col="purple")
points(east[,2],east[,3],pch=19,col="black")

#legend(-0.3,-0.3,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))

plot(arg_cord[,3],arg_cord[,4],xlim=c(-0.6,0.6),ylim=c(-0.6,0.6),xlab="PC2 3.57%",ylab="PC3.32%",pch=19,col="orange")
points(arg_neco[,3],arg_neco[,4],pch=19,col="tomato1")
points(col[,3],col[,4],pch=19,col="blue")
points(west[,3],west[,4],pch=19,col="gray")
points(midwest[,3],midwest[,4],pch=19,col="purple")
points(east[,3],east[,4],pch=19,col="black")













#________________________________________________________________
####### LO vy a volver a correr porque en le este de norte america parece haber algo de related individuals y me faltó incluir un bicho.
#voy a generar un nuevo archivo de genotype likelihoods quitando a dos bichos de new york misma localidad y metiendo el del este que me faltó.

#32a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)

#________________________________________________________________

echo "#!/bin/sh

#SBATCH --nodes=1

#SBATCH --ntasks=20

#SBATCH --time=20:00:00

#SBATCH --partition=open

#SBATCH --account=open

#SBATCH -o o_beagle3

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/angsd/angsd -b /storage/group/dut374/default/swallows/angsd/swallows3.filelist -ref /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /storage/group/dut374/default/swallows/angsd/GenLik_swallows3 -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"  > Beagle3.pbs
sbatch Beagle3.pbs



#________________________________________________________________

#32b. Una vez tiene su archivo puede usar pcangsd (https://github.com/Rosemeis/pcangsd) para el PCA. Ese programa es medio galludo de instalar en el cluster entonces tal vez tenga que instalarlo en su compu.

# Esto lo pasé al cluster anterior porque qué pereza tener que volver a instalar pcangsd.

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=25:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/anaconda3/bin/python /storage/work/dut374/bin/pcangsd/pcangsd.py -beagle /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows3.beagle.gz -threads 8 -o /gpfs/group/dut374/default/swallows/angsd/swallow_pca_run3 -iter 500"  >> pca_swallows_run3.pbs
qsub pca_swallows_run3.pbs


#________________________________________________________________

#32c. plot in R
# en el Bams filelist los primeros 10 son de argentina y los siguentes son de colorado

#________________________________________________________________


covar=read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/pca/swallow_pca_run3.cov", stringsAsFact=F) # leer la matriz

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
east=PC[29:31,] ##revisar este

par(mfrow=c(2,2))

plot(arg_cord[,1],arg_cord[,2],xlim=c(-0.4,0.6),ylim=c(-0.4,0.6),xlab="PC1 10%",ylab="PC2 3.96%",pch=19,col="orange")
points(arg_neco[,1],arg_neco[,2],pch=19,col="tomato1")
points(col[,1],col[,2],pch=19,col="blue")
points(west[,1],west[,2],pch=19,col="gray")
points(midwest[,1],midwest[,2],pch=19,col="purple")
points(east[,1],east[,2],pch=19,col="black")

#legend(0.2,0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))


plot(arg_cord[,2],arg_cord[,3],xlim=c(-0.6,0.4),ylim=c(-0.6,0.4),xlab="PC2 3.96%",ylab="PC3.57%",pch=19,col="orange")
points(arg_neco[,2],arg_neco[,3],pch=19,col="tomato1")
points(col[,2],col[,3],pch=19,col="blue")
points(west[,2],west[,3],pch=19,col="gray")
points(midwest[,2],midwest[,3],pch=19,col="purple")
points(east[,2],east[,3],pch=19,col="black")

#legend(-0.3,-0.3,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))

plot(arg_cord[,3],arg_cord[,4],xlim=c(-0.6,0.6),ylim=c(-0.6,0.6),xlab="PC2 3.57%",ylab="PC3.32%",pch=19,col="orange")
points(arg_neco[,3],arg_neco[,4],pch=19,col="tomato1")
points(col[,3],col[,4],pch=19,col="blue")
points(west[,3],west[,4],pch=19,col="gray")
points(midwest[,3],midwest[,4],pch=19,col="purple")
points(east[,3],east[,4],pch=19,col="black")





#________________________________________________________________
####### Lhay algo raro en los del american/.... se llevan el PC1 y no esta relacionado con la localidad,. Volver a correr con TODOS.


#32a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)

#________________________________________________________________


echo "#!/bin/sh

#SBATCH --nodes=1

#SBATCH --ntasks=20

#SBATCH --time=20:00:00

#SBATCH --partition=open

#SBATCH --account=open

#SBATCH -o o_beagle3

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/angsd/angsd -b /storage/group/dut374/default/swallows/angsd/swallow_complete.filelist -ref /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /storage/group/dut374/default/swallows/angsd/GenLik_swallows_complete -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"  > Beagle_complete.pbs
sbatch Beagle_complete.pbs






#________________________________________________________________

#32c. plot in R
# en el Bams filelist los primeros 10 son de argentina y los siguentes son de colorado

#________________________________________________________________


covar=read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/pca/swallow_pca_complete.cov", stringsAsFact=F) # leer la matriz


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
east=PC[29:33,] ##revisar este

par(mfrow=c(2,2))

plot(arg_cord[,1],arg_cord[,2],xlim=c(-0.4,0.6),ylim=c(-0.4,0.6),xlab="PC1 10%",ylab="PC2 3.96%",pch=19,col="orange")
points(arg_neco[,1],arg_neco[,2],pch=19,col="tomato1")
points(col[,1],col[,2],pch=19,col="blue")
points(west[,1],west[,2],pch=19,col="gray")
points(midwest[,1],midwest[,2],pch=19,col="purple")
points(east[,1],east[,2],pch=19,col="black")

#legend(0.2,0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))


plot(arg_cord[,2],arg_cord[,3],xlim=c(-0.6,0.4),ylim=c(-0.6,0.4),xlab="PC2 3.96%",ylab="PC3.57%",pch=19,col="orange")
points(arg_neco[,2],arg_neco[,3],pch=19,col="tomato1")
points(col[,2],col[,3],pch=19,col="blue")
points(west[,2],west[,3],pch=19,col="gray")
points(midwest[,2],midwest[,3],pch=19,col="purple")
points(east[,2],east[,3],pch=19,col="black")

#legend(-0.3,-0.3,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (west)","USA (midwest)","USA (east)"),pch=19,col=c("orange","tomato1","blue","gray","purple","black"))

plot(arg_cord[,3],arg_cord[,4],xlim=c(-0.6,0.6),ylim=c(-0.6,0.6),xlab="PC2 3.57%",ylab="PC3.32%",pch=19,col="orange")
points(arg_neco[,3],arg_neco[,4],pch=19,col="tomato1")
points(col[,3],col[,4],pch=19,col="blue")
points(west[,3],west[,4],pch=19,col="gray")
points(midwest[,3],midwest[,4],pch=19,col="purple")
points(east[,3],east[,4],pch=19,col="black")



#________________________________________________________________
####### SOLO CON AMERICAN 45, 58

#. VOLVER A CORRER SIN Cromosomas sexuales

#32a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)

#________________________________________________________________


echo "#!/bin/sh

#SBATCH --nodes=1

#SBATCH --ntasks=20

#SBATCH --time=20:00:00

#SBATCH --partition=open

#SBATCH --account=open

#SBATCH -o o_beagle3

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/angsd/angsd -b /storage/group/dut374/default/swallows/angsd/swallows5.filelist -ref /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /storage/group/dut374/default/swallows/angsd/GenLik_swallows_4558 -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"  > Beagle_4558.pbs
sbatch Beagle_4558.pbs













#. VOLVER A CORRER SIN Cromosomas sexuales





#________________________________________________________________

#19. PCA angsd without the chromosomes w (38) NC_053487.1 and  z(39) NC_053488.1

#The scripts follow the instructions here:http://www.popgen.dk/angsd


#________________________________________________________________


#________________________________________________________________

#19a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)
# -r specify region
# -rf specify multiple regions in a file
# example of full chromosome chr11:


#________________________________________________________________


echo "#!/bin/sh

#SBATCH --nodes=1

#SBATCH --ntasks=20

#SBATCH --time=20:00:00

#SBATCH --partition=open

#SBATCH --account=open

#SBATCH -o o_beagle3

cd $SLURM_SUBMIT_DIR

/storage/group/dut374/default/bin/angsd/angsd -b /storage/group/dut374/default/swallows/angsd/swallows5.filelist -ref /storage/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /storage/group/dut374/default/swallows/angsd/GenLik_swallows_4558_noZW -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -rf /storage/group/dut374/default/swallows/angsd/chr_noWZ -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"   > Beagle_4558_noZW.pbs
sbatch Beagle_4558_noZW.pbs






#####   plot

covar=read.table("~/Dropbox/Mac (2)/Desktop/swallows/pca/swallow_pca_4558_noZW.cov", stringsAsFact=F) # leer la matriz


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

par(mfrow=c(2,2))

plot(arg_cord[,1],arg_cord[,2],xlim=c(-0.3,0.5),ylim=c(-0.9,0.2),xlab="PC1 (7.66%)",ylab="PC2 (3.85%)",pch=19,col=rgb(0.9,0.5,0.1,0.6),cex=1.2)
points(arg_neco[,1],arg_neco[,2],pch=19,col=rgb(1,0.1,0,0.6),cex=1.2)
points(col[,1],col[,2],pch=19,col=rgb(0.1,0.1,0.9,0.6),cex=1.2)
points(west[,1],west[,2],pch=19,col=rgb(0.5,0.1,0.9,0.6),cex=1.2)
points(midwest[,1],midwest[,2],pch=19,col=rgb(0.1,0.8,1,0.6),cex=1.2)
points(east[,1],east[,2],pch=19,col=rgb(0,1,0.5,0.6),cex=1.2)

legend(0,-0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)","USA (West)","USA (Midwest)","USA (East)"),pch=19,col=c(rgb(0.9,0.5,0.1,0.6),rgb(1,0.1,0,0.6),rgb(0.1,0.1,0.9,0.6),rgb(0.5,0.1,0.9,0.6),rgb(0.1,0.8,1,0.6),rgb(0,1,0.5,0.6)))

/Users/valentinagomezbahamon/Dropbox/swallows/Hirundo_rustica_America_map/HirundowithSamples.csv
##########

#despues volver a generar beagle con todos los datos y sin cromosomas sexuales para ver si se organiza la variacion del este.



################### NGSadmix K2-5


## corrí 4 scripts como este (ejemplo k=4):

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=10:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/NGSadmix/NGSadmix -P 4 -likes /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows_4558_noZW.beagle.gz -K 4 -outfiles /gpfs/group/dut374/default/swallows/angsd/AdmixK4_4558_noZW"  > NGSadmix_swallows_noZW_4558_k4.pbs
qsub NGSadmix_swallows_noZW_4558_k4.pbs




#________________________________________________________________

#20b. NGSadmix plot K2-k4

#________________________________________________________________




admix=t(as.matrix(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/ngsadmix/AdmixK2_arg_col_noZW.qopt")))

barplot(admix, col=c("blue","orange"),space=0,lwd=0.5,xlab="Individuals",ylab="admixture")







##############################

#######     NGSDist

##############################
##############################


#para calcular el numero de sitios hago lo siguiente con el genlik

 zcat GenLik_swallows_4558_noZW.beagle.gz | wc -l
 
 # y se le resta uno por el header.
 
 
####### eso se mete ahi

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=10:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/ngsDist/ngsDist -geno /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows_4558_noZW.beagle.gz -probs -n_ind 30 -n_sites 17870605 -o /gpfs/group/dut374/default/swallows/angsd/output_noZW_4558.dist -n_threads 8 -n_boot_rep 0 -labels /gpfs/group/dut374/default/swallows/angsd/Labels.txt
"  > NGSDist_noZW_4558.pbs
qsub NGSDist_noZW_4558.pbs

###############################################



##############################

#######     FASTME en mi computador

##############################
##############################




fastme -i /Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/fastme/output_noZW_4558.dist -m b -T 2 -o /Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/fastme/output_noZW_4558.tre






#________________________________________________________________

#16. FST angsd

#The scripts for the FST analysis with angsd follow the instructions here:http://www.popgen.dk/angsd/index.php/Fst

#________________________________________________________________



#________________________________________________________________

#. SAF Argentina USAR EL QUE YA HABIA HECHO ===== popARGENTINA.saf.gz

#________________________________________________________________


#________________________________________________________________

#. SAF WEST

#________________________________________________________________


##barn swallow colorado
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,feature=rhel7,walltime=20:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/angsd -b /gpfs/group/dut374/default/swallows/angsd/west_bams.filelist -anc /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -out /gpfs/group/dut374/default/swallows/angsd/popWEST -dosaf 1 -P 20 -gl 1" >> angsd_saf_west.pbs
qsub angsd_saf_west.pbs







#________________________________________________________________

#. SAF EAST

#________________________________________________________________


##barn swallow colorado
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,feature=rhel7,walltime=20:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/angsd -b /gpfs/group/dut374/default/swallows/angsd/east_bams.filelist -anc /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -out /gpfs/group/dut374/default/swallows/angsd/popEAST -dosaf 1 -P 20 -gl 1" >> angsd_saf_east.pbs
qsub angsd_saf_east.pbs



#________________________________________________________________

#16c. create SFS
# dice que check if it converged y parece no haber llegado a un buen lugar entonces he intentado varios max iter. quizas toque hacer otra cosa....

#________________________________________________________________


## 1.
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=40gb,feature=rhel7,walltime=25:00:00
#PBS -j oe
#PBS -A wff3_a_g_hc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS /gpfs/group/dut374/default/swallows/angsd/popEAST.saf.idx /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx -P 20 > /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popEAST.ml" > argentina_east.pbs
qsub argentina_east.pbs


## 2.
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=40gb,feature=rhel7,walltime=25:00:00
#PBS -j oe
#PBS -A wff3_a_g_hc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS /gpfs/group/dut374/default/swallows/angsd/popEAST.saf.idx /gpfs/group/dut374/default/swallows/angsd/popWEST.saf.idx -P 20 > /gpfs/group/dut374/default/swallows/angsd/popWEST.popEAST.ml" > west_east.pbs
qsub west_east.pbs


## 3.
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=40gb,feature=rhel7,walltime=25:00:00
#PBS -j oe
#PBS -A wff3_a_g_hc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS /gpfs/group/dut374/default/swallows/angsd/popWEST.saf.idx /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx -P 20 > /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popWEST.ml" > argentina_west.pbs
qsub argentina_west.pbs

#________________________________________________________________

#16d. Estimate 3 pop FST

#________________________________________________________________

######aca voy... el de abajo es el de tyrannus savana que ya habia hecho. :)

##
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=12gb,feature=rhel7,walltime=10:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst index  /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx /gpfs/group/dut374/default/swallows/angsd/popEAST.saf.idx /gpfs/group/dut374/default/swallows/angsd/popWEST.saf.idx -sfs /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popEAST.ml -sfs /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popWEST.ml -sfs /gpfs/group/dut374/default/swallows/angsd/popWEST.popEAST.ml -P 20 -fstout /gpfs/group/dut374/default/swallows/angsd/PBS_arg_east_west" > PBS_arg_east_west.pbs
qsub PBS_arg_east_west.pbs



#16e2. Windowed analysis with 10kb

#________________________________________________________________

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst stats2 /gpfs/group/dut374/default/swallows/angsd/PBS_arg_east_west.fst.idx  -win 10000 -step 1000 > /gpfs/group/dut374/default/swallows/angsd/slidingwindow_PBS_arg_east_west_10kb.tsv

#________________________________________________________________

scp vmg5263@submit.aci.ics.psu.edu:/gpfs/group/dut374/default/swallows/angsd/slidingwindow_PBS_arg_east_west_10kb.tsv /Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/fst/.



#________________________________________________________________

#16f. Mannhattan plot in R

#________________________________________________________________

#
hiru3pop <- read.table("~/Dropbox/Mac (2)/Desktop/swallows/fst/slidingwindow_PBS_arg_east_west_10kb.tsv",h=T)

library(qqman)

hiru3pop$SNP=1:nrow(hiru3pop)-1
hiru3pop$ChrFix=as.numeric(as.factor(hiru3pop$chr))



#colnames(hiru3pops)=c("region","chromosome","window_center","Nsites","FST")


### pbs de arg


manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS0",snp="SNP",logp=F,ylab="PBS(Argentina)",xlab="Position in the genome",cex=0.75,ylim=c(0,1))

#### pbs de east

manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS1",snp="SNP",logp=F,ylab="PBS(East)",xlab="Position in the genome",cex=0.75)

#### pbs ›west

manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS2",snp="SNP",logp=F,ylab="PBS(West)",xlab="Position in the genome",cex=0.75)

#DEL mahanttan de solo el Z

> max(hiru3pop$PBS0)
[1] 0.590283
> max(hiru3pop$PBS1)
[1] 0.335857
> max(hiru3pop$PBS2)
[1] 0.412127
> which(hiru3pop$PBS0==0.590283)
[1] 7253
> which(hiru3pop$PBS1==0.335857)
[1] 2662
> which(hiru3pop$PBS2==0.412127)
[1] 7253
> hiru3pop[7253,]
                                                        region         chr   midPos Nsites    Fst01    Fst02
7253 (71078194,71088135)(77390000,77399999)(77390000,77400000) NC_053488.1 77395000   9943 0.199245 0.633006
        Fst12     PBS0      PBS1     PBS2  SNP ChrFix
7253 0.043089 0.590283 -0.368083 0.412127 7252      1


####
#________________________________________________________________

# MERGE BAMS

#________________________________________________________________





samtools merge





#________________________________________________________________

#16a. ngsPSMC

#________________________________________________________________




./angsd/angsd -i input.bam -dopsmc 1  -out psmcinput -gl 1 -minq 20 -minmapq 30




#________________________________________________________________

#16. FST angsd

#The scripts for the FST analysis with angsd follow the instructions here:http://www.popgen.dk/angsd/index.php/Fst

#________________________________________________________________



#________________________________________________________________

#16a. SAF Argentina

#________________________________________________________________


##barn swallow argentina
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,feature=rhel7,walltime=20:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/angsd -b /gpfs/group/dut374/default/swallows/angsd/argentina_bams.filelist -anc /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -out /gpfs/group/dut374/default/swallows/angsd/popARGENTINA -dosaf 1 -P 20 -gl 1" >> angsd_saf_argentina.pbs
qsub angsd_saf_argentina.pbs



#________________________________________________________________

#16b. SAF Colorado

#________________________________________________________________


##barn swallow colorado
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,feature=rhel7,walltime=20:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/angsd -b /gpfs/group/dut374/default/swallows/angsd/colorado_bams.filelist -anc /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -out /gpfs/group/dut374/default/swallows/angsd/popCOLORADO -dosaf 1 -P 20 -gl 1" >> angsd_saf_colorado.pbs
qsub angsd_saf_colorado.pbs


#________________________________________________________________

#16c. create SFS
# dice que check if it converged y parece no haber llegado a un buen lugar entonces he intentado varios max iter. quizas toque hacer otra cosa....

#________________________________________________________________


##
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=40gb,feature=rhel7,walltime=25:00:00
#PBS -j oe
#PBS -A wff3_a_g_hc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS /gpfs/group/dut374/default/swallows/angsd/popCOLORADO.saf.idx /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx -P 20 > /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popCOLORADO.ml" >> argentina_colorado.pbs
qsub argentina_colorado.pbs

# borrar el archivo pbs si voy a correr un nuevo script porque >> lo que hace es pegar sobre el que ya esta y volver a correr lo mismno. quité maxIter porque no acababa a tiempo


####    -> Done reading data from chromosome will prepare next chromosome
#    -> Only read nSites: 0 will therefore prepare next chromosome (or exit)
#
#    -> NB NB output is no longer log probs of the frequency spectrum!
#    -> Output is now simply the expected values!
#    -> You can convert to the old format simply with log(norm(x))

#    -> Please check that it has converged!
#    -> You can add start new optimization by supplying -sfs FILE, where is >FILE from this run
#    -> -maxIter INT -tole FLOAT

#entonces

##
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=40gb,feature=rhel7,walltime=25:00:00
#PBS -j oe
#PBS -A wff3_a_g_hc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS -sfs /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popCOLORADO.ml /gpfs/group/dut374/default/swallows/angsd/popCOLORADO.saf.idx /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx -P 20  -maxIter INT -tole FLOAT> /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popCOLORADO.ml_v2" >> argentina_colorado2.pbs
qsub argentina_colorado2.pbs

# sigue saliendo lo mismo!

#________________________________________________________________

#16d. Estimate FST

#________________________________________________________________


##
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,pmem=12gb,feature=rhel7,walltime=10:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst index  /gpfs/group/dut374/default/swallows/angsd/popCOLORADO.saf.idx /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.saf.idx -sfs /gpfs/group/dut374/default/swallows/angsd/popARGENTINA.popCOLORADO.ml -P 20 -fstout /gpfs/group/dut374/default/swallows/angsd/fst_arg_col" >> fst_argentina_colorado.pbs
qsub fst_argentina_colorado.pbs

#________________________________________________________________

#16e. Windowed analysis (no need to qsub) 1kb

#________________________________________________________________

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst stats2 /gpfs/group/dut374/default/swallows/angsd/fst_arg_col_V2.fst.idx  -win 1000 -step 1000 > /gpfs/group/dut374/default/swallows/angsd/slidingwindow_swallows_arg_colo.tsv

#________________________________________________________________

#16e2. Windowed analysis with 10kb

#________________________________________________________________

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst stats2 /gpfs/group/dut374/default/swallows/angsd/fst_arg_col_V2.fst.idx  -win 10000 -step 1000 > /gpfs/group/dut374/default/swallows/angsd/slidingwindow_swallows_arg_colo_10kb.tsv

#________________________________________________________________

#________________________________________________________________

#16f. Mannhattan plot in R

#________________________________________________________________

#Argentina - Colorado

hiru <- read.table("~/Dropbox/Mac (2)/Desktop/swallows/fst/slidingwindow_swallows_arg_colo_10kb.tsv",skip=1)

library(qqman)
colnames(hiru)=c("region","chromosome","window_center","Nsites","FST")

hiru$SNP=1:nrow(hiru)-1
hiru$ChrFix=as.numeric(as.factor(hiru$chromosome))

write.table(hiru,file="~/Dropbox/Mac (2)/Desktop/swallows/fst/sliding_withchr_order.tsv",sep="\t")

manhattan(hiru,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.75)

### cual es el numero 38 sale como si fuera una inversion

find <- subset(hiru, ChrFix==38, select=c("chromosome","ChrFix"))

### segun ncbi es la cromosoma 22

##### para visualizar ese cromosoma uso ivg en un web browser (Genomics viewer)


#________________________________________________________________

#18a. NGSadmix k2

## http://www.popgen.dk/software/index.php/NgsAdmix
# modifications from scripts sent by Roberto Márquez

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=10:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/NGSadmix/NGSadmix -P 4 -likes /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows.beagle.gz -K 2 -outfiles /gpfs/group/dut374/default/swallows/angsd/AdmixK2_arg_col"  >> NGSadmix_swallows.pbs
qsub NGSadmix_swallows.pbs


#________________________________________________________________

#18b. NGSadmix k3

## http://www.popgen.dk/software/index.php/NgsAdmix
# modifications from scripts sent by Roberto Márquez

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=10:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/NGSadmix/NGSadmix -P 4 -likes /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows.beagle.gz -K 3 -outfiles /gpfs/group/dut374/default/swallows/angsd/AdmixK3_arg_col"  >> NGSadmixk3_swallows.pbs
qsub NGSadmixk3_swallows.pbs

#________________________________________________________________
#________________________________________________________________

#18c. NGSadmix plot K2

#________________________________________________________________

admix=t(as.matrix(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/ngsadmix/AdmixK2_arg_col.qopt")))

barplot(admix, col=c("orange", "blue"),space=0,lwd=0.5,xlab="Individuals",ylab="admixture")

#________________________________________________________________

#18d. NGSadmix plot K3

#________________________________________________________________

admix3=t(as.matrix(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/ngsadmix/AdmixK3_arg_col.qopt")))

barplot(admix3, col=c("orange", "blue","tomato"),space=0,lwd=0.5,xlab="Individuals",ylab="admixture")





#________________________________________________________________

#19. PCA angsd without the chromosomes w (38) NC_053487.1 and  z(39) NC_053488.1

#The scripts follow the instructions here:http://www.popgen.dk/angsd


#________________________________________________________________


#________________________________________________________________

#19a. Generate input file with genotype likelihoods in beagle format
# -GL es para generar genotype likelihoods opcion 2 es GATK
# -doGlf 2 beagle in/out-put gz requires -doMajorMinor [1|2].
# -doMaf 2 es 1: Frequency (fixed major and minor)
# -r specify region
# -rf specify multiple regions in a file
# example of full chromosome chr11:


#________________________________________________________________


echo "
#!/bin/bash

#PBS -l nodes=1:ppn=20,feature=rhel7,walltime=20:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/angsd_rhel7/angsd -b /gpfs/group/dut374/default/swallows/angsd/swallows.filelist -ref /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -GL 1 -out /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows_noWZ -doGlf 2 -doMajorMinor 1  -minInd minInd  -doMaf 1 -rf /gpfs/group/dut374/default/swallows/angsd/chr_noWZ -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -trim 0 -baq 1 -minMapQ 20 -minQ 20 -SNP_pval 1e-6"  >> Beagle_noWZ.pbs
qsub Beagle_noWZ.pbs

#________________________________________________________________

#19b. Una vez tiene su archivo puede usar pcangsd (https://github.com/Rosemeis/pcangsd) para el PCA. Ese programa es medio galludo de instalar en el cluster entonces tal vez tenga que instalarlo en su compu.

# esta en cluster

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=25:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/anaconda3/bin/python /storage/work/dut374/bin/pcangsd/pcangsd.py -beagle /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows_noWZ.beagle.gz -threads 8 -o /gpfs/group/dut374/default/swallows/angsd/swallow_pca_noWZ -iter 500"  >> pca_swallows_noWZ.pbs
qsub pca_swallows_noWZ.pbs

#####bajar cov al compu


#________________________________________________________________

#19c. plot in R
# en el Bams filelist los primeros 10 son de argentina y los siguentes son de colorado

#________________________________________________________________

covar=read.table("", stringsAsFact=F) # leer la matriz

eig=eigen(covar, symm=TRUE) # Hacer el PCA
eig$val=eig$val/sum(eig$val) # Exportar las varianzas como una proporcion de la varianza total
PropVar=signif(eig$val, digits=3)*100 # HAcer un vector de las proporciones de varianzas como porcentajes con 3 cifras significativas

PC=as.data.frame(eig$vectors) # Tabla con los componentes principales
colnames(PC) <- gsub("V", "PC", colnames(PC)) # Cambiarle nombre a las columnas para que queden PC!, PC2, etc...
for(i in 1:length(colnames(PC))){colnames(PC)[i]=paste(colnames(PC)[i]," (",PropVar[i],"%)",sep="")} # Agregar los procentajes a los nombres de las columnas. De esto le sale una tabla con nombres de columna PC1(5%), PC2(3%), etc....

arg_cord=PC[1:5,]
arg_neco=PC[6:10,]
col=PC[11:18,]

plot(arg_cord[,1],arg_cord[,2],xlim=c(-0.3,0.4),ylim=c(-1,0.4),xlab="PC1 13.1%",ylab="PC2 6.95%",pch=19,col="orange")
points(arg_neco[,1],arg_neco[,2],pch=19,col="tomato1")
points(col[,1],col[,2],pch=19,col="blue")

legend(0,-0.4,legend=c("Argentina (Cordoba)","Argentina (Necochea)","USA (Colorado)"),pch=19,col=c("orange","tomato1","blue"))



#________________________________________________________________

#20a. NGSadmix k2 NO ZW

## http://www.popgen.dk/software/index.php/NgsAdmix
# modifications from scripts sent by Roberto Márquez

#________________________________________________________________

echo "
#!/bin/bash

#PBS -l nodes=1:ppn=8,feature=rhel7,walltime=10:00:00,pmem=16gb
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

/storage/work/dut374/bin/NGSadmix/NGSadmix -P 4 -likes /gpfs/group/dut374/default/swallows/angsd/GenLik_swallows_noWZ.beagle.gz -K 2 -outfiles /gpfs/group/dut374/default/swallows/angsd/AdmixK2_arg_col_noZW"  >> NGSadmix_swallows_noZW.pbs
qsub NGSadmix_swallows_noZW.pbs


#________________________________________________________________

#20b. NGSadmix plot K2 NO ZW

#________________________________________________________________




admix=t(as.matrix(read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/ngsadmix/AdmixK2_arg_col_noZW.qopt")))

barplot(admix, col=c("blue","orange"),space=0,lwd=0.5,xlab="Individuals",ylab="admixture")






#________________________________________________________________

#21a. Windowed analysis with 10kb again 10000 y 10000 para que sea mas limpio (non overlapping)

#________________________________________________________________

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst stats2 /gpfs/group/dut374/default/swallows/angsd/fst_arg_col_V2.fst.idx  -win 10000 -step 10000 > /gpfs/group/dut374/default/swallows/angsd/slidingwindow_swallows_arg_colo_10kb_non_overlapping.tsv


#________________________________________________________________

#16f. Mannhattan plot in R

#________________________________________________________________

#Argentina - Colorado

hiru <- read.table("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Desktop/swallows/fst/slidingwindow_swallows_arg_colo_10kb_non_overlapping.tsv",skip=1)

library(qqman)
colnames(hiru)=c("region","chromosome","window_center","Nsites","FST")

hiru$SNP=1:nrow(hiru)-1
hiru$ChrFix=as.numeric(as.factor(hiru$chromosome))

write.table(hiru,file="~/Dropbox/Mac (2)/Desktop/swallows/fst/sliding_withchr_order_2.tsv",sep="\t")

manhattan(hiru,chr="ChrFix",bp="window_center",p="FST",snp="SNP",logp=F,ylab="Fst",xlab="scaffold",cex=0.75)

### cual es el numero 38 sale como si fuera una inversion

find <- subset(hiru, ChrFix==38, select=c("chromosome","ChrFix"))

### segun ncbi es la cromosoma 22

##### para visualizar ese cromosoma uso



#________________________________________________________________

#21b. Windowed analysis in Z chromosome with 10kb again 10000 y 10000 para que sea mas limpio (non overlapping)

#________________________________________________________________

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS fst stats2 /gpfs/group/dut374/default/swallows/angsd/PBS_arg_east_west.fst.idx -win 10000 -step 10000 -r NC_053488.1> /gpfs/group/dut374/default/swallows/angsd/2023slidingwindow_swallows_PBS_arg_east_west.tsv

#________________________________________________________________

#16f. Mannhattan plot in R

#________________________________________________________________
#
hiru3pop <- read.table("~/Dropbox/Mac (2)/Desktop/swallows/fst/2023slidingwindow_swallows_PBS_arg_east_west.tsv",h=T)

library(qqman)

hiru3pop$SNP=1:nrow(hiru3pop)-1
hiru3pop$ChrFix=as.numeric(as.factor(hiru3pop$chr))



#colnames(hiru3pops)=c("region","chromosome","window_center","Nsites","FST")


### pbs de arg


manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS0",snp="SNP",logp=F,ylab="PBS(Argentina)",xlab="scaffold",cex=0.75,ylim=c(0,1))

#### pbs de east

manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS1",snp="SNP",logp=F,ylab="PBS(East)",xlab="scaffold",cex=0.75)

#### pbs ›west

manhattan(hiru3pop,chr="ChrFix",bp="midPos",p="PBS2",snp="SNP",logp=F,ylab="PBS(West)",xlab="scaffold",cex=0.75)










#________________________________________________________________

#Heterocigocity per individual paso 1

#________________________________________________________________



cd /gpfs/group/dut374/default/swallows/angsd/HET/
readpair_array=( $( find archivos -name "*.marked.bam" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.marked.bam//')
sample=$(basename $i)
echo "

#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=25:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default


# Go to the correct place


cd $PBS_O_WORKDIR
/storage/work/dut374/bin/angsd_rhel7/angsd -i /gpfs/group/dut374/default/swallows/angsd/HET/${sample}.marked.bam -anc /gpfs/group/dut374/default/swallows/indexHiru/HIRU.fna -out /gpfs/group/dut374/default/swallows/angsd/$sample.heter -dosaf 1 -P 20 -gl 1" > $sample.pbs
qsub $sample.pbs
done




#________________________________________________________________

#Heterocigocity per individual paso 2

#________________________________________________________________



cd /gpfs/group/dut374/default/swallows/angsd/HET/
readpair_array=( $( find archivos -name "*.marked.bam" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.marked.bam//')
sample=$(basename $i)
echo "

#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=5:00:00,pmem=48gb
#PBS -j oe
#PBS -A wff3_a_g_hc_default


# Go to the correct place


cd $PBS_O_WORKDIR

/storage/work/dut374/bin/angsd_rhel7/misc/realSFS /gpfs/group/dut374/default/swallows/angsd/$sample.heter.saf.idx  -P 20 > /gpfs/group/dut374/default/swallows/angsd/HET/$sample.ml" > $sample.het.pbs
qsub $sample.het.pbs
done







scp -r vmg5263@submit.aci.ics.psu.edu:/gpfs/group/dut374/default/swallows/angsd/HET/mls /Users/valentinagomezbahamon/Dropbox/Mac\ \(2\)/Documents/swallows/Heterocigocity/.

#in R


a<-scan("est.ml")
a[2]/sum(a)
#and boxplot


#per year

arg <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Heterocigocity/arg_year.csv")
west <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Heterocigocity/mvz_year.csv")
col<- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Heterocigocity/col_year.csv")
east <- read.csv("~/Dropbox/Mac (2)/Documents/swallows/Heterocigocity/east_NA_year.csv")


plot(east$Year,east$Heterocigosity, pch=19,cex=1.2,col=rgb(0,1,0.5,0.6),xlim=c(1996,2021),ylim=c(0.00001,0.00022),xlab="Sampling year",ylab="Heterocigosity")


points(col$Year,col$Heterocigosity,pch=19,cex=1.2,col=rgb(0.1,0.1,0.9,0.6))

points(west$Year,west$Heterocigosity,pch=19,col=rgb(0.5,0.1,0.9,0.6),cex=1.2)
points(arg$Year,arg$Heterocigosity,pch=19,col=rgb(1,0.1,0,0.6),cex=1.2)
legend(1996,0.00007,legend=c("Argentina","Colorado","Western NA","Eastern NA"),col=c(rgb(1,0.1,0,0.6),rgb(0.1,0.1,0.9,0.6),rgb(0.5,0.1,0.9,0.6),rgb(0,1,0.5,0.6)),pch=19,cex=1.2)
 

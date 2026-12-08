#________________________________________________________________

#12a. Bowtie2 align to reference genome 0:16
#Estos los corro con bash en vez de qsub
#le subí al tiempo porque hubp uno que no termino y uno que llego justo al borde. paso de 25:00:00 a 35:00:00

#________________________________________________________________


cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]:0:16}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo $sample
echo "#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=25:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place
cd $PBS_O_WORKDIR

/storage/work/dut374/bin/bowtie2-2.3.5.1/bowtie2 -p 1 --very-sensitive-local --local -N 0 --phred33 -x /gpfs/group/dut374/default/swallows/indexHiru/HIRU --rg-id $sample --rg SM:$sample -1 /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.pair1.truncated.gz -2 /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.pair2.truncated.gz -U /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.collapsed.gz -X 350 -S /gpfs/group/dut374/default/swallows/BAM2023/$sample.sam >& /gpfs/group/dut374/default/swallows/BAM2023/bowtie.$sample.log" > $sample.pbs
qsub $sample.pbs
done


#________________________________________________________________

#12b. Bowtie2 align to reference genome 17:32
#Estos los corro con bash en vez de qsub
#le subí al tiempo porque hubp uno que no termino y uno que llego justo al borde. paso de 25:00:00 a 35:00:00

#________________________________________________________________

cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]:17:32}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo $sample
echo "#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=35:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place
cd $PBS_O_WORKDIR

/storage/work/dut374/bin/bowtie2-2.3.5.1/bowtie2 -p 1 --very-sensitive-local --local -N 0 --phred33 -x /gpfs/group/dut374/default/swallows/indexHiru/HIRU --rg-id $sample --rg SM:$sample -1 /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.pair1.truncated.gz -2 /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.pair2.truncated.gz -U /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/${sample}.fastq.gz.collapsed.gz -X 350 -S /gpfs/group/dut374/default/swallows/BAM2023/$sample.sam >& /gpfs/group/dut374/default/swallows/BAM2023/bowtie.$sample.log" > $sample.pbs
qsub $sample.pbs
done

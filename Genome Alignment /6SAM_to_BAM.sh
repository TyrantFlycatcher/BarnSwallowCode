#________________________________________________________________

#13a. SAM a BAM (borrar SAMs después. Bam es una version comprimida de SAM que son gigantes) 0:16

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

module load gcc/8.3.1 samtools/1.5

samtools view -bS /gpfs/group/dut374/default/swallows/BAM2023/$sample.sam > /gpfs/group/dut374/default/swallows/BAM2023/$sample.bam" > $sample.bam.pbs
qsub $sample.bam.pbs
done

#________________________________________________________________

#13b. SAM a BAM (borrar SAMs después. Bam es una version comprimida de SAM que son gigantes) 17:32

#________________________________________________________________


cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]:17:32}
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

module load gcc/8.3.1 samtools/1.5

samtools view -bS /gpfs/group/dut374/default/swallows/BAM2023/$sample.sam > /gpfs/group/dut374/default/swallows/BAM2023/$sample.bam" > $sample.bam.pbs
qsub $sample.bam.pbs
done


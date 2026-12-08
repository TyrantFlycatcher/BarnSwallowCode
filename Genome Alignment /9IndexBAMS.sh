#________________________________________________________________

#16. Index BAMs
#________________________________________________________________

cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo "
#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=5:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

cd $PBS_O_WORKDIR

module load gcc/8.3.1 samtools/1.5

samtools index /gpfs/group/dut374/default/swallows/BAM2023/$sample.marked.bam /gpfs/group/dut374/default/swallows/BAM2023/$sample.marked.bai" > $sample.index.pbs
qsub $sample.index.pbs
done


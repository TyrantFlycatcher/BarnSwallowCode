#________________________________________________________________

#15a. MARK-- Mark PCR duplicates. This is a small percentage of overall reads, but best practice to mark and mask) ##note that I'm running this on the high memory allocation.
    ############# wff3_a_g_hc_default y especificar pmem=48gb
    #0:16
#________________________________________________________________


cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]:0:16}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo "

#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=5:00:00,pmem=48gb
#PBS -j oe
#PBS -A wff3_a_g_hc_default


# Go to the correct place

cd $PBS_O_WORKDIR

java -Xmx48g -jar /storage/work/dut374/bin/picard_tools_2.20.8/picard.jar MarkDuplicates INPUT=/gpfs/group/dut374/default/swallows/BAM2023/$sample.bam OUTPUT=/gpfs/group/dut374/default/swallows/BAM2023/$sample.marked.bam METRICS_FILE=/gpfs/group/dut374/default/swallows/BAM2023/$sample.metrics.txt MAX_FILE_HANDLES_FOR_READ_ENDS_MAP=80000" > $sample.marked.pbs
qsub $sample.marked.pbs
done


#________________________________________________________________

#15b. MARK-- Mark PCR duplicates. This is a small percentage of overall reads, but best practice to mark and mask) ##note that I'm running this on the high memory allocation.
    ############# wff3_a_g_hc_default y especificar pmem=48gb
    #17:32
#________________________________________________________________


cd /gpfs/group/dut374/default/swallows/June2023/trim_2023/
readpair_array=( $( find collapsed -name "*.fastq.gz.collapsed.gz" ))
for j in ${readpair_array[@]:17:32}
do
i=$( echo $j | sed 's/.fastq.gz.collapsed.gz//')
sample=$(basename $i)
echo "

#!/bin/bash

#PBS -l nodes=1:ppn=1,walltime=5:00:00,pmem=48gb
#PBS -j oe
#PBS -A wff3_a_g_hc_default


# Go to the correct place

cd $PBS_O_WORKDIR

java -Xmx48g -jar /storage/work/dut374/bin/picard_tools_2.20.8/picard.jar MarkDuplicates INPUT=/gpfs/group/dut374/default/swallows/BAM2023/$sample.bam OUTPUT=/gpfs/group/dut374/default/swallows/BAM2023/$sample.marked.bam METRICS_FILE=/gpfs/group/dut374/default/swallows/BAM2023/$sample.metrics.txt MAX_FILE_HANDLES_FOR_READ_ENDS_MAP=80000" > $sample.marked.pbs
qsub $sample.marked.pbs
done


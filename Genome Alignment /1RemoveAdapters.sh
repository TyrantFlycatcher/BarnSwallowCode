#________________________________________________________________

#6. copiar los fasta.gz en una nueva carpeta con las secuencias de hirundo que voy a analizar
#7. Sacar undetermined (secuencias que no mapiaron a ningún read)
#8. Remover adaptadores

#________________________________________________________________



#!/bin/bash

#PBS -l nodes=1:ppn=4,walltime=25:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR


for gfile in /gpfs/group/dut374/default/swallows/June2023/*_R1_001.fastq.gz;
    do /storage/work/dut374/bin/adapterremoval-2.1.7/build/AdapterRemoval --file1 $gfile --file2 ${gfile/_R1_001.fastq.gz/_R2_001.fastq.gz} --collapse --trimns --minlength 20 --qualitybase 33 --basename /gpfs/group/dut374/default/swallows/June2023/trim_2023/${gfile##*/} --threads 4
done


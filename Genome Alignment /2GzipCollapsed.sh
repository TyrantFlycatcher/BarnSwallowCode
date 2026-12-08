#________________________________________________________________
# El genoma ya esta indexado. La carpeta collapsed la hice antes y pasé todos los archivos y despues los gzipie

#9. Gzip collapsed files

#________________________________________________________________

#!/bin/bash

#PBS -l nodes=1:ppn=4,walltime=25:00:00
#PBS -j oe
#PBS -A dut374_c_g_sc_default

# Go to the correct place

cd $PBS_O_WORKDIR

gzip /gpfs/group/dut374/default/swallows/June2023/trim_2023/collapsed/*.fastq.gz.collapsed
 
done

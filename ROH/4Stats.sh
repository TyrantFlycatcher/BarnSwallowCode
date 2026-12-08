#________________________________________________________________
#
#Stats
#index
#________________________________________________________________
#

#!/bin/bash
#SBATCH --account=zps5164_sc
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH -o output_stats
#SBATCH --time=10:00:00
#SBATCH --mem=50gb
# Go to the correct place
cd $SLURM_SUBMIT_DIR
/storage/group/zps5164/default/bin/bcftools stats /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.vcf.gz > /storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.txt

scp vmg5263@submit.hpc.psu.edu:/storage/group/zps5164/default/shared/swifts/ROH2024/Hirundo_Argentina_NorthAmerica.txt .


dp <- read.csv("/Users/valentinagomezbahamon/Dropbox/Mac (2)/Documents/swallows/Stats/Hiru_arg_na.csv")
plot(dp$bin[-nrow(dp)],dp$fraction.of.sites[-nrow(dp)])
plot(dp$bin[-nrow(dp)],cumsum(dp$fraction.of.sites[-nrow(dp)]))
cums=cumsum(dp$fraction.of.sites[-nrow(dp)])
five_pct=max(which(cums<5))
ninetyfive_pct=min(which(cums>95))

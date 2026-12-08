#!/bin/bash
#SBATCH --account=gomezbahamonlab
#SBATCH --partition=normal_q
#SBATCH --job-name=GenMap   
#SBATCH --nodes=1               
#SBATCH --cpus-per-task=12      
#SBATCH --mem=100G                 
#SBATCH --time=2-00:00:00 
#SBATCH --output=GenMap.log
#SBATCH --mail-type=end         
#SBATCH --mail-user=jtsummers@vt.edu

# This scrip creates a BED file of mappable regions using genmap
# This script is based on code from Faye Romero
# Jeremy Summers, Nov 2025, Virginia Tech

# set current directory
cd /projects/gomezbahamonlab/swallowsAddition

# activate conda environment
module load Miniforge3

source activate ~/GEMenv

# set path to genmap and reference genome
genmapPath='/home/jtsummers/GEMenv/bin/genmap'
refGENOME='/projects/gomezbahamonlab/swallows/indexHiru/'
outDIR='genome_mappability/mappabilityOutput'

###############################################################################
######################## Index reference genome ###############################
###############################################################################

${genmapPath} index -F ${refGENOME}/HIRU.fna -I ${outDIR}/index

###############################################################################
######################## Compute mappability ##################################
###############################################################################

echo "${date}...........getting mappability for kmer 100........"

${genmapPath} map -K 100 -E 2 -I ${outDIR}/index -O ${outDIR} -t -w -bg
 
echo "${date}...........done........"
 
conda deactivate
#!/usr/bin/env bash
#SBATCH --export=NONE
#SBATCH --nodes=1 
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=24         
#SBATCH --partition=uri-cpu
#SBATCH --no-requeue
#SBATCH --mem=100GB                
#SBATCH -t 48:00:00                
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH -o slurm-%j.out
#SBATCH -e slurm-%j.error
#SBATCH -D /scratch4/workspace/jillashey_uri_edu-Ptua_genome

module load python/3.9.19

# python script from https://github.com/Gaius-Augustus/BRAKER/blob/utr_from_stringtie/scripts/stringtie2utr.py 

# Activate virtual env 
source /scratch4/workspace/jillashey_uri_edu-Ptua_genome/utr_env/bin/activate

echo "UTR annotation starting" $(date)

python stringtie2utr.py -g braker3_output/braker.gtf -s braker3_output/GeneMark-ETP/rnaseq/stringtie/transcripts_merged.gff -o braker3_output/braker_with_utrs.gtf

echo "UTR annotation complete" $(date)

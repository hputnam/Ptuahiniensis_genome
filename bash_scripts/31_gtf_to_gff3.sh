#!/usr/bin/env bash
#SBATCH --export=NONE
#SBATCH --nodes=1 
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --partition=uri-cpu
#SBATCH --no-requeue
#SBATCH --mem=100GB                
#SBATCH -t 12:00:00                
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH -o slurm-%j.out
#SBATCH -e slurm-%j.error
#SBATCH -D /scratch4/workspace/jillashey_uri_edu-Ptua_genome

cd /scratch4/workspace/jillashey_uri_edu-Ptua_genome/braker3_output

# Load modules 
module load gffread/0.12.7

echo "Starting gtf to gff3 conversion" $(date)

gffread braker_with_utrs.gtf -g /scratch4/workspace/jillashey_uri_edu-Ptua_genome/ptua_softmasked/Pocillopora_tuahiniensis_genome_v1.0.fasta.masked -o braker_with_utrs.gff3

gffread braker.gtf -g /scratch4/workspace/jillashey_uri_edu-Ptua_genome/ptua_softmasked/Pocillopora_tuahiniensis_genome_v1.0.fasta.masked -o braker.gff3

echo "gtf to gff3 conversion complete" $(date)

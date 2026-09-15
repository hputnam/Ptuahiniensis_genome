#!/usr/bin/env bash
#SBATCH --export=NONE
#SBATCH --nodes=1 --ntasks-per-node=2
#SBATCH --partition=uri-cpu
#SBATCH --no-requeue
#SBATCH --mem=100GB
#SBATCH -t 100:00:00
#SBATCH --mail-type=BEGIN,END,FAIL #email you when job starts, stops and/or fails
#SBATCH -o slurm-%j.out
#SBATCH -e slurm-%j.error
#SBATCH -D /scratch4/workspace/jillashey_uri_edu-Ptua_genome

module load uri/main
module load seqtk/1.4-GCC-12.3.0

cd /scratch4/workspace/jillashey_uri_edu-Ptua_genome

# Filter for mito hits >1000 bit score 
awk '$NF > 1000' mito_contaminant_hits.txt > mito_contaminant_hits_bit1000.txt

# Make a list of reads to remove 
awk '{print $1}' mito_contaminant_hits_bit1000.txt | sort -u > reads_to_remove.txt

echo "Make list of all reads and remove contam reads" $(date)
grep "^>" Ptua_primary_cleaned_contam.fasta | sed 's/^>//' > Ptua_fasta_reads.txt
grep -v -F -f reads_to_remove.txt Ptua_fasta_reads.txt > filtered_reads.txt

echo "Filtering hifi reads that passed contamination filtering" $(date)

seqtk subseq Ptua_primary_cleaned_contam.fasta filtered_reads.txt > Ptua_primary_cleaned_contam_filt.fasta

echo "Filtering complete!" $(date)

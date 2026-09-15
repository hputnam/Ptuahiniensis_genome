#!/usr/bin/env bash
#SBATCH --export=ALL
#SBATCH --ntasks=1 --cpus-per-task=24
#SBATCH --partition=uri-cpu,cpu,cpu-preempt
#SBATCH --no-requeue
#SBATCH --mem=200GB
#SBATCH -t 48:00:00
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH -o slurm-%j.out
#SBATCH -e slurm-%j.error
#SBATCH -D /scratch4/workspace/jillashey_uri_edu-Ptua_genome

module load conda/latest
conda activate /work/pi_hputnam_uri_edu/conda/envs/funannotate

cd /scratch4/workspace/jillashey_uri_edu-Ptua_genome

# Explicitly export DB location for goatools and internal python scripts
export FUNANNOTATE_DB=/scratch4/workspace/jillashey_uri_edu-Ptua_genome/funannotate_db

# Clear intermediate files 
rm -rf functional_annotation/funannotate_out

echo "Merging functional annotations" $(date)
funannotate annotate \
  --gff braker3_output/braker_strict.gff3 \
  --fasta ptua_softmasked/Pocillopora_tuahiniensis_genome_v1.0.fasta.masked \
  -s "Pocillopora tuahiniensis" \
  --busco_db /scratch4/workspace/jillashey_uri_edu-Ptua_genome/funannotate_db/metazoa \
  -d /scratch4/workspace/jillashey_uri_edu-Ptua_genome/funannotate_db \
  --eggnog functional_annotation/eggnog/ptua_eggnog.emapper.annotations \
  --iprscan functional_annotation/interproscan/ptua_interpro.xml \
  -o functional_annotation/funannotate_out \
  --header_length 60 \
  --cpus 24

echo "Merge complete" $(date)

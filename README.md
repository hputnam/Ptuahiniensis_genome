## Assembly and annotation of the genome for *Pocillopora tuahiniensis* 

### Workflow 

The following workflow was used to assemble and annotate the *Pocillopora tuahiniensis* genome. 

### [`01_checksums.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/01_checksums.sh)

Run a checksum on the raw data to ensure it downloaded to the remote server properly. 

### [`02_check_bam.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/02_check_bam.sh)

Check that file is intact and headers are present.

### [`03_convert_bam2fastq.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/03_convert_bam2fastq.sh)

Convert the raw BAM file to a fastq file. 

### [`04_convert_fastq_fasta.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/04_convert_fastq_fasta.sh)

Using [seqtk](https://github.com/lh3/seqtk), convert the fastq to a fasta file and summarize raw read lengths.

### [`05_kmercount_jellyfish.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/05_kmercount_jellyfish.sh)

Count the k-mers of the raw fastq file using [Jellyfish](https://github.com/gmarcais/jellyfish) and [Genomescope](https://github.com/schatzlab/genomescope).

### [`06_mito_assemble.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/06_mito_assemble.sh)

Assemble the mitochondrial genome using [MitoHiFi](https://github.com/marcelauliano/MitoHiFi). For the Ptua genome, we used the P. damicornis [mitochondrial genome](https://www.ncbi.nlm.nih.gov/nuccore/EF526302) as a reference. 

### [`07_hifiasm.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/07_hifiasm.sh)

Assemble genome using [hifiasm](https://github.com/chhylp123/hifiasm). 

### [`08_fcs_gx_screen.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/08_fcs_gx_screen.sh)

Screen genome for contamination (symbiont and bacterial sequences) with the NCBI tool [FCS-GX](https://github.com/ncbi/fcs-gx). 

### [`09_fcs_gx_clean.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/09_fcs_gx_clean.sh)

Remove contaminants (symbiont and bacterial sequences) from genome with [FCS-GX](https://github.com/ncbi/fcs-gx). 

### [`10_blast_mito.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/10_blast_mito.sh)

Compare mitochondrial genome to nuclear genome via [BLAST](https://blast.ncbi.nlm.nih.gov/Blast.cgi) and remove any contaminant mitochondrial reads. 

### [`11_filter_mito.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/11_filter_mito.sh)

Remove any mitochondrial contamination from the nuclear genome with [seqtk](https://github.com/lh3/seqtk). 

### [`12_ntlinks.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/12_ntlinks.sh)

Further scaffold the cleaned and assembled genome using [ntlinks](https://github.com/BirolLab/ntLink). 

### [`13_racon_polish.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/13_racon_polish.sh)

Align raw reads to assembled genome with [minimap2](https://github.com/lh3/minimap2) and use the mapped reads to further polish the genome with [racon](https://github.com/isovic/racon). 

### [`14_clean_sort_genome.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/14_clean_sort_genome.sh)

Clean (i.e., remove duplicates and contigs shorter than 500 bp) and sort genome reads with [funannotate](https://funannotate.readthedocs.io/en/latest/prepare.html). 

### [`15_rename_genome.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/15_rename_genome.sh)

Rename genome and scaffolds so that the genome is now named `Pocillopora_tuahiniensis_genome_v1.0.fasta` and the scaffolds are named `Pocillopora_tuahiniensis_scaffold1`, 2, 3, etc. This [file](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/output/assembly/final/scaffold_name_map.txt) has the original scaffold names along with the renamed scaffolds. 

### [`16_quast.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/16_quast.sh)

Evaluate the genome assembly quality with [Quast](https://github.com/ablab/quast). 

### [`17_busco.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/17_busco.sh)

Assess the completeness of the genome with [BUSCO](https://busco.ezlab.org/) and the metazoan database (`metazoa_odb10`).

### [`18_repeatmodeler.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/18_repeatmodeler.sh)

Create a repetitive library from the assembled genome with [RepeatModeler](https://github.com/Dfam-consortium/RepeatModeler). 

### [`19_repeatmasker.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/19_repeatmasker.sh)

Soft-mask the repeats in the genome using [RepeatMasker](https://github.com/Dfam-consortium/RepeatMasker).

### [`20_pull_braker.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/20_pull_braker.sh)

Install [BRAKER3](https://github.com/Gaius-Augustus/BRAKER) (there are a lot of dependencies). Braker documentation recommends using the provided braker [docker container](https://hub.docker.com/r/teambraker/braker3) for installation. BRAKER3 will be used to structurally annotate the genome. 

### [`21_rnaseq_qc.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/21_rnaseq_qc.sh)

This was done by Sam White on the UW server. His original code can be found [here](https://github.com/urol-e5/timeseries_molecular/blob/841df3e396b9ceaa1cdd26b3743b8439cffc1405/F-Ptua/code/00.00-F-Ptua-RNAseq-reads-FastQC-MultiQC.md). The bash script here is copied from his original code. 

QC raw Ptua RNA-seq data using [FastQC](https://github.com/s-andrews/fastqc) and [MultiQC](https://github.com/multiqc/multiqc).

### [`22_rnaseq_trim.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/22_rnaseq_trim.sh)

This was done by Sam White on the UW server. His original code can be found [here](https://github.com/urol-e5/timeseries_molecular/blob/841df3e396b9ceaa1cdd26b3743b8439cffc1405/F-Ptua/code/01.00-F-Ptua-RNAseq-trimming-fastp-FastQC-MultiQC.md). The bash script here is copied from his original code. 

Trim RNA-seq data using [fastp](https://github.com/opengene/fastp) and QC trimmed data with [FastQC](https://github.com/s-andrews/fastqc) and [MultiQC](https://github.com/multiqc/multiqc).

### [`23_rnaseq_trinity_pasa.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/23_rnaseq_trinity_pasa.sh)

This was done by Sam White on the UW server. His original code can be found [here](https://github.com/urol-e5/timeseries_molecular/blob/841df3e396b9ceaa1cdd26b3743b8439cffc1405/F-Ptua/code/00.30-F-Ptua-transcriptome-assembly-Trinity.md). The bash script here is copied from his original code. 

Assemble a de-novo transcriptome using the Ptua RNA-seq data with [Trinity](https://github.com/trinityrnaseq/trinityrnaseq/wiki). Perform structural and functional predictions of the assembled transcriptome using [PASA](https://github.com/PASApipeline/PASApipeline/tree/master). Obtain the protein fasta produced by this for braker3 training below.  

### [`24_proteins_for_braker3.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/24_proteins_for_braker3.sh) 

Obtain protein sequences for braker training. Braker uses protein sequences from closely and distantly related species. For this genome, I used sequences from: 

- [Pocillopora damicornis](http://pdam.reefgenomics.org/download/pdam_proteins.fasta.gz)
- [Pocillopora verrucosa](http://pver.reefgenomics.org/download/Pver_proteins_names_v1.0.faa.gz)
- [Pocillopora acuta](http://cyanophora.rutgers.edu/Pocillopora_acuta/Pocillopora_acuta_HIv2.genes.pep.faa.gz)
- [Pocillopora meandrina](http://cyanophora.rutgers.edu/Pocillopora_acuta/Pocillopora_meandrina_HIv1.genes.pep.faa.gz)
- Protein sequences generated by Trinity and PASA from the Pocillopora tuahinensis transcriptome (see above)
- [Metazoan proteins from OrthoDB](https://bioinf.uni-greifswald.de/bioinf/partitioned_odb12/Metazoa.fa.gz), as recommended by braker documentation 

### [`25_rnaseq_for_braker3.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/25_rnaseq_for_braker3.sh)

Obtain the trimmed RNAseq reads for braker training. 

### [`26_hisat2.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/26_hisat2.sh)

Align the trimmed RNAseq reads to the newly assembled Ptua genome with [Hisat2](https://github.com/DaehwanKimLab/hisat2). Braker needs BAM files that are aligned to the genome it is annotating to run. 

### [`27_braker3.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/27_braker3.sh)

Run [BRAKER3](https://github.com/Gaius-Augustus/BRAKER) with protein sequences and merged BAM file from RNAseq reads as evidence. 

### [`28_UTR_annotation.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/28_UTR_annotation.sh)

Using the BRAKER3 script [stringtie2utr.py](https://github.com/Gaius-Augustus/BRAKER/blob/master/scripts/stringtie2utr.py), annotate the 5' and 3' UTRs in the genome. 

### [`29_trnascan.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/29_trnascan.sh)

Identify tRNAs in the assembled genome with [tRNAscan-SE](https://github.com/UCSC-LoweLab/tRNAscan-SE). This can be run while braker3 is also running. 

### [`30_barrnap.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/30_barrnap.sh)

Identify rRNAs in the assembled genome with [barrnap](https://github.com/tseemann/barrnap). This can be run while braker3 is also running. 

### [`31_gtf_to_gff3.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/31_gtf_to_gff3.sh)

Convert GTFs to GFFs with [gffread](https://github.com/gpertea/gffread). 

### [`32_eggnog.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/32_eggnog.sh)

Use [eggnog](https://github.com/eggnogdb/eggnog-mapper) to perform functional annotation on the predicted proteins.

### [`33_interproscan.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/33_interproscan.sh)

Use [InterProScan](https://github.com/ebi-pf-team/interproscan) to perform functional annotation on the predicted proteins.

### [`34_funannotate_annotate.sh`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/34_funannotate_annotate.sh)

Using [funannotate annotate](https://funannotate.readthedocs.io/en/latest/annotate.html), merge the eggnog and interproscan annotation results into one file. This will also add Uniprot/Swissprot annotations. 

#### Note on NCBI genome upload

When uploading the genome to NCBI, it will undergo a series of internal contamination and adapter checks. If NCBI detects errors, it will stop the upload, send it back to be fixed, and provide a file of specific locations of the contamination. For this genome, there was a lot of internal adapter contamination. If this happens during assembly, run [`split_all_adapters.py`](https://github.com/hputnam/Ptuahiniensis_genome/blob/main/bash_scripts/split_all_adapters.py) with the NCBI contaminant file and the assembled genome after step 11. For more information, see NCBI's genome [instructions](https://www.ncbi.nlm.nih.gov/genbank/submit/). 

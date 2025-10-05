#!/bin/bash

# Perform quality control and trimming of raw Illumina FASTQ data.
fastp -i pig_T2T_raw_1.fq.gz -I pig_T2T_raw_2.fq.gz -o pig_T2T.clean.r1.fastq -O pig_T2T.clean.r2.fastq --thread 15 -n 0 -f 5 -F 5 -t 5 -T 5

# Align Illumina reads to the assembly and sort the output.
bwa mem -t 20 -M -k 32 hy.finallypolish.fasta pig_T2T.clean.r1.fastq.gz pig_T2T.clean.r2.fastq.gz | samtools view --threads 5 -bS | samtools sort --threads 5 -m 10G -o pig_T2T.sort.bam

# Create genomic windows for coverage calculation.
bedtools makewindows -g chr.len -w 200000 -s 200000 > ref.bed
awk '{s++;print$1"\t"$2+1"\t"$3}' ref.bed > ref.new.bed

# Calculate sequencing depth and coverage across the defined windows.
bamdst -p ref.new.bed -o ${outdir} ${bam}

# Generate detailed alignment statistics from the BAM file.
samtools stats -d --threads 10 pig_T2T.sort.bam > pig_T2T.ngs.stat

# Generate a simple summary of alignment statistics.
samtools flagstat --threads 10 pig_T2T.sort.bam > pig_T2T.ngs.flagstat
#!/bin/bash

# Create a file-of-filenames (fofn) for input BAM files.
realpath *.ccs.bam > input.fofn

# Align PacBio HiFi reads to the T2T genome assembly.
pbmm2 align --num-threads 24 --preset CCS --sample pig --log-level INFO --sort --unmapped pig_T2T.fasta input.fofn pig_T2T.align.bam

# Create genomic windows for coverage calculation.
bedtools makewindows -g chr.len -w 200000 -s 200000 > ref.bed
awk '{s++;print$1"\t"$2+1"\t"$3}' ref.bed > ref.new.bed

# Calculate sequencing depth and coverage across the defined windows.
bamdst -p ref.new.bed -o ${outdir} ${bam}

# Generate detailed alignment statistics from the BAM file.
samtools stats -d --threads 10 pig_T2T.align.bam > pig_T2T.hifi.stat

# Generate a simple summary of alignment statistics.
samtools flagstat --threads 10 pig_T2T.align.bam > pig_T2T.hifi.flagstat
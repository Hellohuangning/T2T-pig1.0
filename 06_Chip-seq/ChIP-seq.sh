#!/bin/bash

# Align paired-end ChIP-seq reads to the reference genome.
bowtie2 -p 20 --very-sensitive --no-mixed --no-discordant -k 10 -x pig_T2T.fasta -1 all.CENP.R1.fq.gz -2 all.CENP.R2.fq.gz | samtools sort -O bam -@ 10 -o - > pig.CENP.bam

# Create 10kb non-overlapping genomic windows.
bedtools makewindows -g chr.len -w 10000 -s 10000 > ref.bed

# Adjust coordinates to be 1-based for downstream tools.
awk '{s++;print$1"\t"$2+1"\t"$3}' ref.bed > ref.new.bed

# Calculate read coverage across the defined windows.
bamdst -p ref.new.bed -o ${outdir} ${bam}
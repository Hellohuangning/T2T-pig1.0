#!/bin/bash

# Align ONT reads to the assembly and sort the output.
minimap2 -K 200M --secondary=no -t 20 -ax map-ont pig_T2T.fasta ONT.fq.gz | samtools view --threads 10 -T pig_T2T.fasta -bS | samtools sort --threads 8 -m 1G -o ONT.sort.bam

# Index the sorted BAM file for fast access.
samtools index -@ 10 ONT.sort.bam

# Create genomic windows for coverage calculation.
bedtools makewindows -g chr.len -w 200000 -s 200000 > ref.bed
awk '{s++;print$1"\t"$2+1"\t"$3}' ref.bed > ref.new.bed

# Calculate sequencing depth and coverage across the defined windows.
bamdst -p ref.new.bed -o ${outdir} ${bam}

# Generate detailed alignment statistics from the BAM file.
samtools stats -d --threads 10 ONT.sort.bam > pig.ont.stat

# Generate a simple summary of alignment statistics.
samtools flagstat --threads 10 ONT.sort.bam > pig.ont.flagstat
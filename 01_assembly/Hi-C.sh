#!/bin/bash

# Perform quality control and trimming of raw FASTQ data.
fastp -i pig.R1.fq.gz -I pig.R2.fq.gz -o pig.clean_R1.fq.gz -O pig.clean_R2.fq.gz -R pig -h pig.QC.html -j pig.QC.json -s 40 -w 4

# Align reads to the reference contigs using bowtie2.
bowtie2 --very-sensitive -L 30 --score-min L,-0.6,-0.2 --end-to-end --reorder --phred33-quals -p 4 --no-sq --un trim/0005.pig.R2.unmap.fastq --rg-id BMG --rg SM:0005.pig.R2 -x /hi-c/midfile/pig.Contig.fasta -U /hi-c/01_QC/0005.pig.clean_R2.fq.gz | samtools view -F 4 -@ 2 -t /hi-c/midfile/pig.Contig.fasta.fai -bS - > tmp/0005.pig.R2.bam

# Merge read1 and read2 alignments from SAM/BAM files.
mergeSAM.py -q 0 -t -v -f 0007.pig.R1.Merge.sort.bam -r 0007.pig.R2.Merge.sort.bam -o 0007.pig.paired.sort.bam

# Build Hi-C contact matrix from mapped reads.
mapped_2hic_fragments.py -f pig.Contig.dpnii.bed -r 0001.pig.paired.sort.bam -v -S -t 100 -m 100000000 -s 100 -l 700 -a -o .

# Cluster and order contigs into scaffolds.
Lachesis pig.ini
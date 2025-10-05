#!/bin/bash

# Perform quality control and trimming of raw Hi-C FASTQ data.
fastp -i HIC.r1.fq.gz -I HIC.r2.fq.gz -o HIC.clean.r1.fq.gz -O HIC.clean.r2.fq.gz --thread 15 -n 0 -f 6 -F 6 -t 4 -T 4

# Assemble haplotypes using Hi-C reads for phasing.
hifiasm -o LYB -t 20 --h1 HIC.clean.r1.fq.gz --h2 HIC.clean.r2.fq.gz --ul all.cns.fa hifi.ccs.fa
#!/bin/bash

# Build k-mer databases from Illumina reads using Meryl.
for i in r1 r2; do
    meryl k=21 threads=15 memory=100g count output read${i}.meryl pig.clean.${i}.fastq.gz
done

# Combine k-mer databases from both read pairs.
meryl union-sum output pig.k21.meryl read*.meryl

# Evaluate assembly quality using the k-mer database with Merqury.
merqury.sh pig.k21.meryl pig_T2T.fasta hy
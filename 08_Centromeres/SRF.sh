#!/bin/bash

# Create a temporary directory for intermediate files.
mkdir -p tmp_dir

# Count k-mers from HiFi reads and filter for high-frequency k-mers.
kmc -fa -k151 -t16 -ci100 -cs100000 @hifi.fofn count.kmc tmp_dir

# Dump the k-mer counts to a text file.
kmc_dump count.kmc count.txt

# Assemble high-frequency k-mers into satellite DNA contigs.
srf -p prefix count.txt > srf.fa

# Align the assembled satellite contigs back to the main genome assembly.
minimap2 -c -N 1000000 -f 1000 -r 100,100 -t 20 <(minimap2/k8-Linux srfutils.js enlong srf.fa) hy.finallypolish.fasta > srf-aln.paf

# Convert the PAF alignment file to BED format, filtering for non-overlapping regions.
minimap2/k8-Linux srfutils.js paf2bed srf-aln.paf > srf-aln.bed

# Calculate the genomic abundance of each assembled satellite contig.
minimap2/k8-Linux srfutils.js bed2abun srf-aln.bed > srf-aln.len
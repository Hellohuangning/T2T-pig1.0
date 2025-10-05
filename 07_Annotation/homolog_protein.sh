#!/bin/bash

# Define the target genome FASTA file.
lyb=$1
# Define the reference (homology) genome FASTA file.
ref=$2
# Define the gene annotation GFF file for the reference genome.
gff=$3
# Define the output directory.
outdir=$4

# Predict genes using homology-based evidence with GeMoMa.
/home/01.Software/GeMoMa-1.9/share/gemoma-1.9-0/pipeline.sh mmseq $lyb $gff $ref 30 $outdir
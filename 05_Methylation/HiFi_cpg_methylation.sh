#!/bin/bash

# Create a file-of-filenames (fofn) for input PacBio CCS BAM files.
realpath *.ccs.bam > input.fofn

# Align PacBio HiFi reads to the reference genome.
pbmm2 align --num-threads 24 --preset CCS --sample pig --log-level INFO --sort --unmapped pig_T2T.fasta input.fofn pig.align.bam

# Call CpG methylation modifications from the aligned BAM file.
pb-CpG-tools-v2.3.1-x86_64-unknown-linux-gnu/bin/aligned_bam_to_cpg_scores \
    --bam pig.align.bam \
    --ref pig_T2T.fasta \
    --output-prefix pig \
    --model pb-CpG-tools-v2.3.1-x86_64-unknown-linux-gnu/models/pileup_calling_model.v1.tflite \
    --threads 24 \
    --min-mapq 10
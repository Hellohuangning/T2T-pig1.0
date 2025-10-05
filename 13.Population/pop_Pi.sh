#!/bin/bash

# Calculate nucleotide diversity (Pi) in sliding windows to detect selective sweeps
vcftools --gzvcf snp.finally_filter.vcf.gz --keep pop1.list --window-pi 50000 --window-pi-step 10000 --out pop1_diversity
vcftools --gzvcf snp.finally_filter.vcf.gz --keep pop2.list --window-pi 50000 --window-pi-step 10000 --out pop2_diversity
#!/bin/bash

# Calculate Weir and Cockerham's Fst between two populations in sliding windows.
vcftools --gzvcf snp.finally_filter.vcf.gz --weir-fst-pop pop1.list --weir-fst-pop pop2.list --out pop1_pop2 --fst-window-size 50000 --fst-window-step 10000
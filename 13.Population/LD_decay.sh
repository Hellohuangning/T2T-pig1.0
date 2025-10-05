#!/bin/bash

# Calculate Linkage Disequilibrium (LD) statistics for subpopulations.
PopLDdecay -InVCF snp.autosome.finally_filter.vcf.gz -OutStat pop.LD.stat.gz -MaxDist 300 -SubPop pop.txt

# Generate a multi-population LD decay plot.
perl /soft/PopLDdecay-3.42/bin/Plot_MultiPop.pl -inList pop_LD.list -output all_ld
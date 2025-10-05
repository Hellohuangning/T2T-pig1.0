#!/bin/bash

# Step 1: Identify intact LTR retrotransposons with LTR_HARVEST.
./LTR_HARVEST_parallel/LTR_HARVEST_parallel -seq LYB.fa -size 5000000 -threads 50 -verbose 1

# Step 2: Align the 5' and 3' LTR sequences of each element with MUSCLE.
/home/01.Software/muscle-5.1/muscle -align LTRXX.fa -output LTRXX.fa.aln.afa

# Step 3: Calculate the pairwise distance (K2P) for each aligned LTR pair.
python LTR_pairwise_differences.py -i LTRXX.aln.afa -o LTRXX.aln.afa.distance.txt

# Step 4: Estimate the insertion time for all LTR elements.
perl LTR_InsertTime_stat.pl 01.LTR.info.list 1.2E-09 > LTR_InsertTime_stat.xls
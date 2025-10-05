#!/bin/bash

# Define the output name prefix.
name=$1
# Define the input sequence file.
sequence=$2
# Specify the BUSCO lineage database.
database=mammalia_odb10
# Set the BUSCO analysis mode.
mode=geno

# Run BUSCO for genome completeness assessment.
python busco --cpu 16 --mode $mode --force --lineage_dataset $database --offline --in $sequence --out $name.out --out_path $name.work.out
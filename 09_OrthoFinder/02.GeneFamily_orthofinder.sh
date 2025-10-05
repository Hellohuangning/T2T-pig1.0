#!/bin/bash

# Define the main working directory.
dir=/home/wangsongbo/15.pigT2T/01.Orthofinder
# Define the directory containing input protein sequences.
pepdir="$dir/input/pep"
# Define the output directory for OrthoFinder results.
outdir="$dir/Orthofinder_out"

# Run OrthoFinder to infer orthogroups from protein sequences.
/home/01.Software/orthofinder-2.5.5/bin/orthofinder -a 70 -f $pepdir -o $outdir
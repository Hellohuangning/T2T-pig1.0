#!/bin/bash

# Define input files and parameters.
gbed=$1   # Gene locations in BED format.
pbed=$2   # PUR (e.g., conserved non-coding) regions in BED format.
dis=$3    # Upstream and downstream distance (e.g., 2000 for 2kb).

# Find genes that overlap with PUR regions.
bedtools intersect -a $gbed -b $pbed -wa -wb | cut -f 1-5 | sort -u | sort -k1,1 -k2,2n > LYB3.PUR.gene.list

# Generate upstream and downstream flanking regions for the PUR elements.
perl get_updown.bed.pl $pbed $dis > LYB3.PUR.updown$dis.bed

# Find genes located in the flanking regions of PUR elements.
bedtools intersect -a $gbed -b LYB3.PUR.updown$dis.bed -wa -wb | cut -f 1-5 | sort -u | sort -k1,1 -k2,2n > tmp.bed

# Exclude the PUR genes themselves to get only neighboring genes.
perl /home/wangsongbo/bin/common_script/fishInWinter.pl -bc 4 -fc 4 LYB3.PUR.gene.list tmp.bed -except > LYB3.PUR.updown$dis.gene.list

# Generate orthologous gene pairs for both PUR and neighboring gene sets.
perl get_genepair.pl LYB3.PUR.gene.list LYB3.PUR.updown$dis.gene.list LYB3.orthofinder.txt $dis

# The next step is to calculate Ka/Ks values using the generated gene pair lists with a tool like PAML.
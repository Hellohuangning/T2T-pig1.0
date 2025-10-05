#!/bin/bash

# Define the directory with single-copy orthologue sequences.
singlecopy_dir="/home/wangsongbo/15.pigT2T/01.Orthofinder/Orthofinder_out/Results_Nov07/Single_Copy_Orthologue_Sequences"

# Prepare scripts for parallel processing of single-copy orthologues.
perl /home/wangsongbo//bin/PhylogeneticTree/phylogenetics.pl $singlecopy_dir /home/wangsongbo/30.ZhangX_Evolution/01.Orthofinder/input/all.cds.fa
rm *completed

# Run sequence extraction and alignment steps in parallel.
~/miniconda3/bin/ParaFly -c step1_1getcds.sh -CPU 100
~/miniconda3/bin/ParaFly -c step1_2muscle.sh -CPU 100
~/miniconda3/bin/ParaFly -c step1_2mafft.sh -CPU 100
~/miniconda3/bin/ParaFly -c step1_3pep2cdsMfa.sh -CPU 100

# Concatenate aligned single-copy genes into a supermatrix (MUSCLE alignments).
perl /home/wangsongbo//bin/PhylogeneticTree/join_supergene.pl $singlecopy_dir > single-copy.cds.phy
# Concatenate aligned single-copy genes into a supermatrix (MAFFT alignments).
perl /home/wangsongbo//bin/PhylogeneticTree/join_supergene.mafft.pl $singlecopy_dir > single-copy.cds.mafft.phy

# Extract 4-fold degenerate sites from the supermatrices.
perl /home/wangsongbo//bin/PhylogeneticTree/obtain_4d_phase1.pl --dir ./ ./single-copy.cds.phy
perl /home/wangsongbo//bin/PhylogeneticTree/obtain_4d_phase1.pl --dir ./ ./single-copy.cds.mafft.phy

# Build a phylogenetic tree with RAxML using MUSCLE-aligned 4d sites.
/home/01.Software/orthofinder-2.5.5/bin/raxmlHPC-PTHREADS -s ./single-copy.cds.phy.phase1 -n phy1 -m GTRGAMMA -p 12345 -f a -x 12345 -# 1000 -T 70

# Build a phylogenetic tree with RAxML using MAFFT-aligned 4d sites.
/home/01.Software/orthofinder-2.5.5/bin/raxmlHPC-PTHREADS -s ./single-copy.cds.mafft.phy.phase1 -n mafft.phy1 -m GTRGAMMA -p 12345 -f a -x 12345 -# 1000 -T 70
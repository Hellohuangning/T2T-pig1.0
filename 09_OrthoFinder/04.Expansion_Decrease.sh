#!/bin/bash

# Link the gene count file from the OrthoFinder results.
ln -s ../01.orthofinder_new/Orthofinder_out/Results_May16/Orthogroups/Orthogroups.GeneCount.tsv .

# Format the gene count table for CAFE input.
perl -lane '{ my $id = shift @F ; pop @F ; print join ("\t",$id,$id,@F)}' Orthogroups.GeneCount.tsv > in.tab

# Format the Newick tree file for CAFE input.
head -n 1 divtree.newick | perl -lane '{$_=~s/\s+(\d+).(\d+)([,|\)])\s*/$1$3/g ; print $_}' > in.tree

# Run the main CAFE analysis.
/data/01.Software/cafe-4.2.1/bin/commands_cafe.sh

# Post-process CAFE results to get lists of gene families.
/data/02.Pipeline/04.evolution/05.CAFE2.1_animal/Bin/subcafe results.out.cafe SUWZH -f list > all.index.list

# Post-process CAFE results for a specific node/branch.
/data/02.Pipeline/04.evolution/05.CAFE2.1_animal/Bin/subcafe -f 13 results.out.cafe SUWZH
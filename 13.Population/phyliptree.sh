#!/bin/bash

# Calculate a pairwise distance matrix from PLINK format files.
plink --file plink_recode12 --distance-matrix --out distancematrix --allow-extra-chr --chr-set 29 --threads 100

# Format the distance matrix for PHYLIP input.
cut -f 1 -d ' ' plink_recode12.ped | paste - distancematrix.mdist > tree.mdist
sed -i 's/\t/          /g' tree.mdist
line=$(cat tree.mdist | wc -l)
sed -i "1i\\ $line" tree.mdist

# Create an input file for the PHYLIP neighbor program.
echo -e "tree.mdist\ny\n" > neighbor.bar

# Run the neighbor-joining algorithm from the PHYLIP package.
/soft/phylip-3.697/exe/neighbor < neighbor.bar

# Create a flag file to indicate successful completion.
touch phyliptree_done
echo "Task done"
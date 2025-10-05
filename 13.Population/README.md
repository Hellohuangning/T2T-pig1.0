# Population Genetics Analysis Pipeline

Analyzes population structure for K=1-10, determines the best K value, and generates structure plots.

```
bash admixture.sh
```

Calculates and plots the decay of linkage disequilibrium with genetic distance.

```
bash LD_decay.sh
```

Performs PCA on genotype data using `smartpca` and generates plots for the first three principal components.

```
bash PCA.R
```

Builds a neighbor-joining tree from a genetic distance matrix.

```
bash phyliptree.sh
```

Calculates Weir and Cockerham's Fst in sliding windows between two populations.

```
bash pop_Fst.sh
```

Identifies regions of the genome showing signatures of positive selection by comparing allele frequencies between two populations.

```
bash pop_Pi.sh
```
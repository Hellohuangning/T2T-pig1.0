#!/bin/bash

# Extract samples for a specific population from the main PED file.
cat plink_recode12.ped | grep -w -f jiayang.list > snp.ld_filter.jiayang.ped

# Run smartpca to perform Principal Component Analysis.
/home/miniconda3/envs/EIGEN/bin/smartpca -p par.txt

# Extract population information for the specific samples.
cat pop.file | grep -w -f jiayang.list > pop.jiayang.file

# Create an R script to plot the PCA results.
echo '
library(ggplot2)
pcadata <- read.table("pop.pca", header=F)
colors <- c("red", "blue", "orange", "green", "pink", "purple", "cyan", "brown")

# Plot PC1 vs PC2.
pdf("PCA.pc1pc2.pdf")
ggplot(data=pcadata, aes(x=pcadata[,2], y=pcadata[,3])) +
  geom_point(aes(colour=pcadata[,5])) +
  theme(legend.title=element_blank()) +
  xlab("PC1") + ylab("PC2") +
  scale_colour_manual(values=colors)
dev.off()

# Plot PC1 vs PC3.
pdf("PCA.pc1pc3.pdf")
ggplot(data=pcadata, aes(x=pcadata[,2], y=pcadata[,4])) +
  geom_point(aes(colour=pcadata[,5])) +
  theme(legend.title=element_blank()) +
  xlab("PC1") + ylab("PC3") +
  scale_colour_manual(values=colors)
dev.off()

# Plot PC2 vs PC3.
pdf("PCA.pc2pc3.pdf")
ggplot(data=pcadata, aes(x=pcadata[,3], y=pcadata[,4])) +
  geom_point(aes(colour=pcadata[,5])) +
  theme(legend.title=element_blank()) +
  xlab("PC2") + ylab("PC3") +
  scale_colour_manual(values=colors)
dev.off()
' > smartpca.R

# Run the R script to generate the plots.
/home/miniconda3/envs/R4.2.2/bin/Rscript smartpca.R

# Create a flag file to indicate successful completion.
touch smartpca_done
echo "Task done"
date
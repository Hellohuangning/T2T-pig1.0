#!/bin/bash

# Create and run ADMIXTURE analysis for K values from 1 to 10.
for i in {1..10}; do
    admixture -j100 --cv plink_recode12.ped ${i} | tee log${i}.out
done

# Process ADMIXTURE output and generate structure plots for each K value.
for i in {2..10}; do
    # Combine sample IDs with Q values.
    cut -f 1 -d ' ' plink_recode12.ped | paste - plink_recode12.${i}.Q > addsample.${i}.Q
    # Group samples based on Q values (requires custom script).
    perl /soft/StrucutreGroup.pl addsample.${i}.Q > grouping.${i}.Q
    sed -i '/^$/d' grouping.${i}.Q

    # Create an R script to generate the structure plot.
    echo "
library('RColorBrewer')
mypalette <- brewer.pal(12, 'Paired')
outfilename <- paste('k', '${i}', '.pdf', sep='')
pdf(outfilename, width=50, height=10)
file <- paste('grouping.', '${i}', '.Q', sep='')
data <- read.table(file, header=F)
name <- data[,1]
data <- data[,-1]
rownames(data) <- name
data <- t(data)
barplot(as.matrix(data), col=mypalette, axisnames=FALSE, cex.axis=0.8, space=0, border=NA)
axis(1, at=seq(0.5, length(name)-0.5, 1), labels=colnames(data), col='white', las=2, cex.axis=0.25)
knum <- paste('k=', '${i}', sep='')
mtext(knum, side=4)
dev.off()
" > admixturefigure.${i}.R

    # Run the R script to generate the plot.
    /R4.2.2/bin/Rscript admixturefigure.${i}.R
done

# Extract cross-validation errors to find the optimal K value.
grep -h CV log*.out | sed -e 's/CV error (K=//g' -e 's/)://g' | sort -k1,1n > CV.data

# Create an R script to plot the CV error curve.
echo '
CV=read.table("CV.data", header=F)
pdf("BestK.pdf")
plot(CV, xlab="K", ylab="CV error", bty="n", type="l")
dev.off()
' > OptimalK.R

# Run the R script to generate the plot.
/R4.2.2/bin/Rscript OptimalK.R
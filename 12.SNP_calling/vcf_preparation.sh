#!/bin/bash

# Convert VCF to PLINK transposed PED/MAP format.
plink --vcf snp.autosome.ld_filter.vcf.gz --chr-set 30 --allow-extra-chr --recode 12 transpose --out plink_transpose_recode12 --threads 100

# Convert VCF to PLINK standard PED/MAP format.
plink --vcf snp.autosome.ld_filter.vcf.gz --chr-set 30 --allow-extra-chr --recode 12 --out plink_recode12 --threads 100

# Convert VCF to PLINK binary format (BED, BIM, FAM).
plink --vcf snp.autosome.ld_filter.vcf.gz --chr-set 30 --allow-extra-chr --make-bed --out plink_makebed --threads 100

# Create a flag file to indicate successful completion.
touch datapreparation_done

# Print a completion message to standard output.
echo task done
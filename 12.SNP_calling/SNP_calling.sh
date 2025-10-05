#!/bin/bash

# Align reads to reference, sort, and convert to BAM format.
bwa mem -t 5 -k 23 -M -R "@RG\\tID:sample\\tSM:sample\\tPL:illumina" reference.fasta sample_trim_1P.fastq.gz sample_trim_2P.fastq.gz | samtools view --threads 5 -bhS | samtools sort --threads 5 -m 3G -o sample.sort.bam

# Index and remove PCR duplicates from the sorted BAM file.
samtools index -@ 10 sample.sort.bam
samtools rmdup -s sample.sort.bam sample.sort.rmdup.bam
samtools index -@ 10 sample.sort.rmdup.bam

# Call variants for each sample individually in GVCF mode.
gatk HaplotypeCaller --native-pair-hmm-threads 15 -R reference.fasta -I sample.sort.rmdup.bam -ERC GVCF -O sample.g.vcf.gz

# Import single-sample GVCFs into a GenomicsDB for joint calling.
gatk --java-options "-Xmx20G -Djava.io.tmpdir=./tmp" GenomicsDBImport --reader-threads 5 --sample-name-map ./DBI.list --batch-size 100 --tmp-dir ./tmp/ -R reference.fasta --genomicsdb-workspace-path my_database/${chr}/${chr} --intervals ${chr}

# Perform joint genotyping on the GenomicsDB to produce a multi-sample VCF.
gatk --java-options "-Xmx10G -Djava.io.tmpdir=./tmp" GenotypeGVCFs -R reference.fasta -V /my_database/${chr}/${chr}/ -L ${chr} -O 01_listgvcfs/${chr}.vcf.gz --only-output-calls-starting-in-intervals --merge-input-intervals --tmp-dir ./tmp/

# Merge VCF files from different intervals (e.g., chromosomes).
gatk MergeVcfs --java-options "-Xmx10G -Djava.io.tmpdir=./tmp" -I ${chr}.list -O /${chr}.merge.vcf.gz

# Select only SNP variants from the merged VCF file.
gatk --java-options "-Xmx30G -Djava.io.tmpdir=./tmp" SelectVariants -V ${chr}.merge.vcf.gz --select-type-to-include SNP -R reference.fasta -O ${chr}.raw.snp.vcf.gz

# Apply hard filters to the raw SNP calls.
gatk --java-options "-Xmx30G -Djava.io.tmpdir=./tmp" VariantFiltration -V ${chr}.raw.snp.vcf.gz -O ${chr}.snp_filter.tmp.vcf.gz -filter "QD < 2.0" --filter-name "QD2" -filter "QUAL < 30.0" --filter-name "QUAL30" -filter "SOR > 3.0" --filter-name "SOR3" -filter "FS > 60.0" --filter-name "FS60" -filter "MQ < 40.0" --filter-name "MQ40" -filter "MQRankSum < -12.5" --filter-name "MQRankSum-12.5" -filter "ReadPosRankSum < -8.0" --filter-name "ReadPosRankSum-8"

# Select biallelic variants that passed all filters.
gatk --java-options "-Xmx30G -Djava.io.tmpdir=./tmp" SelectVariants -V ${chr}.snp_filter.tmp.vcf.gz -O ${chr}.snp_filter.vcf.gz --restrict-alleles-to BIALLELIC --exclude-filtered

# Filter SNPs based on minor allele frequency (MAF) and missingness rate.
vcftools --gzvcf ${chr}.snp_filter.vcf.gz --recode --recode-INFO-all --out ${chr}.snp.finally_filter --maf 0.05 --max-missing 0.9
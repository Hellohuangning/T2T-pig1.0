#!/bin/bash

# Step 1: Build a STAR index for the reference genome.
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 20 --runMode genomeGenerate --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --genomeFastaFiles /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/LYB.fa

# Step 2: Map RNA-seq reads and assemble transcripts for each sample.
# Process Sample Bzcj.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/beizuichangji/7.35G/E200014172_L01_194_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/beizuichangji/7.35G/E200014172_L01_194_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj/Bzcj --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj/BzcjAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj/BzcjAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj/Bzcj.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Bzcj/BzcjAligned.out.sort.bam

# Process Sample Gan.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/gan/5.85G/E200014172_L01_195_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/gan/5.85G/E200014172_L01_195_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan/Gan --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan/GanAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan/GanAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan/Gan.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Gan/GanAligned.out.sort.bam

# Process Sample Jch.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/jiechang/8.52G/E200014172_L01_196_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/jiechang/8.52G/E200014172_L01_196_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch/Jch --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch/JchAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch/JchAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch/Jch.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Jch/JchAligned.out.sort.bam

# Process Sample Lch.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/luanchao/7.47G/E200014172_L01_197_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/luanchao/7.47G/E200014172_L01_197_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch/Lch --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch/LchAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch/LchAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch/Lch.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Lch/LchAligned.out.sort.bam

# Process Sample Xqn.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/xiaqiunao/7.48G/E200014172_L01_198_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/xiaqiunao/7.48G/E200014172_L01_198_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn/Xqn --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn/XqnAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn/XqnAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn/Xqn.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xqn/XqnAligned.out.sort.bam

# Process Sample Xin.
mkdir -p /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin
/home/01.Software/STAR-2.7.9a/bin/Linux_x86_64/STAR --runThreadN 60 --genomeDir /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/genomeDir --readFilesIn /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/xin/6.86G/E200014172_L01_199_1.fq.gz /home/wangsongbo/15.pigT2T/00.data/PigRNAseq/raw_data_2023-11-08/NGS/RNA/xin/6.86G/E200014172_L01_199_2.fq.gz --readFilesCommand zcat --outFileNamePrefix /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin/Xin --outSAMtype BAM Unsorted --outSAMstrandField intronMotif
/home/01.Software/samtools-1.12/bin/samtools sort -@ 10 -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin/XinAligned.out.sort.bam /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin/XinAligned.out.bam
/home/01.Software/stringtie-2.2.1.Linux_x86_64/stringtie -o /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin/Xin.stringtie.gtf -j 2 -f 0.01 -c 2 -m 200 -a 10 -p 20 /home/wangsongbo/15.pigT2T/19.LYB_ReAnnotation/StarMapping/Xin/XinAligned.out.sort.bam
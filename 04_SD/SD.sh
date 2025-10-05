#!/bin/bash

# Mask repetitive elements in the genome using a custom library.
annotation/bin/RepeatMasker -parallel 10 -xsmall -x -norna -dir ./ -html -gff -lib Animal.lib pig_T2T.fasta

# Identify segmental duplications (SDs) in the soft-masked genome.
biser -t 30 --max-error 20 --max-edit-error 10 --output pig.tmp.sd --temp tmp/ --kmer-size 31 pig_T2T.fasta.soft.masked --gc-heap 3G

# Parse and perform initial filtering on the SD calling results.
less pig.tmp.sd | perl -ne 'chomp;@ar=split(/\t/,$_);@br=split(/;/,$ar[$#ar]);@dr=split(/\=/,$br[0]);@cr=split(/\=/,$br[1]);{;print "$_\t$dr[1]\t$cr[1]\n"}' | awk '$15<=10 && $16<=50' > tmp1.sd

# Filter for segmental duplications longer than 1000 bp.
awk '$12>1000{print}' tmp1.sd > tmp2.sd

# Remove SDs that overlap significantly with satellite repeat regions.
bedtools intersect -a tmp2.sd -b Satellite.bed -wa -wb -f 0.7 -v | cut -f 1-14 | uniq > pig.filter.sd
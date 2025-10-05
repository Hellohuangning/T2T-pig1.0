#!/bin/bash

# Predict genes ab initio from a masked genome using AUGUSTUS.
/data/01.Software/augustus-3.4.0/bin/augustus -species=T2T.LYB --AUGUSTUS_CONFIG_PATH=/data/01.Software/augustus-3.4.0/config -uniqueGeneId=true --noInFrameStop=true --gff3=on --strand=both LYB.masked.fa > LYB.masked.augustus

# Convert the AUGUSTUS GTF output to EVM compatible GFF3 format.
/data/01.Software/EVidenceModeler-1.1.1/EvmUtils/misc/augustus_GTF_to_EVM_GFF3.pl LYB.masked.augustus > LYB.masked.augustus.gff

# Convert the GFF3 file to MAKER format.
perl /home/wangsongbo/bin/conver_gff2Maker -type augustus LYB.masked.augustus.gff > LYB.masked.augustus.maker.gff
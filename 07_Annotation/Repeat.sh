#!/bin/bash

# Step 1: Construct a de novo repeat library.
# Find LTR retrotransposons using LTR_FINDER.
LTR_FINDER.x86_64-1.0.7/ltr_finder -S 7 -w 2 -s /home/01.Software/LTR_Finder/build/LTR_FINDER.x86_64-1.0.7/Mammalia_tRNA/tRNA.fa LYB.fa > LYB.ltr
# Build a de novo repeat library using RepeatModeler.
RepeatModeler -pa 40 -database LYB LYB.fa

# Step 2: Classify unknown repeats from the de novo library.
DeepTE/DeepTE.py -d ./Denovo_lib/DeepTE_out/working_dir -o ./Denovo_lib/DeepTE_out -i LYB.denovo.lib.unknown.nr.fa -prop_thr 0.8 -sp P -m_dir /data/wangsongbo/miniconda3/envs/py36/model_dir/Metazoans_model

# Step 3: Mask the genome using the constructed and known libraries.
# Mask repeats using the de novo library.
/data/01.Software/Repeatmasker-4.1.1/bin/RepeatMasker -pa 50 -xsmall -no_is -gff -lib LYB.denovo.finally.lib -dir ./ LYB.fa
# Mask repeats using the RepBase library.
/data/01.Software/Repeatmasker-4.1.1/bin/RepeatMasker -pa 50 -xsmall -no_is -gff -lib RepBase23.06.fasta.lib -dir ./ LYB.fa
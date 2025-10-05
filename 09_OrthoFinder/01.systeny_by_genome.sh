#!/bin/bash

# Align one genome against another using minimap2.
/home/01.Software/minimap2-2.23/minimap2 -a -x asm10 --eqx -t 60 /home/wangsongbo/15.pigT2T/08.Systeny_V11_LYB/V3/V11.fa /home/wangsongbo/15.pigT2T/08.Systeny_V11_LYB/V3/LYB3.fa -o LYB3-vs-V11.sam

# Identify structural rearrangements from the whole-genome alignment with syri.
/home/01.Software/syri-1.6.3/bin/syri -c LYB3-vs-V11.sam -q /home/wangsongbo/15.pigT2T/08.Systeny_V11_LYB/V3/LYB3.fa -r /home/wangsongbo/15.pigT2T/08.Systeny_V11_LYB/V3/V11.fa -k -F S --prefix LYB3-vs-V11. --nc 10

# Generate a synteny plot from the syri output.
/home/01.Software/Python-3.12.1/bin/plotsr --sr LYB3-vs-V11.syri.out --genomes LYB3-vs-V11.genome.txt -o LYB3-vs-V11-2.pdf
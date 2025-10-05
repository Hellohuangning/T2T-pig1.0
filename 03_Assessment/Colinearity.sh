#!/bin/bash

# Align one assembly against another to find syntenic blocks.
minimap2 -t 10 -cx asm10 hy.finalpolish.fa Ramb_v3.0.fa > hy-ram3.paf

# Generate a dotplot from the PAF alignment file.
paf2dotplot.r -b hy-ram3.paf
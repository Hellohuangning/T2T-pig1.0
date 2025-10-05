#!/bin/bash
set -ex

# Generate figures for genome structure analysis using the StainedGlass snakemake workflow.
snakemake --snakefile StainedGlass/workflow/Snakefile --configfile config.yaml --keep-going --cores 10 make_figures --rerun-incomplete
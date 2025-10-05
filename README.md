# T2T-pig1.0

This repository contains the bioinformatics workflows and scripts used to generate `T2T_pig_1.0`, a telomere-to-telomere (T2T), gap-free pig genome assembly. The assembly was constructed using ultralong Oxford Nanopore (ONT) reads, PacBio HiFi reads, Hi-C data, and Bionano optical maps.

The repository includes scripts for all major stages of the project, from initial genome assembly and polishing to comprehensive annotation, comparative genomics, and population analysis.

## Workflow Description

The analysis pipeline is organized into numbered directories, each corresponding to a specific stage of the project.

### 01_Assembly
This directory contains scripts for genome assembly, including trio-binning, haploid assembly using `hifiasm` and `nextDenovo`, Hi-C based scaffolding, and local assembly of telomeric regions.

### 02_Polish
This directory provides a WDL-based genome polishing pipeline that utilizes `NextPolish` and `NextPolish2`. The pipeline significantly improves assembly quality by leveraging PacBio HiFi, ONT, and short-read data. It involves an 8-step process to correct errors in both low-quality regions (LQRs) and high-quality regions (HQRs).

#### Dependencies
*   Python 3.6+
*   Java 11.0+
*   Cromwell
*   Other dependencies are included in the `02_Polish/bin/bin/` directory.

#### Input
*   A draft genome FASTA file to be polished.
*   Raw sequencing data in FASTQ format (PacBio HiFi, ONT, and Illumina/MGI short reads), with paths provided in file-of-filenames (`.fofn`) files.

#### Usage
1.  **Configure software paths** in `software.json`.
    ```json
    {
        "yak": "/path/to/02_Polish/bin/bin/yak",
        "minimap2": "/path/to/02_Polish/bin/bin/minimap2",
        "samtools": "/path/to/02_Polish/bin/bin/samtools",
        "python3": "/path/to/Python-3.6.3/bin/python3",
        "script": "/path/to/02_Polish/bin/bin/",
        "Workflow": "/path/to/02_Polish/bin/"
    }
    ```
2.  **Provide run information** in `run.json`.
    ```json
    {
      "nextPolish2.hifi_fofn": "/path/to/hifi.fofn",
      "nextPolish2.workdir": "/path/to/workdir/",
      "nextPolish2.memory": "60G",
      "nextPolish2.lgs_fofn": "/path/to/lgs.fofn",
      "nextPolish2.genome": "/path/to/genome.fa",
      "nextPolish2.sample": "sample_name",
      "nextPolish2.software_json": "/path/to/software.json",
      "nextPolish2.sgs_fofn": "/path/to/sgs.fofn",
      "nextPolish2.cpu": 20
    }
    ```
3.  **Execute the workflow.**
    ```bash
    bash run.sh
    ```

#### Output
A polished genome FASTA file (`.fa`) and a report on its final consensus quality value (QV).

### 03_Assessment
Contains scripts for assembly quality assessment, including BUSCO completeness evaluation, Quality Value (QV) estimation with `merqury`, and whole-genome alignment against reference genomes for synteny analysis. It also includes scripts for calculating read coverage.

### 04_SD
Contains scripts for identifying and analyzing segmental duplications (SDs) within the genome.

### 05_Methylation
Includes workflows for calling CpG methylation from both PacBio HiFi and ONT sequencing data.

### 06_ChIP-seq
Provides scripts for processing CENP-A ChIP-seq data to map and identify centromeric regions.

### 07_Annotation
Contains a comprehensive annotation pipeline, including the construction of a *de novo* repeat library, repeat masking, and gene prediction using transcript-based, homology-based, and *ab initio* evidence.

### 08_Centromeres
Includes scripts for detailed analysis of centromeric regions, using **StainedGlass** for visualization of satellite repeat arrays and **SRF** for *de novo* satellite repeat assembly.

### 09_OrthoFinder
Provides scripts for comparative genomics, including the identification of orthologous gene groups across multiple species using **OrthoFinder**.

### 10_LTR_insertTime
Contains a workflow to estimate the insertion time of LTR retrotransposons by calculating the divergence between their 5' and 3' LTR sequences.

### 11_PUR_KAKS
Includes scripts to perform Ka/Ks analysis to compare the selective pressures on a primary gene set (e.g., genes  located in PURs) versus versus their paralogous which located in non-PURs.

### 12_SNP_calling
Contains a GATK-based pipeline for discovering and filtering SNPs from short-read data, followed by VCF preparation for downstream analyses.

### 13_Population
Provides a collection of scripts for population genetic analyses, including population structure (ADMIXTURE, PCA), linkage disequilibrium (LD) decay, phylogenetic tree construction (PHYLIP), population differentiation (Fst), and selective sweep detection (Pi).
# Genome Assembly Evaluation Pipeline

Assess genome completeness with BUSCO
```
sh BUSCO.sh <output_prefix> <input_fasta>
```

Map PacBio HiFi reads and calculate coverage
```
sh HiFi_mapping.sh
```

Map Illumina NGS reads and calculate coverage```
sh NGS_mapping.sh
```

Map Oxford Nanopore reads and calculate coverage
```
sh ONT_mapping.sh
```

Evaluate assembly quality (QV) with Merqury
```bash Merqury.sh
```

Generate a synteny dotplot between two assemblies
```
sh Synteny_plot.sh
```
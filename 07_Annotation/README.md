# Gene and Repeat Annotation Pipeline

Construct repeat library and mask the genome

```
bash repeat_annotation.sh
```

Predict genes using RNA-seq evidence

```
bash RNAseq_transcript_assembly.sh
```

Predict genes using homology-based evidence

```
bash homology_prediction.sh <target_genome.fa> <reference_genome.fa> <reference_genes.gff> <output_directory>
```

Predict genes using ab initio methods

```
bash ab_initio_prediction.sh
```
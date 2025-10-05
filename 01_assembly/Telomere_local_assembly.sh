#!/bin/bash

# Create a BLAST database from the input FASTA.
makeblastdb -in fasta -input_type fasta -dbtype nucl -title CL -out CL_db

# Search a reference against the created BLAST database.
blastn -db CL_db -query ref.fasta

# Assemble telomere-containing HiFi reads.
hifiasm -t 20 -o telomere all.hifi.fa

# Correct the query assembly against a reference.
ragtag.py correct -t 10 --aligner minimap2 ${reference} ${query}

# Scaffold the corrected assembly against the reference.
ragtag.py scaffold -t 10 --aligner minimap2 ${reference} ./ragtag_output/ragtag.correct.fasta -C
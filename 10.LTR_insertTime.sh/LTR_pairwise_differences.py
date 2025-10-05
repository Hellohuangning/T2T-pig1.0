#!/usr/bin/env python3
import argparse
import sys
import pandas as pd
import numpy as np

def arguments():
    """Parse command-line arguments."""
    parser = argparse.ArgumentParser(description="Calculate Kimura 2-parameter distance from aligned LTRs.")
    parser.add_argument("-i", "--input", help="Path for input aligned FASTA file (.afa)", required=True)
    parser.add_argument("-o", "--output", help="Path for output file", required=True)
    return parser.parse_args()

def get_diffs(lines, outpath, inpath):
    """Read aligned sequences, calculate K2P distance, and append to output file."""
    # Separate the two LTR sequences from the input file.
    s = 0
    ltrone, ltrtwo = '', ''
    for line in lines:
        if '>' in line:
            s += 1
        else:
            if s == 1:
                ltrone += line.rstrip()
            elif s == 2:
                ltrtwo += line.rstrip()

    # Create a DataFrame and remove gapped positions.
    seqs = pd.DataFrame({'ltrone': list(ltrone), 'ltrtwo': list(ltrtwo)})
    seqs = seqs[(seqs.ltrone != '-') & (seqs.ltrtwo != '-')]

    # Identify differences between the two sequences.
    seqsdiff = seqs[seqs.ltrone != seqs.ltrtwo]
    seqsdiff['pair'] = seqsdiff['ltrone'] + seqsdiff['ltrtwo']

    # Calculate the proportion of transitions (P) and transversions (Q).
    transitions = ["AG", "GA", "CT", "TC"]
    P = seqsdiff[seqsdiff.pair.isin(transitions)]
    Pdiffs = P.shape[0] / seqs.shape[0] if seqs.shape[0] > 0 else 0
    Qdiffs = (seqsdiff.shape[0] - P.shape[0]) / seqs.shape[0] if seqs.shape[0] > 0 else 0

    # Avoid math errors if divergence is too high.
    if 1 - (2 * Pdiffs) - Qdiffs <= 0 or 1 - (2 * Qdiffs) <= 0:
        d = float('nan') # Assign Not-a-Number for invalid calculations
    else:
        # Calculate Kimura 2-Parameter (K2P) distance.
        d = -0.5 * np.log((1 - (2 * Pdiffs) - Qdiffs) * np.sqrt(1 - (2 * Qdiffs)))

    # Append the result to the output file.
    with open(outpath, "a") as outfile:
        outfile.write(f"{inpath}\t{d}\n")

if __name__ == "__main__":
    args = arguments()
    with open(args.input, 'r') as infile:
        lines = infile.readlines()
    get_diffs(lines, args.output, args.input)
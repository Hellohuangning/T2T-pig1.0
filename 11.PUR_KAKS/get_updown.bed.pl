#!/usr/bin/perl
use strict;
use warnings;

# This script generates upstream and downstream genomic regions from a BED file.

# Get the input BED file and the desired distance.
my $bed_file = shift;
my $distance = shift;

# Open the input BED file.
open my $in, '<', $bed_file or die "Cannot open $bed_file: $!";

# Process each entry in the BED file.
while (<IN>) {
    chomp;
    my @g = split;

    # Calculate the upstream region coordinates, ensuring start is not less than 1.
    my $up_start = ($g[1] - $distance < 1) ? 1 : ($g[1] - $distance);
    my $up_end = ($g[1] - 1 < 1) ? 1 : ($g[1] - 1);

    # Calculate the downstream region coordinates.
    my $dw_start = $g[2] + 1;
    my $dw_end = $g[2] + $distance;

    # Print the upstream region in BED format.
    print "$g[0]\t$up_start\t$up_end\tUp_$distance\n";
    # Print the downstream region in BED format.
    print "$g[0]\t$dw_start\t$dw_end\tDw_$distance\n";
}

close $in;
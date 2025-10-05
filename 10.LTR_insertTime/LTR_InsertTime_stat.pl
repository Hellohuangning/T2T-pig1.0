#!/usr/bin/perl
use strict;
use warnings;

# Calculate LTR insertion time based on K2P distance and a given mutation rate.

# Get the list of distance files from the command line.
my $distance_list = shift;
# Get the neutral mutation rate (per site per year).
my $mutation_rate = shift; # e.g., 1.2E-9

# Open the list of distance files.
open IN, "$distance_list" or die "Cannot open $distance_list: $!";

# Print the header for the output file.
print "Chr\tLTR_start\tLTR_End\tInsert_Time\tDistance\tLTR_name\tLTR_info\n";

# Process each LTR element from the list.
while (<IN>) {
    chomp;
    my @g = split;
    my ($ltr_name, $ltr_info, $distance_file) = ($g[0], $g[1], $g[2]);

    # Read the calculated distance from its file.
    my $distance = (split /\s+/, `cat $distance_file`)[1];

    # Estimate insertion time using the formula: T = K / (2 * μ).
    my $Insert_time = sprintf "%.2f", ($distance / 2 / $mutation_rate / 1000000); # Time in million years ago (Mya)

    # Parse coordinates from the LTR information string.
    my @t = split /_/, $ltr_info;
    my ($chr, $ltr_start, $ltr_end) = ($t[0], $t[1], $t[5]);

    # Print the results for valid distances.
    print "$chr\t$ltr_start\t$ltr_end\t$Insert_time\t$distance\t$ltr_name\t$ltr_info\n" if (defined $distance && $distance > 0);
}

close IN;
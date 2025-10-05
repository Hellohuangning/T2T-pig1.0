#!/usr/bin/perl
use strict;
use warnings;

# This script generates gene pairs from orthogroups for Ka/Ks analysis.

# Initialize a hash to store gene lists.
my %hash;

# Read the list of PUR (Purifying selection) genes into a hash.
my $file_PURgene = shift;
open my $in_pur, '<', $file_PURgene or die "Cannot open $file_PURgene: $!";
while (<$in_pur>) {
    chomp;
    my @g = split;
    $hash{PURgene}{$g[3]} = 1;
}
close $in_pur;

# Read the list of Updw (Upstream/Downstream) genes into a hash.
my $file_updwgene = shift;
open my $in_updw, '<', $file_updwgene or die "Cannot open $file_updwgene: $!";
while (<$in_updw>) {
    chomp;
    my @g = split;
    $hash{Updwgene}{$g[3]} = 1;
}
close $in_updw;

# Get the orthogroups file and distance parameter.
my $orth_file = shift;
my $dis = shift;

# Open the orthogroups file.
open my $in_orth, '<', $orth_file or die "Cannot open $orth_file: $!";
<IN>; # Skip header line.

# Open output files for PUR and Updw gene pairs.
open my $out_pur, '>', "./KAKS.PURgene.pair.$dis.txt" or die $!;
print $out_pur "# Alignment 1: score=697 pvalue=0.01 N=19 Chr01&Chr01 plus\n"; # Fixed header for WGDI input.

open my $out_upd, '>', "./KAKS.Updwgene.pair.$dis.txt" or die $!;
print $out_upd "# Alignment 1: score=697 pvalue=0.01 N=19 Chr01&Chr01 plus\n"; # Fixed header for WGDI input.

# Process each orthogroup to find and pair genes.
while (<$in_orth>) {
    chomp;
    my @g = split;
    shift @g; # Remove orthogroup ID.

    my @updw = ();
    my @pur = ();

    # Categorize genes in the current orthogroup.
    foreach my $gene (@g) {
        $gene =~ s/,//g;
        push @updw, $gene if exists $hash{Updwgene}{$gene};
        push @pur, $gene if exists $hash{PURgene}{$gene};
    }

    # Generate all unique pairs for Updw genes if more than one exists.
    if (@updw > 1) {
        my @pairs;
        for my $i (0 .. $#updw) {
            for my $j ($i + 1 .. $#updw) {
                push @pairs, [$updw[$i], $updw[$j]];
            }
        }
        print $out_upd join("\t1\n", map { join("\t1\t", @$_) } @pairs) . "\t1\n";
    }

    # Generate all unique pairs for PUR genes if more than one exists.
    if (@pur > 1) {
        my @pairs;
        for my $i (0 .. $#pur) {
            for my $j ($i + 1 .. $#pur) {
                push @pairs, [$pur[$i], $pur[$j]];
            }
        }
        print $out_pur join("\t1\n", map { join("\t1\t", @$_) } @pairs) . "\t1\n";
    }
}

close $in_orth;
close $out_pur;
close $out_upd;
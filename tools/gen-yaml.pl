#!/usr/bin/env perl

use warnings;
use strict;
use 5.010;

use Getopt::Long qw/:config no_ignore_case no_auto_abbrev/;

my @preserve_null_needed = qw/hie fourmolu/;
my $output_dir = &parse_arguments();

for (@ARGV) {
    unless (-e) {
        warn "file $_ does not exist\n";
        next;
    }

    my $original = $_;

    s{.*/}{};

    unless (/^(.+)\.([^.]+)$/ && $2 eq "dhall") {
        warn "file $_ is not supported\n";
        next;
    }

    my $yaml_path = "$output_dir/$1.yaml";
    my @cmd = ('dhall-to-yaml');

    push @cmd, '--preserve-null' if grep { $_ eq $1 } @preserve_null_needed;
    push @cmd, '--file', $original, '--output', $yaml_path;

    system @cmd;
}

sub parse_arguments {
    my $help_msg = <<END_HELP_MSG
gen-yaml.pl: generate yaml files from dhall files

syntax: gen-yaml.pl [-o|--output-dir DIR] [FILE ...]
sample: gen-yaml.pl -o .. ./*.dhall

Options:
  -o, --output-dir  specify the directory which results locate (default: .)

END_HELP_MSG
    ;

    my $result = '.';
    my $counts = 0;
    my $getopt_result = GetOptions
        'o|output-dir=s' => sub { $counts += 1; $result = $_[1] },
        'h|help' => sub { die $help_msg };

    die "An error occurred while parsing arguments\n" unless $getopt_result;
    die "illegal options provided\n" unless $counts <= 1;
    die "arguments are not provided\n" unless @ARGV;

    $result
}
#!/usr/bin/perl

use strict;
use warnings;
use Exporter;

# Import pmarkdown so we can use it to convert our blogposts into HTML.
use Markdown::Perl;

sub parse {
    # We need to pass a file path to the function so it can do things.
    my $path = $_;
    if (defined $path) {
        
    }
}
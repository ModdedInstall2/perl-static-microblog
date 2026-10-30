#!/usr/bin/perl

use strict;
use warnings;
use Exporter;

# Import pmarkdown so we can use it to convert our blogposts into HTML.
use Markdown::Perl;

# Expose the parse subroutine to be run externally.
# I don't actually know if I need to do this, but it can't hurt, can it?
use Exporter;
our @ISA    = qw(Exporter);
our @EXPORT = qw(parse);

sub parse {
    # We need to pass a file path to the function so it can do things.
    my $path = $_;
    if (defined $path) {

        # First, we apply our custom parsing to the post.
        # This assumes that the post follows a very particular format -
        # namely, that all images and videos are to be stored in the same folder,
        # and that the first line is a main header featuring a timestamp formatted as:
        # YYYY-MM-DD HH.MM ##

        open(my $f, "+<", $path)
            or die "Can't open $path! You might wanna fix that.";
        
        while (my $line = readline($f)) {
            # cool stuff goes here, but right now I need a drink of water
        }
    }
}
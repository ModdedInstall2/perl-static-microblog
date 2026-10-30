#!/usr/bin/perl
#
# Written entirely by my own two hands in VSCodium. Covered in my blood, sweat, tears, and other fluids.
# I am a real human. Source: trust me bro
#
# Licensed under the GNU General Public License, a copy of which is included with this repository.
#

use strict;
use warnings;

# Import pmarkdown so we can use it to convert our blogposts into HTML.
use Markdown::Perl;

# Expose the parse subroutine to be run externally.
# I don't actually know if I need to do this, but it can't hurt, can it?
use Exporter;
our @ISA       = qw(Exporter);
our @EXPORT_OK = qw(parse);

sub parse {
    # We need to pass a file path to the function so it can do things.
    my $path = @_;
    if (defined $path) {

        # First, we apply our custom parsing to the post.
        # This assumes that the post follows a very particular format -
        # namely, that all images and videos are to be stored in the same folder,
        # and that the first line is a main header featuring a timestamp formatted as:
        # YYYY-MM-DD HH.MM ##

        # Open the file. If it exists, that is.
        open(my $f, "+<", @_)
            or die "Can't open @_: $!";
        
        # Snag the first line so we can use it as the future filename.
        # Again, I assume the aforementioned timestamp - it's honestly completely arbitrary,
        # but I like it because it automatically sorts posts in release order, so I recommend
        # that you also use it.
        my $newfile = readline($f);
        chomp();

        while (my $line = readline($f)) {
            my @line = map qr/$line/si, ""
        }
    } else {
        die "You need to pass an absolute file path for this subroutine to work.
        It seriously can't do anything without a file with which to do its thing.";
    }
}
